# Read-only Windows inventory; run from extracted workspace; no install or network.
$ErrorActionPreference = "Stop"
$root = Split-Path $PSScriptRoot -Parent
$dest = Join-Path $root "stages/00_provision/output"
$tools = 'git','git-lfs','python','node','npm','winget','blender','gdalinfo','projinfo','pdal','ffmpeg','ffprobe','claude','codex'
$found = foreach($t in $tools){$c=Get-Command $t -ErrorAction SilentlyContinue; [pscustomobject]@{name=$t;path=if($c){$c.Source}else{$null}}}
$info = [ordered]@{timestamp=(Get-Date -Format o);os=(Get-CimInstance Win32_OperatingSystem | Select-Object Caption,Version);cpu=(Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores);gpu=(Get-CimInstance Win32_VideoController | Select-Object Name,DriverVersion);ram=(Get-CimInstance Win32_ComputerSystem | Select-Object TotalPhysicalMemory);disks=(Get-PSDrive -PSProvider FileSystem | Select-Object Name,Free,Used);tools=$found}
$info | ConvertTo-Json -Depth 6 | Set-Content (Join-Path $dest 'host_inventory.json') -Encoding utf8
Write-Host "Inventory saved; verify engine and driver separately."
