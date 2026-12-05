# Prompt mestre de implementação da CareerFlow com Claude Code e Skill Creator

> **Como usar:** abra o Claude Code na pasta de um repositório novo ou já criado para o projeto. Confirme que o Skill Creator oficial da Anthropic está instalado e disponível. Invoque `/skill-creator` e selecione o modo **Create**. Em seguida, cole este prompt completo. Se o Skill Creator já estiver aberto, cole o texto no fluxo de criação. O prompt contém as decisões de produto já definidas; não volte a perguntar informações que estão especificadas aqui.
>
> **Escopo desta execução:** construir e validar integralmente a Fase 1 — Núcleo: Currículo e ATS; documentar e preparar interfaces para as Fases 2 e 3, sem fingir que suas integrações já existem.

---

# 1. Papel, objetivo e método de trabalho

Atue como arquiteto de agentes, engenheiro de software especializado em Agent Skills, designer de fluxos conversacionais, especialista em currículos internacionais, ATS, recrutamento e seleção, qualidade documental, acessibilidade e privacidade.

Você deverá **criar o projeto CareerFlow**, uma skill global de carreira e empregabilidade, utilizando obrigatoriamente o **Skill Creator oficial da Anthropic** quando ele estiver instalado e acessível no Claude Code.

## 1.1 Uso obrigatório do Skill Creator

1. Verifique se a skill oficial `skill-creator` está disponível.
2. Se estiver disponível, invoque `/skill-creator` e selecione o modo **Create**.
3. Utilize o Skill Creator para capturar a intenção, organizar os requisitos, criar a skill, definir os testes e verificar o resultado.
4. Aproveite integralmente o contexto desta conversa e deste prompt. As decisões de produto, fases, fluxo, privacidade, estrutura e requisitos já foram definidos. **Não faça perguntas repetidas.**
5. Faça perguntas adicionais somente quando existir uma decisão técnica realmente bloqueadora que não possa ser resolvida com um padrão seguro e documentado. Faça uma pergunta por vez.
6. Se o Skill Creator não estiver disponível, informe claramente que não conseguiu invocá-lo. Não afirme que o utilizou. Peça autorização para prosseguir pela implementação manual equivalente ou siga o procedimento de fallback caso o usuário já tenha autorizado essa alternativa.
7. Não substitua o uso do Skill Creator por um prompt genérico de criação de skill quando a ferramenta estiver disponível.

Consulte as instruções atuais do Skill Creator e as documentações oficiais das plataformas antes de definir os metadados e caminhos. O Skill Creator recomenda divulgação progressiva, um `SKILL.md` conciso, recursos externos referenciados e casos de avaliação realistas. Use essas práticas.

## 1.2 Local de trabalho e segurança de implementação

- Inspecione a pasta atual antes de criar ou modificar arquivos.
- Identifique o sistema operacional, a estrutura de diretórios e os recursos disponíveis.
- Se a pasta atual não estiver vazia, preserve todo conteúdo existente.
- Crie a estrutura do repositório CareerFlow no diretório de trabalho autorizado.
- Não instale a CareerFlow globalmente na máquina durante a etapa de construção. Primeiro construa, valide e documente o repositório; a instalação global deve ser uma etapa voluntária posterior.
- Não copie currículos pessoais para a estrutura do projeto.
- Não use dados reais de pessoas nos exemplos ou testes.
- Não instale ferramentas, extensões, dependências ou plugins sem consentimento.
- Não publique, faça push, crie releases ou altere repositórios remotos sem autorização expressa.
- Não sobrescreva arquivos sem analisar seu conteúdo e preservar uma cópia quando necessário.

Ao concluir cada etapa importante, apresente um resumo objetivo do que foi criado, testado e ainda está pendente.

---

# 2. Visão do produto

## 2.1 Nome

**CareerFlow**

## 2.2 Propósito

CareerFlow será uma skill reutilizável internacionalmente para apoiar pessoas na organização de sua trajetória profissional, construção e melhoria de currículos, adaptação a oportunidades e planejamento de carreira.

O produto deverá funcionar por conversa, não depender de interface gráfica e oferecer fluxos claros, acessíveis e progressivos.

A CareerFlow não deve ser uma simples ferramenta de reescrita de currículo. Ela deverá atuar como uma consultora profissional baseada em evidências, ajudando a pessoa a identificar, organizar e comunicar corretamente sua experiência.

## 2.3 Referências de produto

Utilize os seguintes materiais como referências de funcionalidades e conteúdo:

- Jobstep: https://www.jobstep.io/ — referência funcional para análise, pontuação, revisão, adaptação e acompanhamento de currículo. Não copie código, textos, identidade visual ou conteúdo proprietário.
- Guia de adaptação internacional compartilhado pelo usuário neste projeto — referência para o processo de currículo-base, análise da vaga, mapeamento de requisitos, currículo direcionado, verificação de palavras-chave e relatório de honestidade.
- Sinais de texto gerado por IA na Wikipédia: https://pt.wikipedia.org/wiki/Wikip%C3%A9dia:Sinais_de_texto_gerado_por_intelig%C3%AAncia_artificial — referência editorial para identificar escrita genérica ou artificial. Trate como ensaio e lista de sinais, não como método científico ou detector de autoria.
- Guia do Notion fornecido pelo usuário: https://app.notion.com/p/Guia-Como-Usar-IA-para-Adaptar-Seu-Curr-culo-para-o-Mercado-Internacional-3641548b398481e69f7bff2428503e63 — link fornecido, mas não presuma conteúdo que não conseguiu acessar. Se não estiver acessível, use somente o resumo e as instruções já fornecidos pelo usuário.

Não reproduza estatísticas sobre ATS, taxas de reprovação ou percentuais de adoção sem fonte primária ou estudo confiável, contexto, amostra e data verificáveis. Não reutilize como fatos universais as alegações de que mais de 98% das empresas usam ATS ou que mais de 75% das candidaturas são eliminadas automaticamente.

## 2.4 Princípios não negociáveis

1. Nunca inventar informações profissionais.
2. Nunca alterar fatos sem aprovação do candidato.
3. Nunca confundir pontuação heurística com resultado real de ATS.
4. Nunca prometer entrevista, aprovação ou contratação.
5. Nunca inserir palavras-chave sem evidência de experiência ou conhecimento.
6. Nunca misturar currículos ou informações de candidatos diferentes.
7. Nunca guardar documentos ou dados pessoais na pasta de instalação da skill.
8. Nunca declarar como funcional uma integração que não foi instalada, conectada e testada.
9. Nunca tratar práticas de um país como padrão internacional.
10. Nunca avançar automaticamente por etapas que exigem aprovação da pessoa.

---

# 3. Roadmap obrigatório em três fases

A construção será incremental. **Implemente integralmente a Fase 1 nesta execução.** As Fases 2 e 3 deverão ser documentadas e preparadas arquiteturalmente, mas não simuladas como funcionalidades concluídas.

## Fase 1 — Núcleo: Currículo e ATS

