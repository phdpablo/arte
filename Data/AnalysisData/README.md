# Diretório AnalysisData

## Visão Geral

O diretório `AnalysisData` armazena as bases de dados finais totalmente processadas e prontas para modelagem estatística. Esses arquivos derivam dos dados brutos contidos em `InputData/`, tendo passado por todas as etapas necessárias de limpeza, filtragem, transformação e recodificação. As rotinas analíticas do compêndio consomem exclusivamente os arquivos depositados nesta pasta.

## Estrutura do Diretório

### 1. Arquivos de Dados Prontos para Análise

- **Finalidade**: Armazenar os arquivos de dados finais diretamente consumidos pelos scripts estatísticos e pelos capítulos do manuscrito acadêmico.
- **Descrição**: Bases estruturadas que refletem a amostra final de pesquisa, livres de inconsistências e formatadas de modo adequado à estimação de testes e modelos.

### 2. Apêndice de Dados (*Data Appendix*)

- **Conceito Tradicional (Protocolo TIER 4.0)**: O protocolo preconiza originalmente a confecção de um Apêndice de Dados (*Data Appendix*) como relatório formal para registrar definições de variáveis, histórico de alterações, estatísticas descritivas básicas e a justificação metodológica das exclusões amostrais.
- **Caráter Opcional**: No ecossistema ARTE 2.0, fundamentado na programação letrada e em rotinas funcionais, a elaboração de um documento autônomo de Apêndice de Dados pode assumir caráter **opcional**.
- **Justificativa da Ausência de Pasta Específica**: Caso o dicionário de variáveis (*codebook*) contido em `Data/InputData/Metadata/` esteja rigorosamente delineado a partir das fontes originais e os scripts em `Scripts/ProcessingScripts/` tenham sido desenvolvidos com funções puras, blocos de código (*chunks*) detalhadamente documentados e anotações técnicas claras, todo o percurso de transformação já se encontra plenamente transparente, autoexplicado e auditável pelo próprio código-fonte. Por esse motivo, pode não se justificar a criação de uma subpasta segregada para o Apêndice de Dados dentro de `AnalysisData/`.
- **Adoção Facultativa**: A produção de um Apêndice de Dados isolado permanece indicada unicamente quando exigida por diretrizes editoriais do periódico de destino ou quando a complexidade de integração entre múltiplas bases primárias demandar um sumário textual suplementar. Nessas circunstâncias, rotinas em `Scripts/DataAppendixScripts/` podem gerar as tabelas e figuras correspondentes em `Output/DataAppendixOutput/`.

## Diretrizes Fundamentais

- **Transparência e Rastreabilidade**: Toda alteração efetuada sobre os dados brutos deve ser plenamente rastreável, seja por meio da documentação minuciosa e autoevidente dos scripts de processamento combinados ao *codebook* de entrada, seja pela inclusão de um Apêndice de Dados formal quando assim requerido.
- **Fidelidade e Consistência**: Assegura-se a acurácia dos dados transformados, tratando-se eventuais distorções, valores discrepantes ou desvios sistemáticos de maneira explícita e replicável.
- **Padronização**: Adotam-se formatos de dados abertos e convenções de nomenclatura consistentes em toda a camada analítica.

## Recursos Adicionais

Para diretrizes e modelos formais, consulte o [Guia de Dados de Análise do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/analysisdata/).
