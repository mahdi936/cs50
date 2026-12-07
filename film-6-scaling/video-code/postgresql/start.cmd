@echo off
setlocal
set "container_name=%~1"
if not defined container_name set "container_name=cs50-sql-postgres"
set "host_port=%~2"
if not defined host_port set "host_port=5432"

set "postgres_password="
for /f "delims=" %%P in ('powershell.exe -NoProfile -Command "[Guid]::NewGuid().ToString()"') do set "postgres_password=%%P"
if not defined postgres_password exit /b 1

docker run --detach --rm --name "%container_name%" ^
    --publish "127.0.0.1:%host_port%:5432" ^
    --env "POSTGRES_PASSWORD=%postgres_password%" ^
    postgres:15-alpine3.22
if errorlevel 1 exit /b %errorlevel%

echo The generated PostgreSQL password is %postgres_password%