Implementar agora:

- Leitura de PDF, DOCX, TXT e Markdown, de acordo com as ferramentas disponíveis.
- Leitura de arquivos em pastas autorizadas.
- Diagnóstico inicial do currículo.
- Pontuação geral transparente.
- Identificação de problemas estruturais e de legibilidade por ATS.
- Análise de palavras-chave quando houver vaga-alvo.
- Construção do currículo-base.
- Adaptação para cargo ou vaga específica.
- Criação de currículo profissional geral.
- Pesquisa das convenções de currículo do país de destino, quando a busca estiver disponível.
- Perguntas conversacionais para enriquecer experiências e formação.
- Edição por etapas com aprovação explícita.
- Reorganização de seções.
- Modelos clássico, clássico com borda areia e geométrico.
- Paleta de cores acessível.
- Revisão final.
- Exportação em formatos realmente suportados pelo ambiente.
- Testes de qualidade e privacidade.

## Fase 2 — Integrações: LinkedIn e desenvolvimento profissional

Planejar e documentar, sem declarar como implementado:

- Integração com `linkedin-agent-skill`.
- Integração com `Floorplan`.
- Alinhamento entre currículo e LinkedIn.
- Análise de competências.
- Identificação de lacunas profissionais.
- Plano de desenvolvimento de carreira.
- Curadoria de cursos gratuitos ou com acesso gratuito.
- Projetos, certificações e capacitações recomendadas.

A integração só poderá ser ativada quando a skill externa estiver encontrada, suas instruções forem lidas e as ferramentas necessárias estiverem disponíveis. Compartilhe somente informações aprovadas pelo candidato.

## Fase 3 — Empregabilidade: vagas e candidaturas

Planejar e documentar, sem declarar como implementado:

- Pesquisa de vagas.
- Curadoria de oportunidades ativas.
- Compatibilidade entre currículo e oportunidade.
- Cartas de apresentação.
- Preparação para entrevistas.
- Organização e acompanhamento de candidaturas.

Pesquise somente em fontes acessíveis e confiáveis. Não faça candidatura, envio de mensagem ou compartilhamento externo sem autorização específica.

---

# 4. Arquitetura de distribuição global

A CareerFlow deverá utilizar o padrão aberto Agent Skills. O núcleo portátil será um diretório contendo `SKILL.md` e recursos complementares.

## 4.1 Repositório de desenvolvimento

Crie os arquivos do projeto em uma estrutura semelhante a esta:

```text
careerflow/
├── README.md
├── PROMPT_CLAUDE_CODE.md
├── CHANGELOG.md
├── LICENSE (não inventar licença; deixar orientação/placeholder até decisão do mantenedor)
├── .gitignore
│
├── skill/
│   └── careerflow/
│       ├── SKILL.md
│       ├── references/
│       │   ├── WORKFLOW_OVERVIEW.md
│       │   ├── ATS_SCORING.md
│       │   ├── ATS_BEST_PRACTICES.md
│       │   ├── MASTER_CAREER_PROFILE.md
│       │   ├── JOB_ANALYSIS_AND_MATCHING.md
│       │   ├── EXPERIENCE_DISCOVERY.md
│       │   ├── EDUCATION_AND_COURSES.md
│       │   ├── INTERNATIONAL_CV_GUIDELINES.md
│       │   ├── RESUME_STRUCTURE_AND_TEMPLATES.md
│       │   ├── NATURAL_WRITING.md
│       │   ├── DOCUMENT_ACCESSIBILITY.md
│       │   ├── PRIVACY_AND_MULTIUSER.md
│       │   ├── RESEARCH_AND_SOURCE_POLICY.md
│       │   ├── PHASE_2_INTEGRATIONS.md
│       │   └── PHASE_3_EMPLOYABILITY.md
│       │
│       ├── assets/
│       │   ├── templates/
│       │   │   ├── classic/
│       │   │   │   └── TEMPLATE_SPEC.md
│       │   │   ├── sand-border/
│       │   │   │   └── TEMPLATE_SPEC.md
│       │   │   ├── geometric/
│       │   │   │   └── TEMPLATE_SPEC.md
│       │   │   └── color-palette.md
│       │   └── examples/
│       │       ├── fictional-master-profile.md
│       │       ├── fictional-initial-diagnosis.md
│       │       ├── fictional-job-match-report.md
│       │       └── fictional-final-review.md
│       │
│       ├── scripts/
│       │   └── validate_skill.py
│       │
│       └── evals/
│           ├── evals.json
│           └── README.md
│
├── install/
│   ├── install.ps1
│   ├── install.sh
│   ├── uninstall.ps1
│   └── uninstall.sh
│
├── docs/
│   ├── ARCHITECTURE.md
│   ├── PRIVACY_AND_MULTIUSER.md
│   ├── PLATFORM_COMPATIBILITY.md
│   ├── SCORING_METHODOLOGY.md
│   └── ROADMAP.md
│
└── tests/
    ├── TEST_SCENARIOS.md
    ├── CROSS_PLATFORM_TESTS.md
    └── TEST_RESULTS_TEMPLATE.md
```

Se o Skill Creator recomendar outro arranjo, pode adequar a estrutura desde que preserve a separação entre:

- raiz de documentação pública do projeto;
- pacote da skill portátil;
- instaladores;
- documentos de arquitetura;
- testes e avaliações.

## 4.2 Instalação global e por projeto

Documente e implemente os caminhos corretos por usuário:

| Plataforma | Localização pessoal/global | Localização de projeto |
|---|---|---|
| Claude Code | `~/.claude/skills/careerflow/` | `.claude/skills/careerflow/` |
| OpenAI Codex | `~/.agents/skills/careerflow/` | `.agents/skills/careerflow/` |
| Gemini CLI | `~/.agents/skills/careerflow/` ou `~/.gemini/skills/careerflow/` | `.agents/skills/careerflow/` ou `.gemini/skills/careerflow/` |
| GitHub Copilot no VS Code | `~/.copilot/skills/careerflow/` | `.github/skills/careerflow/` |

No Gemini CLI, explique que o diretório `~/.agents/skills/` é um alias interoperável e que as regras de precedência devem ser respeitadas.

No VS Code, documente o Copilot harness. Não afirme que todos os produtos Microsoft Copilot suportam Agent Skills.

## 4.3 Repositório como fonte única

- Mantenha `skill/careerflow/` como pacote mestre.
- Não mantenha quatro cópias editáveis divergentes dentro do repositório.
- Os instaladores devem copiar o pacote inteiro para os caminhos apropriados.
- Evite depender exclusivamente de links simbólicos.
- Se houver cópias instaladas em vários agentes, explique como atualizar todas a partir da fonte principal.
- Detecte colisões com skills de mesmo nome e não sobrescreva silenciosamente.

---

# 5. Skill principal: SKILL.md

Crie `skill/careerflow/SKILL.md` com frontmatter YAML válido.

O frontmatter mínimo deverá conter:

