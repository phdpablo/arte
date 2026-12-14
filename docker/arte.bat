@echo off
setlocal enabledelayedexpansion

:: =============================================================================
:: ARTE 2.0 - Unified Docker Launcher (Windows)
:: =============================================================================
:: Dual Support:
::   1. Interactive Mode (double-click in Explorer or run without arguments in terminal)
::   2. CLI / Agent Mode (direct arguments: audit, rstudio, jupyter, dev, down...)
:: =============================================================================

set "SCRIPT_DIR=%~dp0"
set "COMPOSE_FILE=%SCRIPT_DIR%docker-compose.yml"
if not defined ARTE_IMAGE if exist "%SCRIPT_DIR%.env" (
  for /f "usebackq tokens=1,* delims==" %%a in ("%SCRIPT_DIR%.env") do (
    if /i "%%a"=="ARTE_IMAGE" set "ARTE_IMAGE=%%b"
  )
)
if not defined ARTE_IMAGE set "ARTE_IMAGE=phdpablo/arte:2.0"

for %%i in ("%SCRIPT_DIR%..") do (
  set "PROJECT_DIR=%%~fi"
  set "PROJECT_NAME=%%~nxi"
)

:: If no arguments are passed, enter interactive mode
if "%~1"=="" (
  set "INTERACTIVE=1"
  goto menu
) else (
  set "INTERACTIVE=0"
  set "ACTION=%~1"
  goto dispatch
)

:: -----------------------------------------------------------------------------
:: CLI Help
:: -----------------------------------------------------------------------------
:do_help
echo =============================================================================
echo   ARTE 2.0 - Unified Docker Launcher (Windows)
echo =============================================================================
echo   CLI Usage:
echo     docker\arte.bat [command]
echo.
echo   Available commands:
echo     audit     - Run headless reproducibility audit (quarto render)
echo     rstudio   - Start RStudio Server (port 8787)
echo     jupyter   - Start JupyterLab (port 8888)
echo     dev       - Start full development environment (RStudio 8787 + JupyterLab 8888)
echo     down      - Stop containers safely preserving data and caches (alias: stop)
echo     build     - Rebuild Docker image locally (default: phdpablo/arte:2.0)
echo     help      - Display this help message (aliases: -h, --help)
echo.
echo   Optional env var: set ARTE_IMAGE=user/project:1.0 to build/use your own image.
echo   Without arguments: Opens the interactive menu for user-friendly selection.
echo =============================================================================
exit /b 0

:: -----------------------------------------------------------------------------
:: CLI Dispatch
:: -----------------------------------------------------------------------------
:dispatch
if /i "%ACTION%"=="help" goto do_help
if /i "%ACTION%"=="--help" goto do_help
if /i "%ACTION%"=="-h" goto do_help
if /i "%ACTION%"=="/?" goto do_help

:: Validate command before checking Docker daemon
set "VALID_CMD=0"
if /i "%ACTION%"=="audit" set "VALID_CMD=1"
if /i "%ACTION%"=="rstudio" set "VALID_CMD=1"
if /i "%ACTION%"=="jupyter" set "VALID_CMD=1"
if /i "%ACTION%"=="dev" set "VALID_CMD=1"
if /i "%ACTION%"=="down" set "VALID_CMD=1"
if /i "%ACTION%"=="stop" set "VALID_CMD=1"
if /i "%ACTION%"=="build" set "VALID_CMD=1"

if "!VALID_CMD!"=="0" (
  echo [ERROR] Invalid command: '%ACTION%'
  echo Run 'docker\arte.bat help' to see available commands.
  exit /b 1
)

:: Docker pre-flight check for operational commands
call :check_docker
if errorlevel 1 exit /b 1

if /i "%ACTION%"=="audit" goto do_audit
if /i "%ACTION%"=="rstudio" goto do_rstudio
if /i "%ACTION%"=="jupyter" goto do_jupyter
if /i "%ACTION%"=="dev" goto do_dev
if /i "%ACTION%"=="down" goto do_down
if /i "%ACTION%"=="stop" goto do_down
if /i "%ACTION%"=="build" goto do_build

