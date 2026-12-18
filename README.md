# Operational Reporting & Data Engineering Runbook

> Projeto de portfólio: documentação de referência para operação de uma plataforma de indicadores operacionais, desde a ingestão de fontes até a publicação e sustentação dos produtos de dados.

## Contexto

Este projeto foi estruturado a partir de um cenário histórico de Report Operacional: uma área responsável pela apuração de indicadores oficiais, contratuais e operacionais, com o objetivo de fornecer informações confiáveis para acompanhamento e tomada de decisão.

O material de referência descreve:
- Coleta de dados de sistemas internos e fontes corporativas;
- Arquivos e integrações por CSV, Excel, FTP, arquivos de texto e outras origens;
- Extração, staging, aplicação de regras de negócio, carga e Data Warehouse;
- Publicação de KPIs, dashboards, relatórios e bases de indicadores;
- Validação recorrente contra fontes oficiais;
- Programas de eficiência operacional e qualidade;
- Portal para centralizar a disponibilização de relatórios e reduzir esforço manual.

**Importante:** este repositório transforma o cenário em um runbook técnico genérico. Não representa uma reprodução da infraestrutura original nem afirma o uso de ferramentas que não estejam documentadas na fonte. Nomes pessoais, matrículas, imagens internas e dados identificáveis foram excluídos.

## Objetivos

1. Padronizar a operação diária dos pipelines e produtos de dados.
2. Definir controles de qualidade, reconciliação e rastreabilidade.
3. Documentar respostas a falhas recorrentes.
4. Estabelecer critérios de publicação e comunicação de incidentes.
5. Demonstrar práticas de Engenharia de Dados, Data Warehouse e operação analítica.

## Arquitetura lógica

```mermaid
flowchart LR
    A["Fontes corporativas<br/>Sistemas, CSV, XLS, FTP"] --> B["Ingestão / Extração"]
    B --> C["Staging"]
    C --> D["Transformação<br/>Regras e métricas"]
    D --> E["Data Warehouse"]
    E --> F["Camada de consumo"]
    F --> G["KPIs"]
    F --> H["Dashboards"]
    F --> I["Relatórios / Bases"]
    J["Fontes oficiais de referência"] --> K["Reconciliação e validação"]
    E --> K
    K --> L["Aprovação para publicação"]
    L --> F
```

## Estrutura do repositório

```text
operational-reporting-runbook/
├── README.md
├── docs/
│   ├── 01-overview-and-scope.md
│   ├── 02-data-pipeline-runbook.md
│   ├── 03-data-quality-and-reconciliation.md
│   ├── 04-kpi-and-business-rules.md
│   ├── 05-publication-and-consumption.md
│   ├── 06-incident-management.md
│   ├── 07-deployment-and-change-management.md
│   └── 08-operations-checklists.md
├── diagrams/
│   └── operational-flow.mmd
└── sql/
    ├── 01-control-table-example.sql
    └── 02-reconciliation-example.sql
```

## Indicadores históricos citados no material de referência

Os números abaixo são reproduzidos como retrato do período apresentado no documento, não como metas ou SLAs atuais:

| Métrica | Referência histórica |
|---|---:|
| Indicadores calculados diariamente | 426 |
| Bases de indicadores | 51 |
| Processos ETL | 60 |
| Relatórios divulgados via portal | 24 |
| Relatórios divulgados via e-mail | 12 |
| Relatórios divulgados via Telegram | 28 |
| HCs informados no material | 9 |
| Painéis em produção | 24 |
| Painéis em homologação | 1 |
| Painéis em desenvolvimento | 2 |
| Painéis em fila | 21 |

O documento também registra uma projeção de chamados atendidos de 543 (2017) para 619 (2018), descrita na apresentação como evolução de 13%. O valor percentual foi mantido como informado na fonte, sem recalcular ou reinterpretar a métrica.

## Como utilizar

- Leia `docs/01-overview-and-scope.md` para entender o escopo.
- Utilize `docs/02-data-pipeline-runbook.md` como procedimento operacional.
- Consulte `docs/03-data-quality-and-reconciliation.md` antes de liberar indicadores.
- Utilize `docs/06-incident-management.md` em caso de falha ou divergência.
- Adapte os exemplos SQL ao SGBD e ao padrão de orquestração adotados no ambiente.

## Premissas e limites

- O runbook define controles e procedimentos recomendados; não documenta comandos proprietários da plataforma original.
- Ferramentas, frequências, responsáveis nominais, SLAs e parâmetros de infraestrutura devem ser preenchidos conforme o ambiente de implantação.
- Os exemplos SQL são modelos ilustrativos e precisam ser adaptados.
- Nenhum dado pessoal ou dado operacional confidencial deve ser incluído em uma publicação pública.

## Evoluções possíveis

- Implementar pipelines demonstrativos com dados sintéticos.
- Criar testes automatizados de qualidade e reconciliação.
- Adicionar orquestração, observabilidade e alertas.
- Implementar camada dimensional para análise histórica.
- Criar um pequeno portal demonstrativo de catálogo e status de relatórios.

---
**Tipo:** Projeto demonstrativo de Runbook / Data Engineering Operations  
**Domínio:** Indicadores operacionais, eficiência e qualidade  
**Idioma:** Português

**Autor:** **Renato da Silva Mesquita** — Especialista em BI | Engenheiro de Dados | Arquiteto de Dados