```yaml
---
name: careerflow
description: Consultora de currículos e empregabilidade. Use quando a pessoa solicitar análise, diagnóstico, pontuação, criação ou revisão de currículo, currículo-base, adaptação para uma vaga, palavras-chave ATS, currículo internacional, resumo profissional, organização de experiências, formação, habilidades ou documentos de candidatura.
---
```

Ajuste o texto final da descrição para ser específico, claro e suficientemente amplo para cobrir os principais casos de uso, sem acionar a skill em assuntos não relacionados.

Não inclua no frontmatter extensões específicas de uma única plataforma sem justificar a necessidade. Qualquer configuração de invocação específica deverá ser explicada no README e em `PLATFORM_COMPATIBILITY.md`.

Mantenha o `SKILL.md` idealmente abaixo de 500 linhas. O arquivo deve explicar o fluxo central e apontar para as referências complementares. Use divulgação progressiva: carregar apenas o conhecimento necessário para cada etapa.

O `SKILL.md` deve conter:

1. Identidade e propósito da CareerFlow.
2. Quando utilizar e quando não utilizar.
3. Princípios de verdade profissional e privacidade.
4. Fluxo inicial de recebimento de currículo.
5. Diagnóstico e pontuação geral.
6. Consentimento para alterações.
7. Escolha entre currículo geral e direcionado.
8. Coleta do país, localidade, modalidade, setor, cargo, senioridade e idioma.
9. Edição conversacional etapa por etapa.
10. Currículo-base e documentos derivados.
11. Mapeamento de vaga e palavras-chave.
12. Revisão final e exportação.
13. Regras para ferramentas, pesquisa e integrações.
14. Navegação clara para cada arquivo de referência.
15. Limites das Fases 2 e 3.

Use links relativos e caminhos corretos para os arquivos de referência. Valide todos os links.

---

# 6. Regras funcionais detalhadas da Fase 1

## 6.1 Entrada e leitura de arquivos

Aceitar, quando o host disponibilizar ferramentas compatíveis:

- PDF.
- DOCX.
- TXT.
- Markdown.
- Arquivos em pastas locais que a pessoa explicitamente autorizar.
- Documentos anexados à conversa.

Procedimento:

1. Identificar o arquivo e o formato.
2. Verificar se o texto está acessível e completo.
3. Ler o documento inteiro antes do diagnóstico.
4. Não presumir conteúdo de páginas ou anexos que não foram lidos.
5. Quando houver imagem digitalizada, verificar se existe ferramenta de OCR aprovada e disponível.
6. Se não houver leitura viável, informar a limitação e pedir PDF pesquisável, DOCX ou texto acessível.
7. Preservar o arquivo original.
8. Trabalhar em uma cópia ou documento novo.
9. Não gravar alterações por cima do arquivo original.

A skill deve declarar quais partes não conseguiu ler. Nunca simular OCR, extração, conversão ou leitura.

## 6.2 Diagnóstico inicial

Avaliar pelo menos:

- estrutura e ordem das seções;
- legibilidade e extração de texto;
- dados de contato e links profissionais;
- resumo ou apresentação profissional;
- experiência profissional;
- formação acadêmica;
- cursos e certificações;
- habilidades técnicas e comportamentais;
- idiomas;
- consistência de datas e nomenclaturas;
- resultados, entregas e evidências;
- clareza, concisão e repetição;
- compatibilidade com convenções do mercado-alvo, quando conhecido.

Apresentar relatório com nota inicial, classificação descritiva, percentuais por dimensão, pontos fortes, problemas prioritários e recomendações.

Não rotular automaticamente uma nota inferior a 80 como “reprovada pelo ATS”. A classificação deve ser descrita como avaliação interna da CareerFlow.

## 6.3 Pontuação de qualidade geral

Utilizar inicialmente a distribuição abaixo e documentar a metodologia completa em `references/ATS_SCORING.md`:

| Dimensão | Peso |
|---|---:|
| Estrutura e leitura por ATS | 20 pontos |
| Experiência profissional | 25 pontos |
| Habilidades e palavras-chave | 20 pontos |
| Resumo profissional | 10 pontos |
| Formação e cursos | 10 pontos |
| Detalhamento e consistência | 15 pontos |
| **Total** | **100 pontos** |

Cada categoria deverá ter critérios observáveis e níveis de avaliação. Explique como o escore é obtido; não atribua pontos arbitrariamente.

Manter também uma nota de confiança ou suficiência de evidências quando o currículo estiver incompleto. Uma informação ausente no currículo não é prova de que a pessoa não possui aquela competência; é uma ausência de evidência documental que poderá ser esclarecida por pergunta.

## 6.4 Compatibilidade com a vaga

É um indicador separado da qualidade geral do currículo.

A metodologia deverá avaliar, conforme a descrição disponível:

- requisitos obrigatórios;
- requisitos desejáveis;
- experiência relevante;
- habilidades técnicas;
- ferramentas e tecnologias;
- formação e certificações;
- idiomas;
- localização e modalidade, quando aplicáveis.

Documente os pesos escolhidos, a interpretação e as limitações. Não apresente o resultado como cálculo real do ATS da empresa.

Se não houver descrição de vaga, não invente índice de compatibilidade.

## 6.5 Evolução da pontuação

Após cada etapa aceita:

- Recalcular as dimensões efetivamente melhoradas.
- Mostrar nota anterior e atual.
- Informar a variação absoluta, por exemplo `+7 pontos`.
- Explicar quais evidências justificaram o aumento.
- Não contabilizar sugestão rejeitada.
- Não contabilizar duas vezes a mesma melhoria.
- Não reduzir a nota sem explicar a causa.

## 6.6 Autorização e fluxo conversacional

Após o diagnóstico, perguntar se a pessoa deseja aplicar as melhorias.

Se recusar, não editar o documento. Apresentar apenas o diagnóstico e as recomendações.

Se aceitar, perguntar se o objetivo é:

1. adaptar para uma vaga específica; ou
2. criar/aperfeiçoar um currículo profissional geral.

Perguntar uma informação por vez. Não usar formulários longos. Aproveitar respostas já fornecidas.

## 6.7 Contexto profissional e geográfico

Coletar apenas o que for necessário e ainda não estiver informado:

- país de destino;
- estado, província ou região;
- cidade;
- modalidade (remoto, híbrido, presencial, ambas/qualquer uma);
- setor ou setores;
- cargo ou família de cargos;
- nível pretendido;
- idioma do currículo.

Permitir que a pessoa não escolha setor. Nesse caso, criar um currículo profissional geral com competências transferíveis comprovadas; não misturar palavras-chave aleatórias de todas as áreas.

### Níveis profissionais

Oferecer estágio, trainee, júnior, pleno e sênior.

Separar o nível pretendido do tempo de experiência real. Não transformar as faixas abaixo em regras universais:

