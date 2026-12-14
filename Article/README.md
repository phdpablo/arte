# Diretório Article

## Visão Geral

O diretório `Article` abriga o manuscrito científico dinâmico do projeto ARTE. Por meio da programação letrada (*literate programming*), essa pasta articula a narrativa teórica, as equações metodológicas e as rotinas analíticas com os dados tratados (`Data/AnalysisData/`) e com as figuras e tabelas geradas pelas análises (`Output/Results/`).

Com o sistema de publicação científica [Quarto](https://quarto.org/), o manuscrito é estruturado em capítulos modulares com extensão `.qmd`, organizados pelo arquivo de configuração `_quarto.yml` na raiz do repositório. O processo de compilação gera múltiplos formatos acadêmicos a partir de uma única fonte: livro dinâmico em HTML interativo (que pode ser publicado via GitHub Pages) e artigo diagramado em PDF para submissão editorial via LaTeX (TinyTeX).

## Estrutura do Diretório

### 1. Capítulos do Manuscrito

Neste template limpo (`template-clean-pt`), o manuscrito adota a divisão clássica IMRaD em arquivos `.qmd` numerados sequencialmente:
- `00_abstract.qmd`: Resumo e palavras-chave (incorporado à página inicial `index.qmd`);
- `01_intro.qmd`: Introdução e contextualização da pesquisa;
- `02_background.qmd`: Fundamentação teórica e revisão da literatura;
- `03_methods.qmd`: Metodologia, dados e estratégia empírica;
- `04_results.qmd`: Resultados empíricos e discussão;
- `05_conclusion.qmd`: Considerações finais;
- `references.qmd`: Página de ancoragem para renderização automática das referências bibliográficas (`::: {#refs} :::`).

> **Flexibilidade de Estruturação:**  
> A organização dos capítulos pode ser adaptada livremente ao escopo de cada investigação, bastando atualizar a lista correspondente na chave `chapters` do arquivo `_quarto.yml`.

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
