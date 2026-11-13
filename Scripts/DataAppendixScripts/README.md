# Diretório DataAppendixScripts

## Visão Geral

O diretório `DataAppendixScripts` reúne os scripts destinados a gerar a documentação do Apêndice de Dados das bases processadas. Essas rotinas automatizam a síntese de transformações, estatísticas descritivas, padrões de dados faltantes (*missing values*) e dicionários de variáveis, depositando seus produtos em `Output/DataAppendixOutput/`.

## Estrutura do Diretório

1. **`helpers.R`**: Funções funcionais puras de auxílio à visualização, cálculo descritivo e formatação tabular do apêndice de dados.
2. **`models.R`**: Especificações formais de modelos estatísticos estruturais e latentes (como sintaxes do pacote `lavaan`), desacopladas dos scripts de análise principal.

## Diretrizes Fundamentais

- **Automação**: Prioriza-se a geração automatizada via scripts de livros de códigos (*codebooks*), tabelas descritivas e metadados das variáveis.
- **Execução Não-Interativa**: Assegura-se que todos os scripts possam ser executados em lote (*batch*) a partir da raiz do projeto sem depender de intervenções manuais no console.
- **Padrões de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

Consulte as [Diretrizes de Scripts do Apêndice de Dados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/dataappendixscripts/).
