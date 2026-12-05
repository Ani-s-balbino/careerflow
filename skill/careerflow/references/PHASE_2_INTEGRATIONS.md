# Fase 2 — Integrações (planejada, não implementada)

Nada neste arquivo está funcional. Se a pessoa pedir algo daqui, diga que está previsto para uma versão futura e ofereça o que a Fase 1 cobre.

Uma integração só pode ser considerada ativa quando: a skill ou ferramenta externa foi encontrada no ambiente, suas instruções foram lidas, as ferramentas necessárias estão disponíveis e um teste real passou. Compartilhe apenas informações que o candidato aprovou.

## Situação verificada no ambiente de desenvolvimento (05/12/2026)

- `linkedin-agent-skill`: não encontrada com esse nome. O ambiente de desenvolvimento tinha skills de LinkedIn de terceiros com outros nomes (prefixo `li-`), que não foram avaliadas como integração.
- `Floorplan`: não encontrada.

## Contratos

### linkedin-agent-skill

| Campo | Definição |
|---|---|
| Objetivo | Alinhar título, sobre, experiência, competências e palavras-chave do LinkedIn com o currículo aprovado |
| Pré-requisitos | Skill instalada; `SKILL.md` lido; capacidades reais documentadas |
| Dados compartilhados | Somente seções do currículo-base com estado `confirmed` ou `estimated`, escolhidas pela pessoa |
| Autorização | Explícita, por envio; nada de publicar ou editar perfil sem pedido específico |
| Dependências | A própria skill e, se ela exigir, conector ou navegador autorizado |
| Indisponível | Informar e oferecer um texto sugerido para a pessoa copiar manualmente |
| Critério de pronto | Fluxo testado com perfil fictício, sem envio externo, e documentado |

### Floorplan

| Campo | Definição |
|---|---|
| Objetivo | Usar as capacidades reais da skill (a confirmar lendo o `SKILL.md`; não presumir pelo nome) para plano de desenvolvimento profissional |
| Pré-requisitos | Skill encontrada e lida |
| Dados compartilhados | Competências, lacunas e objetivo, aprovados pela pessoa |
| Autorização | Explícita |
| Indisponível | Plano simples em texto dentro da CareerFlow, marcado como sugestão |
| Critério de pronto | Teste com dados fictícios |

### Análise de competências e lacunas

Derivada do mapeamento da Fase 1 (`JOB_ANALYSIS_AND_MATCHING.md`). Entrada: currículo-base e objetivo de carreira. Saída: lista de lacunas por prioridade, com evidência.

### Curadoria de cursos

Seguir `RESEARCH_AND_SOURCE_POLICY.md`, seção de cursos. Critério de pronto: cada curso com URL oficial, data de consulta e classificação de gratuidade.

### Chrome, Playwright, MCP, Gemini

Só considerar quando houver extensão, MCP, API ou ferramenta funcional e autorizada no ambiente. A CareerFlow não controla navegador nem chama outros modelos por conta própria.
