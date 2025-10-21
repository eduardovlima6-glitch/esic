@echo off
REM 🚀 Script de Instalação Automática - ESIC (Windows)
REM Face ID + QR Code + SQL Server

echo 🚀 Iniciando instalação das dependências do ESIC (Windows)...
echo ===========================================================

REM Verificar se está executando como administrador
net session >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Executando como administrador
) else (
    echo ❌ Este script precisa ser executado como administrador
    echo    Clique com botão direito e selecione "Executar como administrador"
    pause
    exit /b 1
)

REM 1. VERIFICAR E INSTALAR CHOCOLATEY
echo 📦 Verificando Chocolatey...
choco --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Chocolatey já instalado
) else (
    echo 📦 Instalando Chocolatey...
    powershell -Command "Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))"
)

REM 2. INSTALAR PYTHON
echo 🐍 Verificando Python...
python --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Python já instalado
) else (
    echo 🐍 Instalando Python...
    choco install python -y
)

REM 3. INSTALAR NODE.JS (OPCIONAL)
echo 📗 Verificando Node.js...
node --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Node.js já instalado
) else (
    echo 📗 Instalando Node.js...
    choco install nodejs -y
)

REM 4. INSTALAR GIT (ÚTIL)
echo 🔧 Verificando Git...
git --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Git já instalado
) else (
    echo 🔧 Instalando Git...
    choco install git -y
)

REM 5. BAIXAR SQL SERVER EXPRESS
echo 🗄️ Preparando download do SQL Server Express...
echo.
echo ⚠️  ATENÇÃO: Você precisa baixar e instalar manualmente:
echo.
echo 1. SQL Server Express (GRATUITO):
echo    https://www.microsoft.com/pt-br/download/details.aspx?id=101064
echo.
echo 2. SQL Server Management Studio (SSMS):
echo    https://docs.microsoft.com/pt-br/sql/ssms/download-sql-server-management-studio-ssms
echo.
echo 3. Microsoft ODBC Driver 17 for SQL Server:
echo    https://www.microsoft.com/en-us/download/details.aspx?id=56567
echo.

REM 6. INSTALAR DEPENDÊNCIAS PYTHON
echo 🐍 Instalando dependências Python...
pip install Flask flask-cors pyodbc

REM 7. CRIAR SCRIPTS DE INICIALIZAÇÃO
echo 📝 Criando scripts de inicialização...

REM Script para iniciar SQL Server via Docker (se Docker estiver instalado)
echo @echo off > start_sqlserver_docker.bat
echo echo 🐳 Iniciando SQL Server via Docker... >> start_sqlserver_docker.bat
echo docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=MinhaSenh@123" ^ >> start_sqlserver_docker.bat
echo    -p 1433:1433 --name sqlserver --hostname sqlserver ^ >> start_sqlserver_docker.bat
echo    -d mcr.microsoft.com/mssql/server:2022-latest >> start_sqlserver_docker.bat
echo. >> start_sqlserver_docker.bat
echo echo ✅ SQL Server iniciado na porta 1433 >> start_sqlserver_docker.bat
echo echo    Usuário: sa >> start_sqlserver_docker.bat
echo echo    Senha: MinhaSenh@123 >> start_sqlserver_docker.bat
echo echo. >> start_sqlserver_docker.bat
echo echo Para parar: docker stop sqlserver >> start_sqlserver_docker.bat
echo echo Para remover: docker rm sqlserver >> start_sqlserver_docker.bat
echo pause >> start_sqlserver_docker.bat

REM Script para iniciar servidores de desenvolvimento
echo @echo off > start_dev_servers.bat
echo echo 🚀 Iniciando servidores de desenvolvimento... >> start_dev_servers.bat
echo. >> start_dev_servers.bat
echo REM Verificar se estamos na pasta correta >> start_dev_servers.bat
echo if not exist "index.html" ( >> start_dev_servers.bat
echo     echo ❌ Execute este script na pasta do projeto (onde está o index.html^) >> start_dev_servers.bat
echo     pause >> start_dev_servers.bat
echo     exit /b 1 >> start_dev_servers.bat
echo ^) >> start_dev_servers.bat
echo. >> start_dev_servers.bat
echo echo 📱 Iniciando frontend na porta 8080... >> start_dev_servers.bat
echo start /min python -m http.server 8080 >> start_dev_servers.bat
echo. >> start_dev_servers.bat
echo REM Iniciar backend (se existir^) >> start_dev_servers.bat
echo if exist "backend" ( >> start_dev_servers.bat
echo     echo 🔧 Iniciando backend na porta 5000... >> start_dev_servers.bat
echo     cd backend >> start_dev_servers.bat
echo     if exist "venv" ( >> start_dev_servers.bat
echo         call venv\Scripts\activate >> start_dev_servers.bat
echo     ^) >> start_dev_servers.bat
echo     start /min python app.py >> start_dev_servers.bat
echo     cd .. >> start_dev_servers.bat
echo ^) >> start_dev_servers.bat
echo. >> start_dev_servers.bat
echo echo. >> start_dev_servers.bat
echo echo ✅ Servidores iniciados: >> start_dev_servers.bat
echo echo    Frontend: http://localhost:8080 >> start_dev_servers.bat
echo echo    Backend:  http://localhost:5000 >> start_dev_servers.bat
echo echo. >> start_dev_servers.bat
echo echo 🌐 Abrindo navegador... >> start_dev_servers.bat
echo timeout /t 3 /nobreak ^>nul >> start_dev_servers.bat
echo start http://localhost:8080 >> start_dev_servers.bat
echo echo. >> start_dev_servers.bat
echo echo Pressione qualquer tecla para parar os servidores... >> start_dev_servers.bat
echo pause >> start_dev_servers.bat
echo taskkill /f /im python.exe >> start_dev_servers.bat

REM 8. VERIFICAR INSTALAÇÕES
echo.
echo 🔍 VERIFICAÇÃO DAS INSTALAÇÕES:
echo ================================

python --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Python: 
    python --version
) else (
    echo ❌ Python não encontrado
)

node --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Node.js: 
    node --version
) else (
    echo ⚠️  Node.js não encontrado
)

pip --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Pip: 
    pip --version
) else (
    echo ❌ Pip não encontrado
)

echo.
echo 🎉 INSTALAÇÃO CONCLUÍDA!
echo ========================
echo.
echo ⚠️  PRÓXIMOS PASSOS MANUAIS:
echo.
echo 1. Baixe e instale o SQL Server Express:
echo    https://www.microsoft.com/pt-br/download/details.aspx?id=101064
echo.
echo 2. Baixe e instale o SSMS (SQL Server Management Studio):
echo    https://docs.microsoft.com/pt-br/sql/ssms/download-sql-server-management-studio-ssms
echo.
echo 3. Baixe e instale o Microsoft ODBC Driver 17:
echo    https://www.microsoft.com/en-us/download/details.aspx?id=56567
echo.
echo 4. Extraia o projeto e execute:
echo    - Extrair: armario_inteligente_corrigido_v2.zip
echo    - Entrar na pasta: cd armario_corrigido
echo    - Executar: start_dev_servers.bat
echo.
echo 5. Acesse: http://localhost:8080
echo.
echo ✅ Scripts criados:
echo    - start_dev_servers.bat (iniciar projeto)
echo    - start_sqlserver_docker.bat (SQL Server via Docker)
echo.
pause
