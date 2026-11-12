# =============================================================================
# ARTE 2.0 - Article Reproducible Template & Environment (MyBinder.org)
# =============================================================================
# Imagem base pre-compilada hospedada no Docker Hub (phdpablo/arte:2.0).
# Fornece R 4.5.2, Python 3.12, pacotes renv pre-restaurados, Quarto 1.9.37,
# TinyTeX 2026, JupyterLab e proxy para RStudio Server.
# Tempo de inicializacao no MyBinder.org: ~1 minuto.
# =============================================================================
FROM phdpablo/arte:2.0

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      org.opencontainers.image.title="ARTE 2.0" \
      version="2.0.0" \
      description="Ambiente MyBinder para reproducao interativa do ARTE 2.0"

USER root

# Instalar jupyter-rsession-proxy para habilitar o launcher do RStudio Server no JupyterLab
RUN /opt/venv/bin/pip install --no-cache-dir jupyter-rsession-proxy && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# Configurar Renviron.site para garantir que sessoes do RStudio herdem renv e TinyTeX
RUN printf '%s\n' \
    'RENV_PATHS_CACHE=/renv/cache' \
    'RENV_PATHS_LIBRARY=/renv/library' \
    'RENV_CONFIG_SANDBOX_ENABLED=FALSE' \
    'PATH=/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:${PATH}' \
    >> /usr/local/lib/R/etc/Renviron.site

# Configuracao de usuario compativel com o repo2docker do MyBinder
ARG NB_USER=rstudio
ARG NB_UID=1000
ENV USER=${NB_USER} \
    NB_USER=${NB_USER} \
    NB_UID=${NB_UID} \
    HOME=/home/${NB_USER} \
    PATH="/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:${PATH}"

WORKDIR /home/rstudio

# Copiar arquivos atualizados da branch ativa para o diretorio inicial
COPY --chown=rstudio:rstudio . .

# Criar link simbolico para compatibilidade retroativa com caminhos apontando para /home/rstudio/project
RUN rm -rf /home/rstudio/project && ln -sfn /home/rstudio /home/rstudio/project

USER ${NB_USER}
ENTRYPOINT []
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]
