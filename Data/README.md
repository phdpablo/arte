# Diretório Data

## Visão Geral

O diretório `Data` armazena todas as bases de dados do projeto de pesquisa. Estruturado em estrita conformidade com o **Protocolo TIER 4.0**, esse diretório assegura a separação clara e auditável entre dados brutos, estados intermediários e bases prontas para análise por meio de três subpastas dedicadas.

## Estrutura do Diretório

1. **InputData/**
   - **Finalidade**: Armazena as bases de dados originais e não editadas, tais como foram coletadas ou recebidas.
   - **Regra de Imutabilidade**: Os arquivos contidos nessa pasta são **estritamente de leitura**. É vedado editá-los, sobrescrevê-los ou higienizá-los diretamente no local.
   - **Metadados**: Reúne a documentação de proveniência das fontes, dicionários de variáveis (*codebooks*) e termos de custódia e licença.
2. **IntermediateData/**
   - **Finalidade**: Armazena bases temporárias ou pontos de checagem (*checkpoints*) gerados ao longo de pipelines de processamento (por exemplo, junções intermediárias, coletas brutas via web scraping ou conciliações temporárias).
3. **AnalysisData/**
   - **Finalidade**: Armazena as bases finais prontas para modelagem, resultantes dos scripts de processamento. Todas as rotinas analíticas devem consumir dados exclusivamente dessa pasta.
   - **Apêndice de Dados (Opcional)**: Documentação suplementar facultativa quando o dicionário de variáveis (*codebook*) de entrada e os scripts de processamento já forem minuciosamente autoexplicativos.

## Diretrizes Fundamentais

- **Imutabilidade dos Dados Brutos**: Todos os scripts de pré-processamento devem ler arquivos de `InputData/` e gravar saídas unicamente em `IntermediateData/` ou `AnalysisData/`.
- **Formatos Abertos**: Sempre que viável, recomenda-se armazenar os dados em formatos abertos e não proprietários (`.csv`, `.tsv`, `.parquet`), adotando-se codificação de caracteres padronizada em UTF-8.
- **Convenções de Nomenclatura**: Adotam-se nomes de arquivos claros e consistentes em *snake_case* (por exemplo, `survey_wave1_clean.csv`).
- **Guias de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

Consulte as [Diretrizes de Dados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4.0/root/data/).
