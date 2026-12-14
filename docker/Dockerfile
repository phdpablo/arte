# =============================================================================
# ARTE 2.0 - Article Reproducible Template & Environment (R + Python + Quarto)
# =============================================================================
# Base Image: Official Rocker Verse matching project R version (4.5.2)
FROM rocker/verse:4.5.2

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      version="2.0.0" \
      description="Project-agnostic runtime image (R + Python + Quarto + TinyTeX) for ARTE 2.0 research compendiums."

USER root

# 1. Install system dependencies and Python runtime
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

# 2. Update Quarto CLI to project canonical version (1.9.37)
ARG QUARTO_VERSION="1.9.37"
RUN curl -o quarto.deb -fsSL "https://github.com/quarto-dev/quarto-cli/releases/download/v${QUARTO_VERSION}/quarto-${QUARTO_VERSION}-linux-amd64.deb" && \
    (dpkg -i quarto.deb || apt-get install -fy) && \
    rm quarto.deb

# 3. Create isolated Python virtual environment (/opt/venv) and cache directories
ENV VIRTUAL_ENV=/opt/venv
RUN python3 -m venv $VIRTUAL_ENV && \
    chown -R rstudio:rstudio $VIRTUAL_ENV

ENV PATH="$VIRTUAL_ENV/bin:$PATH"
ENV QUARTO_PYTHON=/opt/venv/bin/python
ENV RENV_PATHS_CACHE=/renv/cache
ENV RENV_PATHS_LIBRARY=/renv/library

# Configure project directory at /home/rstudio/project with symlink at /project
RUN mkdir -p /home/rstudio/project ${RENV_PATHS_CACHE} ${RENV_PATHS_LIBRARY} && \
    ln -s /home/rstudio/project /project && \
    chown -R rstudio:rstudio /home/rstudio/project ${RENV_PATHS_CACHE} ${RENV_PATHS_LIBRARY}

WORKDIR /home/rstudio/project

# 4. Copy dependency manifests (R and Python)
COPY renv.lock renv.lock
COPY .Rprofile .Rprofile
COPY _dependencies.R _dependencies.R
COPY renv/activate.R renv/activate.R
COPY renv/settings.json renv/settings.json
COPY requirements.txt requirements.txt

# 5. Install Python dependencies and expose binaries globally
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt && \
    ln -sf /opt/venv/bin/* /usr/local/bin/

# 6. Restore R dependencies via renv and register IRkernel
RUN R -s -e "renv::restore(prompt = FALSE)"
RUN R --vanilla -e "install.packages(c('IRkernel', 'languageserver', 'httpgd'), repos = 'https://p3m.dev/cran/latest'); IRkernel::installspec(user = FALSE)" || true

# 7. Install and configure TinyTeX with required fonts and packages
ENV PATH="/home/rstudio/.TinyTeX/bin/x86_64-linux:${PATH}"
RUN su - rstudio -c "quarto install tinytex --no-prompt" && \
    ln -sf /home/rstudio/.TinyTeX/bin/x86_64-linux/* /usr/local/bin/ && \
    /home/rstudio/.TinyTeX/bin/x86_64-linux/tlmgr update --self && \
    /home/rstudio/.TinyTeX/bin/x86_64-linux/tlmgr install amsfonts unicode-math booktabs caption float pgf environ pdfcol fontawesome5 tcolorbox luatexbase babel-portuges selnolig hyphen-portuguese fvextra footnotehyper bookmark lm lm-math nameref && \
    test -s /home/rstudio/.TinyTeX/texmf-dist/scripts/texlive/tlmgr.pl || exit 1 && \
    chown -R rstudio:rstudio /home/rstudio/.TinyTeX

# 8. Configure RStudio Server and JupyterLab default working directory
RUN mkdir -p /etc/rstudio /home/rstudio/.config/rstudio /etc/jupyter /home/rstudio/.jupyter && \
    echo "session-default-working-dir=/home/rstudio/project" >> /etc/rstudio/rsession.conf && \
    echo '{"initial_working_directory": "/home/rstudio/project"}' > /home/rstudio/.config/rstudio/rstudio-prefs.json && \
    chown -R rstudio:rstudio /home/rstudio/.config /home/rstudio/.jupyter

COPY docker/jupyter_server_config.py /etc/jupyter/jupyter_server_config.py
RUN cp /etc/jupyter/jupyter_server_config.py /home/rstudio/.jupyter/jupyter_server_config.py && \
    chown rstudio:rstudio /home/rstudio/.jupyter/jupyter_server_config.py

# 9. Copy entrypoint script and keep /home/rstudio/project empty (project files are mounted at runtime)
COPY --chmod=755 docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN sed -i 's/\r$//' /usr/local/bin/entrypoint.sh && \
    chmod +x /usr/local/bin/entrypoint.sh && \
    rm -rf /home/rstudio/project/* /home/rstudio/project/.[!.]* && \
    chown -R rstudio:rstudio /home/rstudio/project

# Expose service ports: 8787 (RStudio Server) and 8888 (JupyterLab)
EXPOSE 8787 8888

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["all"]
