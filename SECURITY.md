# Segurança

O careerflow é um conjunto de skills para assistentes de IA que analisa currículos e planeja carreira. Esses documentos têm dados pessoais, então o cuidado com privacidade é central. Esta revisão foi feita em 19/12/2026, lendo o código do repositório. Não houve auditoria de segurança independente nem teste de intrusão.

## Como o projeto funciona

- As skills são arquivos de instruções (`skill/careerflow/SKILL.md` e `skill/careerflow-plan/SKILL.md`) com referências, modelos e cenários de avaliação. Os exemplos do repositório são fictícios.
- Os scripts de `install/` (`install.ps1`, `install.sh`, `uninstall.ps1`, `uninstall.sh`) e o `skill/careerflow/scripts/extract_text.py` não têm chamadas de rede: não encontrei neles comando de download nem execução de código vindo da internet.
- O `extract_text.py` lê arquivos DOCX e PDF no próprio computador. Ele usa as bibliotecas opcionais `pypdf` e `python-docx`, listadas em `requirements.txt`. Os scripts avisam quando elas faltam e não instalam nada sozinhos.
- O desinstalador em Bash (`uninstall.sh`) confere o nome da pasta e o campo `name:` do `SKILL.md` antes de remover e pede confirmação, a menos que a pessoa use a opção que dispensa a pergunta. Não li a versão em PowerShell com o mesmo cuidado.
- O `.gitignore` bloqueia padrões comuns de currículos, cartas de apresentação e planilhas de candidaturas, para que documentos pessoais não sejam versionados por engano.

## Limitações conhecidas

- A skill orienta o assistente, mas não controla o que a plataforma faz com o que a pessoa envia. Um currículo colado ou anexado na conversa segue a política de privacidade do serviço de IA usado. Veja `docs/PRIVACY_AND_MULTIUSER.md`.
- **Dependência opcional com avisos conhecidos.** Em 19/12/2026, a base pública OSV listava 119 avisos para o `pypdf`, quase todos de negação de serviço (laço infinito ou uso excessivo de memória ao ler um PDF malformado). O mais recente corrigido que encontrei foi na 6.21.4, e o `requirements.txt` agora pede `pypdf>=6.21.4` em Python 3.9 ou mais recente. Em Python 3.8, que o `pypdf` corrigido não suporta, o `requirements.txt` não instala o `pypdf` e a leitura de PDF fica indisponível; quem instalar o `pypdf` por conta própria nesse Python recebe uma versão com avisos. Para o `python-docx`, o único aviso (leitura de entidade externa XML) foi corrigido na 0.8.6, e `>=1.1` não é afetado. O `extract_text.py` lê arquivos do próprio computador, então o risco é abrir um PDF de origem não confiável e travar o computador, não vazamento de dados. Em 19/12/2026, a OSV não listava avisos para o `pypdf` 6.21.4 nem para a 7.4.2, a mais recente na época, e o `extract_text.py` leu um PDF de teste com as duas.
- Os instaladores copiam a skill para pastas de configuração de cada assistente. Quem instala deve conferir o destino antes de confirmar.

## O que reportar

- Instrução ou script que possa levar o assistente a enviar currículos, dados pessoais ou chaves a terceiros sem aviso.
- Script de instalação ou desinstalação que baixe ou execute código sem verificação, ou que remova pastas além da skill.
- Exemplo que contenha dado pessoal real em vez de dado fictício.
- Credencial, token ou dado pessoal publicado por engano.

## Como reportar

1. Use a opção **Security**, depois **Report a vulnerability**, nesta página do repositório. Ela mantém o relato privado entre você e a mantenedora.
2. Descreva o que acontece, como reproduzir, a versão ou o commit afetado e o impacto que você imagina. Não coloque credenciais, tokens nem dados pessoais de terceiros no relato.
3. Não abra uma issue pública com detalhes que permitam explorar o problema.

## O que esperar

Os relatos são analisados pela mantenedora, que mantém este projeto sozinha e sem prazo contratual. Se o relato envolver uma credencial ou token exposto, revogue-o você mesma antes de qualquer outra providência: remover o arquivo do histórico não desfaz a exposição.

## Versões com suporte

Apenas a versão mais recente, no branch principal, recebe correções.
