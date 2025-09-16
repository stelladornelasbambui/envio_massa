# 🔧 Configuração do Google Sheets API

## Passo 1: Criar Projeto no Google Cloud Console

1. **Acesse**: https://console.cloud.google.com/
2. **Faça login** com sua conta Google
3. **Clique** em "Selecionar projeto" no topo
4. **Clique** em "Novo projeto"
5. **Nome do projeto**: `excel-uploader` (ou qualquer nome)
6. **Clique** em "Criar"

## Passo 2: Ativar Google Sheets API

1. **No menu lateral**, vá em "APIs e serviços" > "Biblioteca"
2. **Pesquise** por "Google Sheets API"
3. **Clique** na API e depois em "Ativar"

## Passo 3: Criar Service Account

1. **Vá para** "IAM e administração" > "Contas de serviço"
2. **Clique** em "Criar conta de serviço"
3. **Preencha**:
   - Nome: `excel-uploader`
   - Descrição: `Service account para upload de Excel`
4. **Clique** em "Criar e continuar"
5. **Pule** as permissões (clique em "Continuar")
6. **Clique** em "Concluído"

## Passo 4: Gerar Credenciais

1. **Clique** na conta de serviço criada
2. **Vá para** a aba "Chaves"
3. **Clique** em "Adicionar chave" > "Criar nova chave"
4. **Selecione** "JSON" e clique em "Criar"
5. **O arquivo será baixado** automaticamente
6. **Renomeie** o arquivo para `credentials.json`
7. **Mova** o arquivo para a pasta raiz do projeto

## Passo 5: Compartilhar Planilha

1. **Abra** a planilha: https://docs.google.com/spreadsheets/d/1dsLUfCpUCrIXsppKFaEbIkMlfoEIxeZf2hsor4metgQ/edit?gid=0#gid=0
2. **Clique** no botão "Compartilhar" (canto superior direito)
3. **Adicione** o email da conta de serviço (encontrado no arquivo credentials.json)
4. **Defina** a permissão como "Editor"
5. **Clique** em "Enviar"

## Verificação

Após seguir todos os passos:
- ✅ Arquivo `credentials.json` na raiz do projeto
- ✅ Planilha compartilhada com o service account
- ✅ Google Sheets API ativada

## Próximos Passos

1. Instale o Node.js
2. Execute `npm install`
3. Renomeie `config.env` para `.env`
4. Execute `npm start`