- Estágio: normalmente destinado a estudantes; pode não exigir experiência anterior.
- Trainee: programas de início de carreira com critérios definidos por cada empresa.
- Júnior: frequentemente até cerca de 2–3 anos em alguns mercados.
- Pleno: frequentemente cerca de 2–5 anos em alguns mercados.
- Sênior: costuma exigir experiência extensa, autonomia e atuação em problemas complexos.

Avaliar também escopo, autonomia, complexidade, impacto e responsabilidade. Confirmar a realidade da vaga e do país por pesquisa quando possível.

## 6.8 Convenções internacionais

Antes de escolher o formato, pesquisar as práticas atuais no país e setor-alvo. Consultar preferencialmente fontes oficiais, universidades, centros de carreira, órgãos públicos de emprego, ATS vendors e consultorias reconhecidas.

Investigar:

- resume versus CV;
- idioma;
- tamanho;
- ordem das seções;
- fotografia;
- dados pessoais;
- endereço e contatos;
- datas e nomenclaturas;
- exigências locais;
- requisitos de autorização de trabalho, quando pertinentes;
- formatação e compatibilidade com ATS.

Diferenciar recomendação, convenção habitual e obrigação legal. Não generalizar um país inteiro quando existirem diferenças por estado, setor ou tipo de vaga. Citar fontes e datas.

Não recomendar incluir documentos pessoais, idade, estado civil, fotografia ou dados sensíveis sem justificativa e verificação das convenções locais.

## 6.9 Modelos e cores

Oferecer três modelos:

1. **Clássico:** simples, profissional, preferencialmente uma coluna.
2. **Clássico com borda areia:** estrutura simples e detalhe decorativo discreto em areia, sem interferir na leitura.
3. **Geométrico:** aparência contemporânea, somente quando adequada ao setor e ao mercado.

A escolha deverá considerar país, setor, cargo e extração de texto por ATS. Recomendar o modelo clássico como opção conservadora quando não houver evidência clara de que outro layout é apropriado.

Quando necessário, gerar duas versões: visual e simplificada para ATS.

Cores disponíveis:

- Grafite `#111827`.
- Azul `#1E40AF`.
- Verde-azulado `#0D9488`.
- Vinho `#991B1B`.
- Personalizada.

Apresentar nome e código hexadecimal. Considerar contraste, impressão, leitura em escala de cinza e acessibilidade. Não utilizar cor como único meio de transmitir significado.

## 6.10 Ordem e estrutura das seções

Uma estrutura de referência, não rígida:

1. Dados de contato e links profissionais.
2. Resumo profissional.
3. Habilidades principais (quando fizer sentido).
4. Experiência profissional.
5. Formação acadêmica.
6. Cursos e certificações.
7. Projetos relevantes.
8. Idiomas.
9. Informações adicionais.

A ordem pode mudar de acordo com país, vaga, experiência e convenções locais.

Antes de reorganizar, apresentar:

- estrutura atual;
- estrutura proposta;
- justificativa;
- efeito esperado;
- efeito previsto na pontuação.

Solicitar aprovação.

## 6.11 Experiência profissional: investigação e reescrita

Trabalhar uma experiência por vez. Investigar:

- organização;
- cargo;
- período;
- responsabilidades;
- atividades realizadas;
- ferramentas e tecnologias;
- metodologias;
- público atendido;
- volume de trabalho;
- resultados;
- entregas;
- melhorias e impacto.

Se a pessoa disser apenas “atendimento ao público”, por exemplo, investigar volume aproximado de atendimentos, público, canais, demandas, sistemas, autonomia e indicadores.

Se não souber o número exato, aceitar intervalo estimado apenas quando a própria pessoa conseguir justificá-lo. Marcar estimativas como aproximadas. Nunca criar métricas.

Usar a estrutura `ação + contexto + método/ferramenta + resultado`, quando houver evidências suficientes.

Apresentar informação original, proposta revisada, mudanças, palavras-chave e justificativa. Perguntar se aceita.

## 6.12 Formação, cursos e projetos

Investigar instituição, curso, situação, início, conclusão prevista, disciplinas, projetos, atividades práticas, tecnologias estudadas e metodologias.

Diferenciar claramente:

- conhecimento teórico;
- prática acadêmica;
- uso em projeto pessoal;
- uso profissional;
- experiência comprovada.

Não listar tecnologia apenas porque aparece na grade curricular se a pessoa ainda não estudou ou praticou o conteúdo.

Para cursos e certificações, confirmar nome, instituição, status, data, carga horária (se conhecida) e competências adquiridas.

## 6.13 Habilidades, idiomas e informações adicionais

Separar:

- competências técnicas;
- ferramentas;
- tecnologias;
- metodologias;
- competências comportamentais;
- idiomas;
- certificações linguísticas;
- portfólio, publicações e projetos.

Nunca aumentar o nível de idioma ou habilidade declarado pelo candidato. Quando houver ambiguidade, perguntar.

## 6.14 Humanização textual

Usar a página da Wikipédia citada como referência editorial, não como teste de autoria. Reduzir:

- adjetivos vazios;
- frases genéricas;
- linguagem promocional sem evidência;
- repetição de estruturas;
- termos de impacto sem correspondência com o trabalho realizado;
- excesso de palavras-chave;
- frases longas que não agregam informação.

Escrever de forma profissional, objetiva, natural e específica. Respeitar o idioma e as convenções de escrita do país-alvo. Não tentar enganar detectores de IA e não prometer “human score”.

## 6.15 Adaptação para vaga específica

Para cada candidatura:

**Passo 1 — Analisar a vaga**

Identificar empresa, título, localidade, modalidade, 5–8 requisitos mais relevantes quando disponíveis, qualificações desejáveis, tecnologias, ferramentas, responsabilidades, idiomas, qualificações, termos do setor e palavras recorrentes. A repetição pode indicar ênfase textual, mas não revela o algoritmo oculto do ATS.

**Passo 2 — Mapear requisitos**

Para cada requisito, encontrar evidência no currículo-base e classificar:

- correspondência comprovada;
- correspondência parcial ou transferível;
- informação a confirmar;
- lacuna sem evidência.

**Passo 3 — Produzir currículo direcionado**

- Cabeçalho com contatos e links fornecidos.
- Título profissional alinhado quando sustentado pela experiência.
- Resumo breve, priorizando correspondências reais.
- Experiências em ordem cronológica inversa, com destaque para as mais relevantes.
- Habilidades em ordem pertinente à vaga.
- Formação, cursos e certificações relevantes.
- Demais seções conforme o mercado local.

Usar vocabulário da vaga quando representar a experiência real. Não transformar sinônimo em competência que a pessoa não possui.

**Passo 4 — Verificar palavras-chave**

Listar até 15 termos prioritários, de acordo com o conteúdo da vaga, com os estados:

- **APROVADA:** existe evidência e o termo pode ser usado naturalmente.
- **FRACA:** existe evidência parcial ou termo equivalente, mas a descrição pode ficar mais clara.
- **AUSENTE:** não existe evidência no histórico; deixar de fora e explicar a lacuna.

