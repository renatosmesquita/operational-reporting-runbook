# 06 — Gestão de incidentes

## 1. Objetivo

Restabelecer a operação com segurança, limitar o impacto nos consumidores e preservar evidências para análise de causa.

## 2. Classificação sugerida

| Prioridade | Critério |
|---|---|
| P1 — Crítica | Vários produtos críticos indisponíveis ou dados publicados incorretos com impacto relevante |
| P2 — Alta | Indicador ou relatório importante atrasado/incorreto |
| P3 — Média | Falha isolada com alternativa operacional |
| P4 — Baixa | Problema cosmético ou solicitação sem impacto imediato |

Os tempos de resposta e resolução devem ser definidos por acordo operacional; este projeto não presume SLAs existentes.

## 3. Procedimento geral

1. Registrar incidente e horário de detecção.
2. Identificar pipeline, lote, competência e produtos afetados.
3. Interromper publicação quando houver risco de dado incorreto.
4. Verificar logs, status das dependências e disponibilidade da origem.
5. Delimitar impacto: fontes, tabelas, KPIs, relatórios e consumidores.
6. Aplicar correção ou contorno aprovado.
7. Reprocessar quando necessário.
8. Executar novamente os controles de qualidade.
9. Liberar publicação após validação.
10. Registrar causa, ação corretiva e prevenção.

## 4. Playbooks

### A. Fonte não disponível
- Confirmar indisponibilidade com o responsável pela origem.
- Verificar se há arquivo/lote alternativo autorizado.
- Não reutilizar dado antigo como se fosse atual.
- Bloquear apenas os fluxos dependentes, quando possível.
- Comunicar atraso e registrar previsão de normalização.

### B. Arquivo recebido com estrutura alterada
- Preservar o arquivo recebido como evidência.
- Comparar layout atual com o contrato de dados esperado.
- Identificar coluna removida, renomeada ou com tipo alterado.
- Rejeitar o lote se a alteração comprometer a regra.
- Atualizar contrato e transformação somente após aprovação.

### C. Divergência de indicador
- Confirmar período, filtros e granularidade.
- Comparar numerador e denominador separadamente.
- Verificar duplicidades, registros ausentes e mudança de regra.
- Comparar com a fonte oficial.
- Bloquear publicação até decisão do dono do indicador.

### D. Falha de carga no Data Warehouse
- Identificar etapa e objeto afetado.
- Verificar se houve commit parcial.
- Avaliar dependências e impacto em cargas subsequentes.
- Garantir que a reexecução não duplique registros.
- Reprocessar e validar contagens e reconciliação.

### E. Relatório ou dashboard desatualizado
- Confirmar se o DW foi atualizado.
- Verificar atualização do modelo semântico/cache, quando aplicável.
- Confirmar permissões e disponibilidade do canal.
- Atualizar o produto e registrar horário efetivo.

## 5. Registro mínimo do incidente

| Campo | Conteúdo |
|---|---|
| ID | Identificador do incidente |
| Detectado em | Data/hora |
| Prioridade | P1 a P4 |
| Produto afetado | Pipeline, KPI, relatório ou painel |
| Competência | Período de dados |
| Sintoma | Descrição objetiva |
| Impacto | Consumidores e decisões afetados |
| Causa | Confirmada ou em investigação |
| Ação | Contorno e correção |
| Reprocessamento | Sim/Não e referência |
| Validação | Evidência e aprovador |
| Encerramento | Data/hora e prevenção |
