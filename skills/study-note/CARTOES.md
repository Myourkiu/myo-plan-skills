# Cartões

Os cartões (flashcards) fixam o que a nota ensina. O app de estudos só os põe na revisão espaçada
(o calendário que traz cada cartão de volta pouco antes de a pessoa esquecer) depois que ela
conclui a nota: primeiro entende, depois fixa. A fonte é a nota, nada de novo.

O quiz e os cartões não fazem a mesma coisa. O quiz prova hoje que a pessoa entendeu: ela
**reconhece** a certa entre opções. O cartão mantém a ideia viva por meses: ela **lembra** sem
opção nenhuma. Os dois podem cobrir as mesmas ideias, mas nunca cobrar a mesma coisa: cartão com
a mesma pergunta de uma questão do quiz, ou cuja resposta é a opção certa dela, é repetido. A
`explicacao` do quiz não conta: o cartão pode pedir de memória o porquê que o quiz cobrou por
reconhecimento.

Se a biblioteca tem regras próprias de cartões (pasta, nome, campos, agente revisor), elas valem
no lugar deste arquivo. O que segue é o padrão quando não há regra.

## Arquivo

- Um arquivo de baralho por nota, **separado** dela, na subpasta `Desafios/` da pasta da nota (a
  mesma do quiz; criar se não existir). O nome é o da nota sem o prefixo de ordem (`3. `,
  `03 - `): `3. RBAC.md` dá `Desafios/RBAC - Flashcards.md`.
- Cabeçalho, que é o que o app lê:

  ```
  ---
  estudo-baralho: true
  estudo-nota: <o estudo-id da nota>
  ---
  ```

  `estudo-baralho: true` marca o arquivo como baralho e o tira da lista de notas. `estudo-nota`
  liga os cartões à nota: é assim que eles esperam a nota ser concluída e que a revisão oferece
  "abrir a nota". Nota sem `estudo-id` ganha um, como manda o `MODELO.md` ("Cabeçalho").
- Se a biblioteca pede tags, a linha delas vem logo depois do cabeçalho, com uma linha em branco
  antes do primeiro cartão. `#ia` (sem espaço depois do `#`) é tag, não título, e o app a ignora.
- Depois do cabeçalho, um cartão por bloco, com **uma linha em branco entre um e outro**. Linha em
  branco dentro de um cartão o parte em dois, inclusive entre a pergunta e um bloco de código
  (só dentro do bloco de código ela não conta).
- Antes de criar, procurar o que a nota já tem: uma seção `## Flashcards` nela, e arquivos com
  `estudo-nota: <id da nota>` na pasta dela e na `Desafios/` (um com `estudo-baralho` é o
  baralho, um com `estudo-quiz` é o quiz). Se já há cartões, os novos entram nesse lugar. Nunca
  criar um segundo baralho para a mesma nota.
- Se há quiz, lê-lo antes de escrever, para nenhum cartão cobrar o mesmo que uma pergunta dele.

## Os quatro tipos

| Tipo | Como se escreve | Quando usar |
|---|---|---|
| Pergunta e resposta | `Pergunta? :: Resposta` numa linha | O padrão |
| Várias linhas | A pergunta, uma linha só com `?`, a resposta | Código, ou resposta que não cabe numa linha |
| Invertido | `Termo ::: Definição` (em várias linhas, `??` no lugar do `?`) | Par termo e definição em que cada lado leva ao outro sem dúvida. Vira **dois** cartões: ida e volta |
| Omissão | Uma frase com `==trecho==` | Frase-chave da nota, ou lista fechada curta. **Cada trecho vira um cartão**, com os outros à mostra |

````
Quando a revisão rende mais? :: Quando a pessoa já está quase esquecendo.

Qual a complexidade de tempo deste método?
```csharp
foreach (var a in pedidos)
    foreach (var b in pedidos)
        Comparar(a, b);
```
?
O(n²): para cada um dos n pedidos, o laço de dentro dá n voltas.

Recordação ativa ::: Tirar a resposta da memória, sem olhar, em vez de reler.

No FSRS, cada cartão guarda duas medidas: a ==dificuldade== e a ==estabilidade==.
````

