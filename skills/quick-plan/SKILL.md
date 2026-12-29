---
name: quick-plan
description: Use quando o usuário quer um plano leve de arquivo único (PLAN.md) para uma tarefa pequena e bem delimitada — renomear/mover algo, ajustar um contrato, corrigir um bug localizado, pequenas refatorações. Impõe formato estrito (≤90 linhas, ≤8 tasks com casos de teste), texto autoexplicativo (termo técnico explicado entre parênteses), um único gate de aprovação do PLAN, risco em três níveis por task (só `alto` pausa antes do código) e verificação automática antes de entregar. Acionar quando o usuário disser "plano rápido", "quick plan", "crie um PLAN para X", "/quick-plan", ou similar para tarefas curtas. Para features grandes ou multi-serviço, usar multi_file_workflow.
---

# Quick Plan Skill

Plano de arquivo único para tarefas pequenas e bem delimitadas. Gera um PLAN.md, pede
**uma** aprovação e executa até o fim, parando só onde o risco é alto ou algo quebra.

Se a tarefa envolve múltiplos serviços, decisões de arquitetura, ou mais de ~8 passos,
NÃO use esta skill — use a multi_file_workflow.

## Argumentos

- tdd: true|false — Default: true. Com tdd: true, cada task lista os casos de teste
  (entrada -> saída) e os testes são escritos antes do código.

## Idioma

Respeita o idioma do projeto. Se não for óbvio pelo CLAUDE.md/README, pergunte.

## Clareza do texto (vale para o PLAN.md e para tudo que for dito no chat)

O texto precisa ser entendido **sozinho**, por alguém que conhece o projeto mas não
acompanhou a conversa. Regras:

- **Termo técnico é bem-vindo, mas explicado.** Na primeira vez que aparece no arquivo,
  vem com explicação curta entre parênteses (até ~12 palavras). Ex.: "idempotência
  (repetir a mesma chamada não muda o resultado)". Siglas são expandidas do mesmo jeito.
- **Nome de código nunca aparece solto.** Classe, função, arquivo, tabela, endpoint ou
  flag: na primeira vez, diga o que é e o que faz. Ex.: "`ImportJobHandler` (classe que
  processa o CSV enviado pelo usuário)".
- **Trecho de código citado** vem com uma frase dizendo o que ele faz e por que importa.
- **Problema, solução e porquê sempre juntos.** Nada de "conforme discutido", "como
  acima" ou "ver conversa": o que foi decidido é reescrito no arquivo.
- **Frases curtas e palavras comuns.** Explique uma vez por arquivo, não repita.
- **Teste do leitor avulso** (auto-revisão antes de apresentar): lendo só este texto,
  dá para entender o problema, o que vai mudar e por quê, sem perguntar o que é um termo?
  Se não, corrija.

As explicações contam no limite de linhas. Se estourar, corte conteúdo secundário, nunca
a explicação.

## Fluxo

Fase 0 (coleta) -> Fase 1 (PLAN.md) -> **Gate único** (aprova o PLAN)
-> Fase 2 (execução por fatia; pausa só em task `alto`) -> Verificação -> Relatório final

### Fase 0 — Coleta rápida

Leia primeiro o material-fonte (README do brainstorm, card, conversa) e o código.
**Não repergunte o que o material já responde.** Só pergunte o que falta, tudo numa
única mensagem (use AskUserQuestion quando houver opções discretas):

1. Onde criar o PLAN.md, se não for óbvio.
2. O que muda e o que NÃO deve mudar (fora de escopo).
3. Restrições conhecidas (nome literal, compatibilidade a manter, etc.).

Se nada falta, siga direto para a Fase 1. Se falta contexto crítico, PARE e pergunte.

### Fase 1 — PLAN.md

Formato: **máximo 90 linhas**. Seções obrigatórias:

- Problema — 2-4 frases. O que está errado/faltando, onde isso aparece e por que importa.
- Abordagem — como será feito e **por que assim**; decisões técnicas em 1-2 linhas cada.
- Em escopo / Fora de escopo — listas curtas.
- Restrições — nomes literais, compatibilidade, convenções obrigatórias.
- Requisitos implícitos — só os que se aplicam, cada um ligado a um caso de teste: entrada
  inválida e limites, falha parcial ou longa (e quem fica sabendo), repetição, concorrência,
  permissão e isolamento, expiração e dado antigo, log. Não invente para preencher.
- Comportamento externo — o que se supõe do outro sistema (rota, campo, formato, cabeçalho) e
  como foi conferido: código, resposta real, documentação ou `suposto` (conferir antes da task).
- Tasks — lista numerada (T1, T2, ...), máximo 8, **agrupada em fatias** (cada fatia
  entrega um comportamento ponta a ponta). Cada task contém:
    - `risco: baixo | medio | alto` — tag no cabeçalho, com motivo de ≤6 palavras.
    - Arquivos tocados (código e teste, separados), cada um com o que é em poucas palavras.
    - Mudança — o que muda e para quê, em 1-3 frases.
    - Casos de teste (quando tdd: true) — pelo menos caminho feliz + 1 caso de erro,
      no formato (entrada -> saída esperada). Sem código de teste, só os casos. Mock (resposta
      simulada) de outro sistema copia uma resposta real ou o código que a gera.
    - Abuso (só em `alto`) — até 3 linhas: quem abusaria disto, como, e o que impede. Vira
      pelo menos um caso de teste.
