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

# Instalar jupyterhub e jupyter-rsession-proxy para compatibilidade nativa com o MyBinder
RUN /opt/venv/bin/pip install --no-cache-dir jupyterhub jupyter-rsession-proxy && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# Configuracao de usuario compativel com o repo2docker do MyBinder
ARG NB_USER=rstudio
ARG NB_UID=1000
ENV USER=${NB_USER}
ENV HOME=/home/${NB_USER}
ENV PATH="/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:${PATH}"

WORKDIR ${HOME}/project

# Copiar arquivos atualizados da branch ativa para o diretorio do projeto
COPY --chown=rstudio:rstudio . ${HOME}/project

# Desativar ENTRYPOINT herdado para permitir que o MyBinder execute diretamente o comando singleuser
ENTRYPOINT []
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]

USER ${NB_USER}
