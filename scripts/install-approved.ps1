# Explicit package list only: Codex verifies vendor ID/version first. No license autoaccept.
param([Parameter(Mandatory=$true)][string]$Manifest,[switch]$Apply)
$ErrorActionPreference='Stop'
$packages=Get-Content $Manifest -Raw | ConvertFrom-Json
foreach($p in $packages){
 if(!$p.id -or !$p.version -or !$p.source -or $p.approved -ne $true){throw "Missing reviewed pinned package fields"}
 $argsList=@('install','--exact','--id',$p.id,'--version',$p.version,'--source',$p.source)
 Write-Host ("winget "+($argsList -join ' '))
 if($Apply){ & winget @argsList; if($LASTEXITCODE -ne 0){throw "Install failed $($p.id)"} }
}
# Epic Launcher/UE install and terms, VS workload/SDK, Meta runtime, plugins via vendor flows;
# do not guess IDs or automate around authentication. Record installed versions and smoke evidence.
