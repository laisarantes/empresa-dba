# 💾 Projeto Banco de Dados - EmpresaDBA

## 📌 Sobre o Projeto

Este projeto consiste na modelagem e implementação de um banco de dados relacional utilizando SQL Server, simulando o funcionamento de um sistema bancário.

O objetivo é demonstrar conhecimentos práticos em administração de banco de dados (DBA), incluindo criação de tabelas, relacionamentos, índices e boas práticas de modelagem.

---

## 🧱 Estrutura do Banco

O banco de dados é dividido em schemas para melhor organização:

* **Pessoas** → Clientes
* **Administrativo** → Funcionários e Agências
* **Financeiro** → Contas, Transações, Cartões e Empréstimos
* **Auditoria** → Logs de operações

---

## ⚙️ Tecnologias Utilizadas

* SQL Server
* T-SQL

---

## 🚀 Funcionalidades Implementadas

* Cadastro de clientes com CPF único
* Gerenciamento de contas bancárias
* Registro de transações (crédito, débito e transferência)
* Controle de cartões e limites
* Gestão de empréstimos
* Relacionamento entre tabelas com chaves estrangeiras
* Criação de índices para otimização de consultas
* Estrutura preparada para auditoria de operações

---

## 🛠️ Como Executar

1. Crie o banco de dados:

```sql
CREATE DATABASE EmpresaDBA;
```

2. Execute o arquivo:

* `database.sql`

3. O banco estará pronto para uso.

---

## 📊 Conceitos Aplicados

* Modelagem relacional
* Normalização de dados
* Integridade referencial (FK)
* Índices (Clustered e Non-Clustered)
* Constraints (PRIMARY KEY, UNIQUE, DEFAULT)
* Organização por schemas

---

## 🎯 Objetivo

Este projeto foi desenvolvido com foco em aprendizado e evolução na área de Banco de Dados, com ênfase em atuação como DBA (Database Administrator).

---

## 👩‍💻 Autora

**Laís Arantes**
Estudante de tecnologia com foco em Banco de Dados 
