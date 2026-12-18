# 01 — Visão geral e escopo

## 1. Finalidade

Este runbook organiza os procedimentos necessários para operar uma cadeia de dados voltada à apuração e distribuição de indicadores oficiais, contratuais e operacionais.

O produto de dados deve permitir que áreas operacionais acompanhem resultados, identifiquem desvios e apoiem decisões com informações consistentes.

## 2. Escopo funcional

Incluído:
- Recepção de dados de sistemas internos e fontes corporativas;
- Extração e aterrissagem dos dados;
- Staging e padronização;
- Aplicação de regras de negócio e cálculo de métricas;
- Persistência no Data Warehouse;
- Validação dos resultados com fontes oficiais;
- Disponibilização de KPIs, dashboards, relatórios e bases;
- Sustentação, monitoramento e tratamento de incidentes.

Fora do escopo:
- Descrição de sistemas-fonte proprietários;
- Credenciais, endereços, topologia de rede ou parâmetros reais;
- Regras contratuais confidenciais não explicitadas na documentação;
- Dados pessoais de técnicos, coordenadores ou colaboradores;
- Definição de uma ferramenta específica de ETL, banco ou BI.

## 3. Papéis operacionais

| Papel | Responsabilidade |
|---|---|
| Responsável pela fonte | Disponibilizar dados e comunicar mudanças na origem |
| Engenharia de Dados | Operar ingestão, transformação, carga e controles técnicos |
| Responsável pelo indicador | Definir e validar conceito, fórmula e interpretação |
| Área operacional | Validar aderência dos resultados ao processo |
| Responsável pela publicação | Autorizar e acompanhar a disponibilização |
| Sustentação | Tratar incidentes, registrar causa e acompanhar recuperação |

Uma mesma pessoa pode exercer mais de um papel, conforme a estrutura da equipe.

## 4. Produtos de dados

- Indicadores oficiais, contratuais e operacionais;
- Bases consolidadas para análise;
- Dashboards gerenciais e operacionais;
- Relatórios periódicos;
- Visões de acompanhamento de programas de eficiência e qualidade.

## 5. Princípios

1. A origem oficial é a referência para reconciliação.
2. Nenhum indicador deve ser publicado sem validação definida.
3. Reprocessamentos devem ser rastreáveis e idempotentes sempre que possível.
4. Regra de negócio deve ter responsável, versão e evidência de aprovação.
5. Falhas e exceções devem gerar registro operacional.
6. A publicação deve respeitar a classificação e a autorização dos dados.
