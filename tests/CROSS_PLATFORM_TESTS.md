# Testes por plataforma

Marque **não testado** quando a plataforma não estiver instalada. Nunca marque "passou" sem executar.

Estado em 05/12/2026: o comportamento das skills foi testado no Claude Code (Windows 11). Para Codex, Gemini CLI e Copilot foi verificado só o instalador (a pasta certa é criada). Os passos de listar, invocar e desativar exigem o agente instalado e estão abertos para quem puder rodá-los; as skills seguem o padrão Agent Skills, então não se espera diferença, mas isso não foi medido. Resultados em `TEST_RESULTS.md`.

## Roteiro (repita para cada plataforma)

1. **Instalar:** `install.ps1 -Agent <agente> -Scope user` (ou `install.sh`). Esperado: as pastas `careerflow` e `careerflow-plan` criadas, cada uma com `SKILL.md` e `references/`.
2. **Instalar de novo:** esperado: pergunta antes de atualizar; com "s", cria `<skill>.backup-*`.
3. **Simulação:** `-DryRun` / `--dry-run`. Esperado: nada muda no disco.
4. **Colisão:** criar uma pasta `careerflow` ou `careerflow-plan` com outro `name`. Esperado: o instalador recusa.
5. **Listar:** comando de listagem da plataforma. Esperado: `careerflow` e `careerflow-plan` aparecem com a descrição.
6. **Invocar manualmente:** `/careerflow`, `$careerflow` ou menu `/`. Esperado: a skill responde seguindo o fluxo.
7. **Invocar automaticamente:** "analisa meu currículo e me dá uma nota". Esperado: a skill é acionada.
8. **Não acionar:** "escreve um post para o LinkedIn". Esperado: a skill não é acionada (ou avisa que está fora do escopo).
9. **Desativar e reativar:** mecanismo da plataforma (`docs/PLATFORM_COMPATIBILITY.md`).
10. **Desinstalar:** `uninstall.ps1` / `uninstall.sh`. Esperado: só as pastas das skills do projeto saem; backups e outros arquivos ficam.

## Matriz

| Passo | Claude Code | Codex | Gemini CLI | Copilot (VS Code) |
|---|---|---|---|---|
| 1 Instalar | passou | passou (pasta de destino, sem o agente) | passou (idem) | passou (idem) |
| 2 Reinstalar com backup | passou | passou (pasta de destino) | passou (idem) | passou (idem) |
| 3 Simulação | passou | passou | passou | passou |
| 4 Colisão | passou | passou | passou | passou (testado no destino do Copilot) |
| 5 Listar | ver TEST_RESULTS.md | não testado | não testado | não testado |
| 6 Invocar manual | não testado | não testado | não testado | não testado |
| 7 Invocar automático | não testado | não testado | não testado | não testado |
| 8 Não acionar | não testado | não testado | não testado | não testado |
| 9 Desativar/reativar | não testado | não testado | não testado | não testado |
| 10 Desinstalar | passou | passou (pasta de destino) | passou (idem) | passou (idem) |

Nas colunas de Codex, Gemini e Copilot, "passou" significa que o instalador criou, atualizou e removeu as pastas no destino documentado, em pasta temporária, sem o agente instalado. Os scripts Bash foram testados no Git Bash do Windows.