:: -----------------------------------------------------------------------------
:: Interactive Menu
:: -----------------------------------------------------------------------------
:menu
cls
echo =============================================================================
echo   ARTE 2.0 - Unified Reproducible Research Launcher
echo   Project: %PROJECT_NAME%
echo =============================================================================
echo.
echo   [1] Reproducibility Audit (Headless Quarto Render)
echo   [2] RStudio Server (Port 8787)
echo   [3] JupyterLab (Port 8888)
echo   [4] Full Dev Environment (RStudio + JupyterLab)
echo   [5] Stop Environment (Docker Down)
echo   [6] Rebuild Docker Image (Build)
echo   [0] Exit
echo.
echo =============================================================================
choice /c 1234560 /n /m "Choose an option [0-6]: "
if errorlevel 7 goto do_exit
if errorlevel 6 goto do_interactive_build
if errorlevel 5 goto do_interactive_down
if errorlevel 4 goto do_interactive_dev
if errorlevel 3 goto do_interactive_jupyter
if errorlevel 2 goto do_interactive_rstudio
if errorlevel 1 goto do_interactive_audit

goto menu

:do_interactive_audit
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_audit

:do_interactive_rstudio
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_rstudio

:do_interactive_jupyter
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_jupyter

:do_interactive_dev
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_dev

:do_interactive_down
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_down

:do_interactive_build
call :check_docker
if errorlevel 1 (
  pause
  goto menu
)
goto do_build

:: -----------------------------------------------------------------------------
:: Docker Pre-flight Checks
:: -----------------------------------------------------------------------------
:check_docker
where docker >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Docker was not found in system PATH.
  echo Please install Docker Desktop: https://www.docker.com/products/docker-desktop
  exit /b 1
)

docker info >nul 2>&1
if errorlevel 1 (
  echo [ERROR] Docker Desktop daemon is not responding.
  echo Please start Docker Desktop and wait for the engine to initialize.
  exit /b 1
)
exit /b 0

:: -----------------------------------------------------------------------------
:: Actions
:: -----------------------------------------------------------------------------

:do_audit
echo.
echo =============================================================================
echo   Running Headless Reproducibility Audit (ARTE 2.0)
echo   Rendering complete compendium (HTML + PDF)...
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" --profile audit run --rm audit
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCCESS] Audit completed successfully!
  echo Output artifacts synchronized in: docs/
) else (
  echo.
  echo [ERROR] Reproducibility audit failed. Check error logs above.
)
goto end_action

:do_rstudio
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_rstudio
netstat -an | find "LISTENING" | find "%BASE_IP%!IP_SUFFIX!:8787" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERROR] Could not find an available loopback IP in the range 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_rstudio
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Starting ARTE 2.0 (rstudio) for project '%PROJECT_NAME%'
echo   - RStudio Server: http://%RSTUDIO_IP%:8787
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d rstudio
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERROR] Failed to start RStudio Server container.
  goto end_action
)

echo Waiting for RStudio Server to initialize...
set "SERVER_READY=0"
for /l %%i in (1,1,60) do (
  if "!SERVER_READY!"=="0" (
    curl.exe -s -o NUL -w "%%{http_code}" http://!RSTUDIO_IP!:8787/ | findstr /R "200 302" >nul 2>&1
    if not errorlevel 1 (
      set "SERVER_READY=1"
    ) else (
      ping -n 3 127.0.0.1 >nul 2>&1
    )
  )
)

if "!SERVER_READY!"=="1" (
  echo.
  echo [SUCCESS] RStudio Server ready! Opening in browser: http://%RSTUDIO_IP%:8787
  start http://%RSTUDIO_IP%:8787
) else (
  echo.
  echo [WARNING] Wait timeout reached. Container continues initializing in the background.
  echo Access manually when ready: http://%RSTUDIO_IP%:8787
)
goto end_action

