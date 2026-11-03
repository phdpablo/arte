@echo off
setlocal

:: =============================================================================
:: ARTE 2.0 - Launcher Windows Dedicado: JupyterLab (Porta 8888)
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

:: Encontrar IP de loopback disponivel para porta 8888
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip
netstat -an | find "%BASE_IP%%IP_SUFFIX%:8888" > nul
if %errorlevel%==0 (
  set /a IP_SUFFIX+=1
  goto findip
)

set RSTUDIO_IP=%BASE_IP%%IP_SUFFIX%

for %%i in ("%cd%\..") do set PROJECT_NAME=%%~ni

echo =============================================================================
echo   Iniciando ARTE 2.0 (jupyter) para o projeto '%PROJECT_NAME%'
echo   - JupyterLab: http://%RSTUDIO_IP%:8888/lab
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p %PROJECT_NAME% up -d jupyter
if errorlevel 1 (
  echo [ERRO] Falha ao subir o container do JupyterLab.
  pause
  exit /b 1
)

echo Aguardando inicializacao do JupyterLab...
for /l %%i in (1,1,60) do (
  curl.exe -s -o NUL -w "%%{http_code}" http://%RSTUDIO_IP%:8888/lab | findstr /R "200 302" >nul 2>&1
  if not errorlevel 1 goto ready
  ping -n 3 127.0.0.1 >nul 2>&1
)

:ready
echo JupyterLab pronto! Abrindo no navegador...
start http://%RSTUDIO_IP%:8888/lab

endlocal
exit /b 0
