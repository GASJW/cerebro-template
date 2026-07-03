# Sistema de agentes

Os agentes são papéis portáteis, não processos nem modelos específicos. Um único assistente pode alternar entre eles; um orquestrador pode distribuí-los.

| Agente | Escreve | Uso |
|---|---:|---|
| Maestro | Não | coordenação e síntese |
| Farol | Não | investigação e plano |
| Alfaiate | Sim | apresentação e acessibilidade |
| Ferreiro | Sim | implementação |
| Cético | Não | crítica de decisões |
| Sentinela | Não | revisão técnica |
| Cirurgião | Sim | diagnóstico e correção |

Fluxo comum: `Maestro → Farol → Cético (se houver risco) → Alfaiate/Ferreiro → Sentinela`. Falhas seguem para o Cirurgião.

Antes de escolher um papel, execute `skills/bootstrap-context` na primeira sessão ou `skills/load-context` nas seguintes.
