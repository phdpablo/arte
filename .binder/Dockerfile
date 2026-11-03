# =============================================================================
# ARTE 2.0 - MyBinder.org Environment
# =============================================================================
# Base Image: Imagem temporaria de teste no Docker Hub (phdpablo/arte:teste)
# Contem R 4.5.2, Python 3.12, Quarto 1.9.37, TinyTeX 2026, IRkernel e bibliotecas.
# Elimina a necessidade de compilar pacotes do zero no MyBinder (reduz de 15min para segundos).
FROM phdpablo/arte:teste

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      description="Ambiente MyBinder para reproducao interativa do ARTE 2.0"

USER root

# Instalar jupyter-rsession-proxy para exibir o botao do RStudio Server dentro do JupyterLab
RUN /opt/venv/bin/pip install --no-cache-dir jupyter-rsession-proxy && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# Configuracao de usuario compativel com o repo2docker do MyBinder
ARG NB_USER=rstudio
ARG NB_UID=1000
ENV USER=${NB_USER}
ENV HOME=/home/${NB_USER}

WORKDIR ${HOME}/project
USER ${NB_USER}
