# Currículo-base (Master Career Profile)

O currículo-base é o inventário mais completo da trajetória da pessoa. Ele é a fonte de verdade: todo currículo direcionado é derivado dele e nunca o substitui.

## Conteúdo

- Identificação e contato (apenas o necessário para currículo: nome, e-mail, telefone, cidade/país, links profissionais).
- Experiências profissionais: organização, cargo, local, período, modalidade, responsabilidades, atividades, ferramentas, metodologias, público, volume, resultados, entregas.
- Cargos anteriores na mesma organização (promoções).
- Projetos profissionais e pessoais relevantes.
- Voluntariado.
- Formação: instituição, curso, nível, status, início, conclusão (ou previsão), disciplinas relevantes já cursadas, projetos e atividades práticas.
- Cursos e certificações: nome, instituição, status, data, carga horária se conhecida, competências.
- Idiomas e certificações linguísticas, com o nível declarado pela pessoa.
- Competências técnicas, ferramentas, tecnologias, metodologias, competências comportamentais (com evidência).
- Portfólio, publicações, prêmios.

Não inclua por padrão: CPF, RG, passaporte, número de documento, endereço completo, data de nascimento, estado civil, foto, informação de saúde ou deficiência, religião, orientação sexual. Só considere algum desses se a convenção do país exigir ou recomendar, verificada com fonte, e se a pessoa quiser.

## Estado de cada informação

| Estado | Significado | Pode ir para o currículo? |
|---|---|---|
| `confirmed` | Confirmada pela pessoa ou por documento fornecido | Sim |
| `estimated` | Estimativa que a pessoa justificou e aprovou | Sim, marcada como aproximada ("cerca de", "aprox.") |
| `unconfirmed` | Inferida ou ambígua, aguardando confirmação | Não, até confirmar |
| `not_provided` | A pessoa não informou | Não |

Informação de origem também ajuda: "do currículo enviado", "dito na conversa em resposta à pergunta X".

## Representação interna (sugestão)

A pessoa nunca precisa ver ou escrever isso. Serve para você manter o inventário organizado.

```yaml
experiencias:
  - organizacao: {valor: "Mercado Exemplo Ltda.", estado: confirmed, origem: curriculo}
    cargo: {valor: "Operadora de caixa", estado: confirmed, origem: curriculo}
    periodo: {inicio: "2021-03", fim: "2023-06", estado: confirmed}
    atividades:
      - {valor: "Atendimento no caixa e no balcão de trocas", estado: confirmed, origem: conversa}
    resultados:
      - {valor: "cerca de 120 atendimentos por turno", estado: estimated, origem: conversa,
         justificativa: "média informada pela pessoa com base no relatório do caixa"}
```

## Regras

- Ao criar um currículo direcionado, copie do currículo-base só o que for `confirmed` ou `estimated`.
- Se uma informação nova surgir durante a adaptação, atualize o currículo-base primeiro.
- Conflitos (datas sobrepostas, cargo com dois nomes) ficam `unconfirmed` até a pessoa resolver.
- Não crie arquivo do currículo-base sem autorização. Se autorizado, confirme o caminho e o nome do arquivo, fora da pasta da skill. Formatos sugeridos: Markdown ou DOCX legível pela pessoa.
- A pessoa pode usar a CareerFlow sem salvar nada.
