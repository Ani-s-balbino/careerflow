# Changelog

Formato baseado em [Keep a Changelog](https://keepachangelog.com/pt-BR/1.1.0/). Versões seguem [SemVer](https://semver.org/lang/pt-BR/).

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
- Fase 2: LinkedIn, Floorplan, plano de desenvolvimento, cursos.
- Fase 3: vagas, cartas, entrevistas, acompanhamento de candidaturas.
