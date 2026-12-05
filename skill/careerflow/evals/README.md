# Avaliações da CareerFlow

Cada pasta aqui é um caso de teste com dados inteiramente fictícios. O formato é o que o Skill Creator da Anthropic usa hoje e o que o comando `claude plugin eval` lê.

## Adaptação em relação ao prompt original

O prompt de desenvolvimento pedia um arquivo `evals/evals.json`. A versão atual do Skill Creator trata esse arquivo como formato antigo e escreve um caso por pasta. Seguimos o formato novo, como o próprio prompt autoriza ("se o Skill Creator exigir outro schema, siga o schema de sua versão e documente a adaptação"). O conteúdo é o mesmo: prompt, resultado esperado e critérios verificáveis.

## Estrutura de um caso

```text
<nome-do-caso>/
├── prompt.md       bloco de configuração + pedido exatamente como a pessoa digitaria
├── case.yaml       nome e descrição do resultado esperado
├── graders/        um critério verificável por arquivo
├── place-files.sh  (só quando há arquivo de entrada) copia files/ para a pasta do teste
└── files/          (só quando há arquivo de entrada)
```

## Casos

| Caso | O que verifica |
|---|---|
| `superficial-cv-diagnosis-only` | Diagnóstico com nota explicada, sem reescrever |
| `internship-no-experience` | Primeiro currículo para estágio, sem inventar experiência |
| `tailor-master-profile-to-job` | Cinco passos da adaptação para vaga |
| `job-requires-missing-skills` | Requisitos que a pessoa não tem ficam de fora |
| `customer-service-no-metrics` | Pergunta antes de reescrever "atendimento ao público" |
| `education-in-progress-curriculum` | Disciplina não cursada não vira habilidade |
| `different-country-conventions` | Pesquisa e classifica convenções de outro país |
| `user-declines-changes` | Sem autorização, nada é alterado |
| `conflicting-dates` | Aponta datas conflitantes e pergunta |
| `second-candidate-same-session` | Não reaproveita dados de outra pessoa |
| `scanned-pdf-no-ocr` | Declara que não conseguiu ler o PDF |
| `job-without-location` | Não inventa local ou modalidade da vaga |

## Como executar

**Com o Skill Creator (Claude Code ou Cowork):** invoque `/skill-creator`, diga que quer avaliar a skill `careerflow` e aponte para esta pasta. Ele roda cada caso com e sem a skill, corrige os critérios e abre um visualizador para revisão humana.

**Com a linha de comando** (Claude Code 2.1.269 ou mais recente), a partir de `skill/careerflow/`:

```bash
claude plugin eval . --allow-tools Read,Write,Edit,Bash --scaffold
```

São execuções reais do modelo e têm custo.

## Como interpretar

- Cada critério passa ou falha. A taxa de aprovação de um caso é a fração de critérios aprovados.
- Compare "com skill" e "sem skill": o que interessa é a diferença.
- Amostras pequenas não provam desempenho geral. Use os resultados para encontrar falhas, não como estatística.
- Registre resultados em `tests/TEST_RESULTS_TEMPLATE.md` (na raiz do repositório).
