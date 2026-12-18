# 02 — Runbook do pipeline de dados

## 1. Fluxo operacional

```mermaid
flowchart TD
    A["Agendamento / solicitação"] --> B["Verificar disponibilidade da fonte"]
    B --> C["Extrair dados"]
    C --> D["Registrar lote e metadados"]
    D --> E["Carregar staging"]
    E --> F["Validar estrutura e volume"]
    F -->|Aprovado| G["Aplicar regras de negócio"]
    F -->|Reprovado| X["Quarentena / incidente"]
    G --> H["Carregar Data Warehouse"]
    H --> I["Executar reconciliação"]
    I -->|Aprovado| J["Liberar para consumo"]
    I -->|Divergência| X
    J --> K["Atualizar dashboards e relatórios"]
    K --> L["Registrar conclusão"]
```

## 2. Pré-execução

Antes de iniciar:
- Confirmar janela de processamento e dependências;
- Verificar disponibilidade e atualização das fontes;
- Confirmar que o lote/período ainda não foi processado ou que o reprocessamento foi autorizado;
- Verificar espaço e capacidade dos ambientes envolvidos;
- Confirmar que a versão vigente das regras de negócio está aprovada;
- Verificar incidentes abertos que possam afetar a execução.

## 3. Ingestão e extração

Para cada fonte, registrar:
- Identificador da fonte;
- Data/hora de extração;
- Período de referência dos dados;
- Nome lógico do arquivo ou objeto;
- Quantidade de registros;
- Tamanho, quando aplicável;
- Status da extração;
- Identificador único do lote.

Controles mínimos:
- Arquivo/objeto esperado existe;
- Estrutura e colunas obrigatórias estão presentes;
- Tipos e formatos são compatíveis;
- Período de referência é válido;
- Não há duplicidade indevida de lote;
- O volume está dentro de uma faixa esperada ou possui justificativa.

## 4. Staging

- Preservar evidência do dado recebido conforme política de retenção;
- Registrar metadados técnicos do lote;
- Padronizar nomes, tipos, datas e códigos;
- Separar registros válidos de registros rejeitados;
- Não sobrescrever silenciosamente uma carga anterior;
- Manter vínculo entre registro tratado e lote de origem quando tecnicamente possível.

## 5. Transformação e regras de negócio

- Aplicar regras aprovadas e versionadas;
- Tratar nulos, códigos desconhecidos e registros fora do domínio;
- Garantir a granularidade esperada;
- Aplicar deduplicação usando a chave de negócio definida;
- Registrar contagens antes/depois das transformações;
- Manter rastreabilidade da versão da transformação.

## 6. Carga no Data Warehouse

- Validar pré-condições e dependências;
- Executar carga incremental ou integral conforme estratégia documentada;
- Controlar janela/período de referência;
- Evitar duplicação em reexecuções;
- Registrar início, fim, duração, volume inserido/atualizado/rejeitado;
- Executar verificações pós-carga.

## 7. Pós-processamento e publicação

A carga técnica concluída não significa que o indicador está liberado. Antes da publicação:
- Executar controles de qualidade;
- Comparar com fonte oficial quando aplicável;
- Investigar divergências acima da tolerância aprovada;
- Obter aceite do responsável pelo indicador;
- Atualizar o produto de consumo;
- Registrar versão e horário da publicação;
- Comunicar falha ou atraso aos consumidores afetados.

## 8. Critérios de sucesso

Um pipeline é considerado concluído quando:
- Todas as etapas obrigatórias terminaram;
- O lote foi registrado;
- Os controles técnicos passaram;
- A reconciliação foi aprovada ou a exceção foi formalmente aceita;
- O Data Warehouse está consistente;
- A publicação foi concluída ou explicitamente bloqueada;
- O resultado foi registrado no histórico operacional.

## 9. Reprocessamento

1. Abrir ou atualizar o registro de incidente/mudança.
2. Identificar período, lote e etapa afetada.
3. Avaliar impacto em tabelas dependentes e produtos publicados.
4. Definir se o reprocessamento será parcial ou integral.
5. Preservar evidência do processamento anterior.
6. Executar em ambiente controlado.
7. Revalidar volume, unicidade e reconciliação.
8. Republicar somente após aprovação.
9. Registrar motivo, executor, horário e resultado.
