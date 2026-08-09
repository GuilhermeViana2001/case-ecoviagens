# 🌿 Case EcoViagens: Inteligência de Dados com SQL e Power BI

## 📖 Sobre o Projeto
Este repositório contém a resolução de um case de negócio para a **EcoViagens**, uma plataforma focada em turismo sustentável. O objetivo principal foi atuar como Analista de Dados para transformar registros de reservas, operadores e práticas sustentáveis em insights unindo consultas analíticas em SQL a um dashboard interativo no Power BI para auxiliar a tomada de decisão.

## 🛠️ Tecnologias e Ambiente

*   **SQL & SGBD:** SQLite para estruturação de dados e consultas analíticas avançadas via VS Code.
*   **Python (Pandas + SQLite3):** Utilizado para criação do banco de dados e inserção das tabelas a partir de arquivos Excel (.xlsx).
*   **Power BI:** Conexão, tratamento via Power Query, modelagem multidimensional, cálculos em DAX e construção do painel visual.

## 🚀 Desafios de Negócio e Insights Extraídos
A partir da integração entre as consultas SQL e o Dashboard no Power BI, os seguintes pontos estratégicos foram elucidados:
1.  **Volume e Faturamento Total:** A operação gerou **R$ 1,36 Mi** em receita acumulada considerando as **1.813 reservas válidas** (confirmadas e concluídas), com um **Ticket Médio de R$ 750,49** por reserva.
2.  **Sazonalidade do Faturamento:** Identificação de picos de receita no 2º e 4º trimestres do ano, direcionando campanhas preventivas de marketing para os períodos de baixa no 3º trimestre.
3.  **Distribuição do Portfólio:** A categoria de **Hospedagem** lidera o faturamento total com **R$ 735,83 Mil (54,08%)**, enquanto as **Atividades** representam **R$ 624,82 Mil (45,92%)**.
4.  **Performance de Parceiros:** Ranqueamento de operadores para identificação de top parceiros em volume e faturamento
5.  **Engajamento e Retenção:** Identificação de clientes fiéis e cálculo do tempo médio entre reservas (análise de churn).
6.  **Sustentabilidade:** Auditoria de quantas ofertas possuem práticas sustentáveis reais e quais são as mais populares.

## 🧠 Técnicas de SQL Aplicadas
Para extrair os insights, utilizei conceitos avançados da linguagem:
*   **Joins:** `INNER JOIN` e `LEFT JOIN` para consolidar dados de 4+ tabelas.
*   **Agregações:** `GROUP BY`, `HAVING` e funções como `SUM`, `AVG` e `ROUND`.
*   **Manipulação de Datas:** Uso de `strftime` e `julianday` para cálculos temporais.
*   **Window Functions:** Utilização de `LAG()` para comparar dados entre linhas (essencial para o cálculo de recorrência).
*   **CTEs (Common Table Expressions):** Para organizar queries complexas em blocos lógicos legíveis.

## 🧠 Linha de Raciocínio no Power BI (Passo a Passo)

Para garantir performance e precisão técnica no desenvolvimento do dashboard no Power BI, o projeto seguiu um fluxo estruturado em 7 etapas:

### 1. Levantamento dos KPIs do Negócio
Definição prévia das métricas essenciais alinhadas às questões estratégicas da EcoViagens: Receita Total (R$), Volume de Reservas Válidas, Ticket Médio por Reserva (R$), Taxa de Fidelização (%) e Índice de Adoção de Práticas Sustentáveis.

### 2. Importação e Parametrização das Fontes
Conexão direta do Power BI aos arquivos `.xlsx` do projeto. Configuração de parâmetros regionais para garantir a leitura correta de colunas monetárias e datas.

### 3. Limpeza e Tratamento no Power Query
* **Normalização Tipológica:** Ajuste de colunas de preços utilizando divisão por fator de escala e tratamento de localidade para evitar inconsistências decimais.
* **Padronização de Status:** Filtragem e limpeza textual do status das reservas (desconsiderando reservas canceladas nos cálculos financeiros).
* **Otimização:** Remoção de colunas redundantes e validação da integridade de chaves primárias e estrangeiras.

### 4. Construção da Tabela Calendário
Criação de uma dimensão temporal dedicada (`dCalendario`) para suporte a funções de Inteligência Temporal (*Time Intelligence*).
* **Relacionamento:** Conectada via cardinalidade `1:*` com a data da reserva (`reservas[data_reserva]`).

### 5. Modelagem de Dados (Star Schema)
Estruturação do modelo relacional no Power BI seguindo o esquema estrela:
* **Tabela Fato:** `ofertas`.
* **Tabelas Dimensão:** `reservas`, `clientes`, `operadores`, `atividades`, `hospedagens`, `praticas_sustentaveis` e `dCalendario`.

### 6. Tabela Dedicada de Medidas & DAX
Criação de uma tabela repositório exclusiva (`_Medidas`) para centralizar todas as regras de negócio em DAX. As principais foram:
* `Receita Total` = `SUMX(FILTER(reservas; reservas[status] <> "cancelada"); reservas[qtd_pessoas] * RELATED(ofertas[preco]))`
* `Qtd Reservas` = `CALCULATE(COUNT(reservas[id_reserva]); FILTER(reservas; NOT(CONTAINSSTRING(reservas[status]; "cancelada"))))`
* `Ticket Médio Reserva` = `DIVIDE([Receita Total]; [Qtd Reservas]; 0)`

### 7. Visualização e Design UI/UX
Desenvolvimento do layout focado em escaneabilidade e decisão rápida:
* **Banners Executivos:** KPIs em destaque no topo com formatação ajustada.
* **Visuais:** Tabela analítica de performance por operador, gráfico temporal por trimestre e rosca para participação de mercado por tipo de oferta.
* **Filtros Dinâmicos:** Segmentadores por Ano/Mês para análises pontuais.

## 📂 Organização
*   `dashboard_ecoviagens.pbix`: Arquivo do Power BI com o modelo relacional, medidas DAX e painel visual.
*   `projeto_ecoviagens.sql`: Script completo com todas as consultas e comentários do raciocínio lógico.
*   `ecoviagens.py`: Script Python responsável pela inserção dos arquivos no banco de dados.

## ⚠️ Avisos e Ética de Dados
*   **Dados Protegidos:** Os dados utilizados neste projeto são protegidos para fins de estudo de caso.
*   **Roteiro Original:** O roteiro original do case não foi compartilhado integralmente para preservar a integridade do desafio de análise e respeitar as orientações de compartilhamento.