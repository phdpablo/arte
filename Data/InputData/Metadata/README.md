# Diretório Metadata

## Visão Geral

O diretório `Metadata` reúne a documentação sobre as fontes de dados primárias e os respectivos arquivos brutos depositados em `Data/InputData/`. No padrão do ARTE 2.0, **este próprio `README.md` cumpre o papel do Guia de Fontes de Dados (*Data Sources Guide*)** previsto no **Protocolo TIER 4.0**, centralizando a proveniência das bases e as instruções sobre os *codebooks*. Essas informações sustentam a transparência e a auditabilidade do processo investigativo.

## Estrutura do Diretório

### 1. Livros de Códigos (*Codebooks*) do Projeto Demonstrativo

Nesse compêndio, a documentação das variáveis é disponibilizada em formato tabular aberto (`.csv`), estruturada em colunas padronizadas (`position_in_data;code_name;variable_label;measure_level;value_labels`):

- **`codebook_whoqol.csv` (Demonstração 1: CFA em R)**: Dicionário de variáveis da base `whoqol.csv`. Especifica a posição ordinal das colunas, os códigos identificadores (`ID`, `Q1` a `Q26`), a formulação textual de cada item do instrumento WHOQOL-Bref, o nível de mensuração psicométrica (`nominal` e `ordinal`) e os rótulos das categorias em escala Likert de 5 pontos (`1.0=Very poor | ... | 5.0=Very good`).
- **`codebook_diamonds.csv` (Demonstração 2: Visualização em Python)**: Dicionário de variáveis da base `diamonds.csv`. Especifica as 10 variáveis do conjunto de dados (`carat`, `cut`, `color`, `clarity`, `depth`, `table`, `price`, `x`, `y`, `z`), os níveis de mensuração (`scale` e `ordinal`) e os intervalos numéricos ou ordenações de categorias válidas.

> **Flexibilidade de Adoção (Template Clean):**  
> Para a condução de novas pesquisas empíricas ou ao utilizar o ramo `template-clean`, os arquivos de dicionário demonstrativos devem ser substituídos pelos *codebooks* das novas bases primárias inseridas em `InputData/`. O esquema tabular adotado serve de modelo de referência para manter os metadados legíveis por humanos e simultaneamente auditáveis por rotinas computacionais.

### 2. Guia de Fontes de Dados (*Data Sources Guide*) e Contexto Institucional

No ARTE 2.0, esta seção do `README.md` atua diretamente como o Guia de Fontes de Dados da pasta `InputData/`, reunindo a origem institucional, metodológica e legal dos microdados brutos:

- **`whoqol.csv`**: Microdados empíricos anonimizados do instrumento WHOQOL-Bref (*World Health Organization Quality of Life*, 26 itens, $N = 1.243$), extraídos de Rogers, P., Barbosa, F., Peixoto, F., & Silva, D. R. (2024), *Data for "Asset diversification, financial well-being, quality of life, and mental health: a study in Brazil"*, publicado na *Revista de Contabilidade & Finanças*, Mendeley Data, V2 ([https://doi.org/10.17632/xvzsd8gk63.2](https://doi.org/10.17632/xvzsd8gk63.2)). A contagem bruta de registros ($N = 1.243$) aplica-se ao presente projeto; outros estudos derivados da mesma coleta podem reportar contagens distintas referentes a bases pré-processadas. Arquivo em CSV delimitado por ponto e vírgula (`;`), codificação UTF-8, acompanhado por `codebook_whoqol.csv`.
- **`diamonds.csv`**: Conjunto público de precificação de diamantes distribuído originalmente pelo pacote `ggplot2` (53.940 observações e 10 variáveis), empregado nas demonstrações em Python. Arquivo em CSV delimitado por vírgula (`,`), codificação UTF-8, acompanhado por `codebook_diamonds.csv`.
- **Em novos projetos (`template-clean`)**: substitua os registros acima pela identificação dos repositórios de custódia primária, URLs ou DOIs de proveniência, datas de extração, termos de licenciamento, restrições ético-legais (LGPD/CEP) e parâmetros amostrais das novas coletas.

## Diretrizes Fundamentais

- **Padronização Tabular dos Codebooks**: Recomenda-se disponibilizar dicionários de variáveis em arquivos tabulares abertos (`.csv`) ou em tabelas Markdown estruturadas, contendo obrigatoriamente: nome da variável, rótulo descritivo, tipo/escala de medida e catálogo de categorias ou intervalos válidos.
- **Rigor Documental**: Elaboram-se metadados que documentem as fontes, as variáveis e os procedimentos necessários à replicação da pesquisa por terceiros e por agentes de inteligência artificial.
- **Sincronização Contínua**: Toda alteração ou inclusão de novos arquivos de microdados em `InputData/` exige a criação e a revisão concomitante dos respectivos livros de códigos nessa pasta.

## Recursos Adicionais

Para diretrizes e modelos formais de metadados, consulte o [Guia de Metadados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/originaldata/metadata/).
