# 03 — Qualidade de dados e reconciliação

## 1. Objetivo

Garantir que os indicadores publicados sejam completos, consistentes, rastreáveis e aderentes às fontes oficiais e às regras de negócio aprovadas.

O material de referência descreve a comparação constante dos resultados com fontes oficiais da OI. Este runbook transforma essa prática em controles operacionais reproduzíveis.

## 2. Dimensões de qualidade

| Dimensão | Controle | Exemplo |
|---|---|---|
| Completude | Campos e períodos obrigatórios presentes | Data de referência não nula |
| Unicidade | Chave de negócio sem duplicidade indevida | Uma linha por chave e período |
| Validade | Valores dentro do domínio permitido | UF, produto e status válidos |
| Consistência | Relações entre campos coerentes | Numerador não superior ao denominador quando a regra exigir |
| Integridade | Relacionamentos válidos | Código associado a cadastro existente |
| Atualidade | Dados recebidos dentro da janela | Fonte atualizada para o período esperado |
| Reconciliação | Resultado compatível com a referência oficial | Total por UF e competência |

## 3. Matriz de controles

| Controle | Severidade sugerida | Ação |
|---|---|---|
| Fonte não recebida | Crítica | Bloquear pipeline dependente e acionar responsável |
| Coluna obrigatória ausente | Alta | Rejeitar lote e solicitar correção |
| Chave duplicada | Alta | Quarentenar ou aplicar regra aprovada |
| Variação abrupta de volume | Alta | Investigar antes da carga final |
| Código fora do domínio | Média/Alta | Quarentena e análise |
| Divergência com fonte oficial | Alta | Bloquear publicação até análise |
| Atraso sem impacto no consumo | Média | Registrar e comunicar previsão |

A severidade deve ser ajustada conforme criticidade e impacto do indicador.

## 4. Reconciliação

A comparação deve utilizar a mesma:
- Competência/período;
- Granularidade;
- População de registros;
- Regra de inclusão/exclusão;
- Unidade de medida;
- Versão de regra de negócio.

Exemplo de cálculo:

\[
Desvio\ Absoluto = |Valor_{DW} - Valor_{Oficial}|
\]

\[
Desvio\ Percentual =
\frac{|Valor_{DW} - Valor_{Oficial}|}{|Valor_{Oficial}|} \times 100
\]

Quando o valor oficial for zero, utilizar tratamento específico para evitar divisão por zero.

## 5. Aprovação

A publicação deve ser bloqueada quando:
- A fonte oficial necessária não estiver disponível;
- A divergência exceder a tolerância aprovada;
- A regra de negócio estiver sem aprovação;
- Houver quebra de granularidade ou duplicidade sem explicação.

Exceções precisam conter justificativa, responsável pela aprovação, período afetado e prazo de regularização.

## 6. Evidências

Guardar, conforme política interna:
- Identificador dos lotes comparados;
- Valores por dimensão de análise;
- Diferenças absolutas e percentuais;
- Resultado dos testes;
- Responsável pela validação;
- Data/hora e versão da regra;
- Decisão de liberar, bloquear ou aceitar exceção.
