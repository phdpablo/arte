# =============================================================================
# ARTE 2.0 - MyBinder.org Environment
# =============================================================================
# Imagem oficial canonica do Rocker para MyBinder:
# - R 4.4.2 + RStudio Server pre-instalados
# - Python + JupyterLab + jupyter-rsession-proxy pre-configurados em /opt/venv
# - Quarto CLI pre-instalado
# Projetada nativamente para compatibilidade com o Kubernetes do MyBinder.org
FROM rocker/binder:4.4.2

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      description="Ambiente MyBinder para reproducao interativa do ARTE 2.0"

# Copiar arquivos do compendio para o diretorio inicial do usuario rstudio
COPY --chown=rstudio:rstudio . /home/rstudio

WORKDIR /home/rstudio

# Restaurar dependencias do R (renv)
RUN R -s -e "renv::restore(prompt = FALSE)"

# Instalar dependencias Python do compendio no venv padrao do Jupyter
RUN if [ -f requirements.txt ]; then /opt/venv/bin/pip install --no-cache-dir -r requirements.txt; fi

# Instalar TinyTeX via Quarto para renderizacao de PDF
RUN quarto install tinytex --no-prompt || true

