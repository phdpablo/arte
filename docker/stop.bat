@echo off
setlocal

for %%i in ("%cd%\..") do set PROJECT_NAME=%%~ni

echo Interrompendo ambiente ARTE 2.0 para o projeto '%PROJECT_NAME%'...
docker compose -f "%~dp0docker-compose.yml" -p %PROJECT_NAME% down
echo Ambiente finalizado com seguranca. Seus dados e caches foram preservados.

endlocal
exit /b 0
