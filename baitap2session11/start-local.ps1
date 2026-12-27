$ErrorActionPreference = 'Stop'
$homeLab = Join-Path $env:LOCALAPPDATA 'MicroservicesExercises'
$db = Join-Path $homeLab 'session11-baitap1-medicines'
$redis = Join-Path $homeLab 'session11-redis\Redis-8.12.2-Windows-x64-msys2'
$ports = [Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners().Port

if (55443 -notin $ports) {
    $pg = Start-Process -FilePath "$env:ProgramFiles\PostgreSQL\18\bin\pg_ctl.exe" -WorkingDirectory $db -WindowStyle Hidden -PassThru -ArgumentList 'start -D pgdata -l server.log -o "-h 127.0.0.1 -p 55443" -w -t 20'
    if (-not $pg.WaitForExit(25000) -or $pg.ExitCode -ne 0) { throw 'PostgreSQL startup failed' }
}
if (6379 -notin $ports) {
    Start-Process -FilePath "$redis\redis-server.exe" -WorkingDirectory $redis -WindowStyle Hidden -ArgumentList '--bind 127.0.0.1 --port 6379 --protected-mode yes --save "" --appendonly no'
}