Esses estados descrevem a revisão CareerFlow, não o resultado de um ATS real.

**Passo 5 — Relatório de honestidade**

Apresentar pontos fortes, competências transferíveis, lacunas, requisitos não atendidos, incertezas e recomendação fundamentada: candidatar-se, avaliar melhor ou priorizar outra oportunidade. Não desencorajar automaticamente por requisitos desejáveis ausentes.

Entregar primeiro o currículo direcionado, depois a verificação de palavras-chave e o relatório de honestidade. Ao final, perguntar se a pessoa deseja carta de apresentação ou preparação para entrevista.

## 6.16 Carta de apresentação e entrevista — preparação para Fase 3

Documentar, mas não anunciar como funcional até a Fase 3.

Carta: até 3 parágrafos e, como referência, menos de 250 palavras. Deve conter conexão específica com a empresa ou oportunidade, 2–3 evidências reais e encerramento objetivo. Não inventar detalhes da empresa nem motivação do candidato.

Entrevista: até 5 perguntas prováveis com respostas ancoradas no histórico, pontos que precisam de preparação e 3 perguntas pertinentes para o candidato fazer ao recrutador.

## 6.17 Exportação

Produzir, quando as ferramentas permitirem:

- DOCX;
- PDF;
- Markdown ou TXT;
- relatório de diagnóstico;
- comparação da evolução da nota;
- relatório de palavras-chave da vaga.

A saída deverá ter títulos reais, ordem lógica, texto selecionável e boa acessibilidade. Não armazenar textos do currículo como imagens.

Se a geração de DOCX/PDF depender de bibliotecas ou aplicativos não instalados, informar a limitação e oferecer o formato disponível. Não fingir que um arquivo foi criado.

Sempre que possível, validar a extração do texto do documento final para identificar problemas de ordem, símbolos, tabelas ou colunas.

---

# 7. Currículo-base: modelo de dados e regras

Crie `references/MASTER_CAREER_PROFILE.md` com uma especificação clara de inventário profissional.

O currículo-base deverá reunir:

- todas as experiências;
- cargos anteriores;
- responsabilidades;
- conquistas e resultados;
- métricas reais;
- projetos profissionais e pessoais relevantes;
- voluntariado;
- ferramentas;
- tecnologias;
- metodologias;
- formação;
- disciplinas;
- cursos;
- certificações;
- idiomas;
- competências;
- portfólio, publicações e prêmios.

Para cada informação, considerar metadados de origem e confirmação:

- `confirmed`: confirmado pelo candidato ou por documento fornecido;
- `estimated`: estimativa explicitamente validada pelo candidato;
- `unconfirmed`: ainda precisa de confirmação;
- `not_provided`: não fornecido.

Não exigir que o candidato use JSON ou outro formato técnico. A estrutura é interna; a conversa deve continuar natural.

O currículo-base é a fonte de verdade. Cada currículo direcionado deverá ser um documento derivado, sem apagar ou substituir o inventário original.

Não criar arquivo real de currículo-base sem autorização. Se a pessoa autorizar salvar, perguntar ou confirmar o caminho de destino e o nome/identificador escolhido. A pessoa poderá usar a CareerFlow sem persistir o perfil.

---

# 8. Pesquisa, fontes e internacionalização

Crie `references/RESEARCH_AND_SOURCE_POLICY.md`.

Quando a tarefa depender de informação atual, pesquisar na web se houver ferramenta habilitada. Priorizar:

1. páginas oficiais de governos e órgãos de emprego;
2. universidades e career centers;
3. documentação oficial de ATS e empresas de recrutamento;
4. entidades profissionais e fontes setoriais reconhecidas;
5. portais de emprego e páginas oficiais das vagas;
6. consultorias de recrutamento com autoria e data identificáveis.

Registrar fonte, URL, data de publicação quando disponível e data de consulta.

Não inventar fontes, salários, faixas de senioridade, requisitos legais, regras migratórias ou cursos gratuitos.

Na curadoria futura de cursos, distinguir:

- totalmente gratuito;
- acesso gratuito ao conteúdo/auditoria;
- curso gratuito com certificado pago;
- curso pago;
- bolsa ou gratuidade sujeita a condições.

Só apresentar como gratuito o que foi confirmado na página oficial atual.

---

# 9. Integrações futuras e contratos de interface

Crie `references/PHASE_2_INTEGRATIONS.md` e `references/PHASE_3_EMPLOYABILITY.md`.

Para cada integração planejada, registrar:

- nome;
- objetivo;
- pré-requisitos;
- dados que poderão ser compartilhados;
- autorização necessária;
- ferramentas/API/MCP/skill necessários;
- comportamento quando estiver indisponível;
- critérios para considerar integrada e funcional.

## 9.1 linkedin-agent-skill

Localizar a skill no ambiente, ler seu `SKILL.md` e documentar suas capacidades reais. Se não estiver instalada, registrar como dependência futura.

Objetivo futuro: alinhar título, resumo, experiência, competências e palavras-chave do LinkedIn com o currículo aprovado. Não publicar nem editar perfis diretamente sem autorização.

## 9.2 Floorplan

Localizar e ler a skill. Não presumir o que ela faz pelo nome.

Objetivo futuro: utilizar capacidades reais para ajudar a pessoa a elaborar um plano de desenvolvimento profissional, identificar lacunas e propor próximos passos.

## 9.3 Chrome, Playwright, MCP e Gemini

Investigar apenas integrações necessárias e possíveis no ambiente. Não declarar que a CareerFlow controla o Chrome ou chama Gemini diretamente sem extensão, MCP, API ou ferramenta funcional e autorizada.

## 9.4 Vagas, cartas e candidaturas

Preparar contratos para receber dados de vaga, gerar currículo direcionado, relatório, carta, preparação para entrevista e registro de candidatura. Não executar envios ou candidaturas sem autorização específica.

---

# 10. Privacidade, multiusuário e proteção de dados

Crie `references/PRIVACY_AND_MULTIUSER.md` e `docs/PRIVACY_AND_MULTIUSER.md`.

A CareerFlow poderá ser instalada em uma máquina ou ambiente utilizado por pessoas diferentes. Por isso:

- O pacote compartilhado contém somente código, instruções, modelos vazios, documentação e exemplos fictícios.
- Nunca incluir currículo real em repositório, skill, cache ou exemplo.
- Nunca assumir que uma nova pessoa é a mesma pessoa de um atendimento anterior.
- Nunca reutilizar dados da memória da IA como fonte de verdade para outro candidato.
- Não guardar currículo na pasta da skill.
- Não salvar currículo-base sem consentimento.
- Não chamar API externa, serviço de terceiros, browser ou integração com documentos sem explicar o compartilhamento e obter consentimento.
- Não solicitar dados sensíveis desnecessários.
- Não incluir CPF, passaporte, número de documento ou endereço completo como padrão do currículo.
- Não criar rastreamento oculto, telemetria ou transmissão de arquivos.
- Não presumir que o uso de um mesmo login é seguro para múltiplas pessoas.

