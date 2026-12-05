# Roadmap

## Fase 1 — Núcleo: Currículo e ATS · implementada (0.1.0)

Leitura de PDF, DOCX, TXT e Markdown (conforme as ferramentas do ambiente), diagnóstico, pontuação transparente, análise de palavras-chave, currículo-base, currículo geral e direcionado, pesquisa de convenções do país, edição por etapas com aprovação, reorganização de seções, três modelos, paleta acessível, revisão final, exportação nos formatos possíveis, privacidade.

Critérios de conclusão atendidos: veja `tests/TEST_RESULTS.md`. Testes de comportamento em Codex, Gemini CLI e Copilot ainda não foram executados (os agentes não estão instalados no ambiente de desenvolvimento).

## Fase 2 — Integrações · implementada (0.2.0)

- Skill `careerflow-plan`: análise de competências e lacunas, plano de desenvolvimento e curadoria de cursos com fonte e data (sem lista fixa).
- Alinhamento entre currículo e LinkedIn via `li-profile` (linkedin-agent-skill, encontrada, lida e testada com perfil fictício).
- Floorplan: não integrado como ferramenta (mapeia código). O método foi adaptado para carreira.

Ficam para depois: testes de comportamento em outros agentes e a execução da `li-human` na integração com o LinkedIn.

Critério de conclusão: cada integração encontrada, lida, testada com dados fictícios e documentada, sem envio externo não autorizado. Contratos em `skill/careerflow/references/PHASE_2_INTEGRATIONS.md`.

## Fase 3 — Empregabilidade · planejada

- Pesquisa e curadoria de vagas.
- Compatibilidade currículo × oportunidade (já existe na Fase 1 para uma vaga informada).
- Cartas de apresentação.
- Preparação para entrevistas.
- Registro e acompanhamento de candidaturas.

Critério de conclusão: módulos testados com dados fictícios, sem candidatura ou envio automático. Contratos em `skill/careerflow/references/PHASE_3_EMPLOYABILITY.md`.
