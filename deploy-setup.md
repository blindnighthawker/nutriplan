# 🚀 Guia de Deploy - NutriPlan

## 📋 Pré-requisitos

1. **Conta no GitHub**
2. **Conta no Vercel** (gratuita)
3. **Conta no Supabase** (gratuita)
4. **Node.js 18+** instalado localmente

## 🔧 Configuração do Supabase

### 1. Criar Projeto no Supabase

1. Acesse [supabase.com](https://supabase.com)
2. Faça login e clique em "New Project"
3. Escolha sua organização
4. Configure o projeto:
   - **Name**: nutriplan-db
   - **Database Password**: (anote esta senha!)
   - **Region**: escolha a mais próxima
5. Clique em "Create new project"

### 2. Configurar Banco de Dados

1. No dashboard do Supabase, vá em **SQL Editor**
2. Execute as migrações do banco:

```sql
-- Executar as migrações em ordem
-- 001_create_users_table
-- 002_create_user_profiles_table
-- 003_create_user_preferences_table
-- etc...
```

### 3. Obter Credenciais

1. Vá em **Settings** > **Database**
2. Copie as seguintes informações:
   - **Host**: db.supabase.co
   - **Database name**: postgres
   - **Port**: 5432
   - **User**: postgres
   - **Password**: (a senha que você definiu)

## 🔧 Configuração do Vercel

### 1. Conectar com GitHub

1. Acesse [vercel.com](https://vercel.com)
2. Faça login com sua conta GitHub
3. Clique em "New Project"
4. Importe o repositório do NutriPlan

### 2. Configurar Variáveis de Ambiente

No dashboard do Vercel, vá em **Settings** > **Environment Variables** e adicione:

```bash
# Configurações do Banco de Dados (Supabase)
DB_HOST=db.supabase.co
DB_PORT=5432
DB_NAME=postgres
DB_USER=postgres
DB_PASSWORD=sua_senha_supabase
DATABASE_URL=postgresql://postgres:sua_senha_supabase@db.supabase.co:5432/postgres

# JWT
JWT_SECRET=seu_jwt_secret_muito_seguro_aqui
JWT_EXPIRES_IN=7d

# Supabase
SUPABASE_URL=sua_url_supabase
SUPABASE_ANON_KEY=sua_chave_anonima_supabase
SUPABASE_SERVICE_ROLE_KEY=sua_chave_service_role_supabase

# Outras configurações
NODE_ENV=production
FRONTEND_URL=https://seu-dominio.vercel.app
```

### 3. Configurar Build Settings

No Vercel, configure:

- **Framework Preset**: Node.js
- **Build Command**: `cd backend && npm install && npm run build`
- **Output Directory**: `backend/dist`
- **Install Command**: `npm install`

## 📦 Preparação do Repositório

### 1. Estrutura do Repositório

Certifique-se de que seu repositório tenha esta estrutura:

```
nutriplan/
├── backend/
│   ├── src/
│   ├── database/
│   ├── package.json
│   └── knexfile.js
├── frontend/
├── vercel.json
├── .gitignore
├── env.example
└── README.md
```

### 2. Commits Iniciais

```bash
# Inicializar repositório
git init
git add .
git commit -m "Initial commit: NutriPlan platform"

# Conectar com GitHub
git remote add origin https://github.com/seu-usuario/nutriplan.git
git branch -M main
git push -u origin main
```

## 🚀 Deploy Automático

### 1. Configurar GitHub Actions (Opcional)

Crie `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Vercel

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          vercel-args: '--prod'
```

### 2. Deploy Manual

```bash
# Instalar Vercel CLI
npm i -g vercel

# Fazer login
vercel login

# Deploy
vercel --prod
```

## 🔍 Verificação do Deploy

### 1. Testar Endpoints

Após o deploy, teste os endpoints:

```bash
# Health check
curl https://seu-projeto.vercel.app/health

# API base
curl https://seu-projeto.vercel.app/api
```

### 2. Verificar Logs

No Vercel Dashboard:
1. Vá em **Functions**
2. Clique na função
3. Verifique os logs em **Runtime Logs**

## 🛠️ Troubleshooting

### Problemas Comuns

1. **Erro de Conexão com Banco**
   - Verifique as variáveis de ambiente
   - Confirme se o Supabase está ativo
   - Teste a conexão localmente

2. **Erro de Build**
   - Verifique se todas as dependências estão no package.json
   - Confirme se o Node.js version está correto

3. **Erro de CORS**
   - Configure o FRONTEND_URL corretamente
   - Verifique as configurações de CORS no código

### Comandos Úteis

```bash
# Ver logs do Vercel
vercel logs

# Fazer deploy de desenvolvimento
vercel

# Remover deploy
vercel remove
```

## 📊 Monitoramento

### 1. Vercel Analytics

- Ative o Vercel Analytics no dashboard
- Monitore performance e erros

### 2. Supabase Dashboard

- Monitore queries no **Database** > **Logs**
- Verifique uso de recursos em **Usage**

## 🔐 Segurança

### 1. Variáveis Sensíveis

- Nunca commite arquivos .env
- Use sempre variáveis de ambiente do Vercel
- Rotacione chaves JWT regularmente

### 2. Rate Limiting

- Configure rate limiting adequado
- Monitore tentativas de ataque

## 📈 Próximos Passos

1. **Configurar Domínio Customizado**
2. **Implementar CI/CD completo**
3. **Configurar monitoramento avançado**
4. **Implementar backup automático**
5. **Configurar SSL/TLS**

---

**🎉 Parabéns! Seu NutriPlan está no ar!**

Para suporte adicional, consulte:
- [Documentação do Vercel](https://vercel.com/docs)
- [Documentação do Supabase](https://supabase.com/docs)
- [Issues do GitHub](https://github.com/seu-usuario/nutriplan/issues) 