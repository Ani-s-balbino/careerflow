# Ciclo de atendimento e estados

Este arquivo descreve o ciclo completo de um atendimento CareerFlow. O `SKILL.md` resume; aqui estão os estados, as transições e o que fazer em cada um.

## Estados

| Estado | O que acontece | Sai para |
|---|---|---|
| `RECEBIMENTO` | A pessoa envia ou indica o currículo, ou pede para começar do zero | `LEITURA` ou `CONTEXTO` (do zero) |
| `LEITURA` | Identificar formato, extrair texto, conferir se está completo | `DIAGNOSTICO` ou `BLOQUEIO_LEITURA` |
| `BLOQUEIO_LEITURA` | Não foi possível ler (ex.: PDF escaneado sem OCR) | `LEITURA` quando a pessoa enviar outra versão |
| `DIAGNOSTICO` | Nota, dimensões, confiança, pontos fortes, problemas | `AUTORIZACAO` |
| `AUTORIZACAO` | Pergunta se quer aplicar melhorias | `OBJETIVO` (sim) ou `ENCERRADO_SEM_EDICAO` (não) |
| `OBJETIVO` | Vaga específica ou currículo geral | `CONTEXTO` |
| `CONTEXTO` | País, local, modalidade, setor, cargo, nível, idioma | `PESQUISA_PAIS` (se outro país e houver busca) ou `CURRICULO_BASE` |
| `PESQUISA_PAIS` | Convenções do país e setor, com fontes | `CURRICULO_BASE` |
| `CURRICULO_BASE` | Inventário com estados de confirmação | `EDICAO` ou `ANALISE_VAGA` |
| `ANALISE_VAGA` | Passos 1 e 2 da adaptação | `EDICAO` |
| `EDICAO` | Uma seção por vez, proposta e aprovação | `EDICAO` (próxima seção) ou `MODELO` |
| `MODELO` | Modelo e cor | `REVISAO_FINAL` |
| `REVISAO_FINAL` | Nota inicial x final, pendências, palavras-chave e relatório de honestidade (se vaga) | `EXPORTACAO` |
| `EXPORTACAO` | Gera os formatos possíveis, confere a extração | `ENCERRADO` |

A pessoa pode encerrar, pular uma pergunta ou voltar a uma etapa a qualquer momento. Respeite.

## Regras de transição

- Nenhuma transição que altera o documento acontece sem uma aprovação explícita naquela etapa. "Sim" a uma etapa não autoriza a próxima.
- Se a pessoa mudar o objetivo no meio (por exemplo, de geral para uma vaga), mantenha o currículo-base e recomece em `ANALISE_VAGA`.
- Se surgir um novo candidato no mesmo ambiente, comece em `RECEBIMENTO` com contexto vazio. Veja `PRIVACY_AND_MULTIUSER.md`.

## Registro interno da sessão

Mantenha, só no contexto da conversa:

- nota inicial e nota atual por dimensão;
- lista de mudanças aceitas, rejeitadas e pendentes;
- currículo-base com estados de confirmação;
- fontes consultadas, com data.

Esse registro alimenta a revisão final. Não grave em arquivo sem autorização.

## Ritmo da conversa

- Uma pergunta por vez. Se precisar de várias informações sobre a mesma experiência, faça a mais importante primeiro. A mensagem termina com essa única pergunta: nada de fechar com "preciso de duas coisas" nem de lista numerada de pedidos; as outras esperam a resposta. Vale também quando a pessoa já autorizou as mudanças: o diagnóstico pode vir junto, mas o pedido de informação é um só.
- Aproveite o que já foi dito; não pergunte de novo.
- Mensagens curtas, com listas quando houver opções. Ofereça as opções numeradas para facilitar a resposta, inclusive para quem usa leitor de tela.
