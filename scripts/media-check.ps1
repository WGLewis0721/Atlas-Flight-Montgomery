param([Parameter(Mandatory=$true)][string]$Video)
if(!(Test-Path $Video)){throw 'Missing video'}
& ffprobe -v error -show_format -show_streams -of json $Video
if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
