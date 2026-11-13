# Diretório InputData

## Visão Geral

O diretório `InputData` armazena as bases de dados brutas e originais empregadas como insumo empírico no projeto. Em estrita conformidade com o **Protocolo TIER 4.0**, esse diretório desempenha papel central na transparência científica e na auditabilidade da pesquisa, reunindo tanto os microdados primários em estado imutável quanto os metadados e dicionários de variáveis que documentam as respectivas fontes.

## Estrutura do Diretório

### 1. Bases de Dados Brutas do Projeto Demonstrativo

Nesse artigo metodológico, o diretório abriga dois conjuntos de dados utilizados nas demonstrações empíricas do enredo (`Article/04_empirical_demo.qmd`):

- **`whoqol.csv` (Demonstração 1: CFA em R)**: Microdados empíricos do instrumento WHOQOL-Bref (*World Health Organization Quality of Life*), contemplando 26 itens psicométricos avaliados em escala Likert e distribuídos em quatro domínios de qualidade de vida (Físico, Psicológico, Relações Sociais e Meio Ambiente). Essa base é consumida diretamente na modelagem de Análise Fatorial Confirmatória via pacote `lavaan` em linguagem R.
- **`diamonds.csv` (Demonstração 2: Visualização em Python)**: Base de dados reunindo registros e atributos de cerca de 54 mil diamantes (quilate, qualidade do corte, escala de cor, claridade, dimensões físicas e preço de mercado). Esse conjunto de dados é consumido pelo caderno interativo `Scripts/AnalysisScripts/demo_python.ipynb` para demonstrar a interoperabilidade com Python, sumarizações estatísticas e geração de painéis gráficos.

> **Flexibilidade de Adoção (Template Clean):**  
> Para a condução de novas pesquisas empíricas ou ao utilizar o ramo `template-clean`, os arquivos `whoqol.csv` e `diamonds.csv` devem ser substituídos pelas bases de dados primárias da respectiva investigação, acompanhados da atualização correspondente dos livros de códigos e guias de fontes em `Metadata/`.

### 2. Metadados e Livros de Códigos (`Metadata/`)

- **Finalidade**: Prover documentação rigorosa e detalhada sobre a proveniência dos dados, contexto institucional de coleta e dicionários de variáveis (*codebooks*, como o `codebook_whoqol.csv`).
- **Conteúdo**: Reúne guias com referências das fontes primárias, definições conceituais de variáveis, unidades de medida e esquemas de codificação para valores omissos ou categorias discretas.

## Diretrizes Fundamentais

- **Imutabilidade Absoluta dos Dados Brutos**: Os arquivos contidos nessa pasta são **estritamente para leitura**. É expressamente vedado editá-los, sobrescrevê-los, higienizá-los ou salvá-los manualmente no local. Qualquer operação de limpeza, filtragem amostral ou transformação de variáveis deve ser efetuada exclusivamente por scripts em `Scripts/ProcessingScripts/`, gerando novos arquivos em `Data/AnalysisData/` (ou intermediários em `Data/IntermediateData/`).
- **Preservação do Formato de Origem**: Mantêm-se os arquivos originais em seu formato nativo ou em formatos tabulares abertos (`.csv`), assegurando a codificação padronizada em UTF-8.
- **Rigor Documental**: Cada conjunto de dados inserido em `InputData/` deve ser acompanhado pela respectiva documentação em `Metadata/`, permitindo que pareceristas e pesquisadores independentes compreendam com precisão a estrutura e a proveniência dos registros.

## Recursos Adicionais

Para diretrizes e convenções formais, consulte o [Guia de Dados Originais do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/originaldata/).
