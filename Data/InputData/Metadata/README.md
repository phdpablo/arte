# Diretório Metadata

## Visão Geral

O diretório `Metadata` reúne a documentação sobre as fontes de dados primárias e os respectivos arquivos brutos depositados em `Data/InputData/`. No padrão do ARTE 2.0, **este próprio `README.md` cumpre o papel do Guia de Fontes de Dados (*Data Sources Guide*)** previsto no **Protocolo TIER 4.0**, centralizando a proveniência das bases e as instruções sobre os *codebooks* sem duplicar arquivos. Essas informações sustentam a transparência e a auditabilidade do processo investigativo.

## Estrutura do Diretório

### 1. Livros de Códigos (*Codebooks*)

Recomenda-se disponibilizar a documentação das variáveis em formato tabular aberto (`.csv`), estruturada em colunas padronizadas (`position_in_data;code_name;variable_label;measure_level;value_labels`), por exemplo `codebook_base_principal.csv`.

- **Colunas recomendadas:** posição ordinal da coluna, nome exato da variável no arquivo bruto, rótulo descritivo completo, nível de mensuração (`nominal`, `ordinal`, `scale`) e catálogo de categorias ou intervalos válidos.
- **Legibilidade dupla:** o esquema tabular aberto mantém os metadados legíveis por humanos e simultaneamente auditáveis por rotinas computacionais e agentes de IA.

### 2. Guia de Fontes de Dados (*Data Sources Guide*) e Contexto Institucional

No ARTE 2.0, esta seção do `README.md` atua diretamente como o Guia de Fontes de Dados da pasta `InputData/`, reunindo a origem institucional, metodológica e legal dos microdados brutos sem necessidade de um arquivo separado.

Ao adicionar suas bases em `Data/InputData/`, documente abaixo para cada arquivo:

- **Nome do arquivo e codebook associado:** ex. `base_principal.csv` (`codebook_base_principal.csv`).
- **Instituição / fonte primária e URL ou DOI:** onde os dados foram obtidos e a data de extração.
- **População, amostra e cobertura temporal:** escopo empírico dos registros.
- **Licenciamento e aspectos ético-legais:** termos de uso, anonimização, aprovação em Comitê de Ética (CEP) ou restrições da LGPD/GDPR.

## Diretrizes Fundamentais

- **Padronização Tabular dos Codebooks**: Recomenda-se disponibilizar dicionários de variáveis em arquivos tabulares abertos (`.csv`) ou em tabelas Markdown estruturadas, contendo obrigatoriamente: nome da variável, rótulo descritivo, tipo/escala de medida e catálogo de categorias ou intervalos válidos.
- **Rigor Documental**: Elaboram-se metadados que documentem as fontes, as variáveis e os procedimentos necessários à replicação da pesquisa por terceiros e por agentes de inteligência artificial.
- **Sincronização Contínua**: Toda alteração ou inclusão de novos arquivos de microdados em `InputData/` exige a criação e a revisão concomitante dos respectivos livros de códigos nessa pasta.

## Recursos Adicionais

Para diretrizes e modelos formais de metadados, consulte o [Guia de Metadados do Protocolo TIER 4.0](https://www.projecttier.org/tier-protocol/protocol-4-0/root/data/originaldata/metadata/).
