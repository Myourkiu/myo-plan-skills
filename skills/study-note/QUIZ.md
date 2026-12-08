# Quiz

O quiz cobra o que a nota ensina, com correção automática. Ele não ensina nada novo: a fonte é a
nota. Se a nota estiver errada, corrigir a nota primeiro.

Se a biblioteca tem regras próprias de quiz (pasta, nome, campos, script de checagem, agente
revisor), elas valem no lugar deste arquivo. O que segue é o padrão quando não há regra.

## Arquivo

- Um arquivo por nota, **separado** dela, na subpasta `Desafios/` da pasta da nota:
  `Desafios/<Nome da nota sem o número> - Quiz.md`.
- Cabeçalho mínimo, que é o que o app de estudos lê:

  ```
  ---
  estudo-quiz: true
  estudo-nota: <o estudo-id da nota>
  ---
  ```

  `estudo-quiz: true` marca o arquivo como quiz e o tira da lista de notas. `estudo-nota` liga o
  quiz à nota mesmo que ela seja renomeada ou movida.

## Pergunta

````
### 1. Qual a complexidade de tempo deste método?

```csharp
foreach (var a in pedidos)
    foreach (var b in pedidos)
        Comparar(a, b);
```

- [ ] O(n)
- [x] O(n²)
- [ ] O(2n)

explicacao: O laço de fora dá n voltas e, em cada uma, o de dentro dá n voltas: n × n.
````

- Título `### N. Enunciado`, curto: é a pergunta em si. Contexto vai num parágrafo abaixo.
- Tudo entre o título e a primeira opção é enunciado, inclusive bloco de código.
- Opções em lista de tarefas: `- [x]` é a certa, `- [ ]` as erradas. **Exatamente uma certa**, 3 ou
  4 opções. Verdadeiro ou falso é uma pergunta com as opções `Verdadeiro` e `Falso`.
- `explicacao:` é obrigatória: por que a certa é a certa, em linguagem simples.
- Código no enunciado sai dos exemplos da nota, tem até 15 linhas e não entrega a resposta em
  comentário. Opções só com texto e `código inline`.

## Quantidade e tipo

- Cerca de **10 perguntas**; nunca menos de 4.
- A maioria de **aplicação**: um caso novo em que o leitor usa a ideia. Poucas de lembrança.
- Quando a nota tem código, de 2 a 4 perguntas de código.
- Verdadeiro ou falso perto de meio a meio entre os dois gabaritos.
- Variar a posição da opção certa.

## Alternativas erradas

Uma alternativa errada boa é **o erro de quem leu a nota por cima**. Escrever a certa e depois
perguntar "o que um leitor desatento confundiria aqui?":

- **Trocar duas ideias irmãs** que a nota passou o tempo separando.
- **Ideia certa, momento errado** ("no build" quando é "na primeira chamada").
- **Verdade sobre outra coisa**: uma vantagem real, mas do outro jeito de fazer.
- **A conclusão apressada** que o aviso de armadilha da nota desmonta.
- **Exagero de uma ideia certa** ("o dobro" quando a nota diz "cerca de 33% maior").

Não serve: algo que nenhum trecho da nota sustentaria, a contradição da primeira frase da nota,
ou um verdadeiro-ou-falso tão absurdo que ninguém marcaria.

Teste de cada pergunta: tirando a certa, sobram pelo menos duas erradas em que um leitor apressado
cairia? Se sobra uma só, a pergunta está fraca.

## Validar

1. Se a biblioteca tem script de checagem de quiz, rodar e corrigir o que ele apontar.
2. Lançar um agente passando **só** o caminho do quiz. Se a biblioteca tem um `revisor-quiz`, usar
   o dela. Senão, um agente genérico com esta instrução: para cada pergunta, conferir na nota se o
   gabarito está certo, se outra opção também poderia ser defendida, se a pergunta cobra algo
   fora da nota, se o código entrega a resposta e se as erradas são absurdas. Devolver só as falhas.
3. Corrigir e entregar. Segunda rodada só se houve gabarito errado; nunca uma terceira.
