# Setup

1. Renomeie o diretório para o nome do seu workspace.
2. Copie os cinco arquivos `ctx-*.template.md`, removendo `.template` do nome.
3. Preencha primeiro `ctx-global.md`, `ctx-stack.md` e `ctx-projeto.md`; use `DESCONHECIDO` quando faltar informação.
4. Selecione um agente em `.agents/agents/` e preencha `ctx-agent.md`.
5. Inicie `ctx-session.md` com objetivo, estado e próximo passo.
6. Execute mentalmente ou com uma LLM o fluxo de `bootstrap-context`.
7. Rode `powershell -File tests/validate-template.ps1` quando PowerShell estiver disponível.

Não grave segredos. Integrações específicas são opcionais e ficam em `docs/integrations/`.
