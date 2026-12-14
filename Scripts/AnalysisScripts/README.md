# Diretório AnalysisScripts

## Visão Geral

O diretório `AnalysisScripts` reúne os scripts e cadernos computacionais dedicados à análise empírica, estimação de modelos estatísticos e geração dos produtos analíticos da pesquisa. Em conformidade com o **Protocolo TIER 4.0**, essas rotinas consomem as bases de dados tratadas em `Data/AnalysisData/` e produzem tabelas, figuras e objetos estatísticos que são exportados para `Output/Results/` ou incorporados dinamicamente aos capítulos do artigo em `Article/`.

## Estrutura do Diretório

Aloque nesta pasta os scripts e cadernos responsáveis pelas análises empíricas da pesquisa (por exemplo: `01_descritivas.R`, `02_modelos.py`, `analise_principal.ipynb` ou rotinas `.do`).

- **Integração com o `_quarto.yml` (`pre-render`):** caso utilize cadernos Jupyter (`.ipynb`) incorporados via `{{< embed >}}` no manuscrito, é possível configurar o gancho `pre-render` no `_quarto.yml` (`jupyter nbconvert --execute --to notebook --inplace Scripts/AnalysisScripts/seu_notebook.ipynb`) para reexecutá-los automaticamente antes de cada compilação.

## Diretrizes Fundamentais

- **Reprodutibilidade e Independência de Execução**: Cada rotina deve ser passível de execução autônoma a partir da raiz do repositório, gerando resultados idênticos a partir dos mesmos dados de entrada. Recomenda-se fixar sementes pseudoaleatórias (`set.seed()` em R, `random.seed()` ou `numpy.random.seed()` em Python) sempre que algoritmos estocásticos forem empregados.
- **Integração por Ingestão Quarto (*Embed Shortcodes*)**: Ao trabalhar com cadernos computacionais (Jupyter ou Quarto), rotulam-se os blocos analíticos centrais (por exemplo, `#| label: tbl-descritivas`), permitindo que o manuscrito em `Article/` incorpore tabelas e figuras de forma desacoplada via `{{< embed ... >}}`, sem duplicar código nem fragmentar o fluxo da pesquisa.
- **Resolução Estrita de Caminhos**: Comandos de leitura e gravação de arquivos devem adotar caminhos relativos à raiz do projeto (como `Data/AnalysisData/base_tratada.csv` ou `Output/Results/Figures/fig-modelo.png`), sendo vedado o uso de caminhos absolutos atrelados a sistemas operacionais específicos.
- **Padrões de Estilo**:
  - **R**: [Tidyverse Style Guide](https://style.tidyverse.org/).
  - **Python**: [PEP 8](https://peps.python.org/pep-0008/).

## Recursos Adicionais

- [Diretrizes de Scripts de Análise do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/scripts/analysis/)
- [Documentação do Quarto sobre Ingestão de Células de Cadernos (*Notebook Embedding*)](https://quarto.org/docs/authoring/notebook-embed.html)
