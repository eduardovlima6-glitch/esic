# Guia de Instalação e Configuração: Projeto Armário Inteligente

## 1. Introdução

Este guia detalha os passos necessários para configurar e executar o projeto **ESIC - Sistema de Armário Inteligente v3.0.0**. O projeto utiliza uma interface web (frontend) para interação do usuário e um serviço de backend para gerenciar os dados em um banco de dados SQL Server. As funcionalidades de autenticação incluem uma simulação de **Face ID** e um sistema de **QR Code**.

## 2. Frontend: Face ID e QR Code

As funcionalidades de frontend, como o Face ID e o QR Code, são implementadas em JavaScript e já estão incluídas no projeto. Não é necessário baixar bibliotecas adicionais para o funcionamento básico.

- **QR Code**: A geração de QR Codes é realizada pela biblioteca `QRCode.js`, que já faz parte dos arquivos do projeto. Nenhuma instalação é necessária.

- **Face ID**: É importante notar que a funcionalidade de Face ID presente no projeto é uma **simulação** para fins de demonstração. Ela utiliza a API `MediaDevices` do navegador para acessar a câmera, mas não realiza um reconhecimento facial real. O `README.md` do projeto sugere o uso de tecnologias como WebRTC e bibliotecas de reconhecimento facial para uma implementação futura.

## 3. Backend: Configuração do SQL Server

O backend do projeto é uma aplicação Flask que se conecta a um banco de dados SQL Server. Para que ele funcione, você precisará de:

1.  Uma instância do SQL Server em execução.
2.  O driver ODBC da Microsoft para SQL Server.
3.  As dependências Python listadas no arquivo `requirements.txt`.

### Passo 1: Instalar o SQL Server

Você precisa de acesso a uma instância do SQL Server. Se você não tiver uma, pode instalar o SQL Server em seu ambiente. As opções mais comuns são:

| Plataforma | Instruções de Instalação |
| :--- | :--- |
| **Windows** | [Guia de instalação do SQL Server para Windows](https://learn.microsoft.com/pt-br/sql/database-engine/install-windows/install-sql-server) |
| **Linux** | [Guia de instalação do SQL Server para Linux](https://learn.microsoft.com/pt-br/sql/linux/sql-server-linux-setup) |
| **Docker** | [Executar SQL Server em um contêiner Docker](https://learn.microsoft.com/pt-br/sql/linux/quickstart-install-connect-docker) |

Após a instalação, certifique-se de que o serviço do SQL Server está em execução.

### Passo 2: Instalar o Driver ODBC para SQL Server

O backend utiliza a biblioteca `pyodbc` para se conectar ao SQL Server, que por sua vez requer um driver ODBC. O projeto especifica o **ODBC Driver 17 for SQL Server**.

Você pode baixá-lo e instalá-lo a partir da página oficial da Microsoft:

- **[Download ODBC Driver for SQL Server](https://learn.microsoft.com/en-us/sql/connect/odbc/download-odbc-driver-for-sql-server?view=sql-server-ver17)**

Siga as instruções de instalação para o seu sistema operacional (Windows, Linux ou macOS).

### Passo 3: Configurar o Banco de Dados

O projeto não inclui um script de criação do banco de dados e das tabelas. Você precisará criá-los manualmente. Conecte-se à sua instância do SQL Server (usando uma ferramenta como o SQL Server Management Studio ou o Azure Data Studio) e execute os seguintes passos:

1.  **Crie um novo banco de dados:**

    ```sql
    CREATE DATABASE esic_db;
    GO
    ```

2.  **Crie as tabelas necessárias:**
    Com base na análise do arquivo `app.py`, as tabelas e colunas necessárias são:

    ```sql
    USE esic_db;
    GO

    CREATE TABLE usuarios (
        id INT PRIMARY KEY IDENTITY(1,1),
        nome NVARCHAR(100) NOT NULL,
        email NVARCHAR(100) UNIQUE NOT NULL,
        senha NVARCHAR(100) NOT NULL, -- Em um ambiente de produção, use hash!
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

    -- Adicione outras tabelas conforme necessário (avisos, reservas, vagas)
    ```

### Passo 4: Configurar e Executar o Backend

1.  **Navegue até a pasta do backend:**

    ```bash
    cd /home/ubuntu/upload/armario_inteligente_melhorado/backend
    ```

2.  **Crie um ambiente virtual e instale as dependências:**

    ```bash
    python3 -m venv venv
    source venv/bin/activate
    pip install -r requirements.txt
    ```

3.  **Configure a conexão com o banco de dados:**
    Abra o arquivo `config.py` e edite as variáveis de conexão para corresponder à sua configuração do SQL Server:

    ```python
    # /backend/config.py

    class Config:
        # ...
        SQL_SERVER = 'SEU_ENDERECO_DE_SERVIDOR'  # ex: 'localhost' ou o IP do seu servidor
        SQL_DATABASE = 'esic_db'
        SQL_USERNAME = 'SEU_USUARIO'            # ex: 'sa'
        SQL_PASSWORD = 'SUA_SENHA_FORTE'         # A senha que você definiu
        SQL_DRIVER = 'ODBC Driver 17 for SQL Server'
        # ...
    ```

4.  **Inicie o servidor backend:**

    ```bash
    python app.py
    ```

    O servidor estará em execução em `http://localhost:5000`.

## 4. Executando o Frontend

Para executar o frontend, você pode simplesmente abrir o arquivo `index.html` em um navegador. No entanto, é recomendado usar um servidor web local para evitar problemas de CORS, especialmente se você integrar o frontend com o backend.

1.  **Navegue até a pasta raiz do projeto:**

    ```bash
    cd /home/ubuntu/upload/armario_inteligente_melhorado
    ```

2.  **Inicie um servidor web local (usando Python, por exemplo):**

    ```bash
    python3 -m http.server 8000
    ```

3.  **Acesse o sistema:**
    Abra seu navegador e acesse `http://localhost:8000`.

Com o backend e o frontend em execução, o sistema estará pronto para ser usado. Lembre-se de que para a comunicação entre eles funcionar, você precisará implementar as chamadas de API no JavaScript do frontend, conforme descrito no arquivo `INTEGRACAO_API.md` do projeto.