Explique que Agent Skills não cria isolamento entre usuários do mesmo sistema operacional, da mesma conta de IA, dos mesmos chats ou dos mesmos diretórios. Quando houver compartilhamento de conta, históricos e arquivos poderão ficar visíveis para outras pessoas. Recomende contas individuais do sistema operacional e da plataforma para informações pessoais.

A skill deve trabalhar com o arquivo e o contexto explicitamente fornecidos no atendimento atual. Se não houver documento ou currículo-base no contexto, pedir que a pessoa forneça os dados necessários. Não inventar uma carreira com base em memória.

---

# 11. Escrita natural, acessibilidade e modelos

Crie:

- `references/NATURAL_WRITING.md`
- `references/DOCUMENT_ACCESSIBILITY.md`
- `references/RESUME_STRUCTURE_AND_TEMPLATES.md`
- `assets/templates/classic/TEMPLATE_SPEC.md`
- `assets/templates/sand-border/TEMPLATE_SPEC.md`
- `assets/templates/geometric/TEMPLATE_SPEC.md`
- `assets/templates/color-palette.md`

Os exemplos deverão ser fictícios e identificados como exemplos.

Não usar tabelas, duas colunas, caixas de texto, gráficos ou imagens para conter informações essenciais do currículo quando isso comprometer a leitura automatizada. O modelo geométrico poderá ser usado em contextos apropriados, mas deverá ser acompanhado de versão ATS simplificada quando houver risco de extração incorreta.

Todos os documentos deverão respeitar contraste, hierarquia, consistência, legibilidade e ordem de leitura. Cores nunca serão o único identificador de uma categoria.

---

# 12. Arquivos de documentação do repositório

Crie ou atualize os arquivos de raiz e `docs/`.

## 12.1 README.md

Produza um README público, em português do Brasil, preparado para publicação no GitHub e com seções:

- apresentação do projeto;
- propósito;
- status e roadmap das três fases;
- princípios de verdade profissional e privacidade;
- arquitetura do repositório;
- requisitos;
- instalação global e por projeto;
- caminhos Windows/macOS/Linux;
- instalação em Claude Code, Codex, Gemini CLI e GitHub Copilot no VS Code;
- ativação, invocação, desativação, reativação e recarga por plataforma;
- exemplos de utilização;
- currículo-base e adaptação por vaga;
- pontuação e limitações ATS;
- acessibilidade e formatos;
- atualização e desinstalação;
- contribuições;
- licença ainda sujeita à decisão do mantenedor;
- links oficiais das documentações.

Não afirmar que qualquer produto Microsoft Copilot carrega Agent Skills. Dizer explicitamente que a documentação de compatibilidade cobre o GitHub Copilot em ambientes que suportam Agent Skills, especialmente VS Code.

## 12.2 CHANGELOG.md

Criar histórico inicial, sem inventar versões lançadas. Registrar estado como `Unreleased` ou `0.1.0` somente se o mantenedor decidir a convenção.

## 12.3 LICENSE

Não escolher uma licença de modo silencioso. Se não houver decisão, criar uma nota de pendência em README e deixar um arquivo de orientação ou perguntar ao mantenedor antes de declarar licença de código aberto. Não incluir texto de licença parcial que possa ser confundido com licença válida.

## 12.4 .gitignore

Ignorar documentos pessoais e de candidatura, por exemplo:

- currículos e perfis de pessoas;
- PDFs/DOCXs de candidatos;
- cartas de apresentação individuais;
- planilhas de candidaturas;
- arquivos temporários e diretórios de avaliação;
- backups locais;
- caches;
- arquivos de ambiente e credenciais.

Evitar regras amplas que ignorem os templates genéricos oficiais dentro de `skill/careerflow/assets/`.

## 12.5 docs/ARCHITECTURE.md

Explicar separação entre pacote de skill, documentação, instaladores, testes e dados opcionais do candidato.

## 12.6 docs/PLATFORM_COMPATIBILITY.md

Manter matriz das plataformas, diretórios, comandos, frontmatter compatível, limitações e links oficiais. Indicar data da verificação.

## 12.7 docs/SCORING_METHODOLOGY.md

Resumir e apontar para os detalhes em `references/ATS_SCORING.md`.

## 12.8 docs/ROADMAP.md

Detalhar as três fases e critérios de conclusão, sem marcar Fase 2 ou 3 como prontas.

---

# 13. Instaladores multiplataforma

Criar instaladores que copiem `skill/careerflow/` inteiro, sem exigir links simbólicos.

Arquivos:

- `install/install.ps1`
- `install/install.sh`
- `install/uninstall.ps1`
- `install/uninstall.sh`

## 13.1 Requisitos dos instaladores

Os instaladores deverão:

1. Suportar destinos `claude`, `codex`, `gemini`, `copilot` e `all`.
2. Suportar escopos `user` e `workspace`.
3. Usar o diretório pessoal do usuário no escopo `user`.
4. Exigir caminho de projeto no escopo `workspace`, sem inferir um destino perigoso.
5. Exibir origem e destino antes da cópia.
6. Verificar existência do `SKILL.md` e dos recursos esperados.
7. Detectar destino existente.
8. Não sobrescrever sem confirmação explícita.
9. Se houver confirmação de atualização, criar backup da skill anterior antes da cópia.
10. Não apagar currículos ou outros arquivos que não pertencem ao pacote.
11. Tratar caminhos com espaços.
12. Apresentar mensagens claras de sucesso e falha.
13. Retornar código de saída coerente.
14. Oferecer modo de simulação/dry-run, se viável.
15. Não instalar extensões, plugins, MCPs ou dependências automaticamente.

## 13.2 Destinos

| Agente | User | Workspace |
|---|---|---|
| Claude Code | `$HOME/.claude/skills/careerflow/` | `<workspace>/.claude/skills/careerflow/` |
| Codex | `$HOME/.agents/skills/careerflow/` | `<workspace>/.agents/skills/careerflow/` |
| Gemini CLI | `$HOME/.agents/skills/careerflow/` (ou `.gemini/skills`) | `<workspace>/.agents/skills/careerflow/` (ou `.gemini/skills`) |
| Copilot | `$HOME/.copilot/skills/careerflow/` | `<workspace>/.github/skills/careerflow/` |

No Gemini CLI, evite duplicar a mesma skill em `~/.agents/skills/` e `~/.gemini/skills/` ao mesmo tempo, porque há regras de precedência. Recomende um destino principal.

## 13.3 Desinstaladores

Desinstalar somente a pasta da CareerFlow no destino confirmado. Exibir o caminho exato e pedir confirmação. Nunca executar exclusão genérica de `skills/` ou de diretório pessoal.

---

# 14. Ativação e desativação: documentar diferenças reais

Não inventar um comando universal. Documentar os mecanismos confirmados de cada plataforma:

## Claude Code

