# Diretório DataAppendixOutput

## Visão Geral

O diretório `DataAppendixOutput` destina-se ao armazenamento dos produtos finais de documentação que integram o Apêndice de Dados. Deve haver correspondência biunívoca estrita entre os elementos exibidos no Apêndice de Dados do manuscrito e os arquivos depositados nessa pasta:

- Cada elemento analítico ou gráfico constante no Apêndice de Dados deve originar-se de um arquivo específico localizado nesse diretório.
- Cada arquivo contido nesse diretório deve corresponder a conteúdo efetivamente aproveitado na documentação do apêndice.

## Estrutura do Diretório

- **Arquivos do Apêndice de Dados**: Documentos detalhados que descrevem fontes de dados, etapas de processamento, histórico de transformações e características das bases analíticas, gerados pelas rotinas em `DataAppendixScripts/`.
- **Documentação Suplementar**: Arquivos de apoio à compreensão metodológica, tais como registros de transformação de variáveis, matrizes de correlação preliminares e livros de códigos.

## Diretrizes Fundamentais

- **Nomenclatura de Arquivos**: Adotam-se identificadores sistemáticos em *snake_case* que explicitem o conteúdo e a finalidade do arquivo (por exemplo, `transformation_log.csv`, `variable_definitions.txt`).
- **Rastreabilidade e Descrição**: Documenta-se o objetivo de cada arquivo, registrando-se a rotina geradora e os parâmetros utilizados.
- **Estruturação Lógica**: Mantêm-se os arquivos dispostos de maneira ordenada, agrupando-se elementos correlatos para facilitar a inspeção independente.
- **Integridade Reprodutível**: Todos os arquivos contidos nessa pasta devem ser regenerados mediante a execução dos scripts de documentação.

## Recursos Adicionais

Para diretrizes e padrões de formatação, consulte o [Guia de Saídas do Apêndice de Dados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/output/dataappendixoutput/).
