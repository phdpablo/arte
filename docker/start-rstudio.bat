@echo off
setlocal

:: =============================================================================
:: ARTE 2.0 - Launcher Windows Dedicado: RStudio Server (Porta 8787)
:: =============================================================================

set "COMPOSE_FILE=%~dp0docker-compose.yml"

where docker >nul 2>&1
if errorlevel 1 (
  echo [ERRO] Docker nao encontrado. Abra o Docker Desktop e tente novamente.
  pause
  exit /b 1
)

echo Verificando Docker Desktop...
docker info >nul 2>&1
if errorlevel 1 (
  echo [ERRO] Docker Desktop nao esta respondendo. Aguarde inicializar e tente novamente.
  pause
  exit /b 1
)

:: Encontrar IP de loopback disponivel para porta 8787
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip
netstat -an | find "%BASE_IP%%IP_SUFFIX%:8787" > nul
if %errorlevel%==0 (
  set /a IP_SUFFIX+=1
  goto findip
)

set RSTUDIO_IP=%BASE_IP%%IP_SUFFIX%

for %%i in ("%cd%\..") do set PROJECT_NAME=%%~ni

echo =============================================================================
echo   Iniciando ARTE 2.0 (rstudio) para o projeto '%PROJECT_NAME%'
echo   - RStudio Server: http://%RSTUDIO_IP%:8787
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p %PROJECT_NAME% up -d rstudio
if errorlevel 1 (
  echo [ERRO] Falha ao subir o container do RStudio.
  pause
  exit /b 1
)

echo Aguardando inicializacao do RStudio Server...
for /l %%i in (1,1,60) do (
  curl.exe -s -o NUL -w "%%{http_code}" http://%RSTUDIO_IP%:8787/ | findstr /R "200 302" >nul 2>&1
  if not errorlevel 1 goto ready
  ping -n 3 127.0.0.1 >nul 2>&1
)

:ready
echo RStudio Server pronto! Abrindo no navegador...
start http://%RSTUDIO_IP%:8787

endlocal
exit /b 0