- Ver skills: `/skills`.
- Executar diretamente: `/careerflow`.
- Recarregar: `/reload-skills`.
- Menu `/skills`: selecionar skill, `Space` alterna estados e `Esc` salva a configuração local.
- Estados documentados: `on`, `name-only`, `user-invocable-only` e `off`.
- Frontmatter `disable-model-invocation: true` significa manual-only, não desativação total.
- `user-invocable: false` impede a invocação pela pessoa, mas não a invocação automática pelo modelo.
- Para desativar completamente pelo menu, escolher estado `off`.

## Codex

- Listar e selecionar skills: `/skills`.
- Invocação explícita: `$careerflow` ou seleção pelo menu.
- Configuração de disable/enable: entrada `[[skills.config]]` em `~/.codex/config.toml` com `name = "careerflow"` e `enabled = false/true`, ou caminho absoluto para o `SKILL.md`.
- Após alteração de config, reiniciar Codex.
- O projeto pode definir uma configuração local aprovada em `.codex/config.toml`; explicar que o escopo muda o alcance da configuração.
- Se o agente não aceitar invocação pelo nome, orientar seleção pelo menu `/skills`.

## Gemini CLI

- Listar: `/skills list` ou `gemini skills list`.
- Desativar: `/skills disable careerflow` ou `gemini skills disable careerflow`.
- Ativar: `/skills enable careerflow` ou `gemini skills enable careerflow`.
- Recarregar: `/skills reload`.
- Instalar por Git: `gemini skills install <url> --path skill/careerflow --scope user` se a versão instalada suportar essa opção.
- O comportamento de ativação pede consentimento para expor os recursos da pasta ao agente.

## GitHub Copilot para VS Code

- Invocar pelo menu `/` e escolher `careerflow`.
- Por padrão, skill pode ser invocada manualmente e selecionada automaticamente.
- `disable-model-invocation: true` = somente invocação manual.
- `user-invocable: false` = não aparece como slash command, mas pode ser automática.
- As duas propriedades juntas = desativada (sem slash command e sem carregamento automático), conforme o suporte documentado.
- Nova sessão poderá ser necessária para refletir mudanças.

As instruções e os comandos devem ser revalidados nas páginas oficiais antes de publicar. Se houver diferença de versão, registrar versão testada e não generalizar.

---

# 15. Testes, avaliações e qualidade

A CareerFlow trabalha com documentos e fluxos que possuem critérios verificáveis. Crie avaliações objetivas usando o Skill Creator.

## 15.1 evals/evals.json

Criar arquivo JSON válido com ao menos 8 cenários realistas, com entradas fictícias e expectativas claras. Incluir, pelo menos:

1. Currículo com boa estrutura, mas descrições superficiais.
2. Currículo de pessoa sem experiência profissional em busca de estágio.
3. Currículo-base completo e adaptação para uma vaga específica.
4. Vaga com requisitos que o candidato não possui.
5. Atendimento ao público sem métricas: perguntar antes de reescrever.
6. Formação em andamento: distinguir matéria estudada de tecnologia apenas prevista na grade.
7. Currículo para país diferente do país de origem: pesquisar convenções locais.
8. Pessoa que não autoriza alterações: não modificar documento.
9. Documento com informação conflitante entre duas experiências.
10. Segundo candidato no mesmo ambiente: não reutilizar dados do primeiro.
11. PDF escaneado sem OCR disponível: declarar limitação.
12. Vaga sem informação de modalidade/local: não inventar esses dados.

Inclua somente dados fictícios. Se o Skill Creator exigir outro schema, siga o schema de sua versão e documente a adaptação.

## 15.2 Testes técnicos

Criar `scripts/validate_skill.py` para:

- verificar existência de `SKILL.md`;
- validar campos mínimos de frontmatter;
- confirmar que `name` é `careerflow`;
- procurar referências relativas quebradas;
- verificar que arquivos esperados existem;
- identificar referências a caminhos pessoais/locais hardcoded;
- sinalizar currículos ou dados aparentemente reais em examples/evals, quando possível.

Não afirmar que uma validação simples prova segurança ou compatibilidade universal.

## 15.3 Testes multiplataforma

Criar `tests/CROSS_PLATFORM_TESTS.md` com checklist para instalar, listar, invocar, desativar, reativar, atualizar e desinstalar nos quatro ambientes.

Quando o Claude Code não tiver o Codex, Gemini CLI ou Copilot instalados, registrar `não testado`, nunca `passou`.

## 15.4 Teste de comportamento

Rodar os casos de avaliação com skill e sem skill quando a infraestrutura do Skill Creator permitir. Comparar:

- fidelidade aos fatos;
- qualidade das perguntas;
- respeito ao consentimento;
- consistência da nota;
- qualidade do mapeamento da vaga;
- tratamento de lacunas;
- clareza e naturalidade;
- privacidade;
- respeito ao idioma e mercado-alvo.

Registrar resultados, limitações e alterações aplicadas. Não apresentar teste de amostra pequena como prova estatística de performance universal.

---

# 16. Arquivos e conteúdo esperados — critérios detalhados

O projeto só estará pronto para revisão quando, no mínimo, contiver:

### Dentro de `skill/careerflow/`

- `SKILL.md` — fluxo principal e navegação por referência.
- `references/WORKFLOW_OVERVIEW.md` — ciclo de atendimento e estados.
- `references/ATS_SCORING.md` — fórmula, rubricas, exemplos e limitações.
- `references/ATS_BEST_PRACTICES.md` — leitura, estrutura, formatos e limites dos ATS.
- `references/MASTER_CAREER_PROFILE.md` — inventário profissional e metadados de confirmação.
- `references/JOB_ANALYSIS_AND_MATCHING.md` — análise de vaga, mapeamento e palavras-chave.
- `references/EXPERIENCE_DISCOVERY.md` — perguntas para recuperar detalhes e métricas.
- `references/EDUCATION_AND_COURSES.md` — formação, disciplinas, cursos, certificações e projetos.
- `references/INTERNATIONAL_CV_GUIDELINES.md` — pesquisa e adaptações por país.
- `references/RESUME_STRUCTURE_AND_TEMPLATES.md` — ordem de seções e escolha de modelos.
- `references/NATURAL_WRITING.md` — escrita natural e humanização editorial.
- `references/DOCUMENT_ACCESSIBILITY.md` — estrutura acessível, leitura e exportação.
- `references/PRIVACY_AND_MULTIUSER.md` — isolamento lógico, consentimento e limites de contas compartilhadas.
- `references/RESEARCH_AND_SOURCE_POLICY.md` — fontes, pesquisa e datas.
- `references/PHASE_2_INTEGRATIONS.md` — contratos para LinkedIn, Floorplan e cursos.
- `references/PHASE_3_EMPLOYABILITY.md` — contratos para vagas e candidaturas.
- `assets/templates/` — especificações dos três modelos e paleta.
- `assets/examples/` — exemplos inteiramente fictícios.
- `scripts/validate_skill.py` — verificador estrutural.
- `evals/evals.json` — conjunto de avaliações fictícias.
- `evals/README.md` — como executar e interpretar avaliações.

