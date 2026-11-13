# Diretório Results

## Visão Geral

O diretório `Results` armazena os resultados finais derivados das análises quantitativas/qualitativas. Reúne tabelas numéricas, representações gráficas, sumários de estimação de modelos e materiais suplementares que fundamentam os achados empíricos do manuscrito. A estruturação e documentação adequadas dessa camada são determinantes para a transparência e a reprodutibilidade da pesquisa.

## Estrutura do Diretório

Caso a complexidade do projeto demande subdivisões analíticas, podem-se adotar as seguintes subpastas:

- **Tables**: Armazena as tabelas geradas na análise, reportando estimativas numéricas, erros-padrão e sumários estatísticos.
- **Figures**: Reúne representações visuais em alta resolução (gráficos de dispersão, diagramas de caminhos e painéis comparativos).
- **Statistical Outputs**: Contém saídas de modelos empíricos (como objetos de regressão, matrizes de variância-covariância e testes de hipóteses).
- **Reports and Summaries**: Consolida relatórios e resumos textuais de diagnósticos empíricos.

## Diretrizes Fundamentais

- **Nomenclatura de Arquivos**: Adotam-se identificadores sistemáticos, explicitando a qual tabela ou figura do manuscrito o arquivo se refere (por exemplo, `tbl-cfa-parameters.csv`, `fig-cfa-model.png`).
- **Rastreabilidade e Documentação**: Cada artefato gerado deve possuir vínculo direto com o script de análise que o produziu:
  - **Comentários de Cabeçalho**: Em arquivos textuais, recomenda-se registrar o nome do arquivo, a data de geração e a rotina geradora.
  - **Identificação no Script**: Especificam-se, no código computacional, os blocos exatos que salvam cada saída analítica.
- **Organização Modular**: Estruturam-se as saídas em categorias lógicas sempre que o volume de arquivos justificar a segregação (`Tables/`, `Figures/`).
- **Garantia de Reprodutibilidade**: Todo arquivo presente nessa pasta deve derivar unicamente da execução dos scripts analíticos sobre as bases de dados processadas, sendo vedada a manipulação gráfica ou tabular manual.

## Recursos Adicionais

Para orientações complementares, consulte as [Diretrizes de Resultados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/output/results/).
