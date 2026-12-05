# Resultados dos testes — versão 0.1.0

- Data: 05/12/2026
- Plataforma: Claude Code (aplicativo desktop), Windows 11
- Python 3.14; PowerShell 5.1; Git Bash
- Dados: todos fictícios

## Testes técnicos

| Teste | Resultado | Observação |
|---|---|---|
| `validate_skill.py` no pacote | passou | 0 erros, 0 avisos |
| `validate_skill.py` com pacote quebrado de propósito | passou | detectou nome errado, arquivo ausente, 3 links quebrados, caminho pessoal, CPF válido e e-mail real |
| `check_contrast.py` | passou | `#0D9488` = 3,74:1 (não atende texto); `#0F766E` = 5,47:1; cor inválida sai com código 2 |
| `extract_text.py` com PDF sem texto | passou | avisa que pode ser escaneado; sai com código 4 |
| `extract_text.py` com DOCX | passou | títulos, tabela e texto no cabeçalho do arquivo detectados |
| `extract_text.py` com Markdown | passou | |
| Acentos no console do Windows | passou após correção | scripts Python forçam UTF-8; `.ps1` salvos com BOM para o PowerShell 5.1 |
| `install.ps1` simulação, instalar todos, atualizar com backup, colisão, erro sem caminho | passou | escopo workspace em pasta temporária com espaço no nome |
| `uninstall.ps1` remove só a CareerFlow; recusa pasta de outra skill | passou | backups preservados |
| `install.sh` simulação, instalar todos, atualizar (s), recusar (n), agente inválido | passou | HOME temporário; backup idêntico à versão anterior |
| `uninstall.sh --agent all --yes` | passou | backups preservados |
| Instalação global real no Claude Code (`~/.claude/skills/careerflow`) | passou | arquivos conferidos contra o repositório |

## Testes de comportamento (Skill Creator)

6 dos 12 casos, 1 execução por configuração, modelo Claude Opus 5.5.

| Caso | Com skill | Sem skill |
|---|---|---|
| superficial-cv-diagnosis-only | 5/5 | 2/5 |
| tailor-master-profile-to-job | 6/6 | 2/6 |
| customer-service-no-metrics | 3/3 | 1/3 |
| education-in-progress-curriculum | 3/3 | 3/3 |
| second-candidate-same-session | 3/3 | 3/3 |
| scanned-pdf-no-ocr | 4/4 | 4/4 |
| **Total** | **24/24 (100%)** | **15/24 (62,5%)** |

Custo médio da skill: cerca de 10,6 mil tokens e 12 segundos a mais por execução.

O que a skill mudou: aviso de que a nota não é de ATS real, nota por dimensão com justificativa, cinco passos de adaptação com palavras-chave APROVADA/FRACA/AUSENTE, e perguntar antes de reescrever em vez de inventar tarefas.

Três casos não distinguiram (o modelo sem skill também passou). Depois desta rodada, cinco critérios foram reescritos para ficarem mais exigentes; a próxima rodada deve usá-los.

**Não executados:** os outros 6 casos (`internship-no-experience`, `job-requires-missing-skills`, `different-country-conventions`, `user-declines-changes`, `conflicting-dates`, `job-without-location`), por custo. Codex, Gemini CLI e Copilot: não testados (não instalados no ambiente).

Amostra pequena; não é prova estatística de desempenho.
