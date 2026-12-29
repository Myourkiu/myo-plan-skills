---
name: multi_file_workflow
description: Use quando o usuário quer criar um fluxo de planejamento multi-arquivo (SPEC.md → PLAN.md → TASKS.md) para uma feature/entrega. Impõe formato estrito por arquivo (SPEC ≤130 linhas, PLAN ≤190, TASKS ≤260 e ≤12 tasks com casos de teste explícitos), texto autoexplicativo (termo técnico explicado entre parênteses), um único gate de aprovação dos três arquivos, risco em três níveis por task (só `alto` pausa antes do código), ordem TDD e verificação automática antes de entregar. Acionar quando o usuário disser "fluxo de planejamento", "crie SPEC/PLAN/TASKS para X", "/multi_file_workflow", ou similar.
---

# Multi-File Workflow Skill

Cria **SPEC.md → PLAN.md → TASKS.md** em sequência, pede **uma** aprovação do conjunto e
executa até o fim, parando só onde o risco é alto ou algo quebra.

## Argumentos

- `tdd: true|false` — **Default: `true`**. Com `true`, o TASKS.md leva o bloco "Ordem de
  execução" e os testes são escritos antes do código.
- `tdd: false`: **modo não suportado**. Pare, avise, e pergunte se segue como `tdd: true`
  ou aborta. Não improvise.

## Idioma

Respeita o idioma do projeto. Se não for óbvio pelo CLAUDE.md/README, pergunte na Fase 0.

## Clareza do texto (vale para os três arquivos e para tudo que for dito no chat)

Cada arquivo precisa ser entendido **sozinho**, por alguém que conhece o projeto mas não
acompanhou a conversa. Regras:

- **Termo técnico é bem-vindo, mas explicado.** Na primeira vez que aparece em cada
  arquivo, vem com explicação curta entre parênteses (até ~12 palavras). Ex.:
  "idempotência (repetir a mesma chamada não muda o resultado)". Siglas idem.
- **Nome de código nunca aparece solto.** Classe, função, arquivo, tabela, endpoint ou
  flag: na primeira vez, diga o que é e o que faz. Ex.: "`ImportJobHandler` (classe que
  processa o CSV enviado pelo usuário)".
- **Trecho de código citado** vem com uma frase dizendo o que ele faz e por que importa.
- **Problema, solução e porquê sempre juntos.** Nada de "conforme discutido" ou "ver
  conversa". Referenciar outro arquivo do trio é permitido (ex.: "atende o critério C3 da
  SPEC"), desde que a frase faça sentido sem abri-lo.
- **Frases curtas e palavras comuns.** Explique uma vez por arquivo, não repita.
- **Teste do leitor avulso** (auto-revisão antes de apresentar): lendo só este arquivo,
  dá para entender o problema, a solução e o porquê, sem perguntar o que é um termo?

As explicações contam no limite de linhas. Se estourar, corte conteúdo secundário, nunca
a explicação.

---

## Fluxo

Fase 0 (contexto) → Fase 1 (SPEC) → Fase 2 (PLAN) → Fase 3 (TASKS) → **Gate único**
→ Execução por fatia (pausa só em task `alto`) → Verificação → Relatório final

As Fases 1-3 são escritas em sequência, **sem pausa entre elas**. Só pare antes do gate
se houver pergunta que muda comportamento ou um STOP da tabela no fim.

### Fase 0 — Contexto

Leia o material-fonte (README do brainstorm, card, plano antigo, conversa) e o código.
**Não repergunte o que o material já responde.** O que faltar, pergunte numa única
mensagem (use `AskUserQuestion` quando houver opções discretas com trade-offs):

1. Onde os 3 arquivos vão ser criados.
2. O problema, o que está fora de escopo e as restrições já conhecidas.
3. Contexto técnico a fixar: stack/libs decididas, convenções obrigatórias, decisões herdadas.

Se nada falta, siga direto. Se falta contexto crítico do problema, **PARE** e pergunte.

---

### Fase 1 — SPEC.md (máximo 130 linhas)

Seções obrigatórias:

- **Problema** — 2-4 frases: o que falta, quem sente e por que importa.
- **Critérios de aceite** numerados (C1, C2, ...) em `dado/quando/então`. Cada um é
  comportamento observável, com entrada e saída específicas, passível de virar teste.
- **Em escopo** / **Fora de escopo**
- **Restrições não-negociáveis**
- **Perguntas em aberto**

Proibido na SPEC: stack, biblioteca, framework, algoritmo; schema de banco, endpoint,
payload; pseudo-código; estimativa, fase, task. Se for tentado a escrever "vamos usar X",
corte: isso é do PLAN.

Critérios vagos ("deve ser rápido", "seguro", "escalável") são proibidos: reescreva em
comportamento testável ou mova para "Restrições não-negociáveis".

**Varredura de requisitos implícitos** — antes de fechar a SPEC, passe por cada item:
entrada inválida e limites · falha parcial ou longa do que está em volta, e quem fica
sabendo · repetição da mesma chamada · concorrência e ordem · permissão e isolamento (outro
usuário, filial, cliente ou aparelho) · expiração, exclusão e dado antigo · registro em log.
Cada um vira critério de aceite ou entra numa linha única "Não se aplica: item (motivo)".
Não invente requisito para preencher a lista nem saia do escopo.

**Perguntas em aberto que mudam um critério:** pergunte todas juntas, uma vez, antes de
seguir para o PLAN. Cada resposta vira critério ou restrição e sai da lista. Perguntas
que não mudam comportamento ficam na lista com a suposição adotada, para o gate.

---

### Fase 2 — PLAN.md (máximo 190 linhas)

Seções obrigatórias:

- **Abordagem técnica em alto nível**
- **Decisões arquiteturais**, cada uma com justificativa (1-3 frases) e **o critério da
  SPEC que ela atende**. Cobrir, quando aplicáveis: autenticação, hashing, formato dos
  endpoints, padronização de erros.
- **Trade-offs considerados** — a alternativa descartada e por quê.
- **Riscos técnicos identificados**
- **Comportamento externo** — tabela do que o plano supõe de cada sistema do outro lado
  (rota, campo, formato, cabeçalho, limite) e como foi conferido: código, resposta real,
  documentação ou `suposto`. O que ficar `suposto` é conferido antes da task que depende dele.
- **Dependências externas** (sinalize licença se o projeto tiver regra sobre lib paga)
- **Estratégia de teste** — por critério/bloco da SPEC, qual nível (unit / integration /
  e2e) e por quê.
- **Pontos onde teste é caro/inviável** e como serão verificados.
- **Verificação automática** — comandos de teste, lint (checagem automática de estilo e
  erros comuns) e build/checagem de tipos do projeto.
- **Áreas que ainda precisam de exploração antes de virar task**

Proibido no PLAN: lista de tasks; pseudo-código ou implementação; copiar a SPEC (referencie).

PARE na Fase 2 se uma decisão técnica **invalidar algo da SPEC**, ou se a SPEC tiver
ambiguidade que afete decisão técnica ou estratégia de teste.

---

### Fase 3 — TASKS.md (máximo 260 linhas, máximo 12 tasks)

#### Cabeçalho (quando `tdd: true`)

```
## Ordem de execução (regra do projeto)

Cada task tem `risco: baixo | medio | alto`, aprovado junto com este arquivo.
As tasks são agrupadas em fatias verticais (cada fatia entrega um comportamento ponta a ponta).

1. Escrever os testes a partir dos casos listados na task.
2. `alto` → mostrar os testes e esperar o "ok" antes de implementar (tasks `alto` da mesma
   fatia numa pausa só). `medio` e `baixo` → seguir direto.
3. Implementar até os testes passarem.
4. Nunca apagar, pular ou afrouxar um teste para fazê-lo passar. Teste que parece errado:
   em `alto`, parar e sinalizar; em `medio`/`baixo`, corrigir e registrar o motivo no relatório.
5. Rebaixar o risco de uma task durante a execução é proibido — é mudança de plano.
6. Parar sempre se uma premissa do PLAN/SPEC quebrar, surgir ambiguidade que mude
   comportamento, ou a task precisar tocar algo de risco `alto` não previsto.
7. Ao fim de cada fatia, escrever o relatório da fatia e seguir sem esperar resposta.
```

#### Níveis de risco

| Nível | Quando | O que acontece na execução |
|---|---|---|
| `alto` | Toca contrato público / API usada por terceiros; migração ou escrita destrutiva de dados; autenticação, autorização, segredos, permissão; dinheiro / cobrança / saldo / repasse; infraestrutura; operação irreversível | **Pausa antes do código:** mostra os testes e espera o "ok" |
| `medio` | Muda comportamento visível, cria regra de negócio, mexe em área nova ou em vários módulos, ou o "como" ainda tem dúvida | Segue sem parar; testes e diff vão destacados no relatório da fatia |
| `baixo` | Localizada, mecânica, bem entendida e **com teste cobrindo o fluxo** | Segue sem parar; aparece resumida no relatório |

- O que conta é o tamanho do estrago possível e se dá para desfazer, não o tamanho da entrega.
- **Na dúvida, `medio`.** `alto` é só para o que toca a lista; incerteza sozinha é `medio`.
- `baixo` sem teste cobrindo o fluxo vira `medio`.

#### Cada task contém

- **ID** (`T01`, ...) e **nome curto**
- **`risco`** com motivo de ≤1 linha
- **Contexto** — 1-2 frases: o que esta task resolve e qual critério da SPEC ela atende.
  É o que permite ler a task sozinha.
- **Arquivos tocados** — código e teste separados, cada um com o que é em poucas palavras
- **Entrada esperada** — estado prévio + dependência de outras tasks
- **Saída esperada** — o que existe quando a task termina
- **Casos de teste** — pelo menos caminho feliz + um caso de erro + um edge case (caso
  de borda), no formato `(entrada → saída esperada)`. Sem código de teste. Mock (resposta
  simulada) de outro sistema copia uma resposta real ou o código que a gera.
- **Abuso** (só em `alto`) — até 3 linhas: quem abusaria disto, como, e o que impede. Vira
  pelo menos um caso de teste.
- **Nível de teste** conforme o PLAN
- Implementável (teste + código) em <2h e com até ~500 linhas de lógica

#### Estrutura do arquivo

- Tasks na ordem de execução, **agrupadas em fatias verticais**
- **Dependências entre tasks**
- **Suposições adicionais que precisei fazer**
- **Pontas soltas**

Proibido nas tasks: código (inclusive de teste); a justificativa longa do "por quê" (fica
no PLAN — a task leva só a frase de Contexto).

PARE na Fase 3 se passar de **12 tasks** (recomende dividir em duas entregas) ou se um gap
entre SPEC e PLAN impedir casos de teste claros.

---

### Gate único — aprovação do conjunto

1. Apresente um resumo curto: problema, abordagem, principais decisões e a tabela de
   tasks (ID · nome · risco · fatia). Aponte os caminhos dos três arquivos.
2. Destaque o que mais merece atenção: tasks `alto`, suposições adotadas, tasks no
   limite de 2h, perguntas em aberto que ficaram.
3. Ajustes pedidos são aplicados nos arquivos afetados e o resumo é reapresentado.
4. Aprovado o conjunto, a classificação de risco está aprovada: `baixo` e `medio` rodam
   sem nova pausa. **Não comece a execução sem o "ok".**

### Execução

**Card de board:** se a tarefa vem de um card e a sessão tem uma skill ou plugin de board,
o card acompanha a execução pelo fluxo dele, sem esperar pedido: no início da execução e
na entrega, faça o que esse fluxo manda. Sem fluxo de board carregado, não mexa no card.

Siga a "Ordem de execução" do TASKS.md, fatia por fatia. O **relatório da fatia** diz o
que mudou e por quê, os testes criados, e destaca as tasks `medio`. Não espera resposta.

### Verificação (obrigatória antes de entregar)

1. Rode os comandos da seção "Verificação automática" do PLAN.
2. Rode `/code-review` no diff e, se houve task `alto`, também `/security-review`. Corrija os
   problemas reais.
3. **Verificador independente:** um sub-agente sem o contexto da conversa recebe SPEC, PLAN,
   TASKS e o diff. Para cada critério e cada comportamento pedido no PLAN e nas TASKS, ele
   aponta o código e o teste que o provam, ou diz que falta. Em regra com condição ou limite,
   quebra o código de propósito, confirma que um teste falha e desfaz. Corrija o que faltar.
4. Só declare pronto com tudo verde. O que não pôde ser verificado é dito claramente.

### Relatório final

Resumo do que foi entregue por critério da SPEC, resultado da verificação e o que merece
sua leitura (tasks `medio` e `alto`). Termine oferecendo em uma linha um **quiz** de 3-5
perguntas sobre o que foi construído (o quê, por quê, alternativa, custo). Só rode se o
usuário aceitar.

---

## STOP signals consolidados

| Momento | Condição | Ação |
|---|---|---|
| Fase 0 | Falta contexto crítico do problema | Pergunte, tudo de uma vez |
| Fase 1 | Pergunta em aberto que muda um critério | Pergunte todas juntas antes do PLAN |
| Fase 2 | Decisão técnica invalida algo da SPEC | Pare e sinalize |
| Fase 2 | Ambiguidade da SPEC que afeta técnica ou teste | Pergunte |
| Fase 3 | >12 tasks | Pare; recomende dividir em duas entregas |
| Fase 3 | Gap SPEC/PLAN impede caso de teste claro | Pergunte |
| Execução | Task `alto` sem testes aprovados | Não implemente |
| Execução | Task depende de comportamento externo ainda `suposto` | Confira antes |
| Execução | Premissa quebrou ou surgiu algo `alto` não previsto | Pare e sinalize |
| Execução | Tentação de rebaixar risco ou afrouxar teste | Proibido |

## Princípios

- **Uma aprovação, depois execução.** O usuário decide o conjunto SPEC+PLAN+TASKS; a
  execução só o interrompe onde o estrago possível é grande.
- **Verificação automática no lugar de pausa.** Testes, lint, build e revisão por agente
  seguram a qualidade de `baixo` e `medio`.
- **Texto que se explica sozinho.** Termo técnico com explicação, nome de código com
  contexto, problema-solução-porquê juntos.
- **Formato vence prolixidade.** Os limites (130 / 190 / 260) forçam a escolher o essencial.
- **Respostas viram conteúdo.** Cada resposta do usuário vira critério, restrição ou decisão.
- **Risco travado no gate.** O agente segue a classificação aprovada; não a reabre.

## Racionalizações proibidas

| Desculpa | Realidade |
|---|---|
| "É só um rename, marco `baixo`" | O critério é o estrago possível. Rename em contrato público é `alto`. |
| "Essa task `alto` parece localizada, sigo sem pausa" | Contrato, dado, dinheiro e permissão pausam sempre. |
| "O teste está atrapalhando, removo" | Teste só muda com motivo registrado; em `alto`, com aprovação. |
| "Explicar o termo gasta linha" | A explicação fica; corte conteúdo secundário. |
| "Pulo o `/code-review`, os testes passaram" | A revisão é o que substitui a pausa humana em `baixo` e `medio`. |
