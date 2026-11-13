# Diretório Scripts

## Visão Geral

O diretório `Scripts` reúne todos os códigos computacionais responsáveis pelo processamento de dados, estimação de modelos e geração dos resultados da pesquisa. Os arquivos encontram-se estruturados em subpastas funcionais segundo as diretrizes do **Protocolo TIER 4.0**. A organização rigorosa e a documentação dessa camada são essenciais para assegurar a reprodutibilidade computacional e a verificação independente em diferentes linguagens de programação.

## Estrutura do Diretório

1. **ProcessingScripts/**
   - **Finalidade**: Scripts dedicados à importação inicial, limpeza, higienização e pré-processamento dos dados brutos.
   - **Fluxo de Trabalho**: Consomem dados brutos de `Data/InputData/` e gravam bases limpas prontas para análise em `Data/AnalysisData/` (ou estados intermediários em `Data/IntermediateData/`). Os arquivos brutos nunca sofrem edição direta no local.
2. **AnalysisScripts/**
   - **Finalidade**: Scripts e cadernos computacionais que executam estimações estatísticas, modelos e rotinas de visualização de dados.
   - **Fluxo de Trabalho**: Consomem bases tratadas de `Data/AnalysisData/` e geram os produtos analíticos finais (figuras, tabelas, resumos de modelos) depositados em `Output/Results/`.
3. **DataAppendixScripts/**
   - **Finalidade**: Scripts que produzem metadados, dicionários de variáveis e sumários descritivos destinados ao Apêndice de Dados.
   - **Fluxo de Trabalho**: Automatizam a documentação de variáveis, padrões de dados faltantes (*missing values*) e o histórico de transformações.

## Diretrizes Fundamentais

- **Paradigma de Programação Funcional**: Estrutura-se a lógica computacional preferencialmente por meio de funções puras, com entradas e saídas explícitas e manipulação imutável de dados, evitando a mutação de variáveis no ambiente global.
- **Modularidade**: Segregam-se as etapas da pesquisa em scripts dedicados, evitando concentrar todas as tarefas (limpeza, modelagem e gráficos) em um único arquivo extenso.
- **Resolução Estrita de Caminhos Relativos**: Empregam-se invariavelmente caminhos relativos à raiz do projeto (por exemplo, `Data/InputData/whoqol.csv`), sendo vedado o uso de caminhos absolutos atrelados a sistemas operacionais específicos.
- **Guias de Estilo**:
  - **Código em R**: Segue as convenções do [Tidyverse Style Guide](https://style.tidyverse.org/) (auditado com `styler` ou `lintr`).
  - **Código em Python**: Segue as diretrizes da [PEP 8](https://peps.python.org/pep-0008/) (formatado via `ruff` ou `black`).

## Recursos Adicionais

Para orientações sobre a curadoria de scripts, consulte as [Diretrizes de Scripts do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/).
