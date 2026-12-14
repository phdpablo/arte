# Diretório InputData

## Visão Geral

O diretório `InputData` armazena as bases de dados brutas e originais empregadas como insumo empírico no projeto. Segundo o **Protocolo TIER 4.0**, esse diretório reúne os microdados primários em estado imutável e os metadados e dicionários de variáveis que documentam as respectivas fontes.

## Estrutura do Diretório

### 1. Bases de Dados Brutas da Pesquisa

Deposite nesta pasta os arquivos de dados primários coletados ou extraídos para o seu estudo (por exemplo: `dados_brutos.csv`, `questionario.xlsx`, `serie_historica.parquet`).

> **Boas Práticas ao Iniciar o Projeto:**  
> Sempre que incluir um novo arquivo de microdados em `InputData/`, registre sua proveniência e seu dicionário de variáveis (*codebook*) na subpasta `Metadata/`.

### 2. Metadados e Livros de Códigos (`Metadata/`)

- **Finalidade**: Documentar a proveniência dos dados, contexto institucional de coleta e dicionários de variáveis (*codebooks*, por exemplo `codebook_dados.csv`).
- **Conteúdo**: Reúne o guia de fontes (diretamente no `Metadata/README.md`) com referências das fontes primárias, definições conceituais de variáveis, unidades de medida e esquemas de codificação para valores omissos ou categorias discretas.

## Diretrizes Fundamentais

- **Imutabilidade Absoluta dos Dados Brutos**: Os arquivos contidos nessa pasta são **estritamente para leitura**. É expressamente vedado editá-los, sobrescrevê-los, higienizá-los ou salvá-los manualmente no local. Qualquer operação de limpeza, filtragem amostral ou transformação de variáveis deve ser efetuada exclusivamente por scripts em `Scripts/ProcessingScripts/`, gerando novos arquivos em `Data/AnalysisData/` (ou intermediários em `Data/IntermediateData/`).
- **Preservação do Formato de Origem**: Mantêm-se os arquivos originais em seu formato nativo ou em formatos tabulares abertos (`.csv`), assegurando a codificação padronizada em UTF-8.
- **Rigor Documental**: Cada conjunto de dados inserido em `InputData/` deve ser acompanhado pela respectiva documentação em `Metadata/`, permitindo que pareceristas e pesquisadores independentes compreendam a estrutura e a proveniência dos registros.

## Recursos Adicionais

Para diretrizes e convenções formais, consulte o [Guia de Dados Originais do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/originaldata/).
