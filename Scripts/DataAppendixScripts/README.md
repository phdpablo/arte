# Diretório DataAppendixScripts

## Visão Geral

O diretório `DataAppendixScripts` reúne os scripts destinados a gerar a documentação do Apêndice de Dados das bases processadas. Essas rotinas automatizam a síntese de transformações, estatísticas descritivas, padrões de dados faltantes (*missing values*) e dicionários de variáveis, gravando seus resultados em `Output/DataAppendixOutput/`.

## Estrutura do Diretório

Aloque nesta pasta funções auxiliares reutilizáveis, definições de modelos desacopladas e rotinas destinadas ao Apêndice de Dados (por exemplo: `helpers.R`, `models.R` ou `data_appendix.py`).

## Diretrizes Fundamentais

- **Automação**: Prioriza-se a geração por scripts de livros de códigos (*codebooks*), tabelas descritivas e metadados das variáveis.
- **Execução Não-Interativa**: Assegura-se que todos os scripts possam ser executados em lote (*batch*) a partir da raiz do projeto sem depender de intervenções manuais no console.
- **Padrões de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

Consulte as [Diretrizes de Scripts do Apêndice de Dados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/dataappendixscripts/).
