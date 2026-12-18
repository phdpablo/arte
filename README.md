# Artigo Reprodutível sobre como Escrever Artigos Reprodutíveis: Operacionalizando o Framework ARTE via Skills para Agentes de IA

> **Autores:** Pablo Rogers & Ricardo Limongi  
> **Repositório:** [https://github.com/phdpablo/arte](https://github.com/phdpablo/arte)  
> **Livro Dinâmico Online:** [https://phdpablo.github.io/arte/](https://phdpablo.github.io/arte/)

---

<p align="center">
  <a href="https://mybinder.org/v2/gh/phdpablo/arte/main"><img src="https://mybinder.org/badge_logo.svg" alt="Abrir no Binder"></a>
  <a href="https://codespaces.new/phdpablo/arte?ref=main"><img src="https://img.shields.io/badge/Codespaces-Open-blue?logo=github" alt="Abrir no Codespaces"></a>
  <a href="https://bar.anpad.org.br/index.php/bar/article/view/722"><img src="https://img.shields.io/badge/Artigo%20de%20refer%C3%AAncia-BAR-red" alt="Artigo metodológico de referência na BAR"></a>
  <a href="https://www.projecttier.org/tier-protocol/protocol-4-0/"><img src="https://img.shields.io/badge/TIER%20Protocol-4.0-green" alt="TIER Protocol 4.0"></a>
  <a href="https://phdpablo.github.io/arte/"><img src="https://img.shields.io/badge/GitHub%20Pages-Live%20Book-blue?logo=github" alt="GitHub Pages"></a>
  <a href="https://osf.io/njdq5/"><img src="https://img.shields.io/badge/OSF-10.17605/OSF.IO/NJDQ5-blue" alt="OSF"></a>
  <a href="https://doi.org/10.5281/zenodo.25394162"><img src="https://zenodo.org/badge/DOI/10.5281/zenodo.25394162.svg" alt="DOI do software ARTE 2.0 no Zenodo"></a>
  <a href="https://creativecommons.org/licenses/by-nc/4.0/"><img src="https://img.shields.io/badge/License-CC%20BY--NC%204.0-lightgrey.svg" alt="Licença"></a>
  <br>
  <a href="https://www.r-project.org/"><img src="https://img.shields.io/badge/R-Docker%204.5.2%20%7C%20Binder%204.4.2-276DC3?logo=r" alt="R 4.5.2 no Docker e 4.4.2 no Binder"></a>
  <a href="https://www.python.org/"><img src="https://img.shields.io/badge/Python-3.12-3776AB?logo=python" alt="Python 3.12, versão de referência no Docker e no Binder"></a>
  <a href="https://quarto.org/"><img src="https://img.shields.io/badge/Quarto-1.9.37-447099?logo=quarto" alt="Versão do Quarto"></a>
  <a href="https://hub.docker.com/r/phdpablo/arte"><img src="https://img.shields.io/badge/Docker-phdpablo%2Farte%3A2.0-2496ED?logo=docker" alt="Docker Hub"></a>
  <a href="https://rstudio.github.io/renv/"><img src="https://img.shields.io/badge/renv-1.3.1-blue" alt="Versão do renv"></a>
  <a href="https://tug.org/texlive/"><img src="https://img.shields.io/badge/LaTeX-TinyTeX%202026-black" alt="TinyTeX"></a>
</p>

---

## Visão Geral e Filosofia Científica

O **Article Reproducibility Template and Environment (ARTE 2.0)** é um framework de Ciência Aberta (CA) voltado à implementação de pesquisas reprodutíveis. Embora as políticas de compartilhamento de dados e os mandatos de CA tenham se expandido no meio editorial acadêmico, a replicação computacional enfrenta dificuldades: atualizações de bibliotecas analíticas podem comprometer a execução de rotinas, sistemas operacionais alteram o comportamento numérico de algoritmos e ferramentas proprietárias restringem o acesso aos procedimentos de pesquisa.

O ARTE 2.0 ajuda a solucionar esses entraves por meio de cinco pilares:

1. **Compêndio Executável:**  
   O compêndio une narrativa, dados, código e ambiente computacional em um único artefato executável. O próprio texto do artigo discute reprodutibilidade científica, governança de dados e conteinerização enquanto executa em tempo real seus modelos empíricos e compila a si próprio em um livro dinâmico para a web (`docs/index.html`) e em um PDF de submissão editorial (`docs/ARTE.pdf`).
2. **Integração entre Linguagens (R, Python, Julia etc.):**
   Integra **R** e **Python** como ambientes complementares. Os pesquisadores podem combinar análises econométricas e psicométricas em R com manipulação tabular, aprendizado de máquina e visualização em Python no mesmo fluxo de trabalho.
3. **Motor de Publicação Agnóstico a IDEs (Quarto):**  
   Desacopla a redação científica de ferramentas proprietárias e interfaces específicas. O compilador Quarto coordena a renderização, permitindo que os autores trabalhem no editor de preferência (RStudio, VS Code, Positron, JupyterLab ou editores de terminal).
4. **Espectro Graduado de Adoção da Reprodutibilidade:**  
   O ARTE organiza a adoção da reprodutibilidade em três níveis, conforme a formação computacional dos pesquisadores e a infraestrutura disponível:
   - **Nível 1 (Reprodutibilidade Mínima):** Foco na conformidade estrutural de pastas orientada pelo Protocolo TIER 4.0 e na documentação via `README.md` dos procedimentos e dependências necessárias. Permite que o pesquisador baixe o template (arquivo ZIP) e deposite o compêndio em repositórios abertos (OSF ou Zenodo), sem exigir domínio de Git ou Docker;
   - **Nível 2 (Reprodutibilidade Adequada):** Incorpora o controle de versionamento distribuído com Git/GitHub, a redação dinâmica em Quarto, a gestão estrita e o travamento de dependências analíticas (`renv.lock` para R e `requirements.txt` para Python) e a publicação web em comando único (`quarto publish gh-pages`);
   - **Nível 3 (Reprodutibilidade Completa):** Encapsula todo o ambiente computacional via conteinerização Docker e plataformas em nuvem. Elimina a dependência do sistema operacional por meio de orquestração multisserviço (`docker-compose.yml`), launcher unificado (`arte.bat`), Dev Containers e execução sob demanda no navegador (Codespaces e MyBinder).
5. **Governança Estruturada para Agentes de IA:**  
   Disponibiliza uma especificação aberta de **Skills para Agentes de IA** (`.agents/skills/`) aplicada à pesquisa empírica. Modelos de linguagem (Claude Code, Gemini CLI, Cursor, etc.) são orientados a respeitar a imutabilidade dos dados brutos do Protocolo TIER 4.0, o uso de caminhos relativos e a preservação dos arquivos de dependências (*lockfiles*).

---

## Arquitetura Visual e Roteiros do Projeto

### Anatomia de Pastas (Protocolo TIER 4.0 + ARTE 2.0)
O projeto adota as diretrizes de governança de dados do [TIER Protocol 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/), integrando camadas dedicadas para o manuscrito acadêmico (`Article/`), conteinerização (`docker/`), execução em nuvem (`.binder/`, `.devcontainer/`) e governança de agentes de IA (`.agents/`).

<p align="center">
  <img src="Output/arte-folders.jpg" alt="Anatomia de Pastas do ARTE 2.0" width="950">
</p>

### Roadmap de Adoção da Reprodutibilidade
O ARTE 2.0 permite adotar práticas de reprodutibilidade de forma progressiva. O pesquisador pode iniciar pela organização e documentação do projeto e incorporar contêineres e agentes de IA conforme as demandas da pesquisa.

<p align="center">
  <img src="Output/roadmap2.jpg" alt="Roteiro Metroviário do Espectro de Reprodutibilidade" width="950">
</p>

---

## Sumário

- [Espectro de Reprodutibilidade e Guia de Adoção](#espectro-de-reprodutibilidade-e-guia-de-adoção)
  - [Adoção do Nível 1: Reprodutibilidade Mínima (Sem Git / Sem Docker)](#adoção-do-nível-1-reprodutibilidade-mínima-sem-git--sem-docker)
  - [Adoção do Nível 2: Reprodutibilidade Adequada (Git, Quarto e Dependências)](#adoção-do-nível-2-reprodutibilidade-adequada-git-quarto-e-dependências)
  - [Adoção do Nível 3: Reprodutibilidade Completa (Conteinerização e Nuvem)](#adoção-do-nível-3-reprodutibilidade-completa-conteinerização-e-nuvem)
- [Início Rápido (Execução do Nível 3)](#início-rápido-execução-do-nível-3)
  - [Opção A: Verificação em Nuvem em 1 Clique (Zero Instalação)](#opção-a-verificação-em-nuvem-em-1-clique-zero-instalação)
  - [Opção B: Auditoria Cega Docker em 1 Clique (Headless)](#opção-b-auditoria-cega-docker-em-1-clique-headless)
  - [Opção C: Ambientes Interativos Conteinerizados (Dual IDE no Navegador)](#opção-c-ambientes-interativos-conteinerizados-dual-ide-no-navegador)
  - [Operações Básicas: Launcher Unificado (Windows) e Makefile (Unix)](#operações-básicas-launcher-unificado-windows-e-makefile-unix)
- [Recursos Avançados de Conteinerização](#recursos-avançados-de-conteinerização)
  - [Isolamento Multiprojeto e IPs de Loopback Dinâmicos](#isolamento-multiprojeto-e-ips-de-loopback-dinâmicos)
  - [Caches Persistentes e Mascaramento de Volumes](#caches-persistentes-e-mascaramento-de-volumes)
  - [Dev Containers (VS Code, Variantes e GitHub Codespaces)](#dev-containers-vs-code-variantes-e-github-codespaces)
- [Camada de Agentes Autônomos de IA (`.agents/skills/`)](#camada-de-agentes-autônomos-de-ia-agentsskills)
  - [Proveniência e Ecossistema das Skills](#proveniência-e-ecossistema-das-skills)
- [Fluxo Diário de Autoria](#fluxo-diário-de-autoria)
- [Publicação e Arquivamento de Longo Prazo](#publicação-e-arquivamento-de-longo-prazo)
  - [Publicação Web em 1 Comando (`quarto publish`)](#publicação-web-em-1-comando-quarto-publish)
  - [Arquivamento em Repositórios Científicos e Preprints](#arquivamento-em-repositórios-científicos-e-preprints)
- [Citação e Obras Vinculadas](#citação-e-obras-vinculadas)
- [Licença](#licença)
- [Declaração de Uso de Inteligência Artificial](#declaração-de-uso-de-inteligência-artificial)

---

## Espectro de Reprodutibilidade e Guia de Adoção

O ARTE 2.0 acomoda distintos graus de maturidade técnica e demandas de infraestrutura por meio de uma matriz progressiva de adoção:

| Nível do ARTE | Grau de Reprodutibilidade | Requisitos Técnicos | Ferramentas e Padrões | Fluxo de Trabalho |
| :--- | :--- | :--- | :--- | :--- |
| **Nível 1** *(Básico)* | **Reprodutibilidade Mínima** | Sem Git / Sem Docker | Protocolo TIER 4.0 + `README.md` por diretório + Depósito estático | Download do template (arquivo ZIP), estruturação das pastas, documentação de dependências e depósito no OSF/Zenodo |
| **Nível 2** *(Intermediário)* | **Reprodutibilidade Adequada** | Versionamento e Gestão de Dependências | Git/GitHub + `renv.lock` + `requirements.txt` + Quarto CLI | Rastreamento com Git, isolamento de bibliotecas analíticas via lockfiles e publicação contínua via GitHub Pages |
| **Nível 3** *(Avançado)* | **Reprodutibilidade Completa** | Conteinerização e Nuvem | Docker Compose + Launcher `arte.bat` + Dev Containers + MyBinder | Auditoria cega headless (`quarto render` no contêiner), ambientes Dual IDE (RStudio + JupyterLab) e replicação em nuvem |

---

### Adoção do Nível 1: Reprodutibilidade Mínima (Sem Git / Sem Docker)

- **Perfil de Aplicação:** Indicado para pesquisadores, docentes e discentes que não utilizam sistemas de controle de versão (Git) ou plataformas de conteinerização (Docker).
- **Objetivo Prático:** Assegurar que qualquer parecerista ou pesquisador independente compreenda a lógica da investigação, audite a proveniência dos microdados e execute as rotinas analíticas sem ambiguidades procedimentais.
- **Roteiro de Implementação:**
  1. **Download do Template:** Baixa-se o compêndio diretamente em formato compactado (arquivo ZIP) na página principal do repositório no GitHub, descompactando-o no diretório de trabalho local:
     - **Para iniciar um novo artigo (apenas a estrutura limpa):** Recomenda-se utilizar o ramo `template-clean`, que disponibiliza o esqueleto de pastas e arquivos de configuração sem os dados e rotinas do artigo demonstrativo. Para selecioná-lo pela interface visual do GitHub, clica-se no seletor suspenso de ramos (*branches*) no canto superior esquerdo da lista de arquivos (onde consta o nome do ramo atual), escolhe-se o ramo `template-clean`, aciona-se o botão verde **Code** no canto superior direito e clica-se em **Download ZIP**;
  2. **Estruturação de Pastas (Protocolo TIER 4.0):** Adota-se a taxonomia padronizada de diretórios disponibilizada pelo template.
  3. **Documentação Operacional via README:** Cada diretório contém um arquivo `README.md` com diretrizes explícitas. Registram-se minuciosamente as versões dos interpretadores (R, Python, Stata ou SPSS), a lista nominal de pacotes com números de versão e a ordem exata de execução manual das rotinas.
  4. **Preservação e Depósito Estático:** Concluída a redação, compacta-se a pasta consolidada da pesquisa (excluindo arquivos temporários e caches) e efetua-se o depósito com registro persistente (DOI) em repositórios científicos públicos, como Zenodo ou Open Science Framework (OSF).

---

### Adoção do Nível 2: Reprodutibilidade Adequada (Git, Quarto e Dependências)

- **Perfil de Aplicação:** Recomendado para pesquisadores com prática em controle de versão distribuído que buscam integrar escrita científica, computação empírica e publicação automatizada, sem a necessidade de operar contêineres Docker locais.
- **Objetivo Prático:** Garantir que o texto do manuscrito acadêmico compile diretamente a partir do código-fonte e que as versões exatas das bibliotecas computacionais empregadas em R e Python, por exemplo, fiquem congeladas e documentadas em manifestos estruturados.
- **Roteiro de Implementação:**
  1. **Criação ou Clonagem do Repositório:** O pesquisador dispõe de opções diretas para iniciar seu projeto a partir do ARTE no GitHub:
     - **Via Template do GitHub (Recomendado):** Na página principal do repositório, clica-se no botão verde **Use this template** (no topo superior direito) e seleciona-se **Create a new repository**. Essa ação gera uma cópia integral do template diretamente na conta do usuário no GitHub, com histórico limpo;
     - **Via Fork:** Clica-se no botão **Fork** no canto superior direito caso deseje manter vínculo direto com o repositório de origem;
     - **Via Linha de Comando (Terminal):** Efetua-se a clonagem direta via terminal:
       ```bash
       git clone https://github.com/phdpablo/arte.git meu-artigo
       cd meu-artigo
       ```
  2. **Configuração do Host Nativo e Restauração de Dependências:**
     - **Pré-requisitos no sistema:** Interpretadores locais instalados: [R](https://cloud.r-project.org/) (4.5.2, conforme `renv.lock`) com o pacote `renv`, [Python](https://www.python.org/) (3.12, versão de referência do projeto) e [Quarto CLI](https://quarto.org/docs/get-started/) (>= 1.9.0);
     - **No Ecossistema R:** Executa-se `Rscript -e "renv::restore()"` para reconstituir o ecossistema exato de pacotes a partir do `renv.lock`;
     - **No Ecossistema Python:** Cria-se o ambiente virtual isolado e instalam-se as bibliotecas listadas no manifesto:
       ```bash
       python -m venv .venv
       source .venv/bin/activate    # No Windows: .venv\Scripts\activate
       pip install -r requirements.txt
       ```
  3. **Verificação da Compilação Local:**
     Para confirmar a reprodução do artigo demonstrativo ARTE ou compilar a própria pesquisa localmente, executa-se:
     ```bash
     quarto render                          # Compila HTML e PDF na pasta docs/
     quarto preview                         # Inicia servidor local de visualização com live-reload
     ```
  4. **Redação Dinâmica com Quarto:** Desenvolve-se o manuscrito na pasta `Article/` utilizando documentos Quarto (`.qmd`), organizados no formato IMRaD (*Introduction, Method, Results and Discussion*), por exemplo. Os blocos de código analítico são integrados diretamente à prosa. Caso sejam adotados novos pacotes analíticos durante a pesquisa, atualizam-se os manifestos com `renv::snapshot()` (R) e `pip freeze > requirements.txt` (Python).
  5. **Higiene e Governança no Git:** Adotam-se commits atômicos e descritivos. As configurações de `.gitignore` asseguram que dados volumosos, artefatos binários intermediários e credenciais confidenciais jamais sejam rastreados no histórico do Git.
  6. **Publicação Contínua na Web:** Disponibiliza-se o compêndio publicamente no GitHub Pages com um único comando de publicação via terminal:
     ```bash
     quarto publish gh-pages
     ```

---

### Adoção do Nível 3: Reprodutibilidade Completa (Conteinerização e Nuvem)

- **Perfil de Aplicação:** Destinado a equipes editoriais, pareceristas de periódicos, auditores de reprodutibilidade e autores que exigem independência absoluta em relação ao sistema operacional hospedeiro (Windows, macOS ou Linux), eliminando conflitos de compiladores, fontes tipográficas do LaTeX e versões de sistema.
- **Objetivo Prático:** Fornecer replicação em 1 clique tanto em estações locais quanto em infraestruturas públicas na nuvem, assegurando auditoria cega das análises e disponibilizando ambientes de desenvolvimento completos (RStudio Server e JupyterLab) sem necessidade de instalações manuais.
- **Roteiro de Implementação:** O passo a passo para executar, inspecionar e auditar o compêndio sob o Nível 3 encontra-se detalhado a seguir na seção **Início Rápido (Execução do Nível 3)**.

---

## Início Rápido (Execução do Nível 3)

Para executar, inspecionar ou auditar o projeto conteinerizado (Nível 3), dispõe-se de três modalidades de acesso computacional: em nuvem (Opção A), via auditoria cega local (Opção B) ou em ambientes interativos conteinerizados Dual IDE no navegador (Opção C).

### Opção A: Verificação em Nuvem em 1 Clique (Zero Instalação)

A reprodutibilidade interativa pode ser verificada diretamente no navegador, sem necessidade de instalação local de softwares:

1. **MyBinder (Inspeção Efêmera com Zero Login):**
   - Aciona-se o badge **[Launch on Binder](https://mybinder.org/v2/gh/phdpablo/arte/main)**;
   - O ambiente é instanciado em cerca de 1 minuto devido à imagem base pré-compilada `phdpablo/arte:binder`;
   - O JupyterLab é carregado automaticamente. No terminal, executa-se `quarto render`. Também se pode acionar o ícone do **RStudio** no Launcher para abrir uma sessão do RStudio Server e executar `quarto render` em seu terminal.
2. **GitHub Codespaces (Estação de Trabalho Completa na Nuvem):**
   - Aciona-se o badge **[Open in Codespaces](https://codespaces.new/phdpablo/arte?ref=main)**;
   - Inicializa-se uma máquina virtual Linux dedicada no Azure pré-configurada com R, Python, Quarto CLI e TinyTeX;
   - No terminal integrado, executa-se `quarto render` para avaliar os arquivos HTML e PDF compilados lado a lado.

---

### Opção B: Auditoria Cega Docker em 1 Clique (Headless)

Requer o [Docker Desktop](https://www.docker.com/products/docker-desktop/) instalado e em execução no sistema.

#### No Windows:
1. Na pasta `docker/`, executa-se o arquivo **`arte.bat`** com duplo-clique (ou via Prompt de Comando / PowerShell).
2. O menu interativo é exibido no terminal:
   ```text
   =============================================================================
     ARTE 2.0 - Unified Reproducible Research Launcher
     Project: arte
   =============================================================================
     [1] Reproducibility Audit (Headless Quarto Render)
     [2] RStudio Server (Port 8787)
     [3] JupyterLab (Port 8888)
     [4] Full Dev Environment (RStudio + JupyterLab)
     [5] Stop Environment (Docker Down)
     [6] Rebuild Docker Image (Build)
     [0] Exit
   =============================================================================
   ```
3. Digita-se `1` para disparar a auditoria de reprodutibilidade. O launcher aciona a imagem base genérica `phdpablo/arte:2.0` (caso ainda não exista no computador do usuário, o Docker efetua o download automático a partir do Docker Hub), monta o repositório local em modo somente leitura (`:ro`), copia os arquivos do projeto para uma área isolada limpa dentro do contêiner (ignorando caches locais do host) e executa `quarto render` do zero. Concluída a compilação, o contêiner exporta a pasta `docs/` com todos os documentos gerados (versão web e PDF editorial) diretamente para o computador do pesquisador e se encerra com código de retorno 0.
4. **Aplicação ao Próprio Artigo e Atualização da Imagem Base (Opção 6 - Build):**  
   Como a imagem `phdpablo/arte:2.0` não embute arquivos específicos do manuscrito e audita diretamente o repositório local montado, o pesquisador pode inserir seus dados em `Data/`, desenvolver rotinas em `Scripts/`, redigir o manuscrito em `Article/` e acionar a **opção `1` (`Reproducibility Audit`)** imediatamente, sem precisar reconstruir a imagem a cada alteração de texto, código ou dados.
   - A **opção `6` (`Rebuild Docker Image`)** no launcher `arte.bat` (ou `docker\arte.bat build` / `make docker-build`) é necessária **apenas** quando o projeto incorpora novas dependências de sistema, pacotes LaTeX ou bibliotecas R/Python nos manifestos (`renv.lock`, `requirements.txt` ou `docker/Dockerfile`) e o pesquisador deseja consolidar uma imagem base atualizada.
   - **Publicação no próprio Docker Hub (`ARTE_IMAGE`):** por padrão, se nenhuma variável for definida, o `build` gera a imagem com o nome `phdpablo/arte:2.0` (adequado para uso local, mas que não permite `docker push` na conta de terceiros). Para publicar a imagem congelada da própria pesquisa no Docker Hub do autor, defina antes a variável `ARTE_IMAGE=<seu-usuario>/<seu-projeto>:1.0` (no terminal ou em `docker/.env`, arquivo ignorado pelo Git):
     - No Windows (PowerShell): `$env:ARTE_IMAGE="seu-usuario/meu-artigo:1.0"; docker\arte.bat build` (e depois `docker push seu-usuario/meu-artigo:1.0`).
     - No macOS / Linux: `make docker-build ARTE_IMAGE=seu-usuario/meu-artigo:1.0` (e depois `docker push seu-usuario/meu-artigo:1.0`).

#### No macOS / Linux:
Utiliza-se o `Makefile` a partir da raiz do repositório:
```bash
make docker-audit   # Auditoria cega headless do projeto local montado em :ro (quarto render)
make docker-build   # Reconstroi a imagem base local (opcional: ARTE_IMAGE=usuario/projeto:1.0)
```

---

### Opção C: Ambientes Interativos Conteinerizados (Dual IDE no Navegador)

Para interagir com os scripts, explorar bases de dados ou inspecionar modelos sem instalar R, Python ou Quarto no sistema operacional hospedeiro, o avaliador ou o autor pode iniciar os serviços conteinerizados e acessá-los pelo navegador:

#### No Windows (`docker\arte.bat`):
Executa-se o arquivo `arte.bat` e seleciona-se o ambiente pretendido:
- **Opção `2` - Servidor RStudio Dedicado:** Inicia o RStudio Server na porta `8787` (acessível no navegador em `http://127.0.0.1:8787` ou no IP livre alocado). O ambiente já carrega a raiz do projeto e o ecossistema R isolado;
- **Opção `3` - Servidor JupyterLab Dedicado:** Inicia o JupyterLab na porta `8888` (acessível em `http://127.0.0.1:8888`), com suporte a cadernos analíticos em Python e R;
- **Opção `4` - Ambiente Completo Dual IDE:** Inicializa simultaneamente o RStudio Server e o JupyterLab, permitindo desenvolver rotinas complementares entre as duas linguagens;
- Para encerrar os serviços em execução preservando os arquivos locais, seleciona-se a **opção `5` (`Docker Down`)**.

#### No macOS / Linux (`Makefile`):
A partir da raiz do repositório, utilizam-se os comandos correspondentes:
```bash
make docker-rstudio   # Inicia RStudio Server dedicado (Porta 8787)
make docker-jupyter   # Inicia JupyterLab dedicado (Porta 8888)
make docker-dev       # Inicia ambiente completo Dual IDE (Portas 8787 e 8888)
make docker-down      # Encerra com seguranca todos os conteineres
```

### Operações Básicas: Launcher Unificado (Windows) e Makefile (Unix)

O quadro a seguir relaciona, para as Opções B e C, os atalhos do launcher interativo e da linha de comando no Windows com os alvos equivalentes no macOS e Linux:

| Ação Pretendida | Windows (CLI / Batch) | macOS & Linux (`Makefile`) | Finalidade Operacional |
| :--- | :--- | :--- | :--- |
| **Menu Interativo** | `docker\arte.bat` (ou duplo-clique) | *(Utilizam-se os alvos abaixo)* | Exibe o menu numérico de opções no terminal |
| **Auditoria Cega (Headless)** | `docker\arte.bat audit` (Opção 1) | `make docker-audit` | Monta o projeto local em `:ro`, compila para `docs/` e retorna código 0 |
| **Servidor RStudio Dedicado** | `docker\arte.bat rstudio` (Opção 2) | `make docker-rstudio` | Inicia o RStudio Server na porta 8787 |
| **Servidor JupyterLab Dedicado**| `docker\arte.bat jupyter` (Opção 3) | `make docker-jupyter` | Inicia o JupyterLab na porta 8888 |
| **Ambiente Completo Dev** | `docker\arte.bat dev` (Opção 4) | `make docker-dev` | Inicia simultaneamente o RStudio e o JupyterLab |
| **Parar Todos os Serviços** | `docker\arte.bat down` (Opção 5) | `make docker-down` | Encerra os contêineres preservando dados e caches |
| **Reconstruir Imagem Base** | `docker\arte.bat build` (Opção 6) | `make docker-build` | Recompila a imagem base local ao adicionar novas dependências |

---

## Recursos Avançados de Conteinerização

Além dos comandos de auditoria e desenvolvimento, o ARTE 2.0 inclui recursos para execução simultânea de projetos, persistência seletiva de dados e integração com ferramentas de desenvolvimento:

### Isolamento Multiprojeto e IPs de Loopback Dinâmicos

No sistema operacional Windows, rodar múltiplos projetos Docker simultaneamente costuma provocar colisões de portas (`port is already allocated`). O ARTE 2.0 contorna esse problema por meio de **Varredura Dinâmica de IPs de Loopback**:
- O script `docker\arte.bat` verifica sequencialmente os endereços de loopback (`127.0.0.1`, `127.0.0.2`, `127.0.0.3`...);
- Vincula o contêiner ao primeiro endereço IP livre nas portas 8787 e 8888;
- Permite que dois ou mais compêndios ARTE operem concorrentemente na mesma máquina física sem conflito de rede.

---

### Caches Persistentes e Mascaramento de Volumes

Empregam-se técnicas de persistência seletiva para reutilizar dependências e configurações entre sessões:

> **Nota de Arquitetura:** Essa persistência seletiva de volumes e caches locais atende exclusivamente aos serviços interativos de desenvolvimento (`dev`, `rstudio` e `jupyter`). O contêiner de auditoria (`audit`) opera de forma totalmente desacoplada e sem montagem de volumes de cache, executando a compilação a partir da imagem do projeto e exportando unicamente os artefatos finais para `docs/`.

1. **Isolamento de Caches de IDE por Projeto (`docker/cache/`):**  
   Configurações de tema, abas abertas, histórico do Bash e preferências de interface são gravadas em `docker/cache/` (`.config`, `.local`, `.rstudio`, `.R`, `.pip`, `.jupyter`, `.ipython`). As preferências sobrevivem a reinicializações e não poluem outros projetos.
2. **Volumes Nomeados de Dependências:**  
   - `renv_cache` e `renv_library`: Preservam binários pré-compilados de pacotes R;
   - `texlive_data`: Preserva fontes e estilos LaTeX do TinyTeX baixados durante a compilação;
   - `python_venv`: Mantém o ambiente virtual isolado da imagem Linux (`/opt/venv`).
3. **Mascaramento de Volume para o `.venv` do Host:**  
   Evita que pastas virtuais criadas no Windows (com dezenas de milhares de arquivos e binários incompatíveis) sejam montadas sobre o ambiente Linux do contêiner, eliminando falhas de execução cruzada.

---

### Dev Containers (VS Code, Variantes e GitHub Codespaces)

O compêndio incorpora suporte ao padrão aberto [Development Containers](https://containers.dev/) através da especificação `.devcontainer/devcontainer.json`. Essa arquitetura desacopla a interface do editor dos interpretadores do sistema, permitindo duas dinâmicas operacionais de trabalho:

#### 1. Execução Local com Docker Desktop
Recomendado para pesquisadores com o Docker Desktop instalado na máquina física:
1. Abre-se o diretório do projeto no **VS Code** ou em ambientes baseados em seu ecossistema (como o **Positron**, voltado para ciência de dados com R e Python, o **Cursor** ou o **VSCodium**), desde que disponham da extensão oficial *Dev Containers*;
2. O editor detecta a especificação e sugere reabrir o projeto no contêiner, ou aciona-se o atalho `F1` (ou `Ctrl+Shift+P`) > **Dev Containers: Reopen in Container**;
3. O editor compila a interface conectada diretamente ao ambiente Linux do contêiner, provendo:
   - Interpretadores R e Python pré-instalados com suas respectivas bibliotecas;
   - Extensão do Quarto com preview interativo e sincronização em tempo real;
   - Encaminhamento automático de chaves SSH e credenciais Git para versionamento;
   - Mapeamento direto das portas 8787 e 8888.

#### 2. Execução Híbrida: Editor Desktop Local Conectado ao GitHub Codespaces
Uma alternativa para computadores com memória limitada, sistemas sem permissão para instalação do Docker ou estações em que se busca evitar o consumo de processamento local:
- O pesquisador instancia o compêndio no **GitHub Codespaces** a partir da interface do repositório no GitHub;
- Em vez de realizar as análises na aba do navegador, clica-se no menu do Codespaces e seleciona-se a opção **Open in Visual Studio Code** (ou utiliza-se a extensão oficial *GitHub Codespaces* diretamente no editor desktop instalado no computador);
- Nessa modalidade híbrida, a interface do editor, os atalhos de teclado e os periféricos operam localmente, enquanto a execução dos scripts analíticos e a renderização dos relatórios Quarto em LaTeX ocorrem na nuvem.

---

## Camada de Agentes Autônomos de IA (`.agents/skills/`)

O ARTE 2.0 define orientações para o uso de agentes autônomos de inteligência artificial na pesquisa empírica. Embora ferramentas baseadas em modelos de linguagem acelerem a escrita de código e a exploração de dados, assistentes sem orientações podem sobrescrever dados brutos, introduzir bibliotecas não documentadas ou alterar arquivos de travamento indevidamente.

O framework disponibiliza uma suíte de **Agent Skills** padronizadas em `.agents/skills/`:

| Grupo Temático | Agent Skill | Origem | Visão Geral e Escopo no Projeto |
| :--- | :--- | :--- | :--- |
| **Orquestração Geral** | **`arte-protocol`** | *Projeto ARTE* | Coordenador do compêndio: roteia demandas para as habilidades especializadas, verifica a integridade do projeto e orienta auditorias de reprodutibilidade. |
| **Governança de Dados** | **`tier-protocol`** | *Projeto ARTE* | Aplicação do Protocolo TIER 4.0: estrutura as pastas (`Data/`, `Scripts/`, `Output/`), garante a imutabilidade das entradas brutas e exige que saídas derivem de código. |
| **Controle de Versão** | **`git-research-patterns`** | *Projeto ARTE* | Versionamento para pesquisa: estabelece *Trunk-Based Development*, commits atômicos, marcos editoriais e salvaguardas de higiene no Git. |
| **Arquivamento e DOI** | **`zenodo-publish`** | *Comunidade* | Preservação perene: automatiza metadados (`CITATION.cff`, `.zenodo.json`) para depósito no Zenodo e geração de DOI permanente. |
| **Ambiente em R** | **`renv-patterns`** | *Projeto ARTE* | Gestão de dependências em R: protege a integridade do `renv.lock`, valida snapshots e assegura a restauração consistente de pacotes. |
| **Ambiente em Python** | **`python-env-patterns`** | *Projeto ARTE* | Gestão de dependências em Python: governa o ambiente virtual (`.venv`), os manifestos `requirements.txt` e a integração com kernels do Jupyter. |
| **Redação Científica** | **`quarto-authoring`** | *Comunidade* | Manuscrito dinâmico: rege a escrita em Quarto (`.qmd`), blocos de código, referências cruzadas e compilação para múltiplos formatos (HTML e PDF). |
| **Computação em R** | **`tidyverse-patterns`** | *Comunidade* | Qualidade de código em R: orienta a manipulação tabular moderna segundo práticas do Tidyverse, com ênfase em legibilidade e encadeamento (`|>`). |
| **Estilo e Diretrizes em R** | **`r-style-guide`** | *Comunidade* | Diretrizes de diagramação em R: estabelece convenções de nomenclatura, boas práticas de layout e estruturação de funções puras. |
| **Programação em Python**| **`python-patterns`** | *Comunidade* | Qualidade de código em Python: impõe padrões idiomáticos, conformidade com a PEP 8, anotações de tipo e manipulação de arquivos. |
| **Auditoria de Código** | **`critical-code-reviewer`** | *Comunidade* | Verificação analítica: realiza revisões sistemáticas sobre rotinas empíricas quanto à correção lógica, eficiência e reprodutibilidade. |

### Proveniência e Ecossistema das Skills

A suíte combina habilidades desenvolvidas diretamente pelo projeto ARTE 2.0 com habilidades disponibilizadas pela comunidade internacional (disponíveis em catálogos abertos como o ecossistema *skills.sh*):

1. **Habilidades Desenvolvidas Especificamente para o Projeto ARTE:**  
   As cinco habilidades centrais do projeto (**`arte-protocol`**, **`tier-protocol`**, **`git-research-patterns`**, **`renv-patterns`** e **`python-env-patterns`**) foram concebidas e desenvolvidas pelos autores para injetar restrições metodológicas de ciência aberta e governança computacional no comportamento dos modelos de IA, cobrindo orquestração, integridade de dados (TIER 4.0), versionamento acadêmico e travamento estrito de ambientes analíticos.

2. **Habilidades Integradas a partir da Comunidade Aberta:**  
   Reutilizam e adaptam ferramentas criadas por pesquisadores e desenvolvedores da comunidade global de código aberto:
   - **`quarto-authoring`:** Desenvolvida por Mickaël Canouil (@mcanouil), provê diretrizes para blocos executáveis, citações BibTeX e diagramação com o Quarto;
   - **`critical-code-reviewer`:** Desenvolvida por Garrick Aden-Buie (@gadenbuie), provê uma rotina sistemática de revisão de código, consistência lógica e verificação analítica;
   - **`zenodo-publish`:** Desenvolvida por aradar46, automatiza a geração de metadados (`CITATION.cff`, `.zenodo.json`) para depósito científico com emissão de DOI;
   - **`tidyverse-patterns`**, **`r-style-guide`** e **`python-patterns`:** Reúnem convenções idiomáticas e boas práticas consolidadas pelas comunidades R (Tidyverse) e Python (PEP 8).

Ambientes de agentes compatíveis: **Claude Code**, **Gemini CLI**, **Google Antigravity**, **Cursor**, etc.

---

## Fluxo Diário de Autoria

O fluxo de trabalho com o ARTE 2.0 segue um ciclo contínuo:

1. **Ingestão dos Dados Brutos:** Depositam-se os dados brutos em `Data/InputData/` e registra-se a documentação correspondente em `Data/InputData/Metadata/`.
2. **Desenvolvimento Estruturado de Códigos:**
   - Estruturam-se rotinas de higienização em `Scripts/ProcessingScripts/`;
   - Desenvolvem-se modelos e análises em `Scripts/AnalysisScripts/` (scripts R ou cadernos `.ipynb`);
   - Mantêm-se funções reutilizáveis estruturadas em `Scripts/DataAppendixScripts/`.
3. **Redação do Manuscrito:**
   - Redigem-se as seções em `Article/` (`01_intro.qmd` até `06_conclusion.qmd`);
   - Inserem-se citações acadêmicas via chaves BibTeX a partir de `Article/references.bib` (`@rogers2025`);
   - Vinculam-se tabelas e figuras por referências cruzadas (`@fig-cfa-model`, `@tbl-diamonds-summary`);
   - Seleciona-se o padrão de citação desejado em `_quarto.yml` a partir dos estilos CSL pré-instalados em `Article/Citation/` (APA 7ª, ABNT, Chicago, Vancouver, entre outros).
4. **Visualização Interativa Contínua:**  
   Executa-se `quarto preview` no terminal ou na IDE adotada. O Quarto inicia um servidor local com recarregamento em tempo real a cada salvamento de arquivo.
5. **Congelamento de Dependências:**
   - No R: executa-se `renv::snapshot()` ao adotar novos pacotes metodológicos;
   - No Python: declaram-se bibliotecas adicionais no manifesto `requirements.txt`.
6. **Verificação de Reprodutibilidade:**  
   Executa-se `docker\arte.bat audit` (Windows) ou `make docker-audit` (macOS/Linux) para verificar a compilação do artigo em ambiente isolado.

---

## Publicação e Arquivamento de Longo Prazo

### Publicação Web em 1 Comando (`quarto publish`)
No ARTE 2.0, a publicação pode ser realizada diretamente pela linha de comando:

```bash
quarto publish gh-pages
```

Esse comando compila o projeto e sincroniza o livro interativo com o serviço GitHub Pages no endereço `https://<usuario>.github.io/<repositorio>/`.

### Arquivamento em Repositórios Científicos e Preprints

O ARTE 2.0 prevê o depósito do software no Zenodo e a publicação do preprint em português no SciELO Preprints.

- **Zenodo (Preservação de Código, Dados e Emissão de DOI):**  
  Plataforma indicada para o depósito definitivo de versões estáveis (*releases*) do repositório no GitHub. A integração com o Zenodo emite um identificador persistente (DOI) citável tanto para os códigos quanto para os dados empíricos, garantindo atribuição acadêmica permanente. Para orientar e auditar esse processo, o compêndio disponibiliza a skill oficial **`zenodo-publish`**, que valida automaticamente os metadados (`CITATION.cff` e `.zenodo.json`) antes do arquivamento.
- **SciELO Preprints.** O preprint em português será submetido separadamente e citará o DOI da versão do software usada no artigo.
- **Open Science Framework (OSF).** O [projeto no OSF](https://osf.io/njdq5/) reúne materiais associados à proposta original do ARTE.

---

## Citação e Obras Vinculadas

Para citar o compêndio em português, use o [DOI da versão 2.0.0](https://doi.org/10.5281/zenodo.25394163), associado à [release `pt-v2.0.0`](https://github.com/phdpablo/arte/releases/tag/pt-v2.0.0). O [DOI conceitual do ARTE 2.0](https://doi.org/10.5281/zenodo.25394162) reúne suas versões. O [depósito anterior](https://doi.org/10.5281/zenodo.17057679) está associado ao repositório [`article-template`](https://github.com/phdpablo/article-template). O Terceiro Ato é a referência metodológica da proposta original. A referência do preprint em português será incluída após a publicação no SciELO Preprints.

### Artigo metodológico de referência na BAR
> Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act. *BAR - Brazilian Administration Review*, *22*(3), e250162.  
> DOI: [https://doi.org/10.1590/1807-7692bar2025250162](https://doi.org/10.1590/1807-7692bar2025250162)

```bibtex
@article{rogers2025,
  title   = {Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act},
  author  = {Rogers, Pablo and Limongi, Ricardo},
  year    = {2025},
  journal = {BAR - Brazilian Administration Review},
  volume  = {22},
  number  = {3},
  pages   = {e250162},
  issn    = {1807-7692},
  doi     = {10.1590/1807-7692bar2025250162}
}
```

### A Trilogia dos Três Atos:
1. **Primeiro Ato (Fundamentos):** Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - First Act. *BAR - Brazilian Administration Review*, *22*(1), e250079. [https://doi.org/10.1590/1807-7692bar2025250079](https://doi.org/10.1590/1807-7692bar2025250079)
2. **Segundo Ato (Prática):** Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Second Act. *BAR - Brazilian Administration Review*, *22*(2), e250116. [https://doi.org/10.1590/1807-7692bar2025250116](https://doi.org/10.1590/1807-7692bar2025250116)
3. **Terceiro Ato (Implementação e Template):** Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act. *BAR - Brazilian Administration Review*, *22*(3), e250162. [https://doi.org/10.1590/1807-7692bar2025250162](https://doi.org/10.1590/1807-7692bar2025250162)

---

## Licença

Esse projeto é disponibilizado sob os termos da licença **Creative Commons Atribuição-NãoComercial 4.0 Internacional (CC BY-NC 4.0)**. Consulte o arquivo [LICENSE.md](LICENSE.md) para obter os termos completos.

A licença permite:
- **Compartilhar**: copiar e redistribuir o material em qualquer suporte ou formato;
- **Adaptar**: remixar, transformar e criar a partir do material.

Sob as seguintes condições:
- **Atribuição**: conceder o crédito acadêmico apropriado, prover um link para a licença e indicar se foram realizadas alterações;
- **NãoComercial**: não utilizar o material para finalidades comerciais.

---

## Declaração de Uso de Inteligência Artificial

Em conformidade com as diretrizes de transparência e integridade científica (COPE e recomendações editoriais de Ciência Aberta), os autores declaram o emprego de ferramentas de Inteligência Artificial Generativa e agentes computacionais assistivos no desenvolvimento desse repositório e do manuscrito associado, restrito às seguintes finalidades:

- **Documentação do repositório:** elaboração, estruturação e padronização dos arquivos `README.md`, guias operacionais, metadados e notas técnicas dos diretórios do projeto.
- **Auxílio à programação e à análise computacional:** escrita, refatoração, formatação e depuração de scripts em R, cadernos Jupyter em Python, blocos executáveis em Quarto (`.qmd`) e scripts auxiliares de verificação estrutural.
- **Engenharia de software, ambientes e conteinerização:** construção, diagnóstico e padronização da infraestrutura reprodutível, abrangendo gerenciamento de dependências (`renv` e ambientes virtuais Python), configurações de contêineres Docker (`Dockerfile`, `docker-compose.yml`), Dev Containers, MyBinder, automação via linha de comando (`Makefile` e `arte.bat`) e especificação dos manuais procedimentais das *agent skills* (`.agents/skills/`).
- **Revisão textual e tradução:** apoio à revisão linguística e estilística do manuscrito em português, bem como suporte à tradução acadêmica para a versão em língua inglesa.

Todas as etapas executadas com apoio de ferramentas de IA ocorreram sob supervisão direta dos autores (*scientist-in-the-loop*), com inspeção crítica, validação computacional e revisão integral de cada código, arquivo de configuração e trecho textual. A concepção intelectual, as escolhas metodológicas, a interpretação teórica e a responsabilidade integral pela veracidade, integridade e conteúdo final do projeto e do artigo pertencem exclusivamente aos autores.
