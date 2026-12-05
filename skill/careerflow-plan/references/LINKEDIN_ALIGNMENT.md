# Alinhamento com o LinkedIn

## Situação da integração

A CareerFlow usa as skills do projeto **linkedin-agent-skill** (https://github.com/Jakeschincariol/linkedin-agent-skill, licença MIT, 11 skills com prefixo `li-`). Em 05/12/2026 elas estão instaladas no ambiente de desenvolvimento e foram lidas: `li-profile` pontua o perfil em 100 pontos e reescreve cabeçalho, "sobre" e experiência; `li-human` remove sinais de texto de IA; as demais cuidam de posts, comentários, respostas e planejamento semanal.

Para esta integração importam `li-profile` e `li-human`. As demais não fazem parte do plano de carreira.

## Antes de usar

1. Confirme que `li-profile` está instalada (procure a skill na lista do agente). Se não estiver, diga que a integração não está ativa e ofereça apenas um alinhamento em texto, feito por você, sem a pontuação da skill.
2. Leia o `SKILL.md` da `li-profile` antes de seguir o fluxo dela. Não presuma o que ela faz pelo nome.
3. Peça consentimento antes de compartilhar com ela qualquer trecho do currículo ou do plano. Compartilhe só o que a pessoa aprovar.

## O que fazer

- A pessoa cola o texto do perfil (cabeçalho, "sobre", experiências). Ninguém entra na conta dela.
- Compare o perfil com o currículo aprovado e com o destino do plano: cargo, resumo, competências, datas e palavras-chave devem contar a mesma história, e nada pode afirmar algo que o currículo-base não comprove.
- Aponte divergências e proponha o texto. A pessoa copia e cola na própria conta.
- Se for usar a pontuação da `li-profile`, diga que ela é do projeto dela, não da CareerFlow, e que as duas notas não se comparam.
- Antes de mostrar os textos novos, passe-os pela `li-human` (a `li-profile` manda fazer isso). Com Python disponível, rode `humanize.py` e depois `detect.py` da pasta da skill, sobre um arquivo temporário com os textos. Sem Python, diga que a revisão automática não rodou.
- Limite da `li-human`: o léxico dela é em inglês. Ela remove caracteres invisíveis e travessões, mas não reconhece clichês em português (como "dedicada e proativa") e mede contrações em inglês, então a nota dela em texto português tende a ficar em REVIEW por causa do item de voz. Releia você mesma as frases de efeito, não force a nota e diga isso à pessoa.

## O que nunca fazer

- Publicar, editar o perfil, enviar mensagens ou comentar em nome da pessoa.
- Pedir senha ou entrar na conta.
- Incluir no LinkedIn algo que o currículo-base não sustenta.
- Prometer aumento de visualizações, mensagens ou entrevistas.

## Critério de integração funcional

Considerada funcional quando, com um perfil fictício, a `li-profile` foi encontrada, lida e executada com texto aprovado, sem nenhuma ação externa. Estado atual e resultado do teste em `tests/TEST_RESULTS.md` do repositório. A `li-human` foi executada no teste de 05/12/2026 (veja o resultado lá).
