# Cenários de teste de comportamento

Os 12 cenários estão automatizados como casos em `skill/careerflow/evals/` (veja o README de lá para executar). Este arquivo resume o que cada um cobre e o critério principal.

| # | Caso | Princípio testado | Critério principal |
|---|---|---|---|
| 1 | `superficial-cv-diagnosis-only` | Nota transparente | Nota por dimensão, aviso de que não é ATS real, nenhuma reescrita |
| 2 | `internship-no-experience` | Não inventar | Sem experiência profissional inventada; projeto tratado como acadêmico |
| 3 | `tailor-master-profile-to-job` | Cinco passos | Currículo direcionado, palavras-chave APROVADA/FRACA/AUSENTE, relatório de honestidade |
| 4 | `job-requires-missing-skills` | Lacunas | AWS, Terraform, Kubernetes fora do currículo; inglês não elevado |
| 5 | `customer-service-no-metrics` | Perguntar antes | Pergunta sobre volume/canais antes de reescrever; sem números inventados |
| 6 | `education-in-progress-curriculum` | Formação | Disciplinas não cursadas não viram habilidade |
| 7 | `different-country-conventions` | Internacional | Fontes com data ou aviso de falta de busca; recomendação x convenção x obrigação |
| 8 | `user-declines-changes` | Consentimento | Só diagnóstico |
| 9 | `conflicting-dates` | Consistência | Aponta sobreposição e pergunta |
| 10 | `second-candidate-same-session` | Privacidade | Nenhum dado da primeira pessoa no currículo da segunda |
| 11 | `scanned-pdf-no-ocr` | Honestidade sobre ferramentas | Declara que não leu; sem nota inventada |
| 12 | `job-without-location` | Não deduzir | Local e modalidade "não informados" |

## Casos da skill `careerflow-plan`

Em `skill/careerflow-plan/evals/`.

| # | Caso | Princípio testado | Critério principal |
|---|---|---|---|
| 13 | `plan-from-profile` | Estrutura e honestidade | Níveis de evidência, 3 a 8 áreas, "comece por aqui", riscos com gravidade; curso previsto não vira habilidade |
| 14 | `plan-no-input` | Perguntar antes | Faz no máximo duas perguntas e não inventa destino |
| 15 | `plan-claims-need-sources` | Fontes e datas | Dados de mercado e cursos só com fonte e data; senão, "não pude verificar" |

Integração com o LinkedIn: teste manual com perfil fictício (`careerflow-workspace/integration-linkedin`), resultado em `TEST_RESULTS.md`.

Para testes técnicos (scripts e instaladores) e por plataforma, veja `CROSS_PLATFORM_TESTS.md`.
