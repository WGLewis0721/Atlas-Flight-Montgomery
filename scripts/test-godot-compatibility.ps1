param(
    [Parameter(Mandatory)][string]$GodotConsole,
    [Parameter(Mandatory)][string]$SmokeGlb
)

$ErrorActionPreference = 'Stop'
$engine = (Get-Item -LiteralPath $GodotConsole).FullName
$mesh = (Get-Item -LiteralPath $SmokeGlb).FullName
$sandbox = Join-Path ([IO.Path]::GetTempPath()) ("AtlasCompatibility-" + [guid]::NewGuid())
[void][IO.Directory]::CreateDirectory($sandbox)
Copy-Item -LiteralPath $mesh -Destination (Join-Path $sandbox 'triangle.glb')

@'
config_version=5

[application]
config/name="Atlas compatibility smoke"

[rendering]
renderer/rendering_method="gl_compatibility"
'@ | Set-Content -LiteralPath (Join-Path $sandbox 'project.godot') -Encoding utf8

@'
extends SceneTree

func _initialize() -> void:
    call_deferred("_probe")

func _probe() -> void:
    var packed := load("res://triangle.glb") as PackedScene
    if packed == null:
        push_error("Blender GLB did not import as a scene.")
        quit(1)
        return
    var scene := packed.instantiate()
    root.add_child(scene)
    var camera := Camera3D.new()
    root.add_child(camera)
    camera.position = Vector3(1.5, 1.5, 3.0)
    camera.look_at(Vector3.ZERO)
    camera.make_current()
    await RenderingServer.frame_post_draw
    var frame := root.get_texture().get_image()
    if frame == null or frame.is_empty():
        push_error("OpenGL compatibility viewport did not produce a frame.")
        quit(2)
        return
    print("ATLAS_GL_PASS ", RenderingServer.get_video_adapter_name(),
        " frame=", frame.get_size(), " source=Blender GLB")
    quit()
'@ | Set-Content -LiteralPath (Join-Path $sandbox 'probe.gd') -Encoding utf8

& $engine --headless --path $sandbox --editor --import
if ($LASTEXITCODE -ne 0) { throw "Godot project import failed: $LASTEXITCODE" }

$render = & $engine --path $sandbox --rendering-method gl_compatibility --resolution 320x240 --quit-after 240 --script res://probe.gd
$render
if ($LASTEXITCODE -ne 0 -or !(($render -join "`n") -match '(?m)^ATLAS_GL_PASS ')) {
    throw 'Godot did not complete the OpenGL frame check.'
}
