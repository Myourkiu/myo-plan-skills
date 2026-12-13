# Modelo da nota

Como a nota é montada e escrita. Este arquivo é independente dos passos da skill de propósito:
ele pode ser copiado para a pasta de modelos de estudo de uma biblioteca e usado por outra IA.

## Para quem

O leitor é **totalmente leigo no assunto**. Ele traz só o que as notas listadas em
`### Pré-requisitos` ensinam e o conhecimento do dia a dia de qualquer adulto. Matemática de
escola (logaritmo, potência, notação de função), siglas, símbolos e jargão da área contam como
desconhecidos. Na dúvida entre explicar e não explicar, explicar.

## Tamanho

- **Uma ideia central por nota.**
- **Alvo:** 700 a 1.200 palavras de **prosa**. **Teto:** 1.500.
- **Prosa** é o que o leitor lê como explicação. Não contam o cabeçalho, os blocos de código, as
  tabelas, as imagens nem as seções finais (O que ficou para depois, Termos, Relacionados). Esses
  trechos ajudam o leitor em vez de cansá-lo, e contá-los empurraria a nota a cortar exemplo.
- Medir com o script da skill, depois de escrever e de novo depois da revisão de leitor leigo, que
  costuma acrescentar texto:

  ```bash
  python contar.py "<caminho da nota>"
  ```

- **Passou do teto, divide. Nunca encurta.** Cada ideia vira um arquivo de uma sequência.
- Nota com mais de 6 blocos de código ou tabelas somados também merece a pergunta "são duas notas?",
  mesmo dentro do teto de prosa.
- **Nota introdutória** não leva definição formal nem prova, e apresenta no máximo uma notação
  nova. O resto entra em "O que ficou para depois", com link para a nota seguinte.
- Sinais de duas ideias na mesma nota: um pré-requisito inteiro explicado dentro dela, mais de um
  "agora que você entendeu X, vamos a Y", seções que fariam sentido lidas sozinhas.

## Esqueleto

A ordem das seções é a ordem do raciocínio. Os nomes abaixo dizem o papel de cada seção; na nota,
o título fala do assunto ("Contando comparações na mão", não "O que quebra").

```
---
estudo-id: <id novo, ver "Cabeçalho">
---
#tags

**Problema:** 2 ou 3 frases, em palavras do dia a dia, sobre a dificuldade concreta que faz o
conceito existir. Ainda sem o nome técnico.

![Mapa: <o que o desenho mostra>](anexos/<slug>-mapa.svg)

---

### Pré-requisitos
1. [[Nota]] — por que ela é necessária para ESTA nota.

---

### 1. O cenário
Uma situação real e pequena, com nomes e valores, que o leitor acompanha de cabeça.
Código curto e comentado, e o passo a passo com os valores de cada etapa.

### 2. O que quebra
O mesmo cenário quando cresce ou muda. Mostrado com números: uma tabela ou um diagrama.

### 3. Por que quebra
A causa, em passos sem salto. Um diagrama quando a causa tem forma (crescimento, fluxo, estrutura).

### 4. Dando nome
Só agora o termo técnico, apontando para o que o leitor acabou de ver:
"isso que aconteceu se chama X". Uma notação por vez, cada uma dita em palavras antes de usada.

### 5. Como se resolve
A correção aplicada ao MESMO cenário, com os números de antes e depois.
Dizer qual parte do problema cada correção remove e qual ela não remove.

### 6. O que custa (só quando há uma escolha)
Os trade-offs (o que se ganha e o que se paga em troca), no MESMO cenário: uma tabela com
"ganha" e "paga", e os casos concretos em que a solução **não** vale a pena e o que usar no lugar.

---

### O que ficou para depois
O que esta nota deixou de fora de propósito, com link para onde está.

### Termos
- **Termo** — o que É, em uma linha. *Evite:* o sinônimo fraco que confunde.

### Relacionados
- [[Nota]]
```

Regras do esqueleto:

