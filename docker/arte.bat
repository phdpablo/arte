@echo off
setlocal enabledelayedexpansion

:: =============================================================================
:: ARTE 2.0 - Launcher Unificado Docker (Windows)
:: =============================================================================
:: Suporte duplo:
::   1. Modo Interativo (duplo-clique no Explorer ou sem argumentos no terminal)
::   2. Modo CLI / Agente (argumentos diretos: audit, rstudio, jupyter, dev, down...)
:: =============================================================================

set "SCRIPT_DIR=%~dp0"
set "COMPOSE_FILE=%SCRIPT_DIR%docker-compose.yml"

for %%i in ("%SCRIPT_DIR%..") do (
  set "PROJECT_DIR=%%~fi"
  set "PROJECT_NAME=%%~nxi"
)

:: Se nenhum argumento for passado, entrar no modo interativo
if "%~1"=="" (
  set "INTERACTIVE=1"
  goto menu
) else (
  set "INTERACTIVE=0"
  set "ACTION=%~1"
  goto dispatch
)

:: -----------------------------------------------------------------------------
:: Ajuda CLI
:: -----------------------------------------------------------------------------
:do_help
echo =============================================================================
echo   ARTE 2.0 - Launcher Unificado Docker (Windows)
echo =============================================================================
echo   Uso CLI:
echo     docker\arte.bat [comando]
echo.
echo   Comandos disponiveis:
echo     audit     - Executa auditoria cega de reprodutibilidade (quarto render)
echo     rstudio   - Inicia o RStudio Server (porta 8787)
echo     jupyter   - Inicia o JupyterLab (porta 8888)
echo     dev       - Inicia o ambiente completo (RStudio 8787 + JupyterLab 8888)
echo     down      - Encerra os conteineres preservando dados e caches (alias: stop)
echo     build     - Reconstroi a imagem Docker localmente (phdpablo/arte:2.0)
echo     help      - Exibe esta mensagem de ajuda (aliases: -h, --help)
echo.
echo   Sem argumentos: Abre o menu interativo para selecao amigavel.
echo =============================================================================
exit /b 0

:: -----------------------------------------------------------------------------
:: Despacho CLI
:: -----------------------------------------------------------------------------
:dispatch
if /i "%ACTION%"=="help" goto do_help
if /i "%ACTION%"=="--help" goto do_help
if /i "%ACTION%"=="-h" goto do_help
if /i "%ACTION%"=="/?" goto do_help

:: Validar se o comando e conhecido antes de checar o Docker
set "VALID_CMD=0"
if /i "%ACTION%"=="audit" set "VALID_CMD=1"
if /i "%ACTION%"=="rstudio" set "VALID_CMD=1"
if /i "%ACTION%"=="jupyter" set "VALID_CMD=1"
if /i "%ACTION%"=="dev" set "VALID_CMD=1"
if /i "%ACTION%"=="down" set "VALID_CMD=1"
if /i "%ACTION%"=="stop" set "VALID_CMD=1"
if /i "%ACTION%"=="build" set "VALID_CMD=1"

if "!VALID_CMD!"=="0" (
  echo [ERRO] Comando invalido: '%ACTION%'
  echo Execute 'docker\arte.bat help' para ver os comandos disponiveis.
  exit /b 1
)

:: Verificacao do Docker para comandos operacionais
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
:: Menu Interativo
:: -----------------------------------------------------------------------------
:menu
cls
echo =============================================================================
echo   ARTE 2.0 - Launcher Unificado de Pesquisa Reproduzivel
echo   Projeto: %PROJECT_NAME%
echo =============================================================================
echo.
echo   [1] Auditoria de Reprodutibilidade (Headless Quarto Render)
echo   [2] RStudio Server (Porta 8787)
echo   [3] JupyterLab (Porta 8888)
echo   [4] Ambiente Completo Dev (RStudio + JupyterLab)
echo   [5] Parar Ambiente (Docker Down)
echo   [6] Reconstruir Imagem Docker (Build)
echo   [0] Sair
echo.
echo =============================================================================
choice /c 1234560 /n /m "Escolha uma opcao [0-6]: "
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
:: Verificacoes Pre-flight do Docker
:: -----------------------------------------------------------------------------
:check_docker
where docker >nul 2>&1
if errorlevel 1 (
  echo [ERRO] Docker nao encontrado no PATH do sistema.
  echo Por favor, instale o Docker Desktop: https://www.docker.com/products/docker-desktop
  exit /b 1
)

docker info >nul 2>&1
if errorlevel 1 (
  echo [ERRO] O Docker Desktop nao esta respondendo.
  echo Inicie o Docker Desktop e aguarde a inicializacao completa do servico.
  exit /b 1
)
exit /b 0

:: -----------------------------------------------------------------------------
:: Acoes
:: -----------------------------------------------------------------------------

:do_audit
echo.
echo =============================================================================
echo   Executando Auditoria Cega de Reprodutibilidade (ARTE 2.0)
echo   Compilando compendio completo (HTML + PDF)...
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" --profile audit run --rm audit
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCESSO] Auditoria concluida com sucesso!
  echo Os artefatos foram sincronizados em: docs/
) else (
  echo.
  echo [ERRO] A auditoria falhou. Verifique os logs de erro acima.
)
goto end_action

