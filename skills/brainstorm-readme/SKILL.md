---
name: brainstorm-readme
description: Use no início de uma feature para debater e convergir um README antes de qualquer plano ou código — criar um README novo ou discutir/refinar um existente. Só debate quando há dúvida real (perguntas agrupadas numa rodada, abordagens só quando existe bifurcação), escreve um README autoexplicativo de até 120 linhas no idioma do projeto, e pede UMA aprovação que cobre o README e a rota de plano (quick-plan para entrega pequena/incerta, multi_file_workflow para grande). Acionar com "brainstorm", "debater README", "criar/refinar README para X", "/brainstorm-readme", ou ao iniciar uma feature.
---

# Brainstorm de README

Transforma uma ideia (ou um README existente) num **README aprovado**. Não produz plano
nem código — termina dimensionando a entrega e passando o bastão para `quick-plan` ou
`multi_file_workflow`.

<HARD-GATE>
NÃO escreva código nem invoque skill de planejamento antes de o usuário aprovar o README.
É uma aprovação só, que cobre o README e a rota de plano.
</HARD-GATE>

## Idioma

Respeita o idioma do projeto. Se não for óbvio pelo CLAUDE.md/README, pergunte.

## Clareza do texto (vale para o README e para tudo que for dito no chat)

O README precisa ser entendido **sozinho**, por alguém que conhece o projeto mas não
acompanhou a conversa. Regras:

- **Termo técnico é bem-vindo, mas explicado.** Na primeira vez que aparece, vem com
  explicação curta entre parênteses (até ~12 palavras). Ex.: "webhook (aviso que outro
  sistema envia quando algo acontece)". Siglas idem.
- **Nome de código nunca aparece solto.** Classe, função, arquivo, tabela, endpoint ou
  flag: na primeira vez, diga o que é e o que faz.
- **Trecho de código citado** vem com uma frase dizendo o que ele faz e por que importa.
- **Problema, solução e porquê sempre juntos.** Nada de "conforme discutido" ou "ver
  conversa": o que foi decidido é reescrito no README.
- **Frases curtas e palavras comuns.** Explique uma vez, não repita.
- **Teste do leitor avulso** (auto-revisão antes de apresentar): lendo só o README, dá
  para entender o problema, a solução e o porquê, sem perguntar o que é um termo?

As explicações contam no limite de linhas. Se estourar, corte conteúdo secundário, nunca
a explicação.

## Fluxo

Fase 0 (contexto) → Fase 1 (perguntas, só se preciso) → Fase 2 (abordagens, só se há
bifurcação) → Fase 3 (README) → **Gate terminal** (aprovação única + handoff)

### Fase 0 — Contexto

1. Explore o estado atual: arquivos, docs, commits recentes. Se já existe README, leia-o.
2. Descubra sozinho o que der: README novo ou existente, e onde ele mora (siga a
   convenção do projeto, ex.: `plans/<tema>/README.md`).
3. **Cheque escopo:** se a ideia junta subsistemas independentes (ex.: "chat + billing +
   analytics"), sinalize e ajude a quebrar; brainstorme só o primeiro.
4. **Decida se há debate a fazer.** Se problema, comportamento esperado e escopo já estão
   claros no pedido e no código, pule as Fases 1 e 2 e escreva o README direto.

### Fase 1 — Perguntas (só o que falta)

- **Uma rodada só**, com tudo junto: até 4 perguntas, via `AskUserQuestion`, com opções
  e a recomendada primeiro.
- Pergunte apenas o que muda o README: propósito, restrições, critério de sucesso.
  O que tem resposta padrão sensata, decida e registre como suposição.
- Segunda rodada só se uma resposta abrir dúvida que muda o comportamento.

### Fase 2 — Abordagens (só quando existe bifurcação)

- Se há caminhos de produto realmente diferentes, proponha 2-3 com trade-offs e a
  recomendada primeiro — de preferência dentro da mesma rodada de perguntas.
- Se só existe um caminho razoável, declare-o no README com o porquê e siga.
- **Fique no nível de produto/comportamento.** Schema de banco, endpoint, payload e lib
  específica NÃO entram no README; são decisão do PLAN.

### Fase 3 — README (máximo 120 linhas)

Conteúdo, em prosa, escalado à complexidade:

- **Problema / contexto** — o que falta, quem sente e por que importa.
- **Comportamento esperado** — em termos de produto/usuário (não `dado/quando/então`;
  isso é da SPEC).
- **Em escopo / Fora de escopo.**
- **Decisões de produto** e a abordagem escolhida, cada uma com o porquê.
- **Suposições adotadas** — o que foi decidido sem perguntar.
- **Perguntas em aberto.**

Condução:

1. Escreva o README inteiro no caminho definido, no idioma do projeto. Sem "ok até aqui?"
   por seção.
2. **Auto-revisão** (corrija antes de mostrar): teste do leitor avulso, placeholders/TBD,
   seções contraditórias, ambiguidade (escolha uma leitura), escopo (cabe numa entrega?),
   YAGNI (corte o que não é necessário agora).

### Gate terminal — aprovação única + handoff

Numa única mensagem, apresente:

1. O caminho do README e um resumo de 3-5 linhas (problema, comportamento, o que ficou fora).
2. As **suposições adotadas** e as perguntas em aberto.
3. A **estimativa e a rota**: nº aproximado de tasks, áreas/serviços tocados, se há
   decisão de arquitetura — e a skill recomendada:

| Sinal | Rota |
|---|---|
| Uma área/serviço, sem decisão de arquitetura, ≤ ~8 tasks, escopo bem delimitado | **`quick-plan`** |
| Vários serviços/subsistemas, decisões de arquitetura, muitos fluxos, > 8 tasks | **`multi_file_workflow`** |
| Incerteza sobre o tamanho | **`quick-plan`** (ele escala sozinho ao passar de 8 tasks) |

Espere o "ok". Ajustes voltam para o README e a mensagem é reapresentada. O usuário pode
trocar a rota.

Com a aprovação, invoque a skill escolhida **passando o caminho do README como
material-fonte**. Ela não deve reperguntar o que o README já responde.

**Commit (opcional):** só se o usuário pedir, com a `commit-conversional-skill`.

## Regras de PARE

- Fase 0 — ideia abrange múltiplos subsistemas → ajude a decompor antes.
- Qualquer fase — tentação de implementar/planejar antes do README aprovado → pare (HARD-GATE).
- Gate terminal — não consegue estimar o tamanho → rota `quick-plan`.

## Princípios

- **Debate só onde há dúvida.** Pedido claro vira README direto; pergunta é agrupada.
- **Uma aprovação.** README e rota são aprovados juntos; nada de "ok" por seção.
- **README é produto, não técnica.** Schema/endpoint/lib ficam pro PLAN.
- **Texto que se explica sozinho.** Termo técnico com explicação, nome de código com
  contexto, problema-solução-porquê juntos, dentro de 120 linhas.
- **Suposição visível.** O que foi decidido sem perguntar aparece no README e no gate.
- **Na dúvida, quick-plan.**
- **YAGNI** (não construa o que ainda não é necessário).
