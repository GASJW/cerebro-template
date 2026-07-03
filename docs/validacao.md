# Validação

Execute na raiz do template:

```powershell
powershell -File tests/validate-template.ps1
```

O validador confere estrutura, contratos dos agentes, skills, context packs, isolamento dos adaptadores e referências proibidas. A fixture demonstra bootstrap, planejamento, implementação, revisão e encerramento de sessão.

## Resultado da implementação

- Ambiente: Windows PowerShell 5 com leitura de conteúdo declarada como UTF-8.
- Template válido: `PASS` para estrutura, 7 agentes, 5 skills, 5 packs, fixture e portabilidade.
- Controle negativo: diretório vazio rejeitado com 35 arquivos obrigatórios ausentes.
- Contrato do validador: `PASS`.

Limitação: o validador é documental; ele não executa integrações opcionais nem comprova comportamento de um orquestrador externo.
