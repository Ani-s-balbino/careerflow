# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/). Versões seguem [SemVer](https://semver.org/lang/pt-BR/).

## [0.2.0] — 2026-12-05

### Adicionado
- Skill `careerflow-plan`: plano de carreira e de estudos com destino, ponto de partida por nível de evidência, 3 a 8 áreas, trilhas, "comece por aqui", revisão de riscos com gravidade, suposições e perguntas em aberto. Método adaptado dos critérios do Floorplan (sem copiar código ou texto). Seis referências, exemplo fictício e três casos de teste.
- Integração opcional com a `li-profile` do linkedin-agent-skill, com contrato em `LINKEDIN_ALIGNMENT.md`. Compartilha apenas dados aprovados e nunca publica.
- Instaladores e desinstaladores com a opção `-Skill` / `--skill` e instalação das duas skills por padrão.
- 3 avaliações do plano; todas as 15 avaliações executadas com e sem a skill (60/61 com a skill contra 35/61 sem, após reescrever os critérios fracos).
- README: skills servem também a Codex, Gemini CLI e Copilot (padrão Agent Skills).

### Alterado
- `validate_skill.py` valida as duas skills (`skill/careerflow` e `skill/careerflow-plan`).
- `careerflow` passa a oferecer o plano ao fim da revisão e a indicar `li-profile` para o LinkedIn.
- `JOB_ANALYSIS_AND_MATCHING.md`: requisitos obrigatórios "a confirmar" são perguntados antes do currículo direcionado.

### Corrigido
- `careerflow`: a mensagem termina com uma única pergunta, sem listar pedidos seguintes (falha achada em `conflicting-dates`).
- `LINKEDIN_ALIGNMENT.md`: a `li-human` passa a fazer parte do fluxo, com o limite de que o léxico dela é em inglês.
- 11 critérios de teste fracos reescritos e 2 acrescentados.
- Erro de sintaxe do `uninstall.ps1` ao remover várias skills.

## [0.1.0] — 2026-12-05

Primeira versão. Fase 1 (Núcleo: Currículo e ATS).

### Adicionado
- Skill `careerflow` com fluxo conversacional: leitura, diagnóstico, autorização, objetivo, contexto, currículo-base, edição por etapas, adaptação para vaga em cinco passos, modelos, revisão final e exportação.
- 15 referências em `skill/careerflow/references/`, incluindo metodologia de pontuação com rubricas e fórmula.
- Especificações dos modelos Clássico, Clássico com borda areia e Geométrico; paleta com contrastes calculados.
- Quatro exemplos fictícios (currículo-base, diagnóstico, relatório de vaga, revisão final).
- Scripts: `validate_skill.py`, `check_contrast.py`, `extract_text.py`.
- 12 casos de teste no formato do Skill Creator.
- Instaladores e desinstaladores PowerShell e Bash para Claude Code, Codex, Gemini CLI e GitHub Copilot, com backup, detecção de colisão e simulação.
- Documentação: README, arquitetura, privacidade, compatibilidade, metodologia, roadmap, testes.
- Licença MIT.

### Decisões
- Verde-azulado `#0D9488` restrito a títulos grandes e linhas (contraste 3,7:1); variante `#0F766E` para texto.
- Avaliações em pastas por caso em vez de `evals/evals.json` (formato atual do Skill Creator).

### Planejado (não implementado)
- Fase 3: vagas, cartas, entrevistas, acompanhamento de candidaturas.