- Verificação final — comandos de teste, lint (checagem automática de estilo e erros
  comuns) e build do projeto, mais uma checagem de que nada quebrou.

Proibido no PLAN:
- Pseudo-código ou implementação.
- Tasks vagas ("ajustar o que for preciso").
- Mais de 8 tasks — se passar disso, PARE e recomende a multi_file_workflow.

### Níveis de risco

| Nível | Quando | O que acontece na execução |
|---|---|---|
| `alto` | Toca contrato público / API usada por terceiros; migração ou escrita destrutiva de dados; autenticação, autorização, segredos, permissão; dinheiro / cobrança / saldo; infraestrutura; operação irreversível | **Pausa antes do código:** mostra os testes e espera o "ok" |
| `medio` | Muda comportamento visível, cria regra de negócio, mexe em área nova ou em vários módulos, ou o "como" ainda tem dúvida | Segue sem parar; testes e diff vão destacados no relatório da fatia para revisão |
| `baixo` | Localizada, mecânica, bem entendida e **com teste cobrindo o fluxo** (rename mapeado, função pura, texto, refactor interno) | Segue sem parar; aparece resumida no relatório |

- O que conta é o tamanho do estrago possível e se dá para desfazer, não o tamanho da tarefa.
- **Na dúvida, `medio`.** `alto` é só para o que toca a lista acima; incerteza sozinha é `medio`.
- `baixo` sem teste cobrindo o fluxo vira `medio`.

### Gate único — aprovação do PLAN

1. Apresente o PLAN.md destacando o `risco` de cada task e as fatias.
2. Dúvidas que mudam comportamento: todas juntas, numa única pergunta.
3. Aprovado o PLAN, a classificação de risco está aprovada: `baixo` e `medio` rodam sem
   nova pausa. Não comece a Fase 2 sem o "ok".

### Fase 2 — Execução

**Card de board:** se a tarefa vem de um card e a sessão tem uma skill ou plugin de board,
o card acompanha a execução pelo fluxo dele, sem esperar pedido: no início da execução e
na entrega, faça o que esse fluxo manda. Sem fluxo de board carregado, não mexa no card.

Trabalhe por fatia, na ordem do PLAN. Para cada task:

1. Escreva os testes a partir dos casos listados — só os testes.
2. `alto` → apresente os testes e espere o "ok" antes de implementar. Tasks `alto` da
   mesma fatia são validadas juntas, numa pausa só. `medio` e `baixo` → siga direto.
3. Implemente até os testes passarem.
4. **Nunca apague, pule ou afrouxe um teste para fazê-lo passar.** Se o teste parece
   errado: em `alto`, pare e sinalize; em `medio`/`baixo`, corrija e registre o motivo
   no relatório da fatia.
5. Rebaixar o risco de uma task durante a execução é proibido — é mudança de plano.
6. Pare sempre (em qualquer nível) se uma premissa do PLAN quebrar, surgir ambiguidade
   que mude comportamento, ou a task precisar tocar algo da lista de `alto` não previsto.
7. Ao fim de cada fatia, escreva o **relatório da fatia** (o que mudou e por quê, testes
   criados, destaque das tasks `medio`) e **siga para a próxima sem esperar resposta**.

Com tdd: false: não há pausa de testes; tasks `alto` pausam para mostrar o diff antes de seguir.

### Verificação (obrigatória antes de entregar)

1. Rode testes, lint e build/checagem de tipos — os que o projeto tiver.
2. Rode `/code-review` no diff e, se houve task `alto`, também `/security-review`. Corrija os
   problemas reais.
3. Se houve task `medio` ou `alto`, um **verificador independente** (sub-agente sem o contexto
   da conversa) recebe o PLAN e o diff. Para cada comportamento pedido, aponta o código e o
   teste que o provam, ou diz que falta. Em regra com condição ou limite, quebra o código de
   propósito, confirma que um teste falha e desfaz. Corrija o que faltar.
4. Só declare pronto com tudo verde. O que não pôde ser verificado é dito claramente.

### Relatório final

Resumo do que mudou em código e testes, resultado da verificação e o que merece sua
leitura (tasks `medio` e `alto`). Se houve task `medio` ou `alto`, termine oferecendo
em uma linha um **quiz** de 3-5 perguntas sobre o que foi construído (o quê, por quê,
alternativa, custo). Só rode se o usuário aceitar.

## Regras de PARE

- Fase 0 — falta contexto crítico -> pergunte antes de escrever.
- Fase 1 — passou de 8 tasks -> pare; recomende multi_file_workflow.
- Fase 1 — não consegue listar arquivos concretos de uma task -> explore o código antes.
- Execução — task `alto` sem testes aprovados -> não implemente.
- Execução — premissa quebrou ou apareceu algo de risco `alto` não previsto -> pare.

## Princípios

- **Uma aprovação, depois execução.** O usuário decide o plano; a execução só o
  interrompe onde o estrago possível é grande.
- **Verificação automática no lugar de pausa.** Testes, lint, build e revisão por agente
  seguram a qualidade de `baixo` e `medio`.
- **Texto que se explica sozinho.** Termo técnico com explicação, nome de código com
  contexto, problema-solução-porquê juntos.
- **Concretude dentro do limite.** 90 linhas forçam a escolher o essencial.
- **Se cresceu, troque de skill.**
