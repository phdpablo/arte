# Diretório Citation

## Visão Geral

O diretório `Citation` abriga uma biblioteca pré-instalada de folhas de estilo CSL (*Citation Style Language*), captadas diretamente do repositório oficial do [Zotero](https://www.zotero.org/styles). Essa pasta provê suporte imediato aos padrões de citação e referenciação bibliográfica mais adotados em periódicos científicos internacionais e nacionais.

No fluxo de trabalho do [Quarto](https://quarto.org/), a folha de estilo CSL selecionada atua em conjunto com o motor do Pandoc e a base de dados BibTeX (`Article/references.bib`), parametrizando automaticamente a diagramação das chamadas no texto (autor-data, numérico ou notas de rodapé) e a formatação exaustiva da seção de referências bibliográficas.

## Estrutura do Diretório

A tabela a seguir discrimina os estilos CSL disponibilizados na pasta, correlacionando a norma adotada, o arquivo local, a designação oficial no repositório Zotero e as respectivas observações técnicas:

| Estilo / Norma | Arquivo Local (`.csl`) | Nome Oficial no Repositório (Zotero) | Observação Técnica / Versão |
| :--- | :--- | :--- | :--- |
| **APA** | `apa7th.csl` | APA Style 7th edition | Versão oficial vigente (7ª ed.). Evite variantes como *no ampersand* ou *numeric*. Padrão ativo configurado no compêndio. |
| **Chicago (Autor-Data)** | `chicago18th-author-date.csl` | Chicago Manual of Style 18th edition (author-date) | Versão mais recente (18ª ed.), padrão amplamente adotado em ciências sociais aplicadas e humanidades. |
| **Chicago (Notas)** | `chicago18th-notes-bibliography.csl` | Chicago Manual of Style 18th edition (notes and bibliography) | Versão mais recente (18ª ed.), padrão clássico para áreas de humanidades com notas de rodapé e bibliografia final. |
| **MLA** | `MLA9th.csl` | MLA Handbook 9th edition (in-text citations) | Versão oficial vigente (9ª ed.) para citações no corpo do texto; exige URLs sem prefixo `https://` na lista de *Works Cited*. |
| **Vancouver** | `vancouver2nd-citation-sequence.csl` | NLM/Vancouver: Citing Medicine 2nd edition (citation-sequence) | Padrão oficial mantido pelo ICMJE/NLM com numeração sequencial entre parênteses `(1)`. Para sobrescrito, utiliza-se a variante correspondente. |
| **IEEE** | `IEEE11.csl` | IEEE | Versão oficial do *Institute of Electrical and Electronics Engineers* com chamadas numéricas entre colchetes `[1]`. |
| **Harvard** | `harvard12th.csl` | Cite Them Right 12th edition (author-date/Harvard) | Referência padronizada internacional mais difundida para o sistema Harvard, utilizando *et al.* conforme a regra geral do manual. |
| **AMA** | `AMA11th.csl` | AMA Manual of Style 11th edition | Versão oficial vigente (11ª ed.) da *American Medical Association* com numeração sobrescrita. |
| **ACS** | `ACS2026.csl` | ACS Guide 2026 revision | Revisão mais atualizada do guia oficial da *American Chemical Society* no repositório. |
| **AIP** | `AIP4th.csl` | AIP Style Manual 4th edition | Arquivo oficial do *American Institute of Physics*. |
| **APS** | `APS.csl` | American Physical Society | Arquivo oficial da *American Physical Society*; mantém os títulos dos artigos por padrão. |
| **ABNT** | `ABNT.csl` | Associação Brasileira de Normas Técnicas (Português - Brasil) | Versão oficial vigente (atualizada em 2025-05-15) para o sistema autor-data conforme as normas NBR 6023:2018 e NBR 10520:2023. |

## Diretrizes Fundamentais

- **Alternância de Estilo no Quarto**: Para alterar o padrão de citação do artigo, basta modificar o caminho apontado na chave `csl` do arquivo `_quarto.yml` na raiz do repositório:
  ```yaml
  # Exemplo 1: Utilizar ABNT (Brasil)
  csl: Article/Citation/ABNT.csl

  # Exemplo 2: Utilizar Chicago 18ª edição (Autor-Data)
  csl: Article/Citation/chicago18th-author-date.csl

  # Exemplo 3: Utilizar IEEE (Engenharias e Computação)
  csl: Article/Citation/IEEE11.csl
  ```
- **Integridade dos Arquivos CSL**: Os arquivos `.csl` são esquemas XML padronizados. Recomenda-se não efetuar modificações manuais em seu código interno para preservar a consistência das regras bibliográficas estabelecidas pelos comitês editoriais de cada norma.
- **Inclusão de Novos Estilos**: Caso o periódico de destino da submissão exija um estilo CSL específico não listado no acervo pré-instalado:
  1. Acesse o [Repositório Oficial de Estilos do Zotero](https://www.zotero.org/styles);
  2. Localize o nome do periódico ou da sociedade científica e baixe o arquivo `.csl` correspondente;
  3. Deposite o arquivo baixado neste diretório `Article/Citation/`;
  4. Atualize a chave `csl` no manifesto `_quarto.yml`.

## Recursos Adicionais

- [Repositório Oficial de Estilos de Citação do Zotero](https://www.zotero.org/styles)
- [Documentação Oficial do Quarto sobre Citações e Bibliografia](https://quarto.org/docs/authoring/citations.html)
- [Especificação Oficial do Formato CSL (Citation Style Language)](https://citationstyles.org/)
