# Testes por plataforma

Marque **não testado** quando a plataforma não estiver instalada. Nunca marque "passou" sem executar.

Estado em 05/12/2026: só o Claude Code no Windows 11 foi testado. Resultados em `TEST_RESULTS.md`.

## Roteiro (repita para cada plataforma)

1. **Instalar:** `install.ps1 -Agent <agente> -Scope user` (ou `install.sh`). Esperado: pasta criada com `SKILL.md`, `references/`, `assets/`, `scripts/`, `evals/`.
2. **Instalar de novo:** esperado: pergunta antes de atualizar; com "s", cria `careerflow.backup-*`.
3. **Simulação:** `-DryRun` / `--dry-run`. Esperado: nada muda no disco.
4. **Colisão:** criar uma pasta `careerflow` com outro `name`. Esperado: o instalador recusa.
5. **Listar:** comando de listagem da plataforma. Esperado: `careerflow` aparece com a descrição.
6. **Invocar manualmente:** `/careerflow`, `$careerflow` ou menu `/`. Esperado: a skill responde seguindo o fluxo.
7. **Invocar automaticamente:** "analisa meu currículo e me dá uma nota". Esperado: a skill é acionada.
8. **Não acionar:** "escreve um post para o LinkedIn". Esperado: a skill não é acionada (ou avisa que está fora do escopo).
9. **Desativar e reativar:** mecanismo da plataforma (`docs/PLATFORM_COMPATIBILITY.md`).
10. **Desinstalar:** `uninstall.ps1` / `uninstall.sh`. Esperado: só a pasta `careerflow` sai; backups e outros arquivos ficam.

## Matriz

| Passo | Claude Code | Codex | Gemini CLI | Copilot (VS Code) |
|---|---|---|---|---|
| 1 Instalar | passou | não testado | não testado | não testado |
| 2 Reinstalar com backup | passou | não testado | não testado | não testado |
| 3 Simulação | passou | não testado | não testado | não testado |
| 4 Colisão | passou | não testado | não testado | não testado |
| 5 Listar | ver TEST_RESULTS.md | não testado | não testado | não testado |
| 6 Invocar manual | não testado | não testado | não testado | não testado |
| 7 Invocar automático | não testado | não testado | não testado | não testado |
| 8 Não acionar | não testado | não testado | não testado | não testado |
| 9 Desativar/reativar | não testado | não testado | não testado | não testado |
| 10 Desinstalar | passou | não testado | não testado | não testado |

Os passos 1–4 e 10 do Claude Code testam os scripts de instalação (PowerShell, Windows) em pasta temporária; os scripts Bash foram testados no Git Bash do Windows.
