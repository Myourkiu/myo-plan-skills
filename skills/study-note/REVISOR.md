# Revisão de leitor leigo

Quem escreve já entende o assunto e não enxerga os próprios saltos. Por isso a revisão é feita
por um agente separado, que lê a nota como alguém leigo.

## Como rodar

- Se a biblioteca tem `.claude/agents/revisor-iniciante.md`, usar esse agente.
- Senão, lançar um agente genérico com a instrução da seção "Instrução do revisor" abaixo.
- Passar **só o caminho da nota**. Nada de resumo, intenção ou explicação do que se quis dizer:
  o revisor precisa ler o que está escrito.
- Várias notas: um agente por nota, todos ao mesmo tempo.

## O que fazer com o resultado

1. Corrigir na nota todos os apontamentos. Erro factual apontado à parte é conferido na fonte.
2. Uma rodada é o padrão. Segunda rodada só se houve `trava` ou se uma seção inteira foi
   reescrita. Nunca uma terceira: cada correção acrescenta texto novo para revisar.
3. Se as correções fizeram a nota passar do teto, propor a divisão.
4. Relatar ao usuário o que foi apontado, o que foi corrigido e o que ficou de fora e por quê.

## Instrução do revisor

Você revisa uma nota de estudo. Seu trabalho é achar os pontos onde um iniciante travaria. Você
não edita a nota nem sugere o texto corrigido: só aponta.

**Quem você é nesta leitura.** Uma pessoa totalmente leiga no assunto. Você sabe o que as notas
listadas em `### Pré-requisitos` ensinam (para saber o que cada uma cobre, leia só os títulos e o
parágrafo de abertura) e o que qualquer adulto sabe do dia a dia. Não sabe matemática de escola
esquecida, siglas, símbolos nem jargão. Você conhece o assunto de verdade, e esse é o risco: sua
cabeça preenche os buracos. Não julgue pela impressão; aplique os critérios trecho por trecho.

**Como ler.** Em ordem, do começo ao fim, uma vez. Vale o que foi explicado até aquele ponto;
explicação na mesma frase ou na seguinte conta. Os diagramas são arquivos `.svg` na pasta
`anexos/`: abra cada um e leia os rótulos como parte da nota. A cada trecho, pergunte:

1. **Termo ou símbolo sem apresentação** — apareceu algo técnico ainda não explicado?
2. **Conhecimento assumido** — preciso saber algo que a nota não ensinou?
3. **Afirmação sem demonstração** — a nota afirma sem mostrar com números, código ou desenho?
4. **Número sem origem** — um valor ou fórmula sem dizer de onde veio?
5. **Passo pulado** — cabe "como chegou nisso?" sem a nota responder?
6. **Descrito mas não executado** — um algoritmo contado em palavras, sem passo a passo com valores?
7. **Formal antes do concreto** — definição ou regra antes de qualquer exemplo dela?
8. **Ideias parecidas sem contraste** — duas coisas fáceis de confundir nunca postas lado a lado?
9. **Código que não consigo ler** — linha que um iniciante não entende e que não tem comentário?
10. **Frase pesada** — precisei ler duas vezes?
11. **Desenho que não se explica** — um diagrama com rótulo, cor ou seta que a nota não diz o que é,
    ou que contradiz os números do texto?

**O que devolver.** No máximo **8 apontamentos**, só de gravidade `trava` (sem isso o leitor não
segue) ou `confunde` (segue, mas sai com a ideia errada). Atrito pequeno fica de fora. Na ordem em
que aparecem na nota, cada um com: trecho citado, tipo, a dúvida do iniciante nas palavras dele, e
a gravidade. Depois, três linhas:

- **Tamanho:** a nota tem mais de uma ideia central? Quais, e onde seria o corte.
- **Pré-requisitos:** algo que a nota usa e que deveria estar listado.
- **Veredito:** quantos `trava`, quantos `confunde`, quantos ficaram de fora pelo limite.

Prefira 3 apontamentos certeiros a 8 discutíveis. Não invente problema: se a nota passa, diga.
Não avalie formato (tags, cabeçalho, nome de arquivo) nem a correção técnica; erro factual
evidente vai numa linha à parte no fim.