:do_rstudio
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_rstudio
netstat -an | find "%BASE_IP%!IP_SUFFIX!:8787" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERRO] Nao foi possivel encontrar um IP de loopback disponivel na faixa 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_rstudio
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Iniciando ARTE 2.0 (rstudio) para o projeto '%PROJECT_NAME%'
echo   - RStudio Server: http://%RSTUDIO_IP%:8787
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d rstudio
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERRO] Falha ao subir o container do RStudio Server.
  goto end_action
)

echo Aguardando inicializacao do RStudio Server...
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
  echo [SUCESSO] RStudio Server pronto! Abrindo no navegador: http://%RSTUDIO_IP%:8787
  start http://%RSTUDIO_IP%:8787
) else (
  echo.
  echo [AVISO] Tempo limite de espera atingido. O container continua inicializando em segundo plano.
  echo Acesse manualmente quando pronto: http://%RSTUDIO_IP%:8787
)
goto end_action

:do_jupyter
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_jupyter
netstat -an | find "%BASE_IP%!IP_SUFFIX!:8888" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERRO] Nao foi possivel encontrar um IP de loopback disponivel na faixa 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_jupyter
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Iniciando ARTE 2.0 (jupyter) para o projeto '%PROJECT_NAME%'
echo   - JupyterLab: http://%RSTUDIO_IP%:8888/lab
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d jupyter
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERRO] Falha ao subir o container do JupyterLab.
  goto end_action
)

echo Aguardando inicializacao do JupyterLab...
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
  echo [SUCESSO] JupyterLab pronto! Abrindo no navegador: http://%RSTUDIO_IP%:8888/lab
  start http://%RSTUDIO_IP%:8888/lab
) else (
  echo.
  echo [AVISO] Tempo limite de espera atingido. O container continua inicializando em segundo plano.
  echo Acesse manualmente quando pronto: http://%RSTUDIO_IP%:8888/lab
)
goto end_action

:do_dev
set "BASE_IP=127.0.0."
set "IP_SUFFIX=1"

:findip_dev
netstat -an | find "%BASE_IP%!IP_SUFFIX!:8787" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERRO] Nao foi possivel encontrar um IP de loopback disponivel na faixa 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_dev
)
netstat -an | find "%BASE_IP%!IP_SUFFIX!:8888" > nul
if not errorlevel 1 (
  set /a IP_SUFFIX+=1
  if !IP_SUFFIX! gtr 254 (
    echo [ERRO] Nao foi possivel encontrar um IP de loopback disponivel na faixa 127.0.0.1-254.
    set "EXIT_CODE=1"
    goto end_action
  )
  goto findip_dev
)

set "RSTUDIO_IP=%BASE_IP%!IP_SUFFIX!"

echo.
echo =============================================================================
echo   Iniciando ARTE 2.0 (dev) para o projeto '%PROJECT_NAME%'
echo   - RStudio Server: http://%RSTUDIO_IP%:8787
echo   - JupyterLab:     http://%RSTUDIO_IP%:8888/lab
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" up -d dev
set "EXIT_CODE=%errorlevel%"
if !EXIT_CODE! neq 0 (
  echo [ERRO] Falha ao subir o container dev.
  goto end_action
)

echo Aguardando inicializacao dos servicos...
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
  echo [SUCESSO] Servicos prontos! Abrindo no navegador...
  start http://%RSTUDIO_IP%:8787
  start http://%RSTUDIO_IP%:8888/lab
) else (
  echo.
  echo [AVISO] Tempo limite de espera atingido. Os containers continuam inicializando em segundo plano.
  echo Acesse manualmente quando pronto:
  echo   - RStudio Server: http://%RSTUDIO_IP%:8787
  echo   - JupyterLab:     http://%RSTUDIO_IP%:8888/lab
)
goto end_action

:do_down
echo.
echo Interrompendo ambiente ARTE 2.0 para o projeto '%PROJECT_NAME%'...
docker compose -f "%COMPOSE_FILE%" -p "%PROJECT_NAME%" down
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCESSO] Ambiente finalizado com seguranca. Seus dados e caches foram preservados.
) else (
  echo.
  echo [ERRO] Falha ao finalizar os conteineres do projeto '%PROJECT_NAME%'.
)
goto end_action

:do_build
echo.
echo =============================================================================
echo   Reconstruindo imagem Docker oficial phdpablo/arte:2.0
echo =============================================================================
docker build -t phdpablo/arte:2.0 -f "%SCRIPT_DIR%Dockerfile" "%PROJECT_DIR%"
set "EXIT_CODE=%errorlevel%"

if !EXIT_CODE! equ 0 (
  echo.
  echo [SUCESSO] Imagem phdpablo/arte:2.0 reconstruida com sucesso!
) else (
  echo.
  echo [ERRO] Falha na construcao da imagem Docker.
)
goto end_action

:: -----------------------------------------------------------------------------
:: Finalizacao
:: -----------------------------------------------------------------------------
:end_action
if "%INTERACTIVE%"=="1" (
  echo.
  pause
  goto menu
)
endlocal
exit /b %EXIT_CODE%

:do_exit
endlocal
exit /b 0
