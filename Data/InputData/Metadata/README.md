# Diretório Metadata

## Visão Geral

O diretório `Metadata` reúne a documentação pormenorizada sobre as fontes de dados primárias e os respectivos arquivos brutos depositados em `Data/InputData/`. Essas informações são indispensáveis para a compreensão do contexto, da estrutura interna e do conteúdo das variáveis, sustentando a transparência e a auditabilidade do processo investigativo em estrita consonância com o **Protocolo TIER 4.0**.

## Estrutura do Diretório

### 1. Livros de Códigos (*Codebooks*) do Projeto Demonstrativo

Neste compêndio, a documentação das variáveis é disponibilizada em formato tabular aberto (`.csv`), estruturada em colunas padronizadas (`position_in_data;code_name;variable_label;measure_level;value_labels`):

- **`codebook_whoqol.csv` (Demonstração 1: CFA em R)**: Dicionário de variáveis da base `whoqol.csv`. Especifica a posição ordinal das colunas, os códigos identificadores (`ID`, `Q1` a `Q26`), a formulação textual de cada item do instrumento WHOQOL-Bref, o nível de mensuração psicométrica (`nominal` e `ordinal`) e os rótulos das categorias em escala Likert de 5 pontos (`1.0=Very poor | ... | 5.0=Very good`).
- **`codebook_diamonds.csv` (Demonstração 2: Visualização em Python)**: Dicionário de variáveis da base `diamonds.csv`. Especifica as 10 variáveis do conjunto de dados (`carat`, `cut`, `color`, `clarity`, `depth`, `table`, `price`, `x`, `y`, `z`), os níveis de mensuração (`scale` e `ordinal`) e os intervalos numéricos ou ordenações de categorias válidas.

> **Flexibilidade de Adoção (Template Clean):**  
> Para a condução de novas pesquisas empíricas ou ao utilizar o ramo `template-clean`, os arquivos de dicionário demonstrativos devem ser substituídos pelos *codebooks* das novas bases primárias inseridas em `InputData/`. O esquema tabular adotado serve de modelo de referência para manter os metadados legíveis por humanos e simultaneamente auditáveis por rotinas computacionais.

### 2. Guia de Fontes de Dados e Contexto Institucional

- **Finalidade**: Detalhar a origem institucional, metodológica e legal dos microdados brutos.
- **Conteúdo**: Identificação clara dos repositórios de custódia primária, endereços eletrônicos (URLs) ou DOIs de proveniência, datas de extração, termos de licenciamento e parâmetros amostrais das coletas.

## Diretrizes Fundamentais

- **Padronização Tabular dos Codebooks**: Recomenda-se disponibilizar dicionários de variáveis em arquivos tabulares abertos (`.csv`) ou em tabelas Markdown estruturadas, contendo obrigatoriamente: nome da variável, rótulo descritivo, tipo/escala de medida e catálogo de categorias ou intervalos válidos.
- **Rigor Documental**: Elaboram-se metadados densos e exaustivos para permitir a replicação autônoma da pesquisa por terceiros e por agentes de inteligência artificial sem dependência de consultas externas.
- **Sincronização Contínua**: Toda e qualquer alteração ou inclusão de novos arquivos de microdados em `InputData/` exige a criação e a revisão concomitante dos seus respectivos livros de códigos nesta pasta.

## Recursos Adicionais

Para diretrizes e modelos formais de metadados, consulte o [Guia de Metadados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/originaldata/metadata/).
