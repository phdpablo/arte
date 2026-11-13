# Diretório AnalysisScripts

## Visão Geral

O diretório `AnalysisScripts` reúne os scripts e cadernos computacionais dedicados à análise empírica, estimação de modelos estatísticos e geração dos produtos analíticos da pesquisa. Em conformidade com o **Protocolo TIER 4.0**, essas rotinas consomem as bases de dados tratadas e produzem tabelas, figuras e objetos estatísticos que são exportados para `Output/Results/` ou incorporados dinamicamente aos capítulos do artigo em `Article/`.

## Estrutura do Diretório

### 1. Rotinas do Projeto Demonstrativo

Neste compêndio, o diretório abriga a rotina analítica responsável pela segunda demonstração empírica do artigo (`Article/04_empirical_demo.qmd`):

- **`demo_python.ipynb` (Demonstração 2: Visualização de Dados em Python)**: Caderno interativo em Python 3. Executa a análise descritiva e exploratória sobre a base `Data/InputData/diamonds.csv`, parametrizando a tabela de estatísticas descritivas (`#| label: tbl-diamonds-summary`) e exportando os gráficos dos 4 Cs dos diamantes para `Output/Results/Figures/` (`fig-diamonds-carat.png`, `fig-diamonds-cut.png`, `fig-diamonds-color.png`, `fig-diamonds-clarity.png`).
- **Orquestração e Execução Prévia**: No arquivo `_quarto.yml`, esse caderno encontra-se configurado no gancho de pré-renderização (`pre-render: jupyter nbconvert --execute --to notebook --inplace Scripts/AnalysisScripts/demo_python.ipynb`). Esse comando assegura que todas as células sejam recalculadas em lote antes da compilação do artigo, permitindo que o manuscrito ingira a tabela diretamente via diretiva nativa `{{< embed >}}` com dados invariavelmente atualizados.

> **Flexibilidade de Adoção (Template Clean):**  
> Para a condução de novas investigações empíricas ou ao utilizar o ramo `template-clean`, o arquivo `demo_python.ipynb` deve ser substituído pelos scripts e cadernos próprios da respectiva pesquisa (sejam códigos `.R`, scripts `.py`, rotinas `.do` ou cadernos `.ipynb`), ajustando-se as chamadas e ganchos de execução correspondentes.

## Diretrizes Fundamentais

- **Reprodutibilidade e Independência de Execução**: Cada rotina deve ser passível de execução autônoma a partir da raiz do repositório, gerando resultados idênticos a partir dos mesmos dados de entrada. Recomenda-se fixar sementes pseudoaleatórias (`set.seed()` em R, `random.seed()` ou `numpy.random.seed()` em Python) sempre que algoritmos estocásticos forem empregados.
- **Integração por Ingestão Quarto (*Embed Shortcodes*)**: Ao trabalhar com cadernos computacionais (Jupyter ou Quarto), rotulam-se os blocos analíticos centrais (por exemplo, `#| label: tbl-diamonds-summary`), permitindo que o manuscrito em `Article/` ingira tabelas e figuras de forma desacoplada via `{{< embed ... >}}`, sem duplicar código nem fragmentar o fluxo da pesquisa.
- **Resolução Estrita de Caminhos**: Comandos de leitura e gravação de arquivos devem adotar caminhos relativos à raiz do projeto (como `Data/InputData/diamonds.csv` ou `Output/Results/Figures/fig-diamonds-carat.png`), sendo vedado o uso de caminhos absolutos atrelados a sistemas de arquivos locais.
- **Padrões de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

- [Diretrizes de Scripts de Análise do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/analysis/)
- [Documentação do Quarto sobre Ingestão de Células de Cadernos (*Notebook Embedding*)](https://quarto.org/docs/authoring/notebook-embed.html)
