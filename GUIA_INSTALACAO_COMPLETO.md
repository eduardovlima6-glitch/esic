# 📋 Guia Completo de Instalação - Face ID, QR Code e SQL Server

## 🎯 Visão Geral

Este guia detalha **todos os passos** necessários para configurar e executar o projeto ESIC com **Face ID real**, **QR Code funcional** e **SQL Server**.

---

## 🖥️ PARTE 1: FRONTEND (Face ID e QR Code)

### ✅ **Já Incluído no Projeto**
O projeto corrigido já inclui **todas as bibliotecas necessárias**:

- ✅ **face-api.js** - Carregado via CDN
- ✅ **jsQR** - Scanner de QR Code via CDN  
- ✅ **QRCode.js** - Geração de QR Code via CDN
- ✅ **Modelos de IA** - Já baixados na pasta `/models`

### 🚀 **Como Executar o Frontend:**

```bash
# 1. Extrair o projeto
unzip armario_inteligente_corrigido_v2.zip
cd armario_corrigido

# 2. Iniciar servidor web local
python3 -m http.server 8080
# OU
python -m http.server 8080
# OU (se tiver Node.js)
npx serve . -p 8080

# 3. Acessar no navegador
# http://localhost:8080
```

### 🔧 **Requisitos do Navegador:**
- **Chrome/Edge/Firefox** (versões recentes)
- **HTTPS recomendado** para acesso à câmera
- **Permissões de câmera** habilitadas

---

## 🗄️ PARTE 2: SQL SERVER

### 📥 **1. Baixar e Instalar SQL Server**

#### **Windows:**
```bash
# Baixar SQL Server Developer (gratuito)
# https://www.microsoft.com/pt-br/sql-server/sql-server-downloads

# Ou SQL Server Express (gratuito, limitado)
# https://www.microsoft.com/pt-br/download/details.aspx?id=101064
```

#### **Linux (Ubuntu/Debian):**
```bash
# 1. Adicionar repositório Microsoft
wget -qO- https://packages.microsoft.com/keys/microsoft.asc | sudo apt-key add -
sudo add-apt-repository "$(wget -qO- https://packages.microsoft.com/config/ubuntu/20.04/mssql-server-2022.list)"

# 2. Instalar SQL Server
sudo apt-get update
sudo apt-get install -y mssql-server

# 3. Configurar SQL Server
sudo /opt/mssql/bin/mssql-conf setup

# 4. Verificar status
systemctl status mssql-server
```

#### **Docker (Mais Fácil):**
```bash
# 1. Baixar e executar SQL Server no Docker
docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=MinhaSenh@123" \
   -p 1433:1433 --name sqlserver --hostname sqlserver \
   -d mcr.microsoft.com/mssql/server:2022-latest

# 2. Verificar se está rodando
docker ps
```

### 🔌 **2. Instalar Driver ODBC**

#### **Windows:**
```bash
# Baixar Microsoft ODBC Driver 17 ou 18 for SQL Server
# https://learn.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server

# Executar o instalador baixado
# msodbcsql_17.10.6.1_x64.msi (ou versão mais recente)
```

#### **Linux (Ubuntu/Debian):**
```bash
# 1. Adicionar repositório Microsoft
curl https://packages.microsoft.com/keys/microsoft.asc | sudo apt-key add -
curl https://packages.microsoft.com/config/ubuntu/20.04/prod.list | sudo tee /etc/apt/sources.list.d/msprod.list

# 2. Instalar driver ODBC
sudo apt-get update
sudo apt-get install msodbcsql17 unixodbc-dev

# 3. Verificar instalação
odbcinst -q -d -n "ODBC Driver 17 for SQL Server"
```

#### **macOS:**
```bash
# Instalar via Homebrew
brew tap microsoft/mssql-release https://github.com/Microsoft/homebrew-mssql-release
brew update
brew install msodbcsql17 mssql-tools
```

---

## 🐍 PARTE 3: BACKEND PYTHON

### 📦 **1. Instalar Python e Dependências**

