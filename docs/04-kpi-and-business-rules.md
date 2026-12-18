# 04 — Catálogo de KPIs e regras de negócio

## 1. Objetivo

Manter uma definição única para cada indicador publicado. O catálogo evita que relatórios diferentes calculem o mesmo conceito de maneiras incompatíveis.

## 2. Ficha obrigatória do indicador

| Campo | Descrição |
|---|---|
| ID | Identificador estável |
| Nome | Nome de negócio |
| Objetivo | Decisão ou acompanhamento apoiado |
| Definição | O que o indicador mede |
| Fórmula | Numerador, denominador e filtros |
| Granularidade | Ex.: dia, mês, UF, produto, equipe |
| Fonte oficial | Sistema ou conjunto de dados de referência |
| Periodicidade | Frequência de atualização |
| Responsável | Dono de negócio |
| Regra de arredondamento | Precisão e apresentação |
| Tolerância | Limite de divergência aceito |
| Histórico | Vigência e versão da regra |
| Consumidores | Relatórios, painéis e bases que utilizam o KPI |

## 3. Indicadores presentes no cenário de referência

O material apresenta métricas associadas a:
- Fixo, Velox e Dados;
- Produtividade;
- Repetição de ocorrências em janela de 30 dias;
- Garantia em janela de 30 dias;
- Agendamento cumprido;
- Eficácia de instalação e mudança;
- Eficácia de reparo;
- Eficiência operacional;
- Qualidade por geografia, coordenação e técnico.

Os nomes acima representam os temas visíveis no material, não uma especificação completa das fórmulas. As fórmulas reais devem ser obtidas com os responsáveis de negócio.

## 4. Exemplo de ficha — modelo a preencher

| Campo | Exemplo ilustrativo |
|---|---|
| ID | KPI-OPS-001 |
| Nome | Percentual de repetição |
| Objetivo | Acompanhar recorrência dentro da janela definida |
| Definição | Proporção de ocorrências classificadas como repetidas |
| Fórmula | Numerador / denominador × 100 |
| Granularidade | Período e recorte operacional aprovado |
| Janela | 30 dias, conforme definição do indicador |
| Fonte | A confirmar com o dono do dado |
| Tolerância | A definir |
| Responsável | A designar |

**Atenção:** o exemplo não determina a regra real. Numerador, denominador, população elegível, exclusões e marco temporal precisam ser formalmente definidos.

## 5. Gestão de mudança de regra

Toda alteração deve registrar:
1. Motivo da mudança;
2. Regra anterior e regra nova;
3. Data de início de vigência;
4. Impacto em histórico e comparabilidade;
5. Produtos de dados afetados;
6. Aprovação do responsável;
7. Plano de implantação e validação.
