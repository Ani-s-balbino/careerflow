# Compatibilidade entre plataformas

Data da revisão: 05/12/2026. Os comandos abaixo vêm do material de referência do projeto e da documentação oficial citada no fim. As skills (`careerflow` e `careerflow-plan`) servem às quatro plataformas pelo padrão Agent Skills. O comportamento foi testado no Claude Code; nas outras três foi verificado só o instalador (veja `tests/TEST_RESULTS.md`). Confira a documentação da versão instalada antes de confiar nos comandos.

## Diretórios

| Plataforma | Pessoal (usuário) | Projeto | Testado |
|---|---|---|---|
| Claude Code | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` | Sim (Windows 11) |
| OpenAI Codex | `~/.agents/skills/<skill>/` | `.agents/skills/<skill>/` | Não |
| Gemini CLI | `~/.agents/skills/<skill>/` ou `~/.gemini/skills/<skill>/` | `.agents/skills/<skill>/` ou `.gemini/skills/<skill>/` | Não |
| GitHub Copilot (VS Code) | `~/.copilot/skills/<skill>/` | `.github/skills/<skill>/` | Não |

No Windows, `~` é `%USERPROFILE%` (por exemplo, `C:\Users\<seu-usuário>`).

**Gemini CLI:** `~/.agents/skills/` funciona como diretório interoperável. Não instale a mesma skill nos dois diretórios ao mesmo tempo, porque há regras de precedência. O instalador usa `~/.agents/skills/` por padrão (opção `-GeminiDir gemini` para o outro).

**Copilot:** vale para o GitHub Copilot em ambientes que suportam Agent Skills, principalmente o VS Code. Não significa que qualquer produto chamado Microsoft Copilot carregue a skill.

## Frontmatter

A CareerFlow usa só `name` e `description`, aceitos por todas as plataformas acima. Campos opcionais por plataforma:

| Campo | Efeito | Onde |
|---|---|---|
| `disable-model-invocation: true` | Só invocação manual (não é desativação total) | Claude Code, Copilot |
| `user-invocable: false` | Some do menu `/`, mas o modelo ainda pode usar | Claude Code, Copilot |
| os dois juntos | Desativada no Copilot | Copilot |

## Ativar, invocar, desativar, recarregar

### Claude Code
- Listar: `/skills`. Invocar: `/careerflow` (ou automático pela descrição).
- Desativar sem apagar: em `/skills`, selecionar a skill, `Space` até `off`, `Esc` para salvar. Estados: `on`, `name-only`, `user-invocable-only`, `off`.
- Recarregar: `/reload-skills` ou nova sessão.

### OpenAI Codex
- Listar: `/skills`. Invocar: `$careerflow` ou pelo menu.
- Desativar: em `~/.codex/config.toml`:
  ```toml
  [[skills.config]]
  name = "careerflow"
  enabled = false
  ```
  (ou `path = "<caminho absoluto do SKILL.md>"`). Reiniciar o Codex depois.

### Gemini CLI
- Listar: `/skills list` ou `gemini skills list`.
- Desativar e ativar: `/skills disable careerflow`, `/skills enable careerflow`.
- Recarregar: `/skills reload`.
- Instalar do GitHub (se a versão suportar): `gemini skills install https://github.com/Ani-s-balbino/careerflow.git --path skill/careerflow --scope user`.

### GitHub Copilot (VS Code)
- Invocar: no chat, `/` e escolher `careerflow`.
- Desativar: `user-invocable: false` e `disable-model-invocation: true` no frontmatter da cópia pessoal; abrir nova sessão.

## Documentação oficial

- Claude Code: https://code.claude.com/docs/en/skills
- Skill Creator: https://github.com/anthropics/skills/tree/main/skills/skill-creator
- OpenAI Codex: https://developers.openai.com/codex/skills
- Gemini CLI: https://geminicli.com/docs/cli/skills/
- VS Code / Copilot: https://code.visualstudio.com/docs/agent-customization/agent-skills
- Padrão Agent Skills: https://agentskills.io/
