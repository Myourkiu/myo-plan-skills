# Cartões

Os cartões (flashcards) fixam o que a nota ensina. O app de estudos só os põe na revisão espaçada
(o calendário que traz cada cartão de volta pouco antes de a pessoa esquecer) depois que ela
conclui a nota: primeiro entende, depois fixa. A fonte é a nota, nada de novo.

O quiz e os cartões não fazem a mesma coisa. O quiz prova hoje que a pessoa entendeu: ela
**reconhece** a certa entre opções. O cartão mantém a ideia viva por meses: ela **lembra** sem
opção nenhuma. Os dois podem cobrir as mesmas ideias, mas nunca com a mesma pergunta.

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
- Depois do cabeçalho, um cartão por bloco, com **uma linha em branco entre um e outro**. Linha em
  branco dentro de um cartão o parte em dois, inclusive entre a pergunta e um bloco de código
  (só dentro do bloco de código ela não conta).
- Antes de criar, procurar o que a nota já tem: uma seção `## Flashcards` nela, e arquivos com
  `estudo-nota: <id da nota>` na pasta dela e na `Desafios/` (um com `estudo-baralho` é o
  baralho, um com `estudo-quiz` é o quiz). Se já há cartões, os novos entram nesse lugar. Nunca
  criar um segundo baralho para a mesma nota.
- Se há quiz, lê-lo antes de escrever, para nenhum cartão repetir uma pergunta dele.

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

Os três passos da revisão são ==ler a pergunta==, ==tentar lembrar sem olhar== e ==conferir a resposta==.
````

Cuidados com a escrita, que o leitor do app interpreta:

- `::` separa pergunta e resposta e `==` marca omissão. Código que tem esses sinais (`a == b`,
  `std::vector`) vai sempre entre crases.
- Nunca escrever `^id`: o app grava o id de cada cartão na primeira leitura. Num baralho que já
  existe, nunca mexer numa linha `^id` nem no ` ^id` do fim de uma linha.
- Um título (`#`) separa cartões e não vira cartão. Não é preciso usar.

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
   trecho. A sigla do próprio conceito não conta como pista.
4. **Se entende sozinha.** A pergunta carrega o contexto em poucas palavras ("Na repetição
   espaçada, …"), porque a revisão mistura assuntos. Pronome sem dono ("ele", "isso") não serve.
5. **A ideia, não só o fato.** A ideia central da nota ganha de 2 a 4 cartões, cada um por um
   ângulo: para que serve, o que causa o quê, o que a diferencia da ideia irmã, de que partes é
   feita, quando usar. Repetir a ideia por ângulos diferentes não é redundância ruim. Ângulo
   diferente é resposta diferente: dois cartões com a mesma resposta são um cartão repetido.
6. **Listas: nunca "quais são os quatro…?".** Lista fechada e curta vira uma omissão com um
   trecho por item, na ordem da nota. Lista aberta vira perguntas sobre exemplos dela.
7. **Processo: um cartão por passo-chave** ("depois de X, o que acontece?"), nunca a receita
   inteira numa resposta.
8. **Ideias irmãs, que se confundem, ganham cartão de contraste** ("o que diferencia A de B?").
9. **Código curto**, até 8 linhas, saído dos exemplos da nota. A pergunta é o que o código faz ou
   por que é assim; nunca "escreva o código".
10. **Omissão esconde o que importa:** o termo central ou o número, nunca uma palavra qualquer.

| Fraco | Por quê | Melhor |
|---|---|---|
| `Repetição espaçada é boa? :: Sim` | Sim ou não, responde no chute | `Por que revisar perto de esquecer rende mais que revisar logo? :: …` |
| `O que é o FSRS? :: Um algoritmo que calcula o intervalo, usa a dificuldade e a estabilidade…` | Várias ideias numa resposta | Um cartão para "o que calcula" e um para cada coisa que ele usa |
| `Quais são os passos da revisão? :: …` | Lista pedida de uma vez | A omissão com um trecho por passo |
| `Ele aumenta quando? :: …` | Sem contexto: "ele" quem? | `Na repetição espaçada, quando o intervalo aumenta? :: …` |

## Quantidade

- De **8 a 15 cartões** por nota introdutória, contando cada trecho de omissão e cada volta de
  invertido. Nota pequena pode ter menos; nunca menos de 4.
- O teto vale para qualquer nota, mesmo longa ou fora do formato do `MODELO.md`. Primeiro a
  ideia central, os limites dela e o erro típico; depois os detalhes de uso (sintaxe, API).
- Cada cartão custa revisão por meses. Detalhe que a pessoa não precisa lembrar não vira cartão.
- Maioria de pergunta e resposta. Invertido e omissão só onde a regra da tabela pede.

## Validar

1. Lançar um agente passando **só** os caminhos do baralho, da nota e do quiz (se houver). Se a
   biblioteca tem um `revisor-cartoes`, usar o dela. Senão, um agente genérico com esta
   instrução: para cada cartão, conferir se a resposta está na nota e está certa; se pergunta uma
   coisa só; se outra resposta também serviria; se dá para acertar sem lembrar (chute entre duas
   opções, pista, gramática); se a pergunta se entende sem a nota aberta; se repete uma pergunta
   do quiz. Vários cartões sobre a mesma ideia, cada um com uma resposta diferente, não são
   repetição. No fim, dizer se a ideia central da nota ficou sem cartão. Devolver só as falhas.
2. Conferir a escrita: cada cartão separado por linha em branco, nenhum `::` ou `==` solto em
   código, nenhum `^id` escrito pela skill.
3. Corrigir e entregar. Segunda rodada só se o revisor achou uma resposta que a nota não
   sustenta; nunca uma terceira.
