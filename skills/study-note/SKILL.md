---
name: study-note
description: Use quando o usuário quer uma nota de estudo que ensine UM conceito a quem nunca viu o assunto — "nota de estudo sobre X", "me explica X do zero", "cria a nota de X para o vault", "/study-note X". Gera a nota em Markdown (padrão) com diagramas SVG anexos, um quiz e um baralho de flashcards em arquivos separados, no formato que o Obsidian e o app de estudos (Encore) leem. Com a flag explícita `--html [pasta]`, gera no lugar a versão em HTML de página única. Parte do problema que obriga o conceito a existir, só depois dá o nome técnico, e passa por uma revisão de leitor leigo antes de entregar. Com `--so-cartoes <nota>`, cria só os flashcards de uma nota que já existe. Para aula avulsa só em HTML, sem biblioteca, usar `lesson`.
argument-hint: "<conceito> [link, arquivo ou material] [--dest <pasta>] [--html [pasta]] [--dark] [--sem-quiz] [--sem-cartoes] [--so-cartoes <nota>]"
---

# Study Note

Uma **nota de estudo** ensina uma ideia central a quem nunca viu o assunto. O leitor termina em uma
sentada, consegue explicar a ideia com as próprias palavras e já consegue fazer exercícios sobre ela.

A skill entrega quatro coisas: a nota, os diagramas, o quiz e os cartões. Cada uma tem um arquivo
de regras:

| Arquivo | O que define |
|---|---|
| [`MODELO.md`](MODELO.md) | Como a nota é montada e escrita (o esqueleto, a linguagem, o tamanho) |
| [`DIAGRAMAS.md`](DIAGRAMAS.md) | Quando desenhar e como fazer um SVG que funcione como anexo |
| [`QUIZ.md`](QUIZ.md) | O arquivo de quiz e como escrever alternativas erradas boas |
| [`CARTOES.md`](CARTOES.md) | O arquivo de baralho, os tipos de cartão e como escrever um cartão bom |
| [`REVISOR.md`](REVISOR.md) | A revisão de leitor leigo, obrigatória antes de entregar |
| [`HTML.md`](HTML.md) | A versão em HTML, só com `--html` |
| [`contar.py`](contar.py) | Conta as palavras de prosa da nota, para conferir o tamanho |

## Argumentos

- `<conceito>`: o que ensinar. Pode vir com link, arquivo ou texto colado como material.
- `--dest <pasta>`: onde a nota entra. Sem ela, usar a pasta que as regras da biblioteca indicarem
  para o assunto; se não houver regra, perguntar uma vez.
- `--html [pasta]`: gera a versão em HTML **no lugar** da nota em Markdown. Com `pasta`, grava em
  `<pasta>/<slug>/lesson.html`. Sem `pasta`, grava em `~/Desktop/lessons/<slug>/lesson.html`.
  Se o material passado for uma nota que já existe, o HTML é a versão dela. Ver `HTML.md`.
- `--dark`: tema escuro, só vale junto com `--html`.
- `--sem-quiz`: não gera o arquivo de quiz.
- `--sem-cartoes`: não gera o baralho de cartões.
- `--so-cartoes <nota>`: só os cartões de uma nota que já existe. Ler a nota inteira (ela é a
  única fonte: nada de pesquisa), o quiz e o baralho dela, se houver, e seguir só os passos 7 e 9.
  Sem quiz, não criar um. Nunca alterar o texto da nota; o único acréscimo permitido é o
  `estudo-id`, se ela não tiver.

Sem `--html`, nunca gerar HTML. O HTML nunca é gravado dentro da biblioteca: o app de estudos não
renderiza HTML, e o arquivo apareceria como lixo na árvore de notas.

## Regras da biblioteca vêm primeiro

A biblioteca (a pasta de notas, como um cofre do Obsidian) pode ter regras próprias num `CLAUDE.md`.
Ler esse arquivo antes de começar: procurar na pasta de destino (ou da nota) e nas de cima, até a
raiz da biblioteca (a pasta com `.obsidian/`, ou a primeira com um `CLAUDE.md`). A divisão é esta:

