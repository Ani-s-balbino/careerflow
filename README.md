# CareerFlow

**Skills de currículo, ATS e plano de carreira para agentes de IA. Servem ao Claude Code, ao OpenAI Codex, ao Gemini CLI e ao GitHub Copilot no VS Code.**

O projeto tem duas skills que trabalham juntas:

- **`careerflow`** conduz uma conversa para analisar um currículo, explicar uma nota de qualidade, recuperar detalhes da experiência por perguntas e adaptar o documento a uma vaga ou a outro país, sempre com a aprovação da pessoa a cada mudança.
- **`careerflow-plan`** monta um plano de carreira e de estudos a partir do currículo-base e das lacunas de uma vaga. O método vem dos critérios do [Floorplan](https://github.com/haydenschmitty/floorplan), adaptados de código para carreira.

As duas seguem o padrão aberto Agent Skills. Por isso funcionam no Claude Code, no Codex, no Gemini CLI e no Copilot (VS Code), cada um lendo a skill da sua própria pasta. Veja [Compatibilidade](#compatibilidade-com-outros-agentes).

> **Importante:** CareerFlow não é um ATS e não garante aprovação em processo seletivo. A nota é uma avaliação heurística, documentada e explicável. Cada empresa usa ferramentas e critérios próprios.

## Índice

- [Status](#status)
- [Compatibilidade com outros agentes](#compatibilidade-com-outros-agentes)
- [Princípios](#princípios)
- [Arquitetura](#arquitetura)
- [Requisitos e dependências](#requisitos-e-dependências)
- [Instalação](#instalação)
- [Ativar, usar e desativar](#ativar-usar-e-desativar)
- [Exemplos de uso](#exemplos-de-uso)
- [Fluxo de atendimento](#fluxo-de-atendimento)
- [Currículo-base e adaptação por vaga](#currículo-base-e-adaptação-por-vaga)
- [Pontuação e limites](#pontuação-e-limites)
- [Privacidade](#privacidade)
- [Formatos e acessibilidade](#formatos-e-acessibilidade)
- [Testes](#testes)
- [Atualizar e desinstalar](#atualizar-e-desinstalar)
- [Contribuições](#contribuições)
- [Licença](#licença)
- [Documentação oficial](#documentação-oficial)

## Status

Versão 0.2.0, de 05/12/2026.

| Componente | Situação |
|---|---|
| Fase 1 — Currículo e ATS (`careerflow`) | Implementada e testada |
| Fase 2 — Plano de carreira (`careerflow-plan`) | Implementada e testada |
| Fase 2 — Alinhamento com o LinkedIn | Implementado como integração opcional com a `li-profile`; testado com perfil fictício |
| Instaladores PowerShell e Bash (duas skills) | Testados (Windows 11, PowerShell 5.1 e Git Bash) |
| Avaliações de comportamento | 15 casos, todos executados com e sem a skill, no Claude Code |
| Codex, Gemini CLI, Copilot | Suportados pelo padrão e pelos instaladores; testes de comportamento feitos só no Claude Code (veja abaixo) |
| Fase 3 — Vagas e candidaturas | Planejada |

Detalhes em [docs/ROADMAP.md](docs/ROADMAP.md) e [tests/TEST_RESULTS.md](tests/TEST_RESULTS.md).

## Compatibilidade com outros agentes

As skills são pastas com `SKILL.md` e arquivos de apoio, o formato do padrão Agent Skills. Os quatro agentes abaixo carregam esse formato, e o instalador copia as duas skills para a pasta correta de cada um.

| Agente | Pasta de instalação (pessoal) | Instalador testado |
|---|---|---|
| Claude Code | `~/.claude/skills/` | sim |
| OpenAI Codex | `~/.agents/skills/` | sim, cria a pasta certa |
| Gemini CLI | `~/.agents/skills/` ou `~/.gemini/skills/` | sim, cria a pasta certa |
| GitHub Copilot (VS Code) | `~/.copilot/skills/` | sim, cria a pasta certa |

O que foi e o que não foi verificado: os testes de comportamento (as 15 avaliações) rodaram no Claude Code, porque os outros três agentes não estão instalados no computador de desenvolvimento. Nos outros três foi verificado só que o instalador coloca as pastas no lugar documentado. Os textos das skills não dependem de recursos exclusivos do Claude. Se algo se comportar diferente no seu agente, abra uma issue com a plataforma e a versão.

## Princípios

- **Verdade profissional:** nada de experiências, datas, métricas, tecnologias, idiomas ou certificações inventados.
- **Controle da pessoa:** cada mudança é proposta e só entra com aprovação. Recusar é sempre possível.
- **Adaptação internacional:** pesquisa convenções do país e do setor; o padrão brasileiro não é tratado como universal.
- **Clareza sobre ATS:** explica o que foi avaliado e o que não se pode saber sobre o sistema de uma empresa.
- **Escrita natural:** menos frases genéricas, sem tentar enganar detectores de IA.
- **Privacidade:** a skill não guarda currículos e não mistura dados de pessoas diferentes.
- **Acessibilidade:** documentos com títulos reais, ordem lógica, texto selecionável e contraste adequado.
- **Portabilidade:** padrão aberto Agent Skills.

## Arquitetura

```text
careerflow/
├── README.md, CHANGELOG.md, LICENSE, PROMPT_CLAUDE_CODE.md, requirements.txt, .gitignore
├── skill/careerflow/          ← skill de currículo e ATS (é instalada)
│   ├── SKILL.md
│   ├── references/            15 guias carregados sob demanda
│   ├── assets/templates/      modelos Clássico, Borda areia, Geométrico e paleta
│   ├── assets/examples/       exemplos fictícios
│   ├── scripts/               validate_skill.py, check_contrast.py, extract_text.py
│   └── evals/                 12 casos de teste
├── skill/careerflow-plan/     ← skill de plano de carreira (é instalada)
│   ├── SKILL.md
│   ├── references/            6 guias (método, checagens, modelo, cursos, LinkedIn)
│   ├── assets/examples/       plano fictício
│   └── evals/                 3 casos de teste
├── install/                   install.ps1, install.sh, uninstall.ps1, uninstall.sh
├── docs/                      ARCHITECTURE, PRIVACY_AND_MULTIUSER, PLATFORM_COMPATIBILITY, SCORING_METHODOLOGY, ROADMAP
└── tests/                     TEST_SCENARIOS, CROSS_PLATFORM_TESTS, TEST_RESULTS, TEST_RESULTS_TEMPLATE
```

Currículos reais nunca ficam no repositório nem na pasta da skill. Mais em [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

## Requisitos e dependências

**Necessário:**

- Um agente compatível: Claude Code, OpenAI Codex, Gemini CLI ou GitHub Copilot no VS Code.
- Permissão para o agente ler os arquivos que você indicar.

**Opcional** (a skill funciona sem; avisa quando falta):

| Item | Para quê |
|---|---|
| Python 3.8 ou mais recente | Rodar os scripts da skill |
| `pypdf` 6.21.4 ou mais recente, com Python 3.9 ou mais recente | Ler e conferir PDF (`extract_text.py`) |
| `python-docx` | Ler e conferir DOCX (`extract_text.py`) |
| Busca na web no agente | Pesquisar convenções de outros países |
| Ferramenta de geração de DOCX/PDF no agente | Exportar nesses formatos |
| Git | Instalar a partir do GitHub |
| Skills `li-*` do [linkedin-agent-skill](https://github.com/Jakeschincariol/linkedin-agent-skill) (MIT) | Opcional: pontuar e reescrever o LinkedIn com a `li-profile`. Sem elas, o alinhamento sai em texto, sem a pontuação delas |

Para instalar as bibliotecas Python opcionais:

```powershell
python -m pip install -r requirements.txt
```

A skill nunca instala nada sozinha.

Para usar o alinhamento com o LinkedIn, instale as skills do projeto de Jakeschincariol (crédito do autor; licença MIT) seguindo o README dele. A CareerFlow só usa a `li-profile` e, se houver, a `li-human`; nunca publica nem edita seu perfil.

O Floorplan **não** precisa ser instalado. Ele é uma ferramenta para mapear código; só o método dele foi adaptado, em texto próprio, na `careerflow-plan`.

## Instalação

Baixe o projeto:

```powershell
git clone https://github.com/Ani-s-balbino/careerflow.git
```

```powershell
cd careerflow
```

Ou baixe o ZIP pelo botão **Code → Download ZIP** no GitHub e extraia.

### Instalação automática

O instalador copia as pastas `skill/careerflow/` e `skill/careerflow-plan/` inteiras para o destino, mostra origem e destino, pergunta antes de atualizar, faz backup da versão anterior (`careerflow.backup-AAAAMMDD-HHMMSS`) e se recusa a sobrescrever outra skill com o mesmo nome de pasta. Por padrão instala as duas; use `-Skill careerflow` ou `-Skill careerflow-plan` para uma só.

**Windows (PowerShell):**

```powershell
.\install\install.ps1 -Agent claude -Scope user
```

Troque `claude` por `codex`, `gemini`, `copilot` ou `all`. Opções:

| Opção | Efeito |
|---|---|
| `-Scope workspace -Workspace "C:\caminho\do\projeto"` | Instala só naquele projeto |
| `-DryRun` | Mostra o que faria, sem copiar |
| `-Force` | Atualiza sem perguntar (com backup) |
| `-Skill careerflow` ou `careerflow-plan` | Instala só uma das duas (padrão: `all`) |
| `-GeminiDir gemini` | Usa `~/.gemini/skills` em vez de `~/.agents/skills` |

Se o Windows bloquear a execução de scripts, rode só nesta janela:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

**macOS, Linux ou WSL (Bash):**

```bash
bash ./install/install.sh --agent claude --scope user
```

Mesmas opções: `--scope workspace --workspace CAMINHO`, `--dry-run`, `--force`, `--gemini-dir gemini`, `--skill careerflow|careerflow-plan|all`.

### Destinos

| Agente | Pessoal | Projeto |
|---|---|---|
| Claude Code | `~/.claude/skills/<skill>/` | `.claude/skills/<skill>/` |
| OpenAI Codex | `~/.agents/skills/<skill>/` | `.agents/skills/<skill>/` |
| Gemini CLI | `~/.agents/skills/<skill>/` (padrão) ou `~/.gemini/skills/<skill>/` | `.agents/skills/<skill>/` ou `.gemini/skills/<skill>/` |
| GitHub Copilot (VS Code) | `~/.copilot/skills/<skill>/` | `.github/skills/<skill>/` |

Onde está `<skill>`, use `careerflow` e `careerflow-plan`.
No Windows, `~` é a sua pasta de usuário (`%USERPROFILE%`). Codex e Gemini compartilham `~/.agents/skills/`; o instalador copia uma vez só. No Gemini, não mantenha a skill nos dois diretórios ao mesmo tempo.

A instalação pessoal vale para o seu usuário do sistema, não para todas as contas do computador.

### Instalação manual

Copie a **pasta inteira** de cada skill (não só o `SKILL.md`) para o destino da tabela. Exemplo para o Claude Code no Windows:

```powershell
Copy-Item -Recurse ".\skill\careerflow" "$HOME\.claude\skills\careerflow"
```

```powershell
Copy-Item -Recurse ".\skill\careerflow-plan" "$HOME\.claude\skills\careerflow-plan"
```

### Gemini CLI direto do GitHub

Se a sua versão do Gemini CLI suportar:

```bash
gemini skills install https://github.com/Ani-s-balbino/careerflow.git --path skill/careerflow --scope user
```

```bash
gemini skills install https://github.com/Ani-s-balbino/careerflow.git --path skill/careerflow-plan --scope user
```

### Sobre o Copilot

As instruções valem para o GitHub Copilot em ambientes que suportam Agent Skills, principalmente o VS Code. Não significam que o site Microsoft Copilot ou o Microsoft 365 Copilot carreguem a skill.

## Ativar, usar e desativar

Cada plataforma tem comandos próprios. Resumo (detalhes em [docs/PLATFORM_COMPATIBILITY.md](docs/PLATFORM_COMPATIBILITY.md)):

| Ação | Claude Code | Codex | Gemini CLI | Copilot (VS Code) |
|---|---|---|---|---|
| Listar | `/skills` | `/skills` | `/skills list` | menu `/` no chat |
| Invocar | `/careerflow` ou automático | `$careerflow` ou automático | automático, com consentimento | `/careerflow` ou automático |
| Desativar | `/skills` → selecionar → `Space` até `off` → `Esc` | `enabled = false` em `~/.codex/config.toml` | `/skills disable careerflow` | `user-invocable: false` e `disable-model-invocation: true` no frontmatter |
| Reativar | estado `on` | `enabled = true` e reiniciar | `/skills enable careerflow` | remover as duas linhas e abrir nova sessão |
| Recarregar | `/reload-skills` ou nova sessão | reiniciar | `/skills reload` | nova sessão |

`disable-model-invocation: true` deixa a skill só manual; não é desativação total.

## Exemplos de uso

```text
/careerflow Analise meu currículo anexado e me dê o diagnóstico. Não altere nada ainda.
```

```text
Tenho este currículo e esta vaga de analista administrativo. Adapta pra mim e me diz se vale me candidatar.
```

```text
Quero um currículo em inglês para vagas de suporte de TI no Canadá, trabalho remoto.
```

```text
Monte meu plano de carreira para virar analista de dados júnior em 12 meses, com estudo gratuito. Use meu currículo-base.
```

```text
Nunca trabalhei. Me ajuda a montar meu primeiro currículo para estágio?
```

## Fluxo de atendimento

1. **Recebimento:** você envia o currículo (PDF, DOCX, TXT, Markdown ou texto colado) ou pede para começar do zero.
2. **Leitura:** a skill extrai o texto e diz o que não conseguiu ler. PDF escaneado sem OCR disponível é informado, nunca simulado.
3. **Diagnóstico:** nota de 0 a 100 por dimensão, nível de confiança, pontos fortes, problemas e recomendações.
4. **Autorização:** pergunta se você quer aplicar as melhorias. Se não, para aqui.
5. **Objetivo:** vaga específica ou currículo geral.
6. **Contexto:** país, cidade, modalidade, setor, cargo, nível e idioma, uma pergunta por vez.
7. **Edição por etapas:** cada seção é proposta com original, nova versão, motivo e efeito na nota.
8. **Modelo e cor:** Clássico, Clássico com borda areia ou Geométrico; cores Grafite `#111827`, Azul `#1E40AF`, Verde-azulado `#0D9488` (texto em `#0F766E`), Vinho `#991B1B` ou personalizada.
9. **Revisão final e exportação:** nota inicial e final, mudanças aceitas e pendentes, arquivos realmente gerados.

## Currículo-base e adaptação por vaga

O **currículo-base** é o inventário completo da sua trajetória, com cada informação marcada como confirmada, estimada (justificada por você), a confirmar ou não informada. O **currículo direcionado** é derivado dele para uma vaga e não o substitui.

Para cada vaga: análise da descrição, mapeamento de requisitos (comprovado, parcial, a confirmar, lacuna), currículo direcionado, verificação de até 15 palavras-chave (APROVADA, FRACA, AUSENTE) e relatório de honestidade com recomendação. Nada entra só porque aparece na vaga.

## Pontuação e limites

Dois indicadores separados:

- **Qualidade geral:** estrutura e leitura por ATS (20), experiência (25), habilidades e palavras-chave (20), resumo (10), formação e cursos (10), detalhamento e consistência (15).
- **Compatibilidade com a vaga:** só com descrição de vaga; requisitos obrigatórios pesam mais.

Rubricas e fórmula em [skill/careerflow/references/ATS_SCORING.md](skill/careerflow/references/ATS_SCORING.md); resumo em [docs/SCORING_METHODOLOGY.md](docs/SCORING_METHODOLOGY.md). A skill não repete estatísticas sobre ATS sem fonte primária.

## Privacidade

- O pacote não contém currículos reais nem dados de candidatos.
- Nada é salvo sem sua autorização, e nunca na pasta da skill.
- Dados de uma pessoa não são usados para outra, nem a memória de conversas antigas.
- Nada é enviado a serviços externos sem explicação e consentimento.
- Sem telemetria.

Uma skill não isola pessoas que compartilham o mesmo usuário do sistema e a mesma conta de IA. Para dados pessoais, use contas separadas. Mais em [docs/PRIVACY_AND_MULTIUSER.md](docs/PRIVACY_AND_MULTIUSER.md).

## Formatos e acessibilidade

Entrada: PDF, DOCX, TXT, Markdown, conforme as ferramentas do agente. Saída: DOCX, PDF, Markdown ou TXT, apenas os que o ambiente consegue gerar.

Os documentos finais usam estilos de título reais, ordem de leitura lógica, texto selecionável, nada essencial em imagem, tabela ou caixa de texto, e contraste mínimo de 4,5:1 (WCAG 2.2). Quando o modelo visual puder atrapalhar a leitura automática, a skill oferece também uma versão simplificada. A cor é sempre informada por nome e código.

## Testes

```powershell
python skill/careerflow/scripts/validate_skill.py skill/careerflow
```

```powershell
python skill/careerflow/scripts/validate_skill.py skill/careerflow-plan
```

Resultados da versão atual em [tests/TEST_RESULTS.md](tests/TEST_RESULTS.md). Roteiros em [tests/](tests/). Para rodar as avaliações de comportamento, veja [skill/careerflow/evals/README.md](skill/careerflow/evals/README.md) e as pastas `evals/` de cada skill.

## Atualizar e desinstalar

**Atualizar:** baixe a versão nova (`git pull`) e rode o instalador de novo. Ele pergunta antes e faz backup da versão anterior. Depois, recarregue o agente.

**Desinstalar:**

```powershell
.\install\uninstall.ps1 -Agent claude -Scope user
```

```bash
bash ./install/uninstall.sh --agent claude --scope user
```

O desinstalador mostra o caminho, pede confirmação e só apaga a pasta se ela for mesmo uma skill do projeto (aceita `-Skill` para escolher uma). Backups e seus documentos não são tocados. Para apenas desativar sem apagar, veja a tabela de [Ativar, usar e desativar](#ativar-usar-e-desativar).

## Contribuições

Sugestões, correções, testes em outras plataformas e países são bem-vindos. Ao abrir uma issue ou pull request:

1. Descreva o cenário e a plataforma/versão.
2. Não anexe currículos reais nem dados pessoais; use exemplos fictícios.
3. Rode `validate_skill.py` antes de enviar mudanças na skill.
4. Não marque integração como pronta sem teste.
5. Registre mudanças de metodologia no `CHANGELOG.md`.

## Licença

[MIT](LICENSE).

## Documentação oficial

- [Claude Code — Skills](https://code.claude.com/docs/en/skills)
- [Anthropic — Skill Creator](https://github.com/anthropics/skills/tree/main/skills/skill-creator)
- [OpenAI Codex — Skills](https://developers.openai.com/codex/skills)
- [Gemini CLI — Agent Skills](https://geminicli.com/docs/cli/skills/)
- [GitHub Copilot — Agent Skills no VS Code](https://code.visualstudio.com/docs/agent-customization/agent-skills)
- [Agent Skills — padrão aberto](https://agentskills.io/)
- [linkedin-agent-skill](https://github.com/Jakeschincariol/linkedin-agent-skill) (integração opcional)
- [Floorplan](https://github.com/haydenschmitty/floorplan) (inspiração do método do plano)

---

Projeto pessoal independente. CareerFlow não é afiliado, endossado ou mantido pela Anthropic, OpenAI, Google, Microsoft, Jobstep ou pelas empresas citadas como referência.
