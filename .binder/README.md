# Diretório .binder

## Visão Geral

O diretório `.binder` reúne os arquivos de configuração necessários para instanciar o projeto ARTE 2.0 na plataforma [MyBinder.org](https://mybinder.org/), serviço público em nuvem voltado à reprodução computacional interativa e gratuita a partir de repositórios do GitHub. 

Ao contrário do diretório `docker/` (concebido para o desenvolvimento ativo no host local com persistência de caches e volumes), a infraestrutura em `.binder/` estabelece um ambiente em nuvem **efêmero e isolado**, voltado à auditoria de reprodutibilidade por pareceristas, editores e leitores sem exigência de qualquer instalação de software na máquina do usuário.

## Estrutura do Diretório

**`Dockerfile`**: Camada de configuração que herda diretamente da imagem base pré-compilada `phdpablo/arte:binder` no Docker Hub. Esse arquivo sincroniza os arquivos do repositório no contêiner e disponibiliza o ambiente com RStudio Server, JupyterLab, Quarto CLI e TinyTeX prontos para execução em poucos segundos.

## Diretrizes Fundamentais

- **Efemeridade e Não-Persistência**: As sessões instanciadas no MyBinder possuem caráter temporário (com duração de até aproximadamente 12 horas e encerramento após períodos de inatividade), destinando-se à verificação e validação do artigo científico publicado.
- **Runtime Pré-Compilado**: A receita herda da imagem pré-construída `phdpablo/arte:binder`, evitando que o cluster do MyBinder restaure dezenas de bibliotecas de R, Python ou LaTeX a partir do zero a cada inicialização.
- **Navegação**: A interface padrão abre no **JupyterLab**, onde se pode executar cadernos em Python (`Scripts/AnalysisScripts/`), rodar rotinas em R via `IRkernel` ou acionar o ícone do **RStudio** no Launcher para abrir uma sessão completa do RStudio Server em nova aba via `jupyter-rsession-proxy`.
- **Verificação via Terminal**: Para verificar a execução do artigo no contêiner em nuvem, abre-se um terminal e executa-se `quarto render`, inspecionando-se os produtos sincronizados em `docs/` (`docs/index.html` e o PDF compilado).
- **Acesso em 1 Clique**:
  Após publicar seu repositório no GitHub, atualize o link abaixo apontando para `<seu-usuario>/<seu-repositorio>/<ramo>`:  
  `[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/<seu-usuario>/<seu-repositorio>/main)`
