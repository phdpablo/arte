# =============================================================================
# ARTE 2.0 - Configuração do Jupyter Server para Visualização de Relatórios HTML
# =============================================================================
# Por padrão, o Jupyter Server adiciona 'sandbox allow-scripts' aos cabeçalhos HTTP
# de arquivos servidos em /files/, o que faz com que navegadores modernos bloqueiem
# folhas de estilo CSS e fontes relativas (site_libs/bootstrap/...) ao abrir arquivos
# HTML em abas normais.
#
# Esta customização remove o sandbox rígido, mantendo a autenticação e permitindo
# que relatórios gerados pelo Quarto na pasta docs/ (como index.html) sejam visualizados
# com 100% de estilização Bootstrap através da opção "Open in New Browser Tab"
# (Abrir em Nova Aba), exatamente como funciona no RStudio Server.
# =============================================================================

c = get_config()  # noqa: F821

from jupyter_server.base.handlers import AuthenticatedFileHandler


class UnsandboxedFileHandler(AuthenticatedFileHandler):
    @property
    def content_security_policy(self) -> str:
        # Retorna a política base sem concatenar '; sandbox allow-scripts'
        return super(AuthenticatedFileHandler, self).content_security_policy


c.FileContentsManager.files_handler_class = UnsandboxedFileHandler
c.ContentsManager.files_handler_class = UnsandboxedFileHandler
