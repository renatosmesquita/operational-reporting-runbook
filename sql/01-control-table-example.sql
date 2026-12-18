-- Modelo ilustrativo de controle de execução.
-- Adapte tipos, sintaxe e estratégia ao SGBD utilizado.

CREATE TABLE etl_execution_control (
    execution_id       VARCHAR(64)  NOT NULL,
    pipeline_name      VARCHAR(150) NOT NULL,
    source_name        VARCHAR(150) NOT NULL,
    reference_period   DATE         NOT NULL,
    batch_id           VARCHAR(100) NOT NULL,
    started_at         TIMESTAMP    NOT NULL,
    finished_at        TIMESTAMP    NULL,
    execution_status   VARCHAR(20)  NOT NULL,
    source_row_count   BIGINT       NULL,
    staged_row_count   BIGINT       NULL,
    rejected_row_count BIGINT       NULL,
    target_row_count   BIGINT       NULL,
    rule_version       VARCHAR(50)  NULL,
    error_message      VARCHAR(2000) NULL,
    CONSTRAINT pk_etl_execution_control PRIMARY KEY (execution_id)
);

-- Status sugeridos: RUNNING, SUCCEEDED, FAILED, BLOCKED.
-- A chave do lote e a política de reexecução devem ser definidas
-- conforme a granularidade e a idempotência do pipeline.
