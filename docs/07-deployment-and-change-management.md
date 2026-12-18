# 07 — Implantação e gestão de mudanças

## 1. Ambientes

Separar, quando disponíveis:
- Desenvolvimento;
- Homologação;
- Produção.

O material histórico apresenta painéis distribuídos entre produção, homologação, desenvolvimento e fila. Este runbook aplica a mesma disciplina de ciclo de vida aos artefatos de dados.

## 2. Artefatos sob controle de versão

- Código de extração e transformação;
- DDL e scripts SQL;
- Definições de indicadores;
- Configurações não secretas;
- Testes de qualidade;
- Documentação e diagramas;
- Definições de publicação.

Credenciais, tokens, dados pessoais e arquivos operacionais reais não devem ser versionados.

## 3. Critérios para promover uma mudança

- [ ] Requisito e regra de negócio aprovados.
- [ ] Código revisado.
- [ ] Testes unitários e de integração executados.
- [ ] Testes de qualidade aprovados.
- [ ] Reconciliação executada com massa controlada.
- [ ] Impactos em consumidores avaliados.
- [ ] Plano de rollback definido.
- [ ] Janela e responsáveis confirmados.
- [ ] Evidência de homologação registrada.
- [ ] Aprovação de produção obtida.

## 4. Rollback

O plano deve especificar:
- Artefato/versão anterior;
- Objetos afetados;
- Estratégia para restaurar dados ou reaplicar carga;
- Impacto nos relatórios já publicados;
- Validações após retorno;
- Responsável pela decisão.

Não executar rollback de dados sem avaliar dependências e consistência temporal.

## 5. Gestão de mudanças em indicadores

Mudanças de fórmula ou população podem quebrar comparabilidade histórica. Documentar a vigência e decidir explicitamente se o histórico será:
- Mantido com a regra antiga;
- Recalculado com a nova regra;
- Apresentado em séries separadas.

A decisão deve ser do responsável de negócio, com avaliação técnica.
