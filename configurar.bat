@echo off
echo ========================================
echo   CONFIGURACAO EXCEL TO GOOGLE SHEETS
echo ========================================
echo.

echo Verificando Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERRO: Node.js nao encontrado!
    echo.
    echo Por favor, instale o Node.js primeiro:
    echo 1. Acesse: https://nodejs.org/
    echo 2. Baixe a versao LTS
    echo 3. Execute o instalador
    echo 4. Reinicie o terminal
    echo.
    pause
    exit /b 1
)

echo Node.js encontrado!
echo.

echo Instalando dependencias...
npm install
if %errorlevel% neq 0 (
    echo ERRO: Falha ao instalar dependencias!
    pause
    exit /b 1
)

echo Dependencias instaladas com sucesso!
echo.

echo Criando arquivo .env...
if not exist .env (
    copy config.env .env
    echo Arquivo .env criado!
) else (
    echo Arquivo .env ja existe!
)

echo.
echo Criando diretorio uploads...
if not exist uploads mkdir uploads
echo Diretorio uploads criado!

echo.
echo ========================================
echo   CONFIGURACAO CONCLUIDA!
echo ========================================
echo.
echo PROXIMOS PASSOS:
echo 1. Configure o Google Sheets API (veja CONFIGURACAO_GOOGLE_SHEETS.md)
echo 2. Baixe credentials.json e coloque na raiz
echo 3. Execute: npm start
echo.
echo A aplicacao estara disponivel em: http://localhost:3000
echo.
pause