:do_jupyter
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_jupyter
netstat -an | find "LISTENING" | find "%BASE_IP%!IP_SUFFIX!:8888" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERROR] Could not find an available loopback IP in the range 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_jupyter
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Starting ARTE 2.0 (jupyter) for project '%PROJECT_NAME%'
echo   - JupyterLab: http://%RSTUDIO_IP%:8888/lab
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d jupyter
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERROR] Failed to start JupyterLab container.
  goto end_action
)

echo Waiting for JupyterLab to initialize...
set "SERVER_READY=0"
for /l %%i in (1,1,60) do (
  if "!SERVER_READY!"=="0" (
    curl.exe -s -o NUL -w "%%{http_code}" http://!RSTUDIO_IP!:8888/lab | findstr /R "200 302" >nul 2>&1
    if not errorlevel 1 (
      set "SERVER_READY=1"
    ) else (
      ping -n 3 127.0.0.1 >nul 2>&1
    )
  )
)

if "!SERVER_READY!"=="1" (
  echo.
  echo [SUCCESS] JupyterLab ready! Opening in browser: http://%RSTUDIO_IP%:8888/lab
  start http://%RSTUDIO_IP%:8888/lab
) else (
  echo.
  echo [WARNING] Wait timeout reached. Container continues initializing in the background.
  echo Access manually when ready: http://%RSTUDIO_IP%:8888/lab
)
goto end_action

:do_dev
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_dev
netstat -an | find "LISTENING" | find "%BASE_IP%!IP_SUFFIX!:8787" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERROR] Could not find an available loopback IP in the range 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_dev
)
netstat -an | find "LISTENING" | find "%BASE_IP%!IP_SUFFIX!:8888" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERROR] Could not find an available loopback IP in the range 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_dev
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Starting ARTE 2.0 (dev) for project '%PROJECT_NAME%'
echo   - RStudio Server: http://%RSTUDIO_IP%:8787
echo   - JupyterLab:     http://%RSTUDIO_IP%:8888/lab
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d dev
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERROR] Failed to start dev container.
  goto end_action
)

echo Waiting for services to initialize...
set "SERVER_READY=0"
for /l %%i in (1,1,60) do (
  if "!SERVER_READY!"=="0" (
    curl.exe -s -o NUL -w "%%{http_code}" http://!RSTUDIO_IP!:8787/ | findstr /R "200 302" >nul 2>&1
    if not errorlevel 1 (
      set "SERVER_READY=1"
    ) else (
      ping -n 3 127.0.0.1 >nul 2>&1
    )
  )
)

if "!SERVER_READY!"=="1" (
  echo.
  echo [SUCCESS] Services ready! Opening in browser...
  start http://%RSTUDIO_IP%:8787
  start http://%RSTUDIO_IP%:8888/lab
) else (
  echo.
  echo [WARNING] Wait timeout reached. Containers continue initializing in the background.
  echo Access manually when ready:
  echo   - RStudio Server: http://%RSTUDIO_IP%:8787
  echo   - JupyterLab:     http://%RSTUDIO_IP%:8888/lab
)
goto end_action

:do_down
echo.
echo Stopping ARTE 2.0 environment for project '%PROJECT_NAME%'...
docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" down
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCCESS] Environment stopped safely. Data and caches were preserved.
) else (
  echo.
  echo [ERROR] Failed to stop containers for project '%PROJECT_NAME%'.
)
goto end_action

:do_build
echo.
echo =============================================================================
echo   Rebuilding Docker image: %ARTE_IMAGE%
echo   (To publish to your own Docker Hub, set ARTE_IMAGE=user/project:1.0)
echo =============================================================================
docker build -t "%ARTE_IMAGE%" -f "%SCRIPT_DIR%Dockerfile" "%PROJECT_DIR%"
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCCESS] Image %ARTE_IMAGE% rebuilt successfully!
) else (
  echo.
  echo [ERROR] Failed to build Docker image.
)
goto end_action

:: -----------------------------------------------------------------------------
:: Exit & Cleanup
:: -----------------------------------------------------------------------------
:end_action
if "%INTERACTIVE%"=="1" (
  echo.
  pause
  goto menu
)
endlocal & exit /b %EXIT_CODE%

:do_exit
endlocal
exit /b 0
