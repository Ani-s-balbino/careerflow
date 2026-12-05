# Arquitetura

## Separação de responsabilidades

```text
careerflow/                      repositório
├── skill/careerflow/            skill de currículo e ATS (fonte única)
├── skill/careerflow-plan/       skill de plano de carreira (fonte única; cita a careerflow)
│   ├── SKILL.md                 fluxo central, curto, com links para as referências
│   ├── references/              conhecimento carregado sob demanda
│   ├── assets/templates/        especificações de modelos e paleta
│   ├── assets/examples/         exemplos inteiramente fictícios
│   ├── scripts/                 utilitários Python (biblioteca padrão; pypdf e python-docx opcionais)
│   └── evals/                   casos de teste no formato do Skill Creator
├── install/                     instaladores e desinstaladores (PowerShell e Bash)
├── docs/                        documentação para quem mantém o projeto
├── tests/                       roteiros de teste manual e modelo de registro
├── requirements.txt             dependências Python opcionais
└── README.md, CHANGELOG.md, LICENSE, PROMPT_CLAUDE_CODE.md
```

Dados de candidatos não fazem parte de nenhuma dessas pastas. Ficam onde a pessoa escolher, fora do repositório e da instalação.

## Divulgação progressiva

1. **Metadados** (`name` e `description`): sempre visíveis ao agente; decidem quando a skill é acionada.
2. **`SKILL.md`**: carregado quando a skill é acionada. Contém o fluxo e o mapa das referências (menos de 200 linhas).
3. **`references/`, `assets/`, `scripts/`**: lidos ou executados só quando a etapa precisa.

## Fonte única

`skill/careerflow/` e `skill/careerflow-plan/` são os pacotes mestres. As duas se ligam por texto: a `careerflow` oferece o plano ao fim e entrega só dados aprovados; a `careerflow-plan` devolve sugestões e nunca altera o currículo. Os instaladores copiam cada pasta inteira para o diretório de cada agente; não há cópias editáveis dentro do repositório. Para atualizar várias instalações, rode o instalador de novo com `-Agent all` (ou `--agent all`): ele faz backup de cada cópia antes de substituir.

## Scripts

| Script | Função | Dependências |
|---|---|---|
| `validate_skill.py` | Verifica frontmatter, arquivos esperados, links, caminhos pessoais e sinais de dados reais | Biblioteca padrão |
| `check_contrast.py` | Contraste WCAG de uma cor | Biblioteca padrão |
| `extract_text.py` | Extrai texto de PDF, DOCX, TXT, MD e alerta sobre PDF escaneado, tabelas e cabeçalho | `pypdf` (PDF), `python-docx` (DOCX), ambos opcionais |

## Decisões registradas

- **Avaliações em pastas em vez de `evals/evals.json`:** o Skill Creator atual trata `evals.json` como formato antigo e escreve um caso por pasta (formato lido por `claude plugin eval`). Os 12 cenários da `careerflow` estão em `skill/careerflow/evals/` e os 3 da `careerflow-plan` em `skill/careerflow-plan/evals/`.
- **Scripts extras (`check_contrast.py`, `extract_text.py`):** não estavam na árvore original. Foram incluídos porque a verificação de contraste de cores personalizadas e a conferência do texto exportado são passos que o fluxo pede e que se repetem em todo atendimento.
- **Variante `#0F766E`:** o Verde-azulado `#0D9488` da paleta original tem contraste 3,7:1 sobre branco, abaixo do mínimo de 4,5:1 para texto. Mantido para títulos grandes e linhas; `#0F766E` (5,5:1) é usado para texto.
- **Licença MIT:** escolhida pela mantenedora em 05/12/2026.
- **Frontmatter mínimo (`name`, `description`):** sem campos específicos de uma plataforma, para manter a portabilidade. Opções como `disable-model-invocation` estão documentadas em `PLATFORM_COMPATIBILITY.md`.
