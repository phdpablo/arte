# =============================================================================
# ARTE 2.0 - Article Reproducible Template & Environment (MyBinder.org)
# =============================================================================
# Imagem pré-compilada hospedada no Docker Hub (phdpablo/arte:binder).
# Fornece R 4.4.2, Python 3.12, pacotes renv pré-restaurados, Quarto 1.9.37,
# TinyTeX 2026, JupyterLab e proxy para RStudio Server.
# Tempo de inicialização no MyBinder.org: ~1 minuto.
# =============================================================================
FROM phdpablo/arte:binder

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      org.opencontainers.image.title="ARTE 2.0 (Binder)" \
      version="2.0.0" \
      description="Ambiente MyBinder para reprodução interativa do ARTE 2.0"

WORKDIR /home/rstudio

# Copiar arquivos atualizados da branch ativa para o diretório inicial
COPY --chown=rstudio:rstudio . .

# Criar link simbólico para compatibilidade retroativa com caminhos apontando para /home/rstudio/project
RUN rm -rf /home/rstudio/project && ln -sfn /home/rstudio /home/rstudio/project

USER rstudio
ENTRYPOINT []
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]
