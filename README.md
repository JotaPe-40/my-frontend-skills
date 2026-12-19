# My Frontend Skills

Um só lugar com as melhores skills de design e front-end para agentes de IA (Claude Code, Antigravity, Codex, Cursor, Gemini CLI e outros). Reúne skills de vários repositórios, com crédito e licença de cada autor, e as skills criadas por mim.

Agentes: leiam [`AGENTS.md`](AGENTS.md) antes de fazer qualquer front-end. A lista completa para máquina está em [`catalog.json`](catalog.json).

## Vou fazer… → use…

| Situação | Skills |
|---|---|
| Qualquer tela ou página nova | `frontend-design` + `impeccable` |
| Design tokens, CSS variables, escalas de tipografia/espaçamento e specs | `design-system` |
| Paletas, tipografia, estilos visuais e inteligência UI/UX multi-stack | `ui-ux-pro-max` |
| Identidade visual, logos, mockups, ícones SVG e imagens sociais (HTML→screenshot) | `design`, `brand`, `banner-design` |
| Apresentações estratégicas em HTML responsivo com Chart.js | `slides` |
| Arquitetura de componentes de produção, responsividade e estado | `frontend-ui-engineering` |
| Estilização com Tailwind CSS, shadcn/ui, Radix UI e dark mode | `ui-styling` |
| Micro-interações de alto acabamento (20 transições) e UX de conversão (19 padrões) | `high-craft-ui-ux` |
| Criticar ou auditar uma UI que já existe | `impeccable` (`critique`, `audit`) |
| Polir antes de entregar | `impeccable` (`polish`, `harden`), `break-ui` |
| Hover, press, popover, tooltip, detalhes que fazem a UI parecer boa | `emil-design-eng` |
| Visual e movimento no estilo Apple (springs, materiais, tipografia) | `apple-design` |
| Criar uma animação | `animate` |
| Revisar animações de um diff | `review-animations` |
| Auditar as animações do projeto inteiro | `improve-animations` |
| "O que poderia animar aqui?" | `find-animation-opportunities` |
| "Está animado demais / parece lento" | `remove-animations` |
| Vários elementos animando juntos (stagger, entrada de hero) | `choreograph` |
| Arrastar, deslizar, sheets, drawers | `gestures` |
| Animação travando / perdendo frames | `animation-performance` |
| Animação que pula ou não deixa clicar no meio | `interrupt-ui` |
| Não sei o nome do efeito que eu quero | `animation-vocabulary` |
| Site web que vai ser usado no celular / PWA | `mobile-native` |
| App React Native ou Expo | `animate-expo` |
| Projetar telas mobile com Sleek (React Native ou HTML) | `sleek-design-mobile-apps` |
| Escolher biblioteca de UI (toast, drawer, cmdk, gráficos, DnD) | `pick-ui-library` |
| Usar o Sonner (toasts) | `ask-sonner` |
| Ver como os melhores produtos resolvem um componente | `ui-research` |
| Comparar várias versões de um componente | `prototype` |
| Acessibilidade (teclado, leitor de tela, contraste, WCAG) | `accessibility` |
| Testar e depurar UI no navegador real (DOM, console, rede, Core Web Vitals) | `browser-testing-with-devtools` |
| Conteúdo que "pula" ao carregar (CLS) | `fix-layout-shift` |
| Fim da sessão: transformar correções em regras no DESIGN.md | `learn-taste` |

## Organização

```
AGENTS.md          a regra para qualquer agente
catalog.json       nome, área, quando usar, caminho, fonte e licença de cada skill
skills/
  _regra/                  pesquisar-skills-frontend
  direcao-visual/          frontend-design, impeccable, design-system, ui-ux-pro-max, design, brand, banner-design, slides
  acabamento/              emil-design-eng, apple-design, frontend-ui-engineering, ui-styling
  animacao/                animate, review-animations, improve-animations, ...
  mobile/                  mobile-native, animate-expo, sleek-design-mobile-apps
  pesquisa-e-bibliotecas/  ui-research, pick-ui-library, prototype, ask-sonner
  qualidade/               accessibility, break-ui, browser-testing-with-devtools, fix-layout-shift, learn-taste
  minhas/                  high-craft-ui-ux (skills criadas por mim)
licenses/          licenças e avisos das fontes
scripts/atualizar.sh  puxa versões novas das fontes para comparar
```

Cada skill de terceiros tem um `FONTE.md` com autor, link, commit e licença. O conteúdo das skills de terceiros não foi alterado.

## Como usar num projeto

- **Sem instalar:** o agente clona este repositório e lê o `SKILL.md` que precisa (é o que a regra em `AGENTS.md` manda fazer).
- **Instalar uma skill no Claude Code:** copie a pasta da skill para `.claude/skills/<nome>/` no projeto (ou `~/.claude/skills/` para todos os projetos).
- **Outros agentes:** copie para a pasta de skills do agente (por exemplo `.agents/skills/`) ou aponte o agente para este repositório.
- **Impeccable completo** (com detector e scripts): `npx impeccable install` na raiz do projeto.

## Adicionar uma skill

1. Coloque a pasta em `skills/<área>/<nome>/` com o `SKILL.md`.
2. Se for de terceiros: só entre se a licença permitir redistribuição (MIT, Apache 2.0 etc.). Adicione o `FONTE.md` e a licença em `licenses/`.
3. Verifique com o [NVIDIA SkillSpector](https://github.com/NVIDIA/SkillSpector) (`skillspector scan <pasta> --no-llm`).
4. Adicione uma linha na tabela "Vou fazer… → use…" e no `catalog.json`.

## Créditos

- [emilkowalski/skills](https://github.com/emilkowalski/skills), Emil Kowalski, MIT
- [pbakaus/impeccable](https://github.com/pbakaus/impeccable), Paul Bakaus, Apache 2.0 (ver `licenses/pbakaus-impeccable-NOTICE.md`)
- [anthropics/skills](https://github.com/anthropics/skills) (`frontend-design`), Anthropic, Apache 2.0
- [affaan-m/everything-claude-code](https://github.com/affaan-m/everything-claude-code) (`accessibility`), Affaan Mustafa, MIT
- [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) (`frontend-ui-engineering`, `browser-testing-with-devtools`), Addy Osmani, MIT
- [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) (`design-system`, `ui-ux-pro-max`, `design`, `brand`, `banner-design`, `slides`, `ui-styling`), nextlevelbuilder / claudekit, MIT / Apache-2.0
- [sleekdotdesign/agent-skills](https://github.com/sleekdotdesign/agent-skills) (`sleek-design-mobile-apps`), Sleek, MIT

O conteúdo próprio deste repositório (README, AGENTS.md, a regra e `skills/minhas/`) está sob a licença MIT em [`LICENSE`](LICENSE). As skills de terceiros continuam sob a licença original de cada uma.
