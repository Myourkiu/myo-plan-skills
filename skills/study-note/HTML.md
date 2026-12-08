# Versão em HTML

Só com a flag `--html`. É o mesmo conteúdo da nota, numa página única para ler no navegador,
imprimir ou mandar para alguém que não usa a biblioteca.

## Onde gravar

- `--html <pasta>`: `<pasta>/<slug>/lesson.html`.
- `--html` sem pasta: `~/Desktop/lessons/<slug>/lesson.html`.
- Nunca dentro da biblioteca de notas.
- Se já existe um `lesson.html` na pasta de destino, não sobrescrever: gravar em `<slug>-2`
  (ou `-3`, e assim por diante) e avisar no relato.
- `<slug>` é o nome do conceito em minúsculas, sem acento, com hífen (`complexidade-assintotica`).

## De onde vem o conteúdo

- **Material é uma nota que já existe:** o HTML é a versão dela. Mesmo texto, mesmo exemplo, mesmos
  diagramas. Não reescrever nem acrescentar conteúdo.
- **Sem nota:** fazer os passos 1 a 3 da skill e escrever direto no HTML, seguindo o esqueleto e
  as regras de linguagem do `MODELO.md`. A revisão de leitor leigo (`REVISOR.md`) roda sobre o
  HTML do mesmo jeito.

## O que muda em relação ao Markdown

| Na nota em Markdown | No HTML |
|---|---|
| Diagrama em arquivo `.svg` anexo, com cores fixas | SVG dentro da página, com as cores do tema por `var(--…)` |
| Quiz em arquivo separado | Seção "Verifique" no fim: 3 a 5 perguntas de aplicação, resposta atrás de um clique |
| `[[links]]` para outras notas | Texto simples; o HTML não tem para onde apontar |
| Cabeçalho, tags, pré-requisitos como links | Fora; pré-requisito vira uma frase |
| Fontes no relato final | Seção "Fontes" na página, com uma marcada como a próxima leitura |

## Arquivo e aparência

- Um arquivo só: CSS e SVG dentro dele, poucas linhas de JavaScript puro para as respostas. Sem
  build, sem framework. Abre sem internet e imprime bem (na impressão, as respostas aparecem).
- A aparência segue o `STYLE.md` da skill `lesson` (`../lesson/STYLE.md`): claro por padrão,
  escuro com `--dark`. Se esse arquivo não estiver disponível, usar a paleta do `DIAGRAMAS.md`
  para a página inteira, numa coluna de leitura de até 760 px.
- Toda cor em propriedade CSS (`var(--…)`), inclusive dentro dos SVG, para a impressão poder
  voltar ao claro.

## Ao terminar

Abrir o arquivo no navegador (`start "" <arquivo>` no Windows, `open` no macOS, `xdg-open` no
Linux) e olhar a página antes de entregar: rótulos sobrepostos, texto cortado, contraste.
