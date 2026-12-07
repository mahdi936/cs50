@echo off
setlocal
set "container_name=%~1"
if not defined container_name set "container_name=cs50-sql-mysql"
set "host_port=%~2"
if not defined host_port set "host_port=3306"

docker run --detach --rm --name "%container_name%" ^
    --publish "127.0.0.1:%host_port%:3306" ^
    --env "MYSQL_RANDOM_ROOT_PASSWORD=yes" ^
    --env "MYSQL_ROOT_HOST=%%" ^
    mysql:8.4
if errorlevel 1 exit /b %errorlevel%

echo Run docker logs %container_name% to find the generated MySQL root password.