Cuidados com a escrita, que o leitor do app interpreta:

- `::` separa pergunta e resposta e `==` marca omissão. Código que tem esses sinais (`a == b`,
  `std::vector`) vai sempre entre crases.
- Nunca escrever `^id`: o app grava o id de cada cartão na primeira leitura. Num baralho que já
  existe, nunca mexer numa linha `^id` nem no ` ^id` do fim de uma linha.
- Um título (`#` seguido de espaço) separa cartões e não vira cartão. Não é preciso usar.

## Como escrever um cartão bom

As regras vêm de Wozniak ("Twenty rules of formulating knowledge", SuperMemo) e de Matuschak
("How to write good prompts"). O teste de cada cartão: **daqui a três meses, misturado com
cartões de outros assuntos e sem a nota aberta, a pessoa sabe o que se pergunta e só uma resposta
serve?**

1. **Uma coisa por cartão.** Resposta curta: uma palavra, um número, uma frase. Resposta com "e"
   juntando duas ideias vira dois cartões.
2. **Precisa.** Só uma resposta certa. "Qual o primeiro passo?" é vago; "antes de pôr os ovos,
   o que se faz com a frigideira?" não é.
3. **Exige lembrar.** Nada que se responda no chute entre duas opções (sim ou não, "E ou OU",
   "antes ou depois"). Nada de pista na pergunta que entregue a resposta, como pôr lado a lado as
   duas grafias que a resposta compara. Na omissão, a gramática em volta não pode denunciar o
   trecho. A sigla do próprio conceito não conta como pista. Termo cujo nome já diz o que ele é
   (`max_tokens`, `retry-after`, "sem estado"): o cartão pergunta o porquê ou a consequência dele,
   nunca o que ele é. A explicação entre parênteses de um termo da pergunta diz o que o termo é,
   nunca a resposta. Responder porque entendeu a ideia da nota não é pista: é o objetivo. Pista é
   dar para responder só pela pergunta, sem saber o assunto.
