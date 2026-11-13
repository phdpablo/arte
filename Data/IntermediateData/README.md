# Diretório IntermediateData

## Visão Geral

O diretório `IntermediateData` destina-se ao armazenamento de bases de dados transitórias produzidas ao longo dos estágios de processamento. Esses arquivos não constituem as bases finais de modelagem, mas registram estados intermediários de higienização, filtragem, transformação e junção de dados, documentando a trajetória analítica percorrida desde a entrada bruta até a base pronta para análise.

## Estrutura do Diretório

- **Arquivos de Dados Intermediários**: Bases que capturam etapas sucessivas de manipulação de dados (por exemplo, tabelas limpas antes da união de painéis ou saídas prévias de transformações complexas), as quais ainda não assumiram o formato analítico definitivo.

## Diretrizes Fundamentais

- **Nomenclatura de Arquivos**: Adotam-se nomes descritivos e sistemáticos que reflitam com precisão a fase de processamento e as operações efetuadas.
- **Rastreabilidade Documental**: Registra-se o encadeamento de transformações de cada arquivo intermediário:
  - **Etapas de Transformação**: Discriminação sequencial das operações que deram origem ao arquivo.
  - **Justificativa Metodológica**: Fundamentação técnica para a realização da etapa e sua relevância para os testes e modelos empírico.
  - **Controle de Versão**: Acompanhamento rigoroso de modificações caso os procedimentos sejam refinados.
- **Integridade dos Dados**: Preserva-se a consistência dos dados em cada estágio intermediário, documentando-se o tratamento conferido a valores atípicos ou faltantes.

## Recursos Adicionais

Para recomendações complementares, consulte o [Guia de Dados Intermediários do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/intermediatedata/).
