# Título do Seu Artigo (Template Limpo — ARTE 2.0)

> **Autores:** Nome do(a) Autor(a)  
> **Baseado no Framework:** [ARTE 2.0 — Article Reproducibility Template & Environment](https://github.com/phdpablo/arte)  
> **Protocolo de Dados:** [TIER Protocol 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/)

---

## Visão Geral

Este repositório constitui o ramo limpo em português (`template-clean-pt`) do **ARTE 2.0**, pronto para iniciar uma nova pesquisa empírica reprodutível em R, Python ou ambas as linguagens sob o motor **Quarto**, com governança de diretórios do **Protocolo TIER 4.0**, conteinerização **Docker** / **Dev Containers** / **MyBinder** e a suíte oficial de **11 *agent skills*** em `.agents/skills/`.

Substitua este `README.md` (ou adapte as seções abaixo) com as informações específicas do seu estudo à medida que o projeto avançar. Cada subpasta do repositório contém seu próprio `README.md` com instruções detalhadas sobre o que deve ser armazenado naquele diretório.

---

## Anatomia de Pastas (Protocolo TIER 4.0 + ARTE 2.0)

| Diretório | Finalidade | Regra Central |
| :--- | :--- | :--- |
| `Article/` | Manuscrito em Quarto (`.qmd`), `references.bib` e 12 estilos `Citation/*.csl` | Redação dinâmica IMRaD (`00_abstract` a `05_conclusion`); dupla audiência PDF vs. HTML |
| `Data/InputData/` | Microdados brutos originais + `Metadata/` (`README.md` como Guia de Fontes + *codebooks*) | **Imutável** (somente leitura; nunca editar diretamente) |
| `Data/IntermediateData/` | Estados intermediários de processamento (opcional) | Gerado exclusivamente por scripts |
| `Data/AnalysisData/` | Bases tratadas prontas para modelagem | Gerado por `Scripts/ProcessingScripts/` |
| `Scripts/ProcessingScripts/` | Rotinas de limpeza e transformação de dados | Lê `InputData/`, grava em `AnalysisData/` |
| `Scripts/AnalysisScripts/` | Modelos estatísticos, gráficos e cadernos (`.R`, `.py`, `.ipynb`) | Lê `AnalysisData/`, grava em `Output/Results/` |
| `Scripts/DataAppendixScripts/` | Funções auxiliares, modelos desacoplados e Apêndice de Dados | Apoio reutilizável e documentação estatística |
| `Output/` | Diagramas conceituais autorais na raiz; saídas computacionais em `Results/` | Tudo em `Results/` e `DataAppendixOutput/` é **100% descartável e regenerável** |
| `docker/`, `.devcontainer/`, `.binder/` | Infraestrutura de contêineres, VS Code Dev Containers, Codespaces e MyBinder | Ambiente isolado R 4.5.2 + Python 3.12 + Quarto 1.9.37 + TinyTeX 2026 |
| `.agents/skills/` | 11 *agent skills* oficiais com *guardrails* de reprodutibilidade | Guiam agentes de IA (Claude Code, Gemini CLI, Cursor, Antigravity, etc.) |

---

## Primeiros Passos (Personalização do Novo Projeto)

1. **Personalize os metadados em `_quarto.yml`:** atualize `title`, `subtitle`, `author`, `output-file`, `site-url`, `repo-url`, `page-footer` e selecione o estilo bibliográfico desejado em `csl: Article/Citation/...`.
2. **Deposite seus dados brutos:** insira os microdados originais em `Data/InputData/`, crie o dicionário de variáveis (`.csv`) e preencha o Guia de Fontes em `Data/InputData/Metadata/README.md`.
3. **Desenvolva suas rotinas e dependências:**
   - Em **R**: escreva scripts em `Scripts/`, instale os pacotes necessários e registre no lockfile via `renv::snapshot()`.
   - Em **Python**: crie e ative `.venv`, instale bibliotecas e declare as dependências diretas em `requirements.txt`.
4. **Redija o manuscrito:** edite os arquivos IMRaD em `Article/` (`00_abstract.qmd` a `05_conclusion.qmd`) e adicione suas referências em `Article/references.bib`.
5. **Compile e audite:** execute `quarto render` (local) ou `docker\arte.bat audit` / `make docker-audit` (contêiner isolado) para gerar `docs/index.html` e o PDF em `docs/`.

---

## Execução Local e em Contêiner (Níveis 1, 2 e 3)

| Ação | Local (Nível 2) | Windows Docker (`docker\arte.bat`) | macOS / Linux Docker (`Makefile`) |
| :--- | :--- | :--- | :--- |
| **Compilar HTML + PDF** | `quarto render` / `make render` | `docker\arte.bat audit` (Opção 1) | `make docker-audit` |
| **Visualização em tempo real** | `quarto preview` / `make preview` | — | — |
| **RStudio Server (porta 8787)** | — | `docker\arte.bat rstudio` (Opção 2) | `make docker-rstudio` |
| **JupyterLab (porta 8888)** | — | `docker\arte.bat jupyter` (Opção 3) | `make docker-jupyter` |
| **Ambiente Dual IDE (Dev)** | — | `docker\arte.bat dev` (Opção 4) | `make docker-dev` |
| **Parar contêineres** | — | `docker\arte.bat down` (Opção 5) | `make docker-down` |
| **Reconstruir imagem base** | — | `docker\arte.bat build` (Opção 6) | `make docker-build` |

- **Auditoria direta sem reconstruir imagem:** a imagem base genérica `phdpablo/arte:2.0` não contém arquivos de artigo embutidos; o serviço `audit` monta o repositório local em modo somente leitura (`:ro`), compila em área isolada e exporta `docs/`.
- **Publicação de imagem própria no Docker Hub (`ARTE_IMAGE`):** quando novas dependências forem adicionadas em `renv.lock` ou `requirements.txt` e você desejar publicar a imagem do seu artigo no Docker Hub, defina `ARTE_IMAGE=<seu-usuario>/<seu-projeto>:1.0` (via terminal ou em `docker/.env`, ignorado pelo Git) antes de rodar o `build`:
  - Windows (PowerShell): `$env:ARTE_IMAGE="seu-usuario/meu-artigo:1.0"; docker\arte.bat build`
  - macOS / Linux: `make docker-build ARTE_IMAGE=seu-usuario/meu-artigo:1.0`
- **Publicação web no GitHub Pages:** execute `quarto publish gh-pages` a partir da raiz do projeto.

---

## Suíte de Agent Skills (`.agents/skills/`)

O repositório inclui as **11 *skills* oficiais do ARTE 2.0**: `arte-protocol`, `tier-protocol`, `git-research-patterns`, `zenodo-publish`, `renv-patterns`, `python-env-patterns`, `quarto-authoring`, `tidyverse-patterns`, `r-style-guide`, `python-patterns` e `critical-code-reviewer`. Os scripts determinísticos de verificação podem ser executados a qualquer momento:

```bash
python .agents/skills/arte-protocol/scripts/doctor_arte.py
python .agents/skills/tier-protocol/scripts/audit_tier.py
python .agents/skills/git-research-patterns/scripts/audit_git_research.py --audit-repo
```

---

## Como Citar o Framework ARTE

Ao utilizar este template em sua pesquisa, cite a trilogia metodológica de referência:

1. Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - First Act. *BAR - Brazilian Administration Review*, *22*(1), e250079. https://doi.org/10.1590/1807-7692bar2025250079
2. Limongi, R., & Rogers, P. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Second Act. *BAR - Brazilian Administration Review*, *22*(2), e250116. https://doi.org/10.1590/1807-7692bar2025250116
3. Rogers, P., & Limongi, R. (2025). Open Science in Three Acts: Foundations, Practice, and Implementation - Third Act. *BAR - Brazilian Administration Review*, *22*(3), e250162. https://doi.org/10.1590/1807-7692bar2025250162

---

## Licença

Template disponibilizado sob licença **Creative Commons Atribuição-NãoComercial 4.0 Internacional (CC BY-NC 4.0)** — consulte [LICENSE.md](LICENSE.md). Adapte a licença conforme as necessidades da sua pesquisa ao publicar seu próprio repositório.
