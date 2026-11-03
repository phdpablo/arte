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

# Instalar jupyterhub (fornece jupyterhub-singleuser para o MyBinder) e jupyter-rsession-proxy
RUN /opt/venv/bin/pip install --no-cache-dir jupyterhub jupyter-rsession-proxy && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# Configuracao de usuario compativel com o repo2docker do MyBinder
ARG NB_USER=rstudio
ARG NB_UID=1000
ENV USER=${NB_USER}
ENV HOME=/home/${NB_USER}
ENV PATH="/opt/venv/bin:/home/rstudio/.TinyTeX/bin/x86_64-linux:${PATH}"

WORKDIR ${HOME}/project

# Copiar arquivos atualizados do repositorio para dentro do workspace do usuario
COPY --chown=rstudio:rstudio . ${HOME}/project

# Limpar o ENTRYPOINT herdado e definir o comando padrao esperado pelo MyBinder
ENTRYPOINT []
CMD ["jupyterhub-singleuser"]

USER ${NB_USER}
