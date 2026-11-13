# Diretório ProcessingScripts

## Visão Geral

O diretório `ProcessingScripts` destina-se ao armazenamento de todos os scripts dedicados à ingestão inicial, higienização, harmonização e pré-processamento dos dados brutos. Essas rotinas leem os arquivos originais em `Data/InputData/` e gravam bases limpas e estruturadas em `Data/AnalysisData/` (ou estados transitórios em `Data/IntermediateData/`).

## Estrutura do Diretório

- **Scripts de Processamento**: Rotinas voltadas à limpeza de dados, junção de tabelas (*merging*), filtragem, recodificação de variáveis e imputação estatística.
- **Nomenclatura de Arquivos**: Adotam-se identificadores descritivos em *snake_case*:
  - Exemplos em R: `import_survey.R`, `clean_financial_data.R`, `merge_sources.R`.
  - Exemplos em Python: `import_survey.py`, `clean_financial_data.py`, `merge_sources.py`.

## Diretrizes Fundamentais

- **Imutabilidade dos Dados Brutos**: Os scripts devem tratar todos os arquivos em `Data/InputData/` como estritamente de leitura. É expressamente vedado alterar, sobrescrever ou excluir dados de entrada brutos.
- **Rastreabilidade Amostral**: Documenta-se minuciosamente cada etapa de atrito ou perda amostral (por exemplo, contagem de observações excluídas por dados faltantes, critérios de corte para *outliers* ou regras de elegibilidade).
- **Paradigma Funcional**: Estruturam-se as operações de tratamento preferencialmente como funções puras ou cadeias de encadeamento analítico (`|>` em R, `.pipe()` em Pandas).
- **Padrões de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

Consulte as [Diretrizes de Scripts de Processamento do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/processing/).
