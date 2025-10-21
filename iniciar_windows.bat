@echo off
title ESIC - Sistema de Armario Inteligente
color 0A

echo.
echo  ========================================
echo   ESIC - Sistema de Armario Inteligente
echo  ========================================
echo.

REM Verificar se estamos na pasta correta
if not exist "index.html" (
    echo ❌ ERRO: Arquivo index.html nao encontrado!
    echo.
    echo    Este arquivo deve estar na pasta do projeto
    echo    onde esta o arquivo index.html
    echo.
    echo    Passos:
    echo    1. Extraia o arquivo armario_inteligente_corrigido_v2.zip
    echo    2. Entre na pasta armario_corrigido
    echo    3. Copie este arquivo .bat para dentro da pasta
    echo    4. Execute novamente
    echo.
    pause
    exit /b 1
)

echo ✅ Projeto encontrado!
echo.

REM Verificar Python
echo 🐍 Verificando Python...
python --version >nul 2>&1
if %errorLevel% == 0 (
    echo ✅ Python encontrado!
    set PYTHON_CMD=python
) else (
    python3 --version >nul 2>&1
    if %errorLevel% == 0 (
        echo ✅ Python3 encontrado!
        set PYTHON_CMD=python3
    ) else (
        py --version >nul 2>&1
        if %errorLevel% == 0 (
            echo ✅ Python (py) encontrado!
            set PYTHON_CMD=py
        ) else (
            echo ❌ ERRO: Python nao encontrado!
            echo.
            echo    Instale o Python:
            echo    1. Acesse: https://www.python.org/downloads/
            echo    2. Baixe e instale a versao mais recente
            echo    3. IMPORTANTE: Marque "Add Python to PATH"
            echo    4. Execute este arquivo novamente
            echo.
            pause
            exit /b 1
        )
    )
)

echo.
echo 🚀 Iniciando servidor web...
echo.
echo    Frontend: http://localhost:8080
echo.
echo ⚠️  IMPORTANTE:
echo    - Mantenha esta janela aberta
echo    - Para parar o servidor: Ctrl+C
echo    - Para acessar: http://localhost:8080
echo.

REM Aguardar um pouco e abrir navegador
timeout /t 3 /nobreak >nul
start http://localhost:8080

echo 🌐 Abrindo navegador...
echo.
echo ================================================
echo  SERVIDOR RODANDO - NAO FECHE ESTA JANELA!
echo ================================================
echo.

REM Iniciar servidor Python
%PYTHON_CMD% -m http.server 8080

echo.
echo 🛑 Servidor parado.
pause
