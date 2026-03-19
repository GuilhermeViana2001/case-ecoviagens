# 🌿 Case EcoViagens: Inteligência de Dados com SQL

## 📖 Sobre o Projeto
Este repositório contém a resolução de um case de negócio para a **EcoViagens**, uma plataforma focada em turismo sustentável. O objetivo principal foi atuar como Analista de Dados para transformar registros de reservas, operadores e práticas sustentáveis em insights que auxiliem a tomada de decisão das áreas de Marketing, Pricing e Operações.

## 🛠️ Tecnologias e Ambiente
*   **Linguagem:** SQL (DQL - Data Query Language).
*   **Python (Pandas + SQLite3):** Utilizado para criação do banco de dados e inserção das tabelas a partir de arquivos Excel (.xlsx).
*   **SGBD:** **SQLite**.
*   **Ferramenta de Desenvolvimento:** **Visual Studio Code (VS Code)**.
    *   *Escolha Técnica:* Optei pelo SQLite devido à sua leveza e integração direta com o VS Code, facilitando a execução de queries e a exportação de resultados sem a necessidade de um servidor de banco de dados robusto.

## 🚀 Desafios de Negócio Resolvidos
As queries desenvolvidas respondem a questões críticas, tais como:
1.  **Monitoramento de Receita:** Faturamento total por mês e ano para identificar sazonalidade.
2.  **Comportamento do Cliente:** Cálculo de gasto médio individual para segmentação de clientes (Premium vs. Econômico).
3.  **Engajamento e Retenção:** Identificação de clientes fiéis e cálculo do tempo médio entre reservas (análise de churn).
4.  **Sustentabilidade:** Auditoria de quantas ofertas possuem práticas sustentáveis reais e quais são as mais populares.
5.  **Performance de Parceiros:** Ranking de operadores com base na avaliação média dos usuários.

## 🧠 Técnicas de SQL Aplicadas
Para extrair os insights, utilizei conceitos avançados da linguagem:
*   **Joins:** `INNER JOIN` e `LEFT JOIN` para consolidar dados de 4+ tabelas.
*   **Agregações:** `GROUP BY`, `HAVING` e funções como `SUM`, `AVG` e `ROUND`.
*   **Manipulação de Datas:** Uso de `strftime` e `julianday` para cálculos temporais.
*   **Window Functions:** Utilização de `LAG()` para comparar dados entre linhas (essencial para o cálculo de recorrência).
*   **CTEs (Common Table Expressions):** Para organizar queries complexas em blocos lógicos legíveis.

## 📂 Organização
*   `projeto_ecoviagens.sql`: Script completo com todas as consultas e comentários do raciocínio lógico.
*   `ecoviagens.py`: Script Python responsável pela inserção dos arquivos no banco de dados.

## ⚠️ Avisos e Ética de Dados
*   **Dados Protegidos:** Os dados utilizados neste projeto são protegidos para fins de estudo de caso.
*   **Roteiro Original:** O roteiro original do case não foi compartilhado integralmente para preservar a integridade do desafio de análise e respeitar as orientações de compartilhamento.