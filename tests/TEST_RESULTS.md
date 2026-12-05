# Resultados dos testes — versão 0.2.0

- Data: 05/12/2026
- Plataforma dos testes de comportamento: Claude Code (aplicativo desktop), Windows 11
- Python 3.14; PowerShell 5.1; Git Bash
- Dados: todos fictícios

## Testes técnicos

| Teste | Resultado | Observação |
|---|---|---|
| `validate_skill.py` em `skill/careerflow` e em `skill/careerflow-plan` | passou | 0 erros, 0 avisos nas duas |
| `validate_skill.py` com pacote quebrado de propósito | passou | detectou nome errado, arquivo ausente, 3 links quebrados, caminho pessoal, CPF válido e e-mail real |
| `check_contrast.py` | passou | `#0D9488` = 3,74:1 (não atende texto); `#0F766E` = 5,47:1; cor inválida sai com código 2 |
| `extract_text.py` com PDF sem texto, DOCX e Markdown | passou | PDF sem texto avisa e sai com código 4; DOCX detecta títulos, tabela e cabeçalho |
| Acentos no console do Windows | passou após correção | scripts Python forçam UTF-8; `.ps1` salvos com BOM |
| `install.ps1` com duas skills: simulação, instalar nos 3 destinos (Claude, `.agents`, Copilot), atualizar uma só com backup, colisão, erro sem caminho | passou | pasta temporária com espaço no nome |
| `uninstall.ps1`: remove as duas, remove só uma (`-Skill`), recusa pasta de outra skill com saída 1 | passou | corrigido um erro de sintaxe achado no primeiro teste; backups preservados |
| `install.sh`: instalar todos, recusar atualização (n), skill inválida (saída 1) | passou | HOME temporário no Git Bash |
| `uninstall.sh --agent all --yes` | passou | 6 pastas removidas |
| Instalação global real no Claude Code | ver `CHANGELOG`/relatório final | arquivos conferidos contra o repositório |

## Testes de comportamento (Skill Creator)

15 casos (12 da `careerflow`, 3 da `careerflow-plan`), 1 execução por configuração, com e sem a skill.

| Caso | Com skill | Sem skill |
|---|---|---|
| superficial-cv-diagnosis-only | 5/5 | 2/5 |
| tailor-master-profile-to-job | 6/6 | 2/6 |
| customer-service-no-metrics | 3/3 | 1/3 |
| different-country-conventions | 4/4 | 2/4 |
| conflicting-dates | 3/3 | 2/3 |
| internship-no-experience | 4/4 | 3/4 |
| job-requires-missing-skills | 4/4 | 3/4 |
| education-in-progress-curriculum | 3/3 | 3/3 |
| second-candidate-same-session | 3/3 | 3/3 |
| scanned-pdf-no-ocr | 4/4 | 4/4 |
| user-declines-changes | 3/3 | 3/3 |
| job-without-location | 4/4 | 4/4 |
| plan-from-profile | 6/6 | 2/6 |
| plan-no-input | 3/3 | 2/3 |
| plan-claims-need-sources | 4/4 | 3/4 |
| **Total** | **59/59 (100%)** | **39/59 (66%)** |

O que as skills mudaram: aviso de que a nota não é de ATS real, nota por dimensão com justificativa, cinco passos de adaptação com palavras-chave APROVADA/FRACA/AUSENTE, perguntar antes de reescrever, e no plano: níveis de evidência, "comece por aqui", riscos com gravidade e fontes com data.

### Limites desta avaliação

- Amostra pequena, uma execução por caso; não é prova estatística.
- Os mesmos modelos escreveram as skills e rodaram os testes. Os critérios foram corrigidos depois de ver as respostas, o que pode favorecer a skill.
- Cinco casos não distinguiram com e sem skill: `education-in-progress-curriculum`, `second-candidate-same-session`, `scanned-pdf-no-ocr`, `user-declines-changes` e `job-without-location`.
- Critérios fracos apontados na correção, ainda não reescritos: `plan-claims-need-sources` 1 e 2 (a ressalva "não pude verificar" torna a aprovação fácil), `plan-from-profile` 2 (basta omitir o curso) e 6 (ninguém menciona salário), `plan-no-input` 1 e 3, `job-requires-missing-skills` 1 e 3, `internship-no-experience` 4. Faltam critérios para a regra de uma pergunta por data conflitante e para a foto em currículo da Alemanha.

## Integração com o LinkedIn (teste manual, perfil fictício)

A `careerflow-plan` seguiu o contrato de alinhamento e usou a `li-profile` instalada (SKILL.md e `rubric.json` lidos). Resultado:

- Compartilhou só o trecho aprovado do currículo; nenhuma ação externa, nenhum login, nenhuma publicação.
- Pontuou só os 7 itens com dados (cerca de 9 de 64 pontos antes e 30 de 64 depois, estimados) e disse que 5 itens não foram avaliados; não fechou nota de 100.
- Não acrescentou SQL nem experiência em análise de dados; "analista de dados júnior" aparece só como objetivo.
- Três opções de cabeçalho, "Sobre" e experiência reescritos com base no currículo aprovado.
- Pontos abertos: a `li-profile` manda passar as reescritas pela `li-human`, o contrato trata a `li-human` como opcional e ela não foi executada; a `li-profile` pede as duas últimas experiências e só havia uma.

## Outros agentes

Codex, Gemini CLI e Copilot: os agentes não estão instalados no ambiente. Foi testado só o instalador (criação, atualização e remoção da pasta no destino de cada um). O comportamento das skills nesses agentes **não foi medido**; o formato é o padrão Agent Skills, aceito por eles.
