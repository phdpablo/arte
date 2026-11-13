# Diretório Output

## Visão Geral

O diretório `Output` armazena todos os elementos visuais, tabulares e documentais apresentados no artigo acadêmico e em seus materiais suplementares.

Em conformidade com o **Protocolo TIER 4.0** e as diretrizes de governança do framework ARTE 2.0, essa pasta estabelece uma segregação clara entre dois tipos fundamentais de artefatos:

1. **Ilustrações Conceituais e Ativos Visuais Autorais (Raiz de `Output/`):** Figuras, diagramas teóricos, esquemas conceituais e infográficos que integram a narrativa do artigo, mas que **não se originam da execução de scripts analíticos sobre as bases de dados**. Esses arquivos são ativos estáticos persistidos (muitas vezes com identificadores persistentes - DOIs próprios) e não devem ser excluídos em rotinas de limpeza.
2. **Resultados Computacionais Empíricos (Subpastas `Results/` e `DataAppendixOutput/`):** Tabelas e gráficos produzidos diretamente a partir do processamento e modelagem das bases de dados. Esses artefatos são **100% descartáveis e perfeitamente regeneráveis** a qualquer momento por meio da execução das rotinas em `Scripts/` ou dos blocos de código executáveis do Quarto.

## Estrutura do Diretório

### 1. Ativos Visuais Autorais e Diagramas Conceituais (Raiz)

Armazena as ilustrações que enriquecem o texto teórico e metodológico, concebidas externamente às rotinas de estimação estatística:

- **`arte-folders.jpg`**: Diagrama da anatomia de pastas e governança do framework ARTE 2.0 (exibido em `Article/03_architecture.qmd` e no `README.md` principal);
- **`roadmap1.jpg` e `roadmap2.jpg`**: Ilustrações conceituais do roteiro metodológico e do espectro progressivo de maturidade e adoção da reprodutibilidade científica (exibidas no `README.md` principal).

> **Diretriz de Preservação:** Esses arquivos constituem patrimônio visual da pesquisa e não derivam de código analítico. Devem ser preservados no controle de versão e mantidos durante auditorias de reprodução.

### 2. Resultados Empíricos do Manuscrito (`Results/`)

Subpasta dedicada exclusivamente aos produtos gerados pelas análises de dados e exibidos no artigo:

- **`Figures/`**: Gráficos e figuras derivados dos dados (como `fig-cfa-model.png`, gerado em R, e os painéis de `fig-diamonds-*.png`, gerados em Python);
- **`Tables/`**: Tabelas numéricas de modelos, parâmetros e índices de ajuste (como `tbl-cfa-parameters.csv`), exportadas via rotinas computacionais.

> **Regra de Ouro TIER 4.0:** Todo conteúdo dentro de `Results/` é **100% descartável**. A execução de `quarto render` ou `docker/arte.bat audit` deve ser capaz de recriar integralmente todos os arquivos dessa subpasta a partir dos dados limpos em `Data/AnalysisData/`.

### 3. Saídas do Apêndice de Dados (`DataAppendixOutput/`)

Subpasta destinada aos artefatos de documentação suplementar gerados pelas rotinas em `Scripts/DataAppendixScripts/`:

- Tabelas descritivas detalhadas, relatórios de dados omissos (*missing values*) e gráficos de diagnóstico distribucional.
- Segue a mesma **Regra de Ouro de descartabilidade e regeneração contínua**.

## Diretrizes Fundamentais

- **Segregação Estrita da Origem**: É vedado alocar figuras geradas por scripts diretamente na raiz de `Output/`, assim como é vedado depositar diagramas conceituais desenhados manualmente dentro de `Results/` ou `DataAppendixOutput/`. Essa fronteira preserva a integridade dos testes automatizados de reprodução.
- **Auditoria de Reprodutibilidade Limpa**: Para testar a reprodutibilidade dos resultados empíricos, excluem-se unicamente os conteúdos de `Output/Results/` e `Output/DataAppendixOutput/`. A reconstituição bem-sucedida desses artefatos via pipeline de execução comprova a integridade computacional da pesquisa.
- **Convenções de Nomenclatura**: Nomes de arquivos analíticos em `Results/` adotam formato padronizado compatível com os rótulos de *chunks* do Quarto (`fig-cfa-model.png`, `tbl-diamonds-summary.csv`).

## Recursos Adicionais

Consulte as [Diretrizes de Resultados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/output/).