```bash
# 1. Verificar Python (3.7+ necessário)
python3 --version

# 2. Navegar para pasta do backend
cd armario_corrigido/backend

# 3. Criar ambiente virtual
python3 -m venv venv

# 4. Ativar ambiente virtual
# Linux/macOS:
source venv/bin/activate
# Windows:
venv\Scripts\activate

# 5. Instalar dependências
pip install -r requirements.txt

# 6. Se der erro, instalar manualmente:
pip install Flask==3.0.0
pip install flask-cors==4.0.0
pip install pyodbc==5.0.1
```

### ⚙️ **2. Configurar Conexão com Banco**

```bash
# 1. Copiar arquivo de configuração
cp .env.example .env

# 2. Editar configurações no arquivo config.py
```

**Editar `backend/config.py`:**
```python
class Config:
    # Suas configurações do SQL Server
    SQL_SERVER = 'localhost'  # ou IP do seu servidor
    SQL_DATABASE = 'esic_db'
    SQL_USERNAME = 'sa'       # ou seu usuário
    SQL_PASSWORD = 'MinhaSenh@123'  # sua senha
    SQL_DRIVER = 'ODBC Driver 17 for SQL Server'
```

### 🗃️ **3. Criar Banco de Dados**

```sql
-- Conectar no SQL Server e executar:

-- 1. Criar banco
CREATE DATABASE esic_db;
GO

-- 2. Usar banco
USE esic_db;
GO

-- 3. Criar tabelas
CREATE TABLE usuarios (
    id INT PRIMARY KEY IDENTITY(1,1),
    nome NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    senha NVARCHAR(100) NOT NULL,
    apartamento NVARCHAR(50),
    telefone NVARCHAR(50),
    role NVARCHAR(50) DEFAULT 'morador',
    data_registro DATETIME DEFAULT GETDATE(),
    ativo BIT DEFAULT 1
);

CREATE TABLE armarios (
    id INT PRIMARY KEY IDENTITY(1,1),
    numero INT UNIQUE NOT NULL,
    status NVARCHAR(50) DEFAULT 'available',
    user_id INT NULL,
    user_name NVARCHAR(100) NULL,
    occupied_since DATETIME NULL,
    last_access DATETIME NULL,
    package NVARCHAR(100) NULL
);

CREATE TABLE historico_acessos (
    id INT PRIMARY KEY IDENTITY(1,1),
    armario_id INT,
    armario_numero INT,
    user_id INT,
    user_name NVARCHAR(100),
    acao NVARCHAR(50),
    metodo NVARCHAR(50),
    package NVARCHAR(100),
    timestamp DATETIME DEFAULT GETDATE()
);

-- 4. Inserir dados iniciais
INSERT INTO armarios (numero, status) VALUES 
(1, 'available'), (2, 'available'), (3, 'available'),
(4, 'available'), (5, 'available'), (6, 'available'),
(7, 'available'), (8, 'available'), (9, 'available'),
(10, 'available');

INSERT INTO usuarios (nome, email, senha, apartamento, telefone, role) VALUES
('Eduardo Vinícius', 'eduardo@demo.com', '123456', '101', '(11) 99999-0001', 'morador'),
('Leticya Siqueira', 'lelet@demo.com', '123456', '201', '(11) 99999-0002', 'sindico'),
('Sam Lewis', 'samlewis@demo.com', '123456', '301', '(11) 99999-0003', 'admin');
```

### 🚀 **4. Executar Backend**

```bash
# 1. Ativar ambiente virtual (se não estiver ativo)
source venv/bin/activate  # Linux/macOS
# venv\Scripts\activate   # Windows

# 2. Executar servidor
python app.py

# 3. Verificar se está funcionando
# http://localhost:5000/api/health
```

---

## 🔗 PARTE 4: INTEGRAÇÃO FRONTEND + BACKEND

### 📝 **1. Configurar API no Frontend**

