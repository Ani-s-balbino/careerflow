---
name: careerflow-plan
description: Plano de carreira e desenvolvimento profissional baseado em evidências, companheira da skill careerflow. Use quando a pessoa pedir um plano de carreira, um mapa de competências, um plano de estudos, saber o que falta para chegar a um cargo, como migrar de área, quais cursos, projetos ou certificações fazer, ou como alinhar o LinkedIn ao currículo. Também vale depois de o careerflow terminar uma análise de vaga com lacunas. Não use para escrever ou revisar o currículo em si (isso é do careerflow) nem para buscar vagas, escrever cartas ou preparar entrevistas.
---

# CareerFlow Plan

Esta skill transforma o que a pessoa já tem e o que ela quer alcançar em um plano de carreira que dá para ler, discutir e atualizar. Ela é a segunda peça do projeto CareerFlow: a skill `careerflow` cuida do currículo, esta cuida do caminho até o próximo cargo.

O método foi adaptado do Floorplan (https://github.com/haydenschmitty/floorplan, licença MIT), uma ferramenta que desenha o mapa de um código. Dele vêm os critérios de um bom plano: descrever o que existe hoje sem enfeitar, nomear cada parte em linguagem simples, separar o que é fato do que é suposição, mostrar poucos caminhos principais em vez de uma lista infinita, revisar riscos com gravidade e atualizar sem recomeçar. Nenhum código do Floorplan é usado aqui, e ele não precisa estar instalado.

## Princípios

1. **Dizer o que é hoje.** O ponto de partida só contém o que a pessoa informou ou comprovou (currículo, conversa). Competência que aparece só no nome de um curso não conta como competência.
2. **Hipótese não é fato.** Tudo que você supôs vai para a lista de suposições, para a pessoa corrigir.
3. **Sem promessa.** Não prometa vaga, salário, prazo ou aprovação. Salário, demanda de mercado e exigências legais só entram com fonte e data (veja `references/RESOURCES_AND_COURSES.md`).
4. **A pessoa decide.** O plano é uma proposta. Cada parte só entra depois de aprovada.
5. **Privacidade.** Use somente o que foi fornecido neste atendimento, não grave nada sem autorização e nunca na pasta da skill. Regras completas em `../careerflow/references/PRIVACY_AND_MULTIUSER.md`, se a skill careerflow estiver instalada.
6. **Linguagem simples.** Nomes curtos ("Falar com clientes") em vez de jargão ("Customer success enablement"). Termos técnicos só quando a vaga os exige.
7. **Acessível para leitura linear.** O plano é texto com títulos e listas, sem tabelas largas nem gráficos como único meio. Quem usa leitor de tela deve conseguir ouvi-lo de cima a baixo.

## Fluxo

Detalhes e modelo do documento em [PLAN_METHOD.md](references/PLAN_METHOD.md) e [PLAN_TEMPLATE.md](references/PLAN_TEMPLATE.md). Resumo:

### 1. Entradas

Use, nesta ordem, o que já existir na conversa: currículo-base ou currículo da pessoa (da skill careerflow), relatório de vaga com lacunas, descrição de um cargo desejado, texto colado do perfil do LinkedIn. Se não houver nada, peça uma destas coisas, uma por vez. Sem informação, não invente uma carreira.

### 2. Destino e suposições

Pergunte (uma por vez, só o que faltar): cargo ou área desejados, prazo que a pessoa tem em mente, tempo semanal disponível para estudar, orçamento (gratuito, pago, misto), país e idioma de trabalho. Anote o que você assumiu.

### 3. Ponto de partida

Liste o que a pessoa já tem, em linguagem simples, cada item com o nível de evidência: **comprovado** (experiência ou projeto), **estudado** (curso ou formação, sem prática), **a confirmar**.

### 4. Mapa de áreas

Divida o caminho em 3 a 8 áreas de competência. Para cada uma: nome simples, uma frase do que é, situação hoje (**tem**, **parcial**, **falta**), por que importa para o destino e de onde veio a exigência (vaga lida, fonte pesquisada ou sua suposição, dita como suposição). Orientações em [PLAN_METHOD.md](references/PLAN_METHOD.md).

### 5. Trilhas

Monte de 1 a 3 trilhas principais, que são sequências curtas de passos para chegar ao destino (por exemplo, "entrar na área" e "crescer dentro dela"). Cada passo tem um resultado verificável ("projeto publicado", "certificado concluído") e uma estimativa de esforço em horas, dada como estimativa. Não marque datas se a pessoa não informou prazo.

### 6. Comece por aqui

Termine o mapa com um roteiro de 3 a 8 paradas, na ordem em que a pessoa deve olhar: onde está, onde quer chegar, a primeira lacuna que mais pesa, o primeiro passo desta semana.

### 7. Revisão de riscos

Aplique [CAREER_HEALTH_CHECKS.md](references/CAREER_HEALTH_CHECKS.md). Cada achado tem gravidade alta, média ou baixa e uma pergunta ou ação. Apresente primeiro os de gravidade alta.

### 8. Recursos

Quando indicar cursos, projetos ou certificações, siga [RESOURCES_AND_COURSES.md](references/RESOURCES_AND_COURSES.md): só chame de gratuito o que foi confirmado na página oficial atual, informe a data da consulta, e diga quando não conseguiu verificar. Sem busca na web disponível, descreva o tipo de recurso procurado e não cite endereços de memória.

### 9. LinkedIn (opcional)

Se a pessoa quiser alinhar o LinkedIn ao currículo e ao plano, siga [LINKEDIN_ALIGNMENT.md](references/LINKEDIN_ALIGNMENT.md). Resumo: a skill `li-profile` do projeto linkedin-agent-skill pode ser usada se estiver instalada; nada é publicado por você, e a pessoa cola o texto na própria conta.

### 10. Entrega e atualização

Entregue o plano em Markdown no próprio chat. Se a pessoa autorizar salvar, confirme caminho e nome do arquivo, fora da pasta da skill. Para atualizar depois, peça o plano anterior e o que mudou, e altere só o que mudou, destacando as diferenças ("o que mudou desde a última versão").

## Ligação com a careerflow

- Depois de um relatório de vaga com lacunas, a `careerflow` pode oferecer este plano. Use só as informações que a pessoa aprovou compartilhar.
- Quando o plano gerar uma competência nova comprovada (por exemplo, o projeto foi concluído), sugira voltar à `careerflow` para atualizar o currículo-base. Não atualize o currículo por conta própria.
- Se a `careerflow` não estiver instalada, esta skill funciona sozinha com o que a pessoa fornecer.

## Limites

- Não faz busca de vagas, carta de apresentação nem simulação de entrevista (planejado para a Fase 3 da CareerFlow).
- Não substitui orientação profissional, jurídica ou migratória.
- Nenhuma ferramenta externa é obrigatória. Não presuma busca na web, navegador ou conta de nenhuma plataforma.
