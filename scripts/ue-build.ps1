param([Parameter(Mandatory=$true)][string]$EngineRoot,[Parameter(Mandatory=$true)][string]$UProject,[string]$Target='AtlasFlightEditor')
$ErrorActionPreference='Stop'
$build=Join-Path $EngineRoot 'Engine/Build/BatchFiles/Build.bat'
if(!(Test-Path $build) -or !(Test-Path $UProject)){throw 'Verified engine and project required'}
& $build $Target Win64 Development "-Project=$UProject" -WaitMutex
if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
