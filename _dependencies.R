# =============================================================================
# ARTE 2.0 - Declaração de Dependências Implícitas para o renv
# =============================================================================
# Este arquivo é a convenção do ecossistema R / Posit para registrar
# pacotes que não são chamados diretamente via `library()` nos scripts de análise,
# mas que são indispensáveis para a infraestrutura do projeto.
#
# Especificamente, o Quarto exige `downlit` e `xml2` para hiperlinkar funções R
# na documentação HTML gerada quando `code-link: true` está ativo no `_quarto.yml`.
#
# Ao declarar essas bibliotecas aqui:
# 1. O scanner estático do renv marca `used: y`.
# 2. O `renv::status()` reporta que o projeto está 100% consistente ("in sync").
# 3. O `renv::snapshot()` e o `renv::restore()` preservam essas bibliotecas
#    permanentemente no `renv.lock` sem risco de esquecimento ou remoção acidental.
#
# =============================================================================

library(downlit)
library(xml2)
library(knitr)
library(rmarkdown)
library(here)
