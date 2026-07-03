---
name: bootstrap-context
description: Inicializa o contexto portátil de um workspace na primeira sessão.
---

# Bootstrap Context

## Fluxo

1. Localize a raiz procurando `AGENTS.md` e `.agents/README.md`.
2. Leia ambos integralmente e inventarie `.agents/skills/*/SKILL.md`.
3. Classifique a tarefa: análise, planejamento, implementação, revisão, diagnóstico ou deploy.
4. Identifique o projeto ativo e procure `ctx-global`, `ctx-stack`, `ctx-projeto`, `ctx-agent` e `ctx-session`, primeiro no projeto e depois em `04_Sistema_Nervoso/Skills_Proprias/`.
5. Se um pack necessário não existir, use o `.template.md` correspondente. Só crie o arquivo com autorização de escrita.
6. Carregue apenas: global; stack para trabalho técnico; projeto para escopo; agent para o papel ativo; session para continuidade.
7. Não invente campos: registre `DESCONHECIDO` e a pergunta necessária.
8. Declare projeto, tipo de tarefa, packs carregados, lacunas, permissões e próximo passo.
9. Ao encerrar, atualize `ctx-session.md` somente com autorização.

## Saída mínima

`Projeto | tarefa | packs carregados | lacunas | modo de escrita | próximo passo`.
