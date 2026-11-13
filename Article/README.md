# Diretório Article

## Visão Geral

O diretório `Article` abriga o manuscrito científico dinâmico do projeto ARTE. No paradigma da programação letrada (*literate programming*) e da Ciência Aberta, essa pasta representa o ponto de convergência onde a narrativa teórica, as equações metodológicas e as rotinas analíticas se articulam diretamente com os dados tratados (`Data/AnalysisData/`) e com os artefatos visuais e tabulares gerados pelas análises (`Output/Results/`).

Empregando o sistema de publicação científica [Quarto](https://quarto.org/), o manuscrito é estruturado em capítulos modulares com extensão `.qmd`, governados pelo arquivo de orquestração `_quarto.yml` na raiz do repositório. O processo de compilação gera múltiplos formatos acadêmicos a partir de uma única fonte: livro dinâmico em HTML interativo (que pode ser publicado via GitHub Pages) e artigo diagramado em PDF para submissão editorial via LaTeX (TinyTeX).

## Estrutura do Diretório

### 1. Capítulos do Manuscrito

Nesse projeto de demonstração metodológica, os capítulos encontram-se organizados nos seguintes arquivos `.qmd`:
- `00_abstract.qmd`: Resumo executivo em português e inglês (incorporado à página inicial `index.qmd`);
- `01_intro.qmd`: Introdução e contextualização da pesquisa;
- `02_background.qmd`: Fundamentação teórica e revisão da literatura;
- `03_architecture.qmd`: Arquitetura do framework e protocolo de adoção;
- `04_empirical_demo.qmd`: Demonstração empírica e rotinas analíticas integradas;
- `05_agentic_ai.qmd`: Camada de agentes de inteligência artificial e habilidades (*skills*);
- `06_conclusion.qmd`: Conclusões e considerações finais;
- `references.qmd`: Página de ancoragem para renderização automática das referências bibliográficas (`::: {#refs} :::`).

> **Flexibilidade de Estruturação (Template Clean):**  
> A taxonomia dos capítulos é inteiramente adaptável ao escopo de cada investigação. Ao iniciar uma nova pesquisa ou utilizar o ramo `template-clean`, o pesquisador pode adotar a divisão clássica de um artigo empírico (por exemplo: `00_abstract.qmd`, `01_intro.qmd`, `02_background.qmd`, `03_methods.qmd`, `04_results.qmd`, `05_conclusion.qmd` e `references.qmd`), bastando atualizar a lista correspondente na chave `chapters` do arquivo `_quarto.yml`.

### 2. Governança Bibliográfica e Estilos de Citação

- **`references.bib`**: Base de dados bibliográfica em formato BibTeX (`.bib`), reunindo os registros citados no texto via chaves (`@chave` ou `[@chave]`).
- **`Citation/`**: Subpasta que abriga uma biblioteca pré-instalada com os principais arquivos CSL (*Citation Style Language*) da comunicação científica internacional e nacional (APA 7ª, ABNT, Chicago, IEEE, Vancouver, entre outros). O estilo adotado é parametrizado de forma centralizada pela chave `csl` do arquivo `_quarto.yml`. Para a relação completa de estilos disponíveis, versões oficiais e notas técnicas, consulte o [README do Diretório Citation](Citation/README.md).

## Diretrizes Fundamentais

- **Programação Letrada e Interoperabilidade Computacional**: A narrativa científica articula prosa acadêmica, equações matemáticas e blocos executáveis de código (R e Python, por exemplo). Rotinas computacionais devem consumir exclusivamente dados tratados de `Data/AnalysisData/` ou artefatos analíticos consolidados em `Output/Results/`.
- **Modularidade e Orquestração Centralizada**: Cada seção do artigo reside em um arquivo `.qmd` numerado sequencialmente. A ordem de compilação dos capítulos, a hierarquia de seções e o controle de visibilidade são governados de forma centralizada pelo arquivo `_quarto.yml` na raiz do projeto.
- **Resolução de Caminhos Relativos**: Em conformidade com a diretiva `execute-dir: project` configurada no `_quarto.yml`, todas as chamadas a dados, figuras e scripts devem utilizar caminhos relativos referenciados à raiz do repositório, sendo vedado o emprego de caminhos absolutos atrelados a sistemas operacionais específicos.
- **Governança de Citações e Estilos CSL**: Todas as fontes acadêmicas devem constar no arquivo `references.bib` e ser referenciadas no texto pela chave BibTeX correspondente. O estilo visual das citações e da bibliografia é governado pela chave `csl` do `_quarto.yml`, bastando apontar para o arquivo correspondente em `Article/Citation/` (ou para outro estilo obtido no [Zotero Styles](https://www.zotero.org/styles)). Referências cruzadas a seções (`@sec-`), tabelas (`@tbl-`) e figuras (`@fig-`) devem adotar a sintaxe nativa do Quarto, garantindo hiperlinks e numeração consistentes em HTML e PDF.
- **Validação por Compilação Contínua**: Alterações realizadas nos arquivos `.qmd` devem ser validadas por meio de compilação completa via `quarto render` a partir da raiz do repositório, assegurando que o livro em HTML (`docs/`) e a versão em PDF sejam gerados livres de erros de execução.

## Recursos Adicionais

- [Documentação Oficial do Quarto: Projetos do Tipo Livro (*Books*)](https://quarto.org/docs/books/)
- [Guia de Citações e Bibliografia no Quarto](https://quarto.org/docs/authoring/citations.html)
- [Diretrizes de Referências Cruzadas no Quarto](https://quarto.org/docs/authoring/cross-references.html)
- [Repositório Oficial de Estilos de Citação (CSL)](https://www.zotero.org/styles)