- **O mapa** é um diagrama só, logo depois do problema: o mundo onde o conceito vive (um sistema,
  um processo) com o conceito destacado como a peça que ele acrescenta. De 4 a 7 elementos, só
  rótulos. O mapa orienta; as seções explicam.
- **Um exemplo só, do começo ao fim.** O cenário da seção 1 é o mesmo das seções 2, 3, 5 e 6.
- **O que custa entra quando a nota ensina uma decisão**: usar ou não usar, este caminho ou
  aquele (ex.: servidor local ou remoto, regra no prompt ou validada em código). Nota que só
  explica o que uma coisa é (ex.: o que é um modelo de linguagem) não tem escolha e não leva a
  seção; inventar um trade-off ali confunde. Quando entra, cada custo vem demonstrado como o resto
  (número, exemplo), não só afirmado.
- **Pré-requisitos** some quando a nota é a primeira de uma área. Listar só os diretos, em ordem
  de estudo. Nunca criar a nota de pré-requisito por conta própria.
- **Aviso de armadilha** (o erro típico de quem está começando) entra onde a armadilha aparece,
  no formato de alerta que a biblioteca usa. Sem regra da biblioteca, usar o destaque
  `> [!warning] Título`.
- **Termos** lista todo termo técnico que a nota usou. **Relacionados** nunca some.
- **Sem pergunta com gabarito** dentro da nota. Exercício é o quiz, em arquivo separado.

## Cabeçalho

- Nota nova ganha `estudo-id` com 8 caracteres sorteados entre as letras minúsculas e os dígitos
  de 2 a 7. É o mesmo padrão que o app de estudos gera, e é o que liga o quiz à nota:

  ```bash
  python -c "import secrets;print(''.join(secrets.choice('abcdefghijklmnopqrstuvwxyz234567') for _ in range(8)))"
  ```

- Nota que já tem `estudo-id`: nunca mudar.
- Qualquer outro campo (`status`, `versao`, `id`, tags) segue as regras da biblioteca. Sem regra,
  não escrever nenhum.

## Linguagem

- **Termo técnico se usa, e se explica na primeira vez que aparece**, entre parênteses ou na
  frase seguinte, em palavras do dia a dia. Cada arquivo se sustenta sozinho.
- **Frases curtas, voz ativa, verbos simples** ("faz", "envia", "guarda"). Frase com mais de duas
  linhas quase sempre vira duas.
- **Profundo e simples ao mesmo tempo.** O inimigo é a linguagem rebuscada, não a profundidade.
- **Exemplos de código** na linguagem que a biblioteca define; sem regra, na linguagem da fonte.
  Nomes de domínio reais (`Pedido`, `Aluno`), nunca `Foo` e `Bar`. Comentar o que não é óbvio.

## Raciocínio sem saltos

Conferir cada item antes de dar a nota por pronta:

1. **Símbolo apresentado antes do uso.** `n`, `→`, `≤`, uma sigla: uma frase dizendo o que é.
2. **Concreto antes do formal.** O exemplo com valores reais vem antes do nome e da regra.
3. **Toda afirmação vem com demonstração.** "É mais rápido", "o custo dobra": logo em seguida,
   números, tabela, código ou diagrama mostrando isso acontecer.
4. **Todo número tem origem.** A nota diz de onde ele saiu ou por que foi escolhido.
5. **Nenhum passo pulado.** Se cabe a pergunta "como chegou nisso?", a resposta entra na nota.
6. **Algoritmo e fluxo são executados, não só descritos.** Passo a passo com valores reais.
7. **Ideias irmãs aparecem juntas no mesmo exemplo**, para a diferença ficar visível.
8. **Distinção abstrata leva analogia.** Duas ideias que o iniciante mistura: analogia obrigatória.

## Texto e desenho

Cada coisa é dita uma vez, no meio que a mostra melhor. Crescimento, comparação, fluxo e
estrutura vão para um diagrama; a nota não repete em prosa o que o desenho já mostra. Tabela
Markdown para números exatos que o leitor vai consultar. Nada de diagrama em ASCII.
