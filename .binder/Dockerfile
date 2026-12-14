# =============================================================================
# ARTE 2.0 - Article Reproducible Template & Environment (MyBinder.org)
# =============================================================================
# Pre-built base image hosted on Docker Hub (phdpablo/arte:binder).
# Provides R 4.4.2, Python 3.12, pre-restored renv packages, Quarto 1.9.37,
# TinyTeX 2026, JupyterLab, and proxy for RStudio Server.
# Launch time on MyBinder.org: ~1 minute.
# =============================================================================
FROM phdpablo/arte:binder

LABEL maintainer="Pablo Rogers <pablorogers@ufu.br>" \
      org.opencontainers.image.title="ARTE 2.0 (Binder)" \
      version="2.0.0" \
      description="MyBinder environment for interactive replication of ARTE 2.0"

WORKDIR /home/rstudio

# Copy updated repository files from active branch into the user home directory
COPY --chown=rstudio:rstudio . .

# Create symlink for backward compatibility with paths targeting /home/rstudio/project
RUN rm -rf /home/rstudio/project && ln -sfn /home/rstudio /home/rstudio/project

# Sync any additional project-specific Python/R dependencies declared in the study (delta only)
USER root
RUN if [ -f requirements.txt ]; then /opt/venv/bin/pip install --no-cache-dir -r requirements.txt; fi && \
    if [ -f renv.lock ]; then R -s -e "options(renv.config.cache.symlinks = FALSE); options(repos = c(CRAN = 'https://p3m.dev/cran/__linux__/noble/latest')); renv::restore(prompt = FALSE)"; fi && \
    chown -R rstudio:rstudio /renv /opt/venv /home/rstudio

USER rstudio
ENTRYPOINT []
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--no-browser"]