4. **Se entende sozinha.** A pergunta carrega o contexto em poucas palavras ("Na repetição
   espaçada, …"), porque a revisão mistura assuntos. Pronome sem dono ("ele", "isso") não serve.
5. **A ideia, não só o fato.** A ideia central da nota ganha de 2 a 3 cartões, cada um por um
   ângulo: para que serve, o que causa o quê, o que a diferencia da ideia irmã, de que partes é
   feita, quando usar. Repetir a ideia por ângulos diferentes não é redundância ruim. Ângulo
   diferente é resposta diferente: dois cartões com a mesma resposta são um cartão repetido.
6. **Listas: nunca "quais são os quatro…?".** Lista fechada e curta vira uma omissão com um
   trecho por item, na ordem da nota, desde que cada item seja um termo que a nota nomeou
   (`name`, `description`, `input_schema`). Itens genéricos ("as regras", "o formato") se
   adivinham ou se trocam por sinônimo: aí, uma pergunta só sobre o item que importa. Lista
   aberta vira perguntas sobre exemplos dela.
7. **Processo: um cartão por passo-chave** ("depois de X, o que acontece?"), nunca a receita
   inteira numa resposta.
8. **Ideias irmãs, que se confundem, ganham cartão de contraste.** A pergunta dá um lado e pede
   o outro, no mesmo aspecto: "a assinatura de chat cobra um valor fixo por mês; como se cobra a
   API?". "O que diferencia A de B?" solto aceita várias respostas certas, e pedir os dois lados
   ("quem é o dono de A, e quem é o de B?") são duas perguntas, quase sempre um chute.
9. **Código curto**, até 8 linhas, saído dos exemplos da nota. A pergunta é por que o código é
   assim, ou o que muda se uma linha mudar; nunca "escreva o código". A resposta não pode estar
   legível no próprio código: aí se lê, não se lembra.
10. **Omissão esconde o que importa:** o termo central ou o número, nunca uma palavra qualquer.

| Fraco | Por quê | Melhor |
|---|---|---|
| `Repetição espaçada é boa? :: Sim` | Sim ou não, responde no chute | `Por que revisar perto de esquecer rende mais que revisar logo? :: …` |
| `O que é o FSRS? :: Um algoritmo que calcula o intervalo, usa a dificuldade e a estabilidade…` | Várias ideias numa resposta | Um cartão para "o que calcula" e um para cada coisa que ele usa |
| `O que o FSRS guarda de cada cartão? :: …` | Lista pedida de uma vez | A omissão com um trecho por item |
| `Ele aumenta quando? :: …` | Sem contexto: "ele" quem? | `Na repetição espaçada, quando o intervalo aumenta? :: …` |

## Quantidade

- De **4 a 6 cartões** por nota, contando cada trecho de omissão e cada volta de invertido.
  Nunca menos de 4, nunca mais de 6.
- O teto vale para qualquer nota, mesmo longa ou fora do formato do `MODELO.md`. Primeiro a
  ideia central, os limites dela e o erro típico; detalhe de uso (sintaxe, API) só se sobrar vaga.
- **Uma ideia, um baralho.** Numa sequência de notas (uma trilha), a ideia que outra nota ensina
  não ganha cartão aqui, mesmo que esta nota a use: o cartão fica na nota que a ensina. Antes de
  escrever, ler os baralhos das notas da mesma sequência e dos pré-requisitos.
- **O conceito, não a marca.** Nome que um produto ou provedor dá a um conceito geral ("na Oracle,
  a rede se chama VCN") não vira cartão: o cartão cobra o conceito ("a rede privada da conta").
  Só vira cartão quando a nota é sobre aquele produto.
- Cada cartão custa revisão por meses. Detalhe que a pessoa não precisa lembrar não vira cartão,
  nem número que a nota só cita de uma documentação ("quantas frases a Anthropic pede", "menos de
  20 ferramentas"). Número vira cartão quando a nota ensina por que ele é assim.
- Passou do teto: o cartão novo entra no lugar do detalhe menos importante, ou fica de fora e
  vai no relato. Nunca passar de 6 para cobrir tudo.
- Maioria de pergunta e resposta, contando os cartões de revisão. Invertido e omissão só onde a
  regra da tabela pede.

## Validar

1. Lançar um agente passando **só** os caminhos do baralho, da nota, do quiz (se houver) e, numa
   sequência, dos baralhos das notas vizinhas. Se a
   biblioteca tem um `revisor-cartoes`, usar o dela. Senão, um agente genérico com a tabela "Os
   quatro tipos" (para ele ler a escrita) e esta instrução: para cada cartão, conferir se a
   resposta está na nota e está certa; se pergunta uma coisa só; se outra resposta também
   serviria; se dá para acertar só pela pergunta, sem saber o assunto (chute entre duas opções,
   pista, nome de termo que já diz a resposta, gramática; deduzir da ideia central da nota não é
   falha); se é número citado de documentação sem o porquê; se a pergunta se entende sem a nota
   aberta; se cobra o mesmo que uma pergunta do quiz (a mesma pergunta, ou a resposta igual à
   opção certa dela; a `explicacao` do quiz não conta); se cobra uma ideia que já tem cartão num
   baralho vizinho; se cobra o nome que um produto dá a um conceito geral. Conferir também se o
   total fica de 4 a 6. Vários cartões sobre a mesma ideia, cada
   um com uma resposta diferente, não são repetição. No fim, dizer se a ideia central da nota
   ficou sem cartão. Devolver só as falhas reais dos cartões, poucas e certeiras em vez de muitas
   e discutíveis; não propor mudança na nota nem no quiz. Erro da nota vai numa linha à parte no
   fim.
2. Conferir a escrita: cada cartão separado por linha em branco, nenhum `::` ou `==` solto em
   código, nenhum `^id` escrito pela skill.
3. Corrigir e entregar. Há segunda rodada em dois casos: o revisor achou uma resposta que a nota
   não sustenta (diz mais ou outra coisa do que a nota), ou entrou cartão novo no lugar de um
   apontado. Ela revê só os cartões corrigidos ou novos; reescrita pequena de palavras não volta.
   Nunca uma terceira. Erro da nota apontado pelo revisor vai para o relato: os cartões não mudam
   a nota.
