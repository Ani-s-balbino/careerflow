# Privacidade e uso por várias pessoas

Este documento é para quem instala ou mantém a CareerFlow. As regras que a skill segue durante o atendimento estão em `skill/careerflow/references/PRIVACY_AND_MULTIUSER.md`.

## O que o pacote contém

Somente instruções, especificações de modelos, documentação, scripts e exemplos fictícios. Nenhum currículo real, nenhum dado de candidato, nenhuma telemetria. O `validate_skill.py` procura, nos exemplos e casos de teste, sinais de dados reais (CPF válido, e-mail fora de domínio de exemplo, telefone com formato real).

## O que a skill não faz

- Não grava arquivos sem autorização da pessoa atendida.
- Não grava nada na pasta da skill.
- Não envia dados a serviços externos sem explicar e pedir consentimento.
- Não usa memória de conversas anteriores como fonte de verdade.

## Limite importante

Agent Skills não cria isolamento entre pessoas. Quem compartilha o mesmo usuário do sistema operacional, a mesma conta da plataforma de IA, os mesmos chats ou as mesmas pastas pode ver o que outra pessoa fez. Para currículos e dados pessoais, use contas separadas no sistema operacional e na plataforma.

## Repositório

O `.gitignore` ignora currículos, cartas, planilhas de candidaturas, pastas de avaliação, backups e arquivos de credenciais. Mesmo assim, confira antes de cada commit que nenhum documento pessoal foi incluído.

## Contribuições

Issues e pull requests não devem conter currículos reais nem dados pessoais. Use exemplos fictícios ou anonimizados.