**Editar `js/main.js`** (adicionar no início):
```javascript
// Configuração da API
const API_CONFIG = {
    BASE_URL: 'http://localhost:5000/api',
    TIMEOUT: 10000
};

// Helper para fazer requisições à API
async function apiRequest(endpoint, options = {}) {
    const url = `${API_CONFIG.BASE_URL}${endpoint}`;
    const config = {
        headers: {
            'Content-Type': 'application/json',
            ...options.headers
        },
        ...options
    };
    
    try {
        const response = await fetch(url, config);
        if (!response.ok) {
            const error = await response.json();
            throw new Error(error.error || 'Erro na requisição');
        }
        return await response.json();
    } catch (error) {
        console.error('Erro na API:', error);
        throw error;
    }
}
```

---

## 🧪 PARTE 5: TESTE COMPLETO

### ✅ **1. Testar Frontend (Face ID + QR Code)**

```bash
# 1. Iniciar servidor web
cd armario_corrigido
python3 -m http.server 8080

# 2. Abrir navegador
# http://localhost:8080

# 3. Testar funcionalidades:
# - Login com contas demo
# - Acessar "Armário Inteligente"
# - Testar Face ID (cadastrar face primeiro)
# - Testar QR Code (gerar e escanear)
```

### ✅ **2. Testar Backend (SQL Server)**

```bash
# 1. Iniciar backend
cd armario_corrigido/backend
source venv/bin/activate
python app.py

# 2. Testar endpoints:
curl http://localhost:5000/api/health
curl http://localhost:5000/api/usuarios
curl http://localhost:5000/api/armarios
```

### ✅ **3. Testar Integração Completa**

```bash
# 1. Ambos servidores rodando:
# - Frontend: http://localhost:8080
# - Backend: http://localhost:5000

# 2. Modificar frontend para usar API real
# (seguir instruções no arquivo INTEGRACAO_API.md)
```

---

## 🛠️ SOLUÇÃO DE PROBLEMAS

### ❌ **Erro: "Câmera não encontrada"**
```bash
# Soluções:
# 1. Usar HTTPS: https://localhost:8080
# 2. Permitir câmera no navegador
# 3. Verificar se câmera não está em uso
```

### ❌ **Erro: "Modelos de IA não carregam"**
```bash
# Verificar se arquivos existem:
ls -la armario_corrigido/models/

# Re-baixar se necessário:
cd armario_corrigido/models
wget https://github.com/justadudewhohacks/face-api.js/raw/master/weights/ssd_mobilenetv1_model-weights_manifest.json
# ... outros arquivos
```

### ❌ **Erro: "Conexão com SQL Server falhou"**
```bash
# 1. Verificar se SQL Server está rodando
systemctl status mssql-server  # Linux
# ou verificar Serviços no Windows

# 2. Testar conexão
sqlcmd -S localhost -U sa -P 'MinhaSenh@123'

# 3. Verificar firewall (porta 1433)
sudo ufw allow 1433  # Linux
```

### ❌ **Erro: "pyodbc não encontra driver"**
```bash
# Verificar drivers instalados:
odbcinst -q -d

# Reinstalar driver:
sudo apt-get install --reinstall msodbcsql17
```

---

## 📋 CHECKLIST FINAL

### ✅ **Frontend:**
- [ ] Projeto extraído
- [ ] Servidor web rodando (porta 8080)
- [ ] Navegador com permissões de câmera
- [ ] Face ID funcionando (cadastro + reconhecimento)
- [ ] QR Code funcionando (geração + scanner)

### ✅ **Backend:**
- [ ] SQL Server instalado e rodando
- [ ] Driver ODBC instalado
- [ ] Python 3.7+ instalado
- [ ] Dependências instaladas (Flask, pyodbc)
- [ ] Banco de dados criado
- [ ] Servidor backend rodando (porta 5000)

### ✅ **Integração:**
- [ ] Ambos servidores rodando
- [ ] API configurada no frontend
- [ ] Testes de login funcionando
- [ ] Testes de armários funcionando

---

## 🎉 PRONTO!

Seguindo este guia, você terá:
- ✅ **Face ID real** com reconhecimento facial
- ✅ **QR Code funcional** com scanner
- ✅ **SQL Server** configurado e funcionando
- ✅ **Sistema completo** integrado

**Dúvidas?** Verifique os logs de erro e consulte a seção de solução de problemas!
