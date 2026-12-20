# myo-plan-skills

Skills pessoais para o [Claude Code](https://code.claude.com/docs/en/plugins): planejar uma feature, implementar com TDD, triar bugs, tocar cards do ClickUp, commitar no padrão e estudar conceitos.

O repositório é um marketplace (**`myo`**) com um único plugin (**`myo-plan-skills`**).

## Instalação

Funciona no **Claude Code** e no **Claude Desktop**:

```
/plugin marketplace add Myourkiu/myo-plan-skills
/plugin install myo-plan-skills@myo
```

Para atualizar depois:

```
/plugin marketplace update myo
```

## Como usar

As skills ficam com o prefixo do plugin, por exemplo `/myo-plan-skills:quick-plan`. A maioria também é acionada sozinha quando o pedido combina com ela ("faz um plano rápido para X", "me explica esse bug").

Quatro só rodam quando chamadas pelo nome: `simple-implementation`, `lesson`, `video-lesson` e `spaced-repetition`.

## Skills

### Planejar e implementar

| Skill | Para quê |
|-------|----------|
| `brainstorm-readme` | Debate e fecha um README da feature antes de qualquer plano ou código. |
| `quick-plan` | Plano leve de arquivo único (`PLAN.md`, até 8 tasks) para tarefas pequenas. |
| `multi_file_workflow` | Planejamento em três arquivos (`SPEC.md` → `PLAN.md` → `TASKS.md`) para entregas grandes. |
| `simple-implementation` | Implementa tasks pequenas: diagnóstico antes de codar, TDD estrito, aprovações humanas e commits locais. |
| `triage` | Investiga um card ou problema no código e explica causa, alcance, impacto e saídas. Só análise, não altera nada. |
| `commit-conversional-skill` | Impõe Conventional Commits em inglês, só título, um commit por responsabilidade. |

O caminho de sempre:

```
triage (se for um problema)  →  brainstorm-readme  →  quick-plan        →  simple-implementation
                                                   └→ multi_file_workflow
```

### Cards do ClickUp

| Skill | Para quê |
|-------|----------|
| `clickup-card` | Leva o card de stack do link até os PRs: lê o BLOCO do autor, cria as fases no card (pré-requisito vira fase, fase longa se subdivide), branch base opcional, contrato e handoff do front por comentário, status e comentários nas convenções do board. Precisa do conector do ClickUp. |

### Estudar

| Skill | Para quê |
|-------|----------|
| `study-note` | Nota de estudo em Markdown sobre um conceito, para quem nunca viu o assunto: diagramas SVG, quiz e flashcards em arquivos separados, revisada por um leitor leigo. Lê no Obsidian e no app de estudos. `--so-cartoes <nota>` cria só os flashcards de uma nota existente; `--html [pasta]` gera a versão em página única. |
| `lesson` | Aula visual em um único HTML, do problema real até o nome técnico. |
| `video-lesson` | Vídeo narrado e animado (~4 min) sobre um conceito, com página de capítulos. |
| `quiz` | Quiz socrático, uma pergunta com nota por vez, sobre um PR, código, doc ou conceito. |
| `spaced-repetition` | Revisão espaçada com perguntas novas a cada vez, agendada pelo FSRS (o agendador do Anki). |
| `arch-maps` | Mapas de arquitetura gerados por script e renderizados em PNG. |

## Requisitos

A maior parte das skills só precisa do Claude Code. As que rodam scripts pedem:

| Skill | Precisa de |
|-------|------------|
| `simple-implementation` | Node, para a guarda que protege os testes existentes (`test-guard.mjs`) |
| `video-lesson` | Python 3.10–3.12, Node 18+ e ffmpeg (a primeira vez roda `scripts/setup.sh`) |
| `spaced-repetition` | Python 3.10+ |
| `arch-maps` | Python 3 e Google Chrome |
| `study-note` | Python 3, para contar as palavras da nota (`contar.py`) |
| `clickup-card` | Conector do ClickUp ligado na sessão; Python 3 para anexar arquivos locais ao card |

## Skills de terceiros

`lesson`, `video-lesson`, `quiz`, `spaced-repetition` e `arch-maps` vêm do [ganeko-skills](https://github.com/YudiG12/ganeko-skills), de Yudi Ganeko (licença MIT; o `LICENSE` original está na pasta de cada uma). Aqui elas têm adaptações para rodar no Windows (Git Bash):

- `spaced-repetition`: caminho do ambiente Python, reinício do script e leitura/escrita em UTF-8.
- `arch-maps`: `render.sh` acha o Chrome e o Python por sistema e passa caminhos nativos ao Chrome.
- `video-lesson`: novo `scripts/env.sh` (Python por sistema, preferindo 3.10–3.12), `node_modules` ligado por junction, arquivos em UTF-8 e transcrição em CPU por padrão (`VIDEO_LESSON_DEVICE` troca).
- `lesson`: comando para abrir o HTML no Windows.

A `study-note` é própria deste repositório. Ela toma da `lesson` a ideia da escada (cenário, o que quebra, por quê, o nome, a correção) e do mapa no topo, e usa o `STYLE.md` dela para a aparência da versão em HTML.

## Estrutura

O repositório é ao mesmo tempo o marketplace e o plugin (na raiz):

```
myo-plan-skills/
├── .claude-plugin/
│   ├── marketplace.json          # catálogo do marketplace "myo"
│   └── plugin.json               # manifesto do plugin
└── skills/
    ├── brainstorm-readme/SKILL.md
    ├── quick-plan/SKILL.md
    ├── multi_file_workflow/SKILL.md
    ├── simple-implementation/    # SKILL.md + references/test-quality.md, scripts/test-guard.mjs, evals/
    ├── triage/SKILL.md
    ├── commit-conversional-skill/SKILL.md
    ├── clickup-card/             # SKILL.md + references/convencoes.md, scripts/upload_attachments.py
    ├── study-note/               # SKILL.md + MODELO, DIAGRAMAS, QUIZ, CARTOES, REVISOR, HTML, contar.py
    └── lesson/ · video-lesson/ · quiz/ · spaced-repetition/ · arch-maps/   # de ganeko-skills (MIT)
```

Cada skill é uma pasta com um `SKILL.md` (nome, descrição e instruções). Para adicionar uma, crie a pasta em `skills/` e suba a `version` em `plugin.json` e `marketplace.json`.
