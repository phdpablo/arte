@echo off
setlocal

:: =============================================================================
:: ARTE 2.0 - Auditoria Cega Headless (Quarto Render)
:: =============================================================================

set "COMPOSE_FILE=%~dp0docker-compose.yml"

where docker >nul 2>&1
if errorlevel 1 (
  echo [ERRO] Docker nao encontrado. Abra o Docker Desktop e tente novamente.
  pause
  exit /b 1
)

echo =============================================================================
echo   Executando Auditoria Cega de Reprodutibilidade (ARTE 2.0)
echo   Compilando compendio completo (HTML + PDF)...
echo =============================================================================

docker compose -f "%COMPOSE_FILE%" --profile audit run --rm audit

if errorlevel 1 (
  echo [ERRO] A auditoria falhou. Verifique os logs acima.
) else (
  echo.
  echo [SUCESSO] Auditoria concluida com sucesso!
  echo Os artefatos foram sincronizados em: docs/
)

pause
endlocal
