# Diretório Output

## Visão Geral

O diretório `Output` armazena todos os elementos visuais, tabulares e documentais apresentados no artigo acadêmico e em seus materiais suplementares.

Em conformidade com o **Protocolo TIER 4.0** e as diretrizes de governança do framework ARTE 2.0, essa pasta separa dois tipos de artefatos:

1. **Ilustrações Conceituais e Ativos Visuais Autorais (Raiz de `Output/`):** Figuras, diagramas teóricos, esquemas conceituais e infográficos que integram a narrativa do artigo, mas que **não se originam da execução de scripts analíticos sobre as bases de dados**. Esses arquivos são ativos estáticos (muitas vezes com identificadores persistentes - DOIs próprios) e não devem ser excluídos em rotinas de limpeza.
2. **Resultados Computacionais Empíricos (Subpastas `Results/` e `DataAppendixOutput/`):** Tabelas e gráficos produzidos diretamente a partir do processamento e modelagem das bases de dados. Esses artefatos são **100% descartáveis e regeneráveis** por meio da execução das rotinas em `Scripts/` ou dos blocos de código executáveis do Quarto.

## Estrutura do Diretório

### 1. Ativos Visuais Autorais e Diagramas Conceituais (Raiz)

Armazena ilustrações conceituais que integram o texto teórico e metodológico, concebidas externamente às rotinas de estimação estatística (por exemplo, diagramas teóricos, modelos conceituais ou esquemas de desenho de pesquisa).

> **Diretriz de Preservação:** Esses arquivos integram o material visual autoral da pesquisa e não derivam de código analítico. Devem ser preservados no controle de versão e mantidos durante auditorias de reprodução.

### 2. Resultados Empíricos do Manuscrito (`Results/`)

Subpasta dedicada exclusivamente aos produtos gerados pelas análises de dados e exibidos no artigo:

- **`Figures/`**: Gráficos e figuras derivados dos dados (por exemplo, `fig-modelo.png`, `fig-dispersao.png`), gerados via R ou Python;
- **`Tables/`**: Tabelas numéricas de modelos, parâmetros e estatísticas descritivas (por exemplo, `tbl-descritivas.csv`, `tbl-regressao.csv`), exportadas via rotinas computacionais.

> **Regra de Ouro TIER 4.0:** Todo conteúdo dentro de `Results/` é **100% descartável**. A execução de `quarto render` ou `docker/arte.bat audit` deve ser capaz de recriar integralmente todos os arquivos dessa subpasta a partir dos dados limpos em `Data/AnalysisData/`.

### 3. Saídas do Apêndice de Dados (`DataAppendixOutput/`)

Subpasta destinada aos artefatos de documentação suplementar gerados pelas rotinas em `Scripts/DataAppendixScripts/`:

- Tabelas descritivas detalhadas, relatórios de dados omissos (*missing values*) e gráficos de diagnóstico distribucional.
- Segue a mesma **Regra de Ouro de descartabilidade e regeneração contínua**.

## Diretrizes Fundamentais

- **Separação por Origem**: É vedado alocar figuras geradas por scripts diretamente na raiz de `Output/`, assim como é vedado depositar diagramas conceituais desenhados manualmente dentro de `Results/` ou `DataAppendixOutput/`. Essa fronteira preserva a integridade dos testes automatizados de reprodução.
- **Auditoria de Reprodutibilidade Limpa**: Para testar a reprodutibilidade dos resultados empíricos, excluem-se unicamente os conteúdos de `Output/Results/` e `Output/DataAppendixOutput/`. A reconstituição bem-sucedida desses artefatos via pipeline de execução comprova a integridade computacional da pesquisa.
- **Convenções de Nomenclatura**: Nomes de arquivos analíticos em `Results/` adotam formato padronizado compatível com os rótulos de *chunks* do Quarto (por exemplo, `fig-modelo.png`, `tbl-resultados.csv`).

## Recursos Adicionais

Consulte as [Diretrizes de Resultados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/output/).
