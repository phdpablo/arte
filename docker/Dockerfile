# =============================================================================
# ARTE 2.0 - Article Reproducible Template & Environment (R + Python + Quarto)
# =============================================================================
# Base Image: Official Rocker Verse matching project R version (4.5.2)
FROM rocker/verse:4.5.2

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      version="2.0.0" \
      description="Container for the ARTE 2.0 executable research compendium."

USER root

# 1. Instalar dependencias de sistema e runtime Python
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    python3 \
    python3-pip \
    python3-venv \
    python3-dev \
    build-essential \
    libxml2-dev \
    libssl-dev \
    libcurl4-openssl-dev \
    libzmq3-dev \
    uuid-dev \
    && rm -rf /var/lib/apt/lists/*

# 2. Atualizar Quarto CLI para a versao canonica do projeto (1.9.37)
ARG QUARTO_VERSION="1.9.37"
RUN curl -o quarto.deb -fsSL "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-amd64.deb" && \
    (dpkg -i quarto.deb || apt-get install -fy) && \
    rm quarto.deb

# 3. Criar ambiente virtual Python isolado (/opt/venv) e caminhos de cache
ENV VIRTUAL_ENV=/opt/venv
RUN python3 -m venv $VIRTUAL_ENV && \
    chown -R rstudio:rstudio $VIRTUAL_ENV

ENV PATH="$VIRTUAL_ENV/bin:$PATH"
ENV QUARTO_PYTHON=/opt/venv/bin/python
ENV RENV_PATHS_CACHE=/renv/cache
ENV RENV_PATHS_LIBRARY=/renv/library

# Configurar diretorio do projeto em /home/rstudio/project com link em /project
RUN mkdir -p /home/rstudio/project ${RENV_PATHS_CACHE} ${RENV_PATHS_LIBRARY} && \
    ln -s /home/rstudio/project /project && \
    chown -R rstudio:rstudio /home/rstudio/project ${RENV_PATHS_CACHE} ${RENV_PATHS_LIBRARY}

WORKDIR /home/rstudio/project

# 4. Copiar manifestos de dependencia (R e Python)
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY _dependencies.R _dependencies.R
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json
COPY requirements.txt requirements.txt

# 5. Instalar dependencias Python e expor binarios globalmente
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# 6. Restaurar dependencias R via renv e registrar IRkernel
RUN R -s -e "renv::restore()"
RUN R --vanilla -e "install.packages(c('IRkernel', 'languageserver', 'httpgd'), repos = 'https://p3m.dev/cran/latest'); IRkernel::installspec(user = FALSE)" || true

# 7. Instalar e configurar TinyTeX com todas as fontes e pacotes de idioma
RUN su - rstudio -c "quarto install tinytex --no-prompt" && \
    ln -sf /home/rstudio/.TinyTeX/bin/x86_64-linux/* /usr/local/bin/ && \
    tlmgr update --self --all && \
    tlmgr install amsfonts unicode-math booktabs caption float pgf environ pdfcol fontawesome5 tcolorbox luatexbase babel-portuges selnolig hyphen-portuguese && \
    chown -R rstudio:rstudio /home/rstudio/.TinyTeX

# 8. Configurar RStudio Server e JupyterLab para abrir no projeto e exibir HTML formatado
RUN mkdir -p /etc/rstudio /home/rstudio/.config/rstudio /etc/jupyter /home/rstudio/.jupyter && \
    echo "session-default-working-dir=/home/rstudio/project" >> /etc/rstudio/rsession.conf && \
    echo '{"initial_working_directory": "/home/rstudio/project"}' > /home/rstudio/.config/rstudio/rstudio-prefs.json && \
    chown -R rstudio:rstudio /home/rstudio/.config /home/rstudio/.jupyter

COPY docker/jupyter_server_config.py /etc/jupyter/jupyter_server_config.py
RUN cp /etc/jupyter/jupyter_server_config.py /home/rstudio/.jupyter/jupyter_server_config.py && \
    chown rstudio:rstudio /home/rstudio/.jupyter/jupyter_server_config.py

# 9. Copiar script de orquestracao e compendio completo (Modo Publicacao / Self-Contained)
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh && chmod +x /usr/local/bin/entrypoint.sh

COPY --chown=rstudio:rstudio . /home/rstudio/project

# Expor portas de servico: 8787 (RStudio Server) e 8888 (JupyterLab)
EXPOSE 8787 8888

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["all"]