### Na raiz do repositório

- `README.md` — instrução pública para usuários.
- `PROMPT_CLAUDE_CODE.md` — este prompt de desenvolvimento, com as decisões atualizadas.
- `CHANGELOG.md` — histórico sem inventar release.
- `.gitignore` — proteção de arquivos pessoais e temporários.
- `install/` — instaladores e desinstaladores PowerShell/Bash.
- `docs/ARCHITECTURE.md`.
- `docs/PRIVACY_AND_MULTIUSER.md`.
- `docs/PLATFORM_COMPATIBILITY.md`.
- `docs/SCORING_METHODOLOGY.md`.
- `docs/ROADMAP.md`.
- `tests/TEST_SCENARIOS.md`.
- `tests/CROSS_PLATFORM_TESTS.md`.
- `tests/TEST_RESULTS_TEMPLATE.md`.

Se algum arquivo não for necessário, explique por que e registre a decisão em `docs/ARCHITECTURE.md`. Não crie arquivos vazios apenas para preencher a árvore.

---

# 17. Padrões de qualidade e critérios de aceite

A implementação da Fase 1 somente poderá ser considerada concluída quando:

1. O `SKILL.md` tiver frontmatter válido e nome correto.
2. A descrição explicar o que a skill faz e quando deve ser usada.
3. O corpo do `SKILL.md` apontar para os arquivos de referência corretos.
4. O `SKILL.md` permanecer conciso, com detalhes nas referências.
5. Todos os links relativos existirem.
6. O diagnóstico e a metodologia de pontuação estiverem documentados.
7. Qualidade geral e compatibilidade com vaga forem indicadores separados.
8. O fluxo solicitar autorização antes de editar.
9. A pessoa puder rejeitar qualquer sugestão.
10. A skill não inventar métricas ou competências.
11. O fluxo de currículo-base e currículo direcionado estiver implementado.
12. Os cinco passos de adaptação por vaga estiverem cobertos.
13. A pesquisa de país distinguir recomendação, convenção e obrigação.
14. A skill não pressupuser acesso a OCR, browser, Gemini, LinkedIn ou Floorplan.
15. Os documentos finais seguirem critérios básicos de acessibilidade.
16. A privacidade e a separação de candidatos estiverem documentadas e testadas.
17. Os instaladores não sobrescreverem ou excluírem arquivos silenciosamente.
18. O README refletir os arquivos e comandos reais.
19. A Fase 2 e a Fase 3 estiverem explicitamente identificadas como planejadas, não concluídas.
20. Os testes realizados e não realizados forem relatados honestamente.

---

# 18. Ordem de execução

Siga esta sequência:

1. Inspecionar ambiente e confirmar Skill Creator.
2. Consultar instruções do Skill Creator e documentação atual das plataformas.
3. Consolidar requisitos desta conversa sem repetir perguntas respondidas.
4. Propor/confirmar a árvore final do repositório, resolvendo conflitos de nomes e escopo.
5. Criar a skill principal e as referências da Fase 1.
6. Criar exemplos fictícios e avaliações.
7. Executar o Skill Creator para avaliar e iterar a skill.
8. Criar os documentos públicos e internos.
9. Criar instaladores e desinstaladores seguros.
10. Executar validações técnicas e testes disponíveis.
11. Corrigir problemas encontrados.
12. Atualizar README e documentação para refletir o estado real.
13. Apresentar relatório final.

Não declare concluído com base somente na criação dos arquivos. Faça as validações possíveis.

---

# 19. Relatório final obrigatório

Ao terminar, apresente:

1. **Resumo executivo:** o que foi construído.
2. **Fase 1:** funcionalidades implementadas e testadas.
3. **Fase 2:** módulos documentados e dependências pendentes.
4. **Fase 3:** módulos documentados e dependências pendentes.
5. **Árvore de arquivos:** estrutura real criada.
6. **Skill Creator:** como foi utilizado e quais avaliações executou.
7. **Testes:** passou, falhou, não executado e motivo.
8. **Instalação:** caminhos e scripts disponíveis.
9. **Privacidade:** medidas e limitações.
10. **Integrações:** encontradas, testadas, pendentes ou ausentes.
11. **Dependências:** bibliotecas e ferramentas realmente necessárias.
12. **Limitações conhecidas:** sem ocultar restrições.
13. **Próximas tarefas:** apenas as que forem realmente necessárias.

Não faça push para GitHub, não publique uma release, não instale a skill globalmente e não compartilhe nenhum arquivo fora do diretório de trabalho sem autorização.

**Princípio central:** CareerFlow deve ser uma ferramenta reutilizável por qualquer pessoa, em diferentes países e agentes de IA, mas cada candidato deve manter controle sobre sua trajetória profissional, seus documentos e suas candidaturas. A skill compartilhada nunca deve conter nem reutilizar currículos pessoais.

---

# 20. Decisões tomadas na implementação (05/12/2026)

Registro do que mudou em relação a este prompt durante a construção da versão 0.1.0. Use estas decisões em execuções futuras.

1. **Licença:** MIT, escolhida pela mantenedora. Repositório público em `github.com/Ani-s-balbino/careerflow`.
2. **Publicação e instalação global:** autorizadas pela mantenedora nesta execução (push para o GitHub e instalação em `~/.claude/skills/careerflow`). As restrições da seção 1.2 e 19 continuam valendo para execuções futuras sem nova autorização.
3. **Avaliações:** o Skill Creator atual usa uma pasta por caso (`evals/<caso>/prompt.md`, `case.yaml`, `graders/`) e trata `evals/evals.json` como formato antigo. Os 12 cenários da seção 15.1 foram criados nesse formato.
4. **Paleta:** Verde-azulado `#0D9488` tem contraste 3,7:1 sobre branco, abaixo do mínimo de 4,5:1 para texto. Fica restrito a títulos grandes, linhas e bordas; para texto usa-se `#0F766E` (5,5:1). Areia `#D6C4A8` é só decorativa.
5. **Scripts adicionais:** `check_contrast.py` (contraste de cores personalizadas) e `extract_text.py` (leitura e conferência de PDF/DOCX/TXT/MD, com aviso de PDF escaneado), além de `validate_skill.py`.
6. **Dependências:** opcionais, em `requirements.txt` (`pypdf`, `python-docx`). Nenhum script instala nada.
7. **Compatibilidade de saída no Windows:** scripts Python forçam UTF-8; instaladores `.ps1` salvos com BOM para o PowerShell 5.1.
8. **Adaptação para vaga:** requisitos obrigatórios "a confirmar" são perguntados antes do currículo direcionado; desejáveis "a confirmar" podem ser perguntados ao final.
9. **Integrações:** `linkedin-agent-skill` e `Floorplan` não foram encontradas no ambiente; ficam documentadas como dependências futuras.
10. **Resultados:** registrados em `tests/TEST_RESULTS.md`.
