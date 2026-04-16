-- Criar banco
CREATE DATABASE EmpresaDBA;
GO

USE EmpresaDBA;
GO

-- =========================
-- SCHEMAS
-- =========================
CREATE SCHEMA Administrativo;
GO

CREATE SCHEMA Financeiro;
GO

CREATE SCHEMA Pessoas;
GO

CREATE SCHEMA Auditoria;
GO

-- =========================
-- TABELA: Agencias
-- =========================
CREATE TABLE Administrativo.Agencias (
    AgenciaID INT IDENTITY(1,1) PRIMARY KEY,
    NumeroAgencia VARCHAR(10) UNIQUE,
    Nome VARCHAR(100),
    Cidade VARCHAR(100),
    Estado CHAR(2)
);
GO

-- =========================
-- TABELA: Funcionarios
-- =========================
CREATE TABLE Administrativo.Funcionarios (
    FuncionarioID INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(150) NOT NULL,
    Cargo VARCHAR(100) NOT NULL,
    AgenciaID INT NOT NULL,

    CONSTRAINT FK_Funcionarios_Agencias
    FOREIGN KEY (AgenciaID)
    REFERENCES Administrativo.Agencias(AgenciaID)
);
GO

-- =========================
-- TABELA: Clientes
-- =========================
CREATE TABLE Pessoas.Clientes (
    ClienteID INT IDENTITY(1,1) PRIMARY KEY,
    Nome VARCHAR(150) NOT NULL,
    CPF CHAR(11) UNIQUE NOT NULL,
    DataNascimento DATE,
    RendaMensal DECIMAL(12,2),
    DataCadastro DATETIME DEFAULT GETDATE(),
    Ativo BIT DEFAULT 1,
    Cidade VARCHAR(100)
);
GO

-- =========================
-- TABELA: Contas
-- =========================
CREATE TABLE Financeiro.Contas (
    ContaID INT IDENTITY(1,1) PRIMARY KEY,
    ClienteID INT NOT NULL,
    Saldo DECIMAL(15,2) NOT NULL,

    CONSTRAINT FK_Contas_Clientes
    FOREIGN KEY (ClienteID)
    REFERENCES Pessoas.Clientes(ClienteID)
);
GO

-- =========================
-- TABELA: Transacoes
-- =========================
CREATE TABLE Financeiro.Transacoes (
    TransacaoID BIGINT IDENTITY(1,1) PRIMARY KEY,
    ContaID INT NOT NULL,
    TipoTransacao VARCHAR(50),
    Valor DECIMAL(15,2) NOT NULL,
    DataTransacao DATETIME DEFAULT GETDATE(),
    Descricao VARCHAR(200),

    CONSTRAINT FK_Transacao_Conta
    FOREIGN KEY (ContaID)
    REFERENCES Financeiro.Contas(ContaID)
);
GO

-- =========================
-- TABELA: Cartoes
-- =========================
CREATE TABLE Financeiro.Cartoes (
    CartaoID INT IDENTITY(1,1) PRIMARY KEY,
    ContaID INT NOT NULL,
    NumeroCartao VARCHAR(20) UNIQUE,
    Limite DECIMAL(12,2),
    Validade DATE,
    StatusCartao VARCHAR(30),

    CONSTRAINT FK_Cartao_Conta
    FOREIGN KEY (ContaID)
    REFERENCES Financeiro.Contas(ContaID)
);
GO

-- =========================
-- TABELA: Emprestimos
-- =========================
CREATE TABLE Financeiro.Emprestimos (
    EmprestimoID INT IDENTITY(1,1) PRIMARY KEY,
    ContaID INT NOT NULL,
    Valor DECIMAL(15,2),
    TaxaJuros DECIMAL(5,2),
    Parcelas INT,
    DataContratacao DATETIME DEFAULT GETDATE(),
    StatusEmprestimo VARCHAR(50),

    CONSTRAINT FK_Emprestimo_Conta
    FOREIGN KEY (ContaID)
    REFERENCES Financeiro.Contas(ContaID)
);
GO

-- =========================
-- TABELA: LogTransacoes
-- =========================
CREATE TABLE Auditoria.LogTransacoes (
    LogID BIGINT IDENTITY(1,1) PRIMARY KEY,
    NomeTabela VARCHAR(100),
    Acao VARCHAR(50),
    UsuarioSistema VARCHAR(100),
    DataLog DATETIME DEFAULT GETDATE()
);
GO

-- =========================
-- ÍNDICES
-- =========================
CREATE INDEX idx_transacoes_conta ON Financeiro.Transacoes(ContaID);
CREATE INDEX idx_funcionarios_agencia ON Administrativo.Funcionarios(AgenciaID);
GO