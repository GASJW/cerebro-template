# Gotchas

- “Pode escrever” descreve capacidade, não autorização automática.
- Contexto global não deve absorver detalhes de projeto ou sessão.
- `load-context` não cria a arquitetura inicial; use `bootstrap-context`.
- Adaptadores não podem introduzir dependências no núcleo.
- Um agente revisor não corrige silenciosamente o que encontrou.
- Ausência de evidência deve aparecer como lacuna, nunca como suposição.
- Ações externas e destrutivas exigem confirmação específica mesmo em modo autônomo.
