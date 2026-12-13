# myo-plan-skills

Skills pessoais de planejamento, debate de feature e commit para o [Claude Code](https://code.claude.com/docs/en/plugins) — distribuídas como plugin via marketplace.

Contém o plugin **`myo-plan-skills`** (publicado no marketplace **`myo`**).

## Skills incluídas

| Skill | Para quê |
|-------|----------|
| `brainstorm-readme` | Debater e convergir um README antes de qualquer plano ou código. |
| `quick-plan` | Plano leve de arquivo único (PLAN.md) para tarefas pequenas. |
| `multi_file_workflow` | Fluxo de planejamento multi-arquivo (SPEC → PLAN → TASKS). |
| `simple-implementation` | Implementa tasks pequenas com diagnóstico, TDD estrito e gates humanos. |
| `commit-conversional-skill` | Impõe Conventional Commits (inglês, só título). |
| `clickup-card` | Leva o card de stack do ClickUp do link aos PRs: lê o BLOCO do autor, cria as fases no card de stack (pré-requisito vira fase, fase longa se subdivide), branch base opcional, contrato e handoff do front por comentário, status e comentários nas convenções do board. |
| `study-note` | Nota de estudo em Markdown sobre um conceito, para quem nunca viu o assunto: diagramas SVG anexos, quiz e baralho de flashcards em arquivos separados, e revisão de leitor leigo. Com `--so-cartoes <nota>`, cria só os flashcards de uma nota que já existe. Lê no Obsidian e no app de estudos. Com `--html [pasta]`, gera a versão em página única. |
| `lesson` | Aula visual em um único HTML sobre um conceito, do problema real até o nome técnico. |
| `video-lesson` | Vídeo narrado e animado sobre um conceito, com página de capítulos. Precisa de Python 3.10–3.12, Node 18+ e ffmpeg. |
| `quiz` | Quiz socrático (uma pergunta com nota por vez) sobre um PR, código, doc ou conceito. |
| `spaced-repetition` | Revisão espaçada com perguntas novas a cada vez, agendada pelo FSRS (o agendador do Anki). Precisa de Python 3.10+. |
| `arch-maps` | Mapas de arquitetura gerados por script e renderizados em PNG. Precisa de Python 3 e Google Chrome. |

## Skills de terceiros

`lesson`, `video-lesson`, `quiz`, `spaced-repetition` e `arch-maps` vêm do [ganeko-skills](https://github.com/YudiG12/ganeko-skills), de Yudi Ganeko (licença MIT; o arquivo `LICENSE` original está na pasta de cada uma). Aqui elas têm adaptações para rodar no Windows (Git Bash):

- `spaced-repetition`: caminho do ambiente Python, reinício do script e leitura/escrita em UTF-8.
- `arch-maps`: `render.sh` acha o Chrome e o Python por sistema e passa caminhos nativos ao Chrome.
- `video-lesson`: novo `scripts/env.sh` (Python por sistema, preferindo 3.10–3.12), `node_modules` ligado por junction, arquivos em UTF-8 e transcrição em CPU por padrão (`VIDEO_LESSON_DEVICE` troca).
- `lesson`: comando para abrir o HTML no Windows.

A `study-note` é própria deste repositório. Ela toma da `lesson` a ideia da escada (cenário, o que quebra, por quê, o nome, a correção) e do mapa no topo, e usa o `STYLE.md` dela para a aparência da versão em HTML.

## Instalação

Funciona no **Claude Code** e no **Claude Desktop**:

```
/plugin marketplace add Myourkiu/myo-plan-skills
/plugin install myo-plan-skills@myo
```

Depois de instalado, as skills ficam disponíveis com o namespace do plugin, por exemplo:
`myo-plan-skills:quick-plan`.

## Atualizar

```
/plugin marketplace update myo
```

## Estrutura

O repo é, ao mesmo tempo, o **marketplace** e o **plugin** (na raiz):

```
myo-plan-skills/
├── .claude-plugin/
│   ├── marketplace.json          # catálogo do marketplace "myo"
│   └── plugin.json               # manifesto do plugin (servido via source url)
└── skills/
    ├── brainstorm-readme/SKILL.md
    ├── clickup-card/
    │   ├── SKILL.md
    │   ├── references/convencoes.md
    │   └── scripts/upload_attachments.py
    ├── commit-conversional-skill/SKILL.md
    ├── multi_file_workflow/SKILL.md
    ├── quick-plan/SKILL.md
    ├── simple-implementation/SKILL.md
    ├── study-note/                   # SKILL.md + MODELO, DIAGRAMAS, QUIZ, CARTOES, REVISOR, HTML, contar.py
    └── lesson/ · video-lesson/ · quiz/ · spaced-repetition/ · arch-maps/   # de ganeko-skills (MIT)
```
