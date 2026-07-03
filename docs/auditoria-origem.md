# Auditoria da origem

| Categoria | Preservado | Transformação |
|---|---|---|
| Genérico | leitura antes de escrita, papéis, revisão, contexto modular | incorporado ao núcleo |
| Configurável | identidade, idioma, stack, projeto, permissões | convertido em placeholders |
| Pessoal | nomes, empresas, projetos, caminhos locais | removido |
| Plataforma | ferramentas, plugins, hooks e providers | isolado em adaptadores opcionais |

## Acoplamentos removidos

- caminhos absolutos e estrutura de máquina;
- domínios, marcas e projetos reais;
- MCPs, plugins, hooks e providers obrigatórios;
- comandos exclusivos de um orquestrador.

## Decisão

O núcleo usa somente Markdown, caminhos relativos e capacidades abstratas: ler, editar, executar, revisar e delegar.