- **A biblioteca manda** em organização e publicação: pasta, nome do arquivo, tags, campos do
  cabeçalho, roadmap, linguagem dos exemplos de código, agentes revisores, o que nunca fazer.
- **Esta skill manda** no que ela acrescenta: o esqueleto da nota (`MODELO.md`), os diagramas
  (`DIAGRAMAS.md`) e a ordem dos passos abaixo.
- Se a biblioteca tem um agente `revisor-iniciante` ou `revisor-quiz` em `.claude/agents/`, usar o
  dela no lugar do `REVISOR.md`. Se tem um script de checagem de quiz, rodar.

## Passos

1. **Escopo.** Nomear a ideia central em uma frase. Procurar na biblioteca o que já existe sobre o
   assunto (só títulos e parágrafo de abertura) para não repetir e para saber o que linkar. Nota
   nova é **introdutória** por padrão: o aprofundamento fica para as notas seguintes. Se o pedido
   tem várias ideias ("tudo sobre OAuth"), propor uma sequência numerada e esperar a escolha.

2. **Pesquisa.** Ler o material passado e de 1 a 3 fontes primárias (documentação oficial, o
   artigo original, o texto de quem criou). Toda afirmação da nota sai de uma fonte lida nesta
   sessão, nunca só da memória do modelo. Sair deste passo com as fontes e com **um exemplo
   concreto** (nomes, valores) que a nota inteira vai usar.

3. **Esboço.** Em poucas linhas: os títulos das seções, os pré-requisitos, quais diagramas e uma
   estimativa de palavras. Conferir ali se há uma ideia central só e se cabe no teto do
   `MODELO.md`. Se não cabe, parar e propor a divisão. Se cabe, seguir sem esperar aprovação.

4. **Escrever** a nota seguindo o `MODELO.md` e desenhar os diagramas seguindo o `DIAGRAMAS.md`.

5. **Revisar** com o leitor leigo (`REVISOR.md`). Corrigir tudo o que ele apontar. Uma rodada é o
   padrão; a segunda só se houve `trava`; nunca uma terceira. Medir o tamanho de novo com o
   `contar.py`: se as correções passaram do teto, propor a divisão.

6. **Quiz** em arquivo separado (`QUIZ.md`), a menos que venha `--sem-quiz`. Nunca pôr pergunta
   com gabarito dentro da nota: o Obsidian mostraria a resposta junto.

7. **Cartões** em arquivo de baralho separado (`CARTOES.md`), a menos que venha `--sem-cartoes`.
   Escrever depois do quiz, para não repetir as perguntas dele.

8. **Fechar na biblioteca** o que as regras dela pedirem (item no roadmap, links, versão). Nota
   que virou sequência segue a numeração da biblioteca em **todos** os arquivos, inclusive no que
   já existia: renomear, pôr a introdução no começo e corrigir os links que apontavam para o nome
   antigo. Antes de escolher um número, conferir no roadmap se ele já está reservado.

9. **Relatar** em poucas linhas: os arquivos criados, o que os revisores apontaram e o que foi
   corrigido, o que ficou de fora e por quê, e as fontes.

Com `--html`, fazer os passos 1 a 3 e depois seguir o `HTML.md`.

## O que nunca fazer

- Gerar HTML sem a flag, ou gravar HTML dentro da biblioteca.
- Pôr diagrama como SVG ou HTML dentro do texto da nota: o app descarta HTML cru. Diagrama é
  sempre arquivo anexo.
- Encurtar explicação para caber no tamanho. Passou do teto, divide.
- Entregar a nota sem a revisão de leitor leigo.
- Alterar um `estudo-id` que já existe, ou qualquer campo de cabeçalho que a biblioteca reserve.
- Escrever um `^id` de cartão, ou mexer num que já existe: quem grava é o app.
