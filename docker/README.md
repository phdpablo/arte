# Diretório docker

## Visão Geral

O diretório `docker` reúne os arquivos de conteinerização e orquestração que definem um ambiente computacional isolado (R + Python + Quarto + TinyTeX) para a execução do projeto via Docker.

Essa camada separa o ambiente de pesquisa das configurações do sistema operacional hospedeiro, oferecendo tanto estações interativas com dois servidores de desenvolvimento simultâneos (RStudio Server e JupyterLab) quanto um modo voltado à auditoria de reprodutibilidade por pareceristas e avaliadores.

## Estrutura do Diretório

1. **`Dockerfile`**: Define a imagem base genérica do ambiente (`phdpablo/arte:2.0`), construída sobre `rocker/verse:4.5.2` com Python 3.12, Quarto CLI, IRkernel e TinyTeX, sem embutir arquivos específicos do manuscrito para permitir reutilização em qualquer projeto ou idioma.
2. **`Dockerfile.binder`**: Receita de referência para a compilação da imagem pública `phdpablo/arte:binder`, utilizada no MyBinder.
3. **`docker-compose.yml`**: Orquestrador multisserviço com suporte a quatro modos operacionais:
   - `dev`: Ambiente integrado de IDEs (RStudio Server na porta 8787 e JupyterLab na porta 8888);
   - `rstudio`: Instância dedicada do RStudio Server na porta 8787;
   - `jupyter`: Instância dedicada do JupyterLab na porta 8888;
   - `audit`: Auditoria de reprodutibilidade em modo rápido (`quarto render` com exportação para `docs/`).
4. **`arte.bat`**: Launcher unificado para Windows. Oferece suporte a menu interativo (duplo-clique no Explorador de Arquivos ou execução sem argumentos) e comandos diretos via terminal (`docker\arte.bat audit`, `rstudio`, `jupyter`, `dev`, `down`, `build`). Automatiza a alocação dinâmica de IPs de loopback (`127.0.0.X`), checagens de integridade e abertura do navegador.
5. **`entrypoint.sh`**: Script interno de inicialização do contêiner para ajuste de permissões de usuário, ativação de ambiente virtual e inicialização dos serviços.
6. **`jupyter_server_config.py`**: Configuração do Jupyter Server para visualização interativa do Quarto em HTML sem restrições de sandbox.

## Diretrizes Fundamentais

- **Persistência Seletiva e Isolamento por Projeto**: Nos serviços interativos (`dev`, `rstudio`, `jupyter`), o diretório raiz do projeto é montado bidirecionalmente em `/home/rstudio/project`. O cache de downloads (`renv_cache`) e o `texlive_data` são compartilhados para economia de espaço e velocidade, enquanto `renv_library` e `python_venv` são isolados por projeto (`${PROJECT_NAME:-arte}_*`) para evitar conflitos entre estudos. O diretório `.venv` do host é mascarado no contêiner para prevenir inconsistências de binários entre Windows e Linux.
- **Alocação Dinâmica de IPs de Loopback**: No Windows, o script `arte.bat` varre endereços de loopback disponíveis (`127.0.0.1`, `127.0.0.2`...) verificando apenas portas ativas (`LISTENING`), vinculando o contêiner ao primeiro IP livre e viabilizando a execução simultânea de múltiplos projetos ARTE sem conflito de portas.
- **Auditoria de Reprodutibilidade**: O serviço `audit` executa com o ambiente puro da imagem (sem montar volumes mutáveis de sessões anteriores), monta o repositório do projeto em modo somente leitura (`:ro`), copia os arquivos para uma área isolada limpa dentro do contêiner, executa `quarto render` em lote sem interfaces gráficas e exporta os produtos finais para `docs/`. Dessa forma, a imagem genérica `phdpablo/arte:2.0` (ou uma imagem customizada via `ARTE_IMAGE`) audita fielmente o projeto sem mascaramento de pacotes.
- **Customização do Nome da Imagem (`ARTE_IMAGE`)**: Por padrão, os serviços utilizam `phdpablo/arte:2.0`. Caso o pesquisador reconstrua a imagem com novas dependências para publicá-la em sua própria conta do Docker Hub, deve definir `ARTE_IMAGE=<seu-usuario>/<seu-projeto>:1.0` (via variável de ambiente ou em `docker/.env`), evitando erro de permissão ao tentar enviar para `phdpablo/arte:2.0`.
- **Procedimentos de Execução**:
  - *No Windows (Launcher):* Executa-se `docker\arte.bat` para acesso ao menu interativo, ou comandos diretos como `docker\arte.bat audit` (auditoria), `docker\arte.bat dev` (RStudio + Jupyter) e `docker\arte.bat down` (parada segura).
  - *No macOS / Linux (`Makefile`):* Utilizam-se os alvos do `Makefile` a partir da raiz do repositório (`make docker-audit`, `make docker-dev`, `make docker-rstudio`, `make docker-jupyter`, `make docker-down`).
