# Diretório docker

## Visão Geral

O diretório `docker` reúne os arquivos de conteinerização e orquestração destinados a prover um ambiente computacional (R + Python + Quarto + TinyTeX), isolado e estritamente reprodutível via Docker. 

Essa camada desacopla o ambiente de pesquisa ativa das particularidades do sistema operacional da máquina física hospedeira, oferecendo tanto estações interativas com dois servidores de desenvolvimento simultâneos (RStudio Server e JupyterLab) quanto um modo voltado à auditoria de reprodutibilidade por pareceristas e avaliadores.

## Estrutura do Diretório

1. **`Dockerfile`**: Define a imagem base do projeto (`phdpablo/arte:2.0`), construída sobre a base `rocker/verse:4.5.2` com extensões para Python 3.12, Quarto CLI, IRkernel e TinyTeX.
2. **`Dockerfile.binder`**: Receita de referência para a compilação da imagem pública `phdpablo/arte:binder`, utilizada no MyBinder.
3. **`docker-compose.yml`**: Orquestrador multisserviço com suporte a quatro modos operacionais:
   - `dev`: Ambiente integrado de IDEs (RStudio Server na porta 8787 e JupyterLab na porta 8888);
   - `rstudio`: Instância dedicada do RStudio Server na porta 8787;
   - `jupyter`: Instância dedicada do JupyterLab na porta 8888;
   - `audit`: Auditoria de reprodutibilidade em modo rápido (`quarto render` com exportação para `docs/`).
4. **`arte.bat`**: Launcher unificado para Windows. Oferece suporte a menu interativo (duplo-clique no Explorador de Arquivos ou execução sem argumentos) e comandos diretos via terminal (`docker\arte.bat audit`, `rstudio`, `jupyter`, `dev`, `down`, `build`). Automatiza a alocação dinâmica de IPs de loopback (`127.0.0.X`), checagens de integridade e abertura do navegador.
5. **`entrypoint.sh`**: Script interno de inicialização do contêiner para ajuste de permissões de usuário, ativação de ambiente virtual e despacho de daemons.
6. **`jupyter_server_config.py`**: Configuração do Jupyter Server para visualização interativa do Quarto em HTML sem restrições de sandbox.

## Diretrizes Fundamentais

- **Persistência Seletiva e Mascaramento de Volumes**: O diretório raiz do projeto é montado bidirecionalmente em `/home/rstudio/project`. Volumes nomeados preservam `renv_cache`, `renv_library`, `texlive_data` e o ambiente virtual `/opt/venv`. O diretório `.venv` do host é mascarado no contêiner para prevenir inconsistências de binários entre Windows e Linux.
- **Alocação Dinâmica de IPs de Loopback**: No Windows, o script `arte.bat` varre endereços de loopback disponíveis (`127.0.0.1`, `127.0.0.2`...), vinculando o contêiner ao primeiro IP livre e viabilizando a execução simultânea de múltiplos projetos ARTE sem conflito de portas.
- **Auditoria de Reprodutibilidade**: O serviço `audit` compila o artigo a partir do zero em lote, sem dependência de interfaces gráficas, depositando os produtos em `docs/` e retornando mensagem sem erro em caso de êxito.
- **Procedimentos de Execução**:
  - *No Windows (Launcher):* Executa-se `docker\arte.bat` para acesso ao menu interativo, ou comandos diretos como `docker\arte.bat audit` (auditoria), `docker\arte.bat dev` (RStudio + Jupyter) e `docker\arte.bat down` (parada segura).
  - *No macOS / Linux (`Makefile`):* Utilizam-se os alvos do `Makefile` a partir da raiz do repositório (`make docker-audit`, `make docker-dev`, `make docker-rstudio`, `make docker-jupyter`, `make docker-down`).
