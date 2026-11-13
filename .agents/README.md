# Diretório .agents

## Visão Geral

O diretório `.agents` reúne as instruções de governança e os manuais operacionais (*skills*) voltados a orientar ferramentas e modelos de inteligência artificial (como Claude Code, Gemini CLI, Cursor e outros assistentes baseados em modelos de linguagem) que atuam no auxílio à pesquisa empírica do projeto ARTE.

No âmbito da ciência aberta e da pesquisa reprodutível, a utilização de assistentes inteligentes requer diretrizes claras de operação. Modelos de linguagem sem orientações explícitas tendem a desrespeitar preceitos essenciais de reprodutibilidade, tais como a imutabilidade dos dados brutos, a preservação do histórico de dependências e a integridade de caminhos relativos. Esse diretório funciona como uma camada de salvaguardas institucionais, organizando rotinas e regras de conduta para que qualquer ferramenta de inteligência artificial atue em plena conformidade com o Protocolo TIER 4.0, com as normas de versionamento e com os padrões editoriais do projeto.

## Estrutura do Diretório

A pasta organiza-se em torno do subdiretório `skills/`, no qual cada subpasta abriga um arquivo `SKILL.md` contendo metadados de identificação, regras procedimentais e, quando aplicável, scripts auxiliares de validação e referências técnicas. O ecossistema compreende as seguintes habilidades, estruturadas segundo suas funções no projeto:

### 1. Orquestração e Governança do Projeto
- **`arte-protocol`**: Atua como o coordenador geral do fluxo de trabalho no ARTE. Integra os diferentes módulos do projeto, roteia demandas para as habilidades especializadas, verifica a conformidade estrutural do compêndio e orienta a preparação para auditorias de reprodutibilidade.
- **`tier-protocol`**: Rege a governança de dados segundo o Protocolo TIER 4.0. Estabelece a organização das pastas (`Data/`, `Scripts/`, `Output/`), assegura a imutabilidade absoluta dos dados de entrada, orienta a criação de livros de códigos e exige que todos os resultados analíticos derivem exclusivamente de rotinas computacionais.

### 2. Controle de Versão e Arquivamento Científico
- **`git-research-patterns`**: Estabelece padrões de controle de versão (Git e GitHub) aplicados à pesquisa científica. Rege o desenvolvimento baseado em tronco (*Trunk-Based Development*), convenções de commits atômicos, criação de marcos editoriais de submissão e práticas de higiene para o repositório.
- **`zenodo-publish`**: Conduz a preparação do repositório para depósito formal e arquivamento perene no Zenodo, automatizando a geração de metadados (`CITATION.cff`, `.zenodo.json`) e a obtenção de identificador digital permanente (DOI).

### 3. Gestão de Dependências e Runtimes
- **`renv-patterns`**: Governa o gerenciamento isolado de dependências no ecossistema R. Protege a integridade do arquivo de travamento (`renv.lock`), orienta a validação de snapshots e garante a restauração fidedigna de pacotes entre diferentes máquinas.
- **`python-env-patterns`**: Rege a configuração e manutenção do ambiente virtual em Python (`.venv`), os manifestos de requisitos (`requirements.txt`) e a integração de kernels com o Jupyter e o Quarto.

### 4. Computação, Estilo e Qualidade de Código
- **`tidyverse-patterns`**: Orienta a construção de rotinas analíticas em R segundo as práticas modernas do Tidyverse, com ênfase em legibilidade, encadeamento de operações (`|>`) e manipulação consistente de dados.
- **`r-style-guide`**: Define diretrizes de estilo e formatação para scripts em linguagem R, cobrindo convenções de nomenclatura, diagramação de código e estruturação de funções funcionais puras.
- **`python-patterns`**: Estabelece convenções idiomáticas para o desenvolvimento em Python, incluindo conformidade com a PEP 8, anotações de tipo e manipulação de arquivos via bibliotecas padrão.
- **`critical-code-reviewer`**: Realiza auditorias sistemáticas sobre códigos e scripts de análise, verificando correção lógica, eficiência computacional, clareza e aderência aos padrões de reprodutibilidade.

### 5. Redação Científica Dinâmica
- **`quarto-authoring`**: Rege a escrita do manuscrito acadêmico em documentos Quarto (`.qmd`). Orienta a utilização de blocos de execução, referências cruzadas (`@sec`, `@tbl`, `@fig`), citações bibliográficas integradas a arquivos BibTeX, seleção de estilos CSL (`Article/Citation/`) e compilação para múltiplos formatos (HTML interativo e PDF editorial).

## Diretrizes Fundamentais

- **Governança e Integridade dos Dados**: Qualquer assistente inteligente atuando no projeto deve respeitar a imutabilidade dos dados originais contidos em `Data/InputData/`. As rotinas de higienização e transformação devem necessariamente gerar novos arquivos em `Data/IntermediateData/` ou `Data/AnalysisData/`, sem adulterar as fontes primárias.
- **Validação pela Compilação Completa**: Nenhuma modificação em textos ou códigos é considerada satisfatória sem a verificação de compilação do compêndio via Quarto CLI (`quarto render`), com retorno limpo de execução. A integridade dos manifestos de dependência (`renv.lock` e `requirements.txt`) deve ser assegurada a cada ciclo de desenvolvimento.
- **Independência Tecnológica e Resolução de Caminhos**: Comandos, rotinas analíticas e chamadas de arquivos devem empregar exclusivamente caminhos relativos referenciados à raiz do repositório, garantindo que o projeto funcione de maneira idêntica em qualquer sistema operacional hospedeiro, contêiner ou serviço em nuvem.
- **Preservação de Invariantes Empíricos**: Em atividades de revisão textual, tradução ou refatoração computacional, os dados empíricos observados e as sintaxes técnicas de compilação permanecem intocáveis.
