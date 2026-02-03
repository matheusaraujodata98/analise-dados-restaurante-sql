# 🍽️ Análise e Otimização de Banco de Dados para Restaurante

Este projeto consiste no desenvolvimento de scripts SQL avançados para um cenário de gestão de restaurante. O foco principal foi a aplicação de boas práticas de analista de dados, visando **manutenibilidade**, **performance** e **legibilidade** do código.

## 🛠️ Tecnologias Utilizadas
* **SQL (MySQL)**
* **Modelagem de Dados**

## 📋 Funcionalidades Implementadas

O projeto aborda soluções para problemas comuns de negócio através de estruturas de banco de dados robustas:

* **Relatórios Simplificados (Views):** Criação da View `resumo_pedido` para abstrair a complexidade de múltiplos JOINS entre tabelas (pedidos, clientes, funcionários, produtos), facilitando a extração de métricas de vendas.
* **Lógica de Negócio Encapsulada (Stored Functions):**
    * `BuscaIngredientesProduto`: Automatiza a consulta de insumos por produto.
    * `mediaPedido`: Analisa dinamicamente se um pedido está acima, abaixo ou na média geral de vendas, auxiliando na identificação de tickets médios.
* **Performance Tuning:** Utilização do comando `EXPLAIN` para analisar o plano de execução das queries e garantir que os JOINs estejam otimizados.

## 📂 Estrutura do Projeto

* `consultas_avancadas.sql`: Script contendo a criação das Views, Stored Functions e análises de performance.

## 🚀 Como Executar
1.  Garanta que o banco de dados `restaurante` esteja criado e populado.
2.  Execute o script `consultas_avancadas.sql` em seu cliente MySQL preferido (Workbench, DBeaver, etc.).