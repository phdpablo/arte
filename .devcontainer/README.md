# Diretório .devcontainer

## Visão Geral

O diretório `.devcontainer` reúne a especificação técnica para a inicialização do projeto em contêineres de desenvolvimento baseados no padrão aberto [Development Containers](https://containers.dev/). 

Essa configuração viabiliza o desenvolvimento integrado nos IDEs baseados no **Visual Studio Code** (localmente via extensão Dev Containers) ou no **GitHub Codespaces** (em nuvem sobre máquinas virtuais do Azure), conectando o editor diretamente ao ambiente Linux pré-configurado. Esse arranjo elimina inconsistências entre sistemas operacionais e dispensa a instalação manual de interpretadores de R, Python, Quarto e TinyTeX na máquina física do pesquisador.

## Estrutura do Diretório

**`devcontainer.json`**: Arquivo mestre de configuração que conecta a interface do editor ao serviço `dev` orquestrado pelo Docker Compose (`docker/docker-compose.yml`). Define o usuário de execução (`rstudio`), o diretório de trabalho montado (`/home/rstudio/project`), as extensões instaladas automaticamente (Quarto, R, Python, Jupyter), os caminhos absolutos dos executáveis do contêiner e o encaminhamento das portas 8787 (RStudio Server) e 8888 (JupyterLab).

## Diretrizes Fundamentais

- **Paridade de Ambiente**: A especificação herda as definições do serviço `dev` em `docker/docker-compose.yml`, assegurando equivalência rigorosa de dependências entre a experiência no VS Code, no Codespaces e no launcher local.
- **Roteamento de Interpretadores**: O ambiente conecta-se de forma predefinida aos interpretadores isolados da imagem: R em `/usr/local/bin/R`, Python no ambiente virtual conteinerizado `/opt/venv/bin/python` e Quarto CLI em `/opt/quarto/bin/quarto`.
- **Integridade do Versionamento (Git)**: O comando pós-inicialização (`postStartCommand`) cadastra compulsoriamente a raiz de trabalho como diretório seguro (`safe.directory`), além de fixar `core.filemode false` e `core.autocrlf true`, prevenindo divergências de permissão de arquivos entre sistemas hospedeiros Windows e contêineres Linux.
- **Procedimento de Inicialização**:
  - *No VS Code Local:* Abre-se a raiz do projeto e aciona-se `F1` > `Dev Containers: Reopen in Container` (ou aceita-se a notificação automática de reabertura).
  - *No GitHub Codespaces:* Aciona-se o badge [Open in Codespaces](https://codespaces.new/phdpablo/arte?ref=new_infra) para instanciar a estação de trabalho completa no navegador.
