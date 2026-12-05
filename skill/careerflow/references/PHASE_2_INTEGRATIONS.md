# Fase 2 — Integrações

Estado em 05/12/2026:

| Item | Estado |
|---|---|
| Plano de carreira e desenvolvimento | **Implementado** como a skill companheira `careerflow-plan` (pasta `skill/careerflow-plan/` do repositório) |
| Alinhamento com o LinkedIn | **Implementado** como integração opcional com a `li-profile` do projeto linkedin-agent-skill (instalada e lida; veja abaixo) |
| Floorplan | **Não integrado como ferramenta.** É um mapeador de código; só o método foi adaptado ao `careerflow-plan` |
| Curadoria de cursos | Parte do `careerflow-plan` (`references/RESOURCES_AND_COURSES.md`), sem lista fixa de cursos |
| Chrome, Playwright, MCP, Gemini | Não usados |

Uma integração só é considerada ativa quando a skill ou ferramenta externa foi encontrada, suas instruções foram lidas, as ferramentas necessárias estão disponíveis e um teste real passou. Compartilhe apenas informações que a pessoa aprovou.

## linkedin-agent-skill

- Origem: https://github.com/Jakeschincariol/linkedin-agent-skill (MIT). Onze skills com prefixo `li-`.
- Verificação em 05/12/2026: as onze skills estão em `~/.claude/skills/` e são idênticas ao repositório. Os scripts em Python da `li-human` não fazem chamadas de rede.
- Usadas pela CareerFlow: `li-profile` (pontua o perfil em 100 pontos e reescreve cabeçalho, "sobre" e experiência) e `li-human` (revisão dos textos novos; o léxico dela é em inglês, então não pega clichês em português). As outras (posts, comentários, respostas, planejamento semanal, carrosséis, mensagens) não fazem parte da CareerFlow.
- Contrato completo: `skill/careerflow-plan/references/LINKEDIN_ALIGNMENT.md`.

| Campo | Definição |
|---|---|
| Dados compartilhados | Somente o que a pessoa aprovar: texto do perfil que ela colou e trechos aprovados do currículo-base |
| Autorização | Explícita, por envio. Nada de publicar, editar perfil, entrar na conta ou enviar mensagens |
| Indisponível | Informar que a integração não está ativa e oferecer um alinhamento em texto, sem a pontuação da skill |

## Floorplan

- Origem: https://github.com/haydenschmitty/floorplan (MIT). Desenha o mapa interativo de um código e roda um servidor local; não trata de carreira.
- Não foi instalado nem é necessário. Os critérios do método (descrever o que existe hoje, separar fato de suposição, poucas partes com nomes simples, caminhos principais, roteiro "comece por aqui", revisão de riscos com gravidade, atualização só do que mudou) foram reescritos para carreira em `skill/careerflow-plan/references/PLAN_METHOD.md`. Nenhum código ou texto do Floorplan foi copiado.

## Plano de carreira (careerflow-plan)

Entrada: currículo-base, relatório de vaga com lacunas ou destino informado, sempre com aprovação da pessoa. Saída: plano em Markdown com destino, ponto de partida com nível de evidência, 3 a 8 áreas, trilhas, "comece por aqui", revisão de riscos, suposições e perguntas em aberto. A skill devolve à `careerflow` a sugestão de atualizar o currículo, nunca o atualiza sozinha.
