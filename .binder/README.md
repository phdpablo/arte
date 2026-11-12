# Configuração do MyBinder (ARTE 2.0)

Esta pasta contém os arquivos de configuração necessários para executar o compêndio ARTE 2.0 no [MyBinder.org](https://mybinder.org/), serviço gratuito em nuvem que instancia ambientes interativos executáveis diretamente a partir de repositórios do GitHub.

---

## Finalidade

Ao contrário da pasta `docker/` (projetada para desenvolvimento ativo local no host com persistência de caches e volumes), a configuração `.binder/` cria um **ambiente efêmero e hermético** em nuvem para verificação imediata de reprodutibilidade por revisores, pareceristas e leitores:

- Reproduzir o compêndio sem instalar Docker, R ou Python localmente;
- Explorar interativamente o manuscrito, os cadernos Jupyter e os scripts em R no navegador;
- Testar a compilação completa via Quarto CLI em um clique.

> **Nota:** As sessões do MyBinder são temporárias (até ~12 horas) e não persistentes. O objetivo é a inspeção e validação do artigo publicado.

---

## Acesso em 1 Clique

Clique no badge abaixo para inicializar o ARTE 2.0 diretamente no seu navegador:

[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/phdpablo/arte/new_infra)

---

## Como Utilizar no MyBinder

1. **Inicialização Instantânea (~1 minuto):** Graças à imagem canônica pré-compilada `phdpablo/arte:binder` no Docker Hub, o MyBinder não precisa restaurar dezenas de bibliotecas de R, Python ou LaTeX do zero. O ambiente é carregado em segundos com RStudio Server, JupyterLab, Quarto CLI e TinyTeX 2026 prontos para execução.
2. **Ambiente Poliglota no JupyterLab:** A interface padrão abre no **JupyterLab**, onde você pode:
   - Executar cadernos Python (`Scripts/AnalysisScripts/demo_python.ipynb`);
   - Abrir cadernos em R usando o kernel nativo `IRkernel`;
   - Clicar no ícone **RStudio** no Launcher para abrir uma sessão completa do **RStudio Server** em nova aba (via `jupyter-rsession-proxy`).
3. **Compilação do Compêndio via Terminal:**
   Abra um Terminal no JupyterLab (ou RStudio) e execute:
   ```bash
   quarto render
   ```
4. **Visualização dos Resultados:**
   Os arquivos compilados estarão disponíveis na pasta `docs/` (`index.html` e `ARTE.pdf`).
