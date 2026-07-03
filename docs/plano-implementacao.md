# Plano de implementação

## Objetivo

Entregar o núcleo portátil, os adaptadores opcionais e uma validação reproduzível.

## Etapas

1. Criar entrada e documentação base.
2. Definir governança e contratos dos sete agentes.
3. Implementar cinco skills e cinco context packs.
4. Isolar integrações opcionais.
5. Criar fixture, validador e evidências.

## Verificação

- `powershell -File tests/validate-template.ps1`
- revisão de referências proibidas e caminhos obrigatórios;
- inspeção do cenário em `tests/fixtures/projeto-exemplo/`.
