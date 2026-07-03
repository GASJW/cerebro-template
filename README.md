# Cérebro Template

Esqueleto portátil para coordenar um ou vários agentes por meio de Markdown. O núcleo define governança, papéis, skills e contexto sem exigir runtime, provider, plugin ou ferramenta específica.

## Começar

1. Copie este diretório para um repositório vazio.
2. Siga `SETUP.md` para preencher os context packs.
3. Oriente a LLM a ler `AGENTS.md`.
4. Use `.agents/skills/bootstrap-context/SKILL.md` na primeira sessão e `load-context` nas seguintes.

## Componentes

- `.agents/`: governança, agentes e procedimentos.
- `04_Sistema_Nervoso/Skills_Proprias/`: templates de contexto.
- `docs/integrations/`: adaptadores opcionais.
- `tests/`: projeto fictício e validação documental.

O diretório funciona manualmente mesmo sem qualquer adaptador.
