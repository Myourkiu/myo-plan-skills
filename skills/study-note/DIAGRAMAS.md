# Diagramas

Regras para os desenhos da nota em Markdown. A versão em HTML segue o `HTML.md`.

## Quando desenhar

Desenhar quando a ideia tem **forma**: algo cresce, duas coisas são comparadas, dados passam por
etapas, uma estrutura tem partes. Não desenhar para enfeitar nem para repetir um parágrafo.

- O **mapa** no topo é obrigatório.
- As seções "o que quebra", "por que quebra" e "como se resolve" levam um diagrama cada quando o
  desenho mostra mais que a prosa. Uma nota costuma ter de 3 a 5 diagramas.
- Cada diagrama usa o exemplo da nota: os mesmos nomes e os mesmos valores.

## Onde fica o arquivo

- Um arquivo `.svg` por diagrama, na pasta `anexos/` **ao lado da nota**. Se a biblioteca define
  outra pasta de anexos, usar a dela.
- Nome sem espaço nem acento: `<slug-da-nota>-<ordem>-<o-que-mostra>.svg`
  (ex.: `complexidade-2-meio-quadrado.svg`). O mapa é `<slug-da-nota>-mapa.svg`.
- Na nota, link Markdown comum, relativo: `![Texto alternativo](anexos/arquivo.svg)`. Esse formato
  abre no Obsidian, no app de estudos, no VS Code e no GitHub.
- O texto alternativo diz o que o desenho mostra, em uma frase. É o que aparece se a imagem falha.

## O SVG se sustenta sozinho

O desenho é carregado como imagem. Nada da página chega dentro dele: nem o tema, nem as fontes,
nem variáveis de CSS. Por isso:

- **Fundo próprio:** o primeiro elemento é um retângulo do tamanho do desenho, com a cor de fundo
  da paleta. Assim ele lê igual numa página clara ou escura.
- **Cores fixas** em hexadecimal, da paleta abaixo. Nada de `var(--…)` nem `currentColor`.
- **Fonte do sistema:** `font-family="system-ui, 'Segoe UI', Roboto, sans-serif"`; para números e
  código, `ui-monospace, Consolas, monospace`. Nada de fonte da web.
- **Sem script, sem imagem externa, sem link.**
- `viewBox` com largura 720 e sem `width`/`height` fixos, para o desenho encolher com a coluna.
- Texto com pelo menos 13 px; rótulos dentro das caixas; setas que não cruzam caixas.
- De 4 a 7 elementos. Se precisa de mais, são dois desenhos.

## Paleta

Escura por padrão, porque um cartão escuro lê bem nas duas páginas. A clara é para biblioteca que
só usa tema claro.

| Papel | Escura | Clara |
|---|---|---|
| Fundo do desenho | `#17212B` | `#FFFFFF` |
| Caixa | `#1F2C3A` | `#F4F6F9` |
| Borda | `#3A4D62` | `#C9D2DC` |
| Texto | `#E8EEF4` | `#1C2733` |
| Texto secundário | `#9FB0C2` | `#56687C` |
| Azul: dado que vai, fluxo normal | `#7AA7E8` | `#2F62A6` |
| Areia: o conceito em destaque, resultado | `#D4B27A` | `#86632A` |
| Vermelho: o problema, o que quebra | `#F08A80` | `#B5372E` |
| Verde: a correção, o depois | `#62C794` | `#26774D` |

Cada cor tem o mesmo significado em todos os diagramas da nota. A cor marca o elemento inteiro
(fundo, borda completa, texto), nunca só um lado.

## Conferir antes de entregar

1. O arquivo é XML válido:

   ```bash
   python -c "import sys,xml.dom.minidom as m;[m.parse(f) for f in sys.argv[1:]];print('ok')" anexos/*.svg
   ```

2. Não sobrou `var(`, `currentColor`, `<script` nem `href="http`.
3. Abrir o desenho num navegador, quando houver um disponível, e olhar: texto cortado, rótulos
   sobrepostos, seta atravessando caixa.
4. Todo link `![…](anexos/…)` da nota aponta para um arquivo que existe.
5. Os números e os nomes do desenho batem com os do texto. Se o desenho mostra outro caso (o pior
   caso, um aluno novo), a nota diz qual é logo depois da imagem.
