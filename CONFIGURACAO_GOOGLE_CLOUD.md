# 📋 Configuração do Google Cloud para Upload de Excel

## 🎯 Passo a Passo Completo

### 1. Acessar o Google Cloud Console
1. Vá para [Google Cloud Console](https://console.cloud.google.com/)
2. Faça login com sua conta Google
3. Crie um novo projeto ou selecione um existente

### 2. Habilitar a Google Sheets API
1. No menu lateral, vá em **"APIs e Serviços"** > **"Biblioteca"**
2. Procure por **"Google Sheets API"**
3. Clique em **"Habilitar"**

### 3. Criar uma Conta de Serviço
1. Vá em **"APIs e Serviços"** > **"Credenciais"**
2. Clique em **"Criar Credenciais"** > **"Conta de Serviço"**
3. Preencha os dados:
   - **Nome**: `excel-uploader-service`
   - **ID**: `excel-uploader` (será gerado automaticamente)
   - **Descrição**: `Serviço para upload de planilhas Excel para Google Sheets`
4. Clique em **"Criar e Continuar"**

### 4. Configurar Permissões da Conta de Serviço
1. Na seção **"Funções"**, adicione:
   - **Editor** (ou **Proprietário** se preferir)
2. Clique em **"Continuar"**
3. Clique em **"Concluído"**

### 5. Gerar Chave JSON
1. Na lista de contas de serviço, clique na conta criada
2. Vá na aba **"Chaves"**
3. Clique em **"Adicionar Chave"** > **"Criar Nova Chave"**
4. Selecione **"JSON"**
5. Clique em **"Criar"**
6. O arquivo JSON será baixado automaticamente

### 6. Configurar o Arquivo de Credenciais
1. Renomeie o arquivo baixado para `credentials.json`
2. Coloque o arquivo na pasta raiz do projeto (mesmo local do `server.js`)
3. **IMPORTANTE**: Nunca compartilhe este arquivo ou o coloque no Git!

### 7. Criar uma Planilha Google Sheets
1. Vá para [Google Sheets](https://sheets.google.com/)
2. Crie uma nova planilha
3. Dê um nome para a planilha (ex: "Planilhas Excel Upload")
4. Copie o ID da planilha da URL:
   ```
   https://docs.google.com/spreadsheets/d/SEU_SHEET_ID_AQUI/edit
   ```

### 8. Compartilhar a Planilha com a Conta de Serviço
1. Na planilha, clique em **"Compartilhar"** (canto superior direito)
2. Adicione o email da conta de serviço (encontrado no arquivo `credentials.json`)
3. Defina a permissão como **"Editor"**
4. Clique em **"Enviar"**

### 9. Atualizar o Arquivo .env
1. Abra o arquivo `.env` no projeto
2. Atualize o `GOOGLE_SHEETS_SHEET_ID` com o ID da sua planilha:
   ```env
   GOOGLE_SHEETS_SHEET_ID=SEU_SHEET_ID_AQUI
   ```

### 10. Testar a Configuração
1. Instale as dependências:
   ```bash
   npm install
   ```
2. Inicie o servidor:
   ```bash
   npm start
   ```
3. Acesse `http://localhost:3000`
4. Faça upload de um arquivo Excel para testar

## 🔧 Estrutura de Arquivos Necessária

```
clinica/
├── server.js
├── credentials.json          ← Arquivo baixado do Google Cloud
├── .env                      ← Arquivo de configuração
├── package.json
└── public/
    ├── index.html
    ├── script.js
    └── styles.css
```

## ⚠️ Problemas Comuns e Soluções

### Erro: "The caller does not have permission"
- **Solução**: Verifique se a conta de serviço tem acesso à planilha
- Compartilhe a planilha com o email da conta de serviço

### Erro: "Requested entity was not found"
- **Solução**: Verifique se o ID da planilha está correto no arquivo `.env`

### Erro: "Invalid credentials"
- **Solução**: Verifique se o arquivo `credentials.json` está na pasta correta
- Verifique se o arquivo não está corrompido

### Erro: "API not enabled"
- **Solução**: Certifique-se de que a Google Sheets API está habilitada no projeto

## 📝 Exemplo de Arquivo credentials.json

```json
{
  "type": "service_account",
  "project_id": "seu-projeto-id",
  "private_key_id": "sua-private-key-id",
  "private_key": "-----BEGIN PRIVATE KEY-----\nSUA_PRIVATE_KEY_AQUI\n-----END PRIVATE KEY-----\n",
  "client_email": "excel-uploader@seu-projeto.iam.gserviceaccount.com",
  "client_id": "seu-client-id",
  "auth_uri": "https://accounts.google.com/o/oauth2/auth",
  "token_uri": "https://oauth2.googleapis.com/token",
  "auth_provider_x509_cert_url": "https://www.googleapis.com/oauth2/v1/certs",
  "client_x509_cert_url": "https://www.googleapis.com/robot/v1/metadata/x509/excel-uploader%40seu-projeto.iam.gserviceaccount.com"
}
```

## 🚀 Próximos Passos

Após seguir todos os passos:
1. Teste o upload de uma planilha Excel
2. Verifique se os dados aparecem na planilha Google Sheets
3. Teste o envio de webhook
4. Se tudo funcionar, sua integração estará pronta!

## 📞 Suporte

Se encontrar problemas:
1. Verifique os logs do servidor no terminal
2. Confirme se todos os arquivos estão no local correto
3. Teste a conexão com a API do Google Sheets
4. Verifique as permissões da conta de serviço

