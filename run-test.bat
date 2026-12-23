@echo off
REM Run the JMeter load test in non-GUI mode and build the HTML dashboard.
REM Usage: run-test.bat [username] [password]
set "API_USER=%~1"
if "%API_USER%"=="" set "API_USER=%API_USERNAME%"
if "%API_USER%"=="" set "API_USER=admin"
set "API_PASS=%~2"
if "%API_PASS%"=="" set "API_PASS=%API_PASSWORD%"
if "%API_PASS%"=="" set "API_PASS=admin"
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set "STAMP=%%i"
set "OUT_DIR=results\%STAMP%"
mkdir "%OUT_DIR%"
call jmeter -n -t BelajarBareng-LoadTest.jmx -Jusername="%API_USER%" -Jpassword="%API_PASS%" -l "%OUT_DIR%\results.jtl" -e -o "%OUT_DIR%\report"
echo Done. Open %OUT_DIR%\report\index.html
