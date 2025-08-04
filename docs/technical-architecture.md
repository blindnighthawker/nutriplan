# NutriPlan - Arquitetura Técnica

## 🏗️ Visão Geral da Arquitetura

O NutriPlan utiliza uma arquitetura de microsserviços moderna e escalável, construída com tecnologias de ponta para suportar funcionalidades avançadas de IA e personalização.

## 🔧 Stack Tecnológica

### Backend
- **Node.js** com Express.js para APIs REST
- **Python** com FastAPI para serviços de IA
- **TypeScript** para tipagem estática
- **PostgreSQL** para dados relacionais
- **MongoDB** para dados não estruturados
- **Redis** para cache e sessões
- **Elasticsearch** para busca avançada

### Frontend
- **React** para aplicação web
- **React Native** para aplicação mobile
- **TypeScript** para tipagem
- **Styled Components** para estilização
- **Redux Toolkit** para gerenciamento de estado

### IA/ML
- **TensorFlow** para modelos de recomendação
- **PyTorch** para processamento de linguagem natural
- **AWS SageMaker** para treinamento de modelos
- **OpenAI GPT** para geração de conteúdo

### Infraestrutura
- **Docker** para containerização
- **Kubernetes** para orquestração
- **AWS** para cloud computing
- **Terraform** para infraestrutura como código

## 🏢 Arquitetura de Microsserviços

### 1. User Service
**Responsabilidades:**
- Gerenciamento de usuários e perfis
- Autenticação e autorização
- Preferências e restrições alimentares
- Objetivos e progresso de peso
- Sistema de pontos e gamificação

**Endpoints Principais:**
```
POST /api/users/register
POST /api/users/login
GET /api/users/profile
PUT /api/users/preferences
GET /api/users/progress
POST /api/users/points
```

### 2. Recipe Service
**Responsabilidades:**
- Gerenciamento de receitas
- Filtros por restrições alimentares
- Informações nutricionais (kcal, macros)
- Categorização e tags
- Sistema de avaliações

**Endpoints Principais:**
```
GET /api/recipes
GET /api/recipes/:id
POST /api/recipes/filter
GET /api/recipes/nutritional-info
POST /api/recipes/rate
```

### 3. Meal Plan Service
**Responsabilidades:**
- Geração de planos semanais
- Personalização baseada em preferências
- Integração com receitas
- Histórico de planos
- Adaptação dinâmica

**Endpoints Principais:**
```
POST /api/meal-plans/generate
GET /api/meal-plans/weekly
PUT /api/meal-plans/customize
GET /api/meal-plans/history
```

### 4. Shopping List Service
**Responsabilidades:**
- Geração de listas de compras
- Agrupamento por categoria
- Integração com e-commerce
- Otimização de compras
- Histórico de compras

**Endpoints Principais:**
```
POST /api/shopping-lists/generate
GET /api/shopping-lists/:id
PUT /api/shopping-lists/optimize
POST /api/shopping-lists/sync-ecommerce
```

### 5. AI Service
**Responsabilidades:**
- Recomendação de receitas
- Otimização nutricional
- Personalização de planos
- Análise de preferências
- Geração de conteúdo

**Endpoints Principais:**
```
POST /api/ai/recommendations
POST /api/ai/optimize-nutrition
POST /api/ai/personalize-plan
POST /api/ai/analyze-preferences
```

### 6. Community Service
**Responsabilidades:**
- Fórum de discussão
- Compartilhamento de receitas
- Sistema de comentários
- Rankings e gamificação
- Moderação de conteúdo

**Endpoints Principais:**
```
GET /api/community/forum
POST /api/community/posts
GET /api/community/rankings
POST /api/community/comments
```

### 7. Rewards Service
**Responsabilidades:**
- Sistema de pontos
- Catálogo de recompensas
- Redenção de prêmios
- Rankings nacionais
- Gestão administrativa

**Endpoints Principais:**
```
GET /api/rewards/catalog
POST /api/rewards/redeem
GET /api/rewards/rankings
POST /api/rewards/admin/add
```

## 🗄️ Modelo de Dados

### Usuários
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT NOW(),
    updated_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE user_profiles (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    age INTEGER,
    weight DECIMAL(5,2),
    height DECIMAL(5,2),
    activity_level VARCHAR(50),
    goal VARCHAR(50),
    target_weight DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE user_preferences (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    dietary_restrictions TEXT[],
    allergies TEXT[],
    disliked_foods TEXT[],
    preferred_cuisines TEXT[],
    cooking_skill_level VARCHAR(50),
    max_cooking_time INTEGER,
    budget_range VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE user_progress (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    current_weight DECIMAL(5,2),
    date_recorded DATE,
    notes TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
```

### Receitas
```sql
CREATE TABLE recipes (
    id UUID PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    ingredients JSONB,
    instructions JSONB,
    cooking_time INTEGER,
    difficulty_level VARCHAR(50),
    cuisine_type VARCHAR(100),
    tags TEXT[],
    calories_per_serving INTEGER,
    protein DECIMAL(5,2),
    carbs DECIMAL(5,2),
    fat DECIMAL(5,2),
    fiber DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE recipe_restrictions (
    id UUID PRIMARY KEY,
    recipe_id UUID REFERENCES recipes(id),
    restriction_type VARCHAR(100),
    restriction_value VARCHAR(100)
);
```

### Planos de Refeição
```sql
CREATE TABLE meal_plans (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    week_start_date DATE,
    week_end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE meal_plan_items (
    id UUID PRIMARY KEY,
    meal_plan_id UUID REFERENCES meal_plans(id),
    recipe_id UUID REFERENCES recipes(id),
    day_of_week INTEGER,
    meal_type VARCHAR(50),
    servings INTEGER,
    created_at TIMESTAMP DEFAULT NOW()
);
```

### Listas de Compras
```sql
CREATE TABLE shopping_lists (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    meal_plan_id UUID REFERENCES meal_plans(id),
    total_estimated_cost DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE shopping_list_items (
    id UUID PRIMARY KEY,
    shopping_list_id UUID REFERENCES shopping_lists(id),
    ingredient_name VARCHAR(255),
    quantity DECIMAL(8,2),
    unit VARCHAR(50),
    category VARCHAR(100),
    estimated_price DECIMAL(8,2),
    is_checked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);
```

### Sistema de Pontos
```sql
CREATE TABLE user_points (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    points_earned INTEGER,
    points_spent INTEGER,
    total_balance INTEGER,
    activity_type VARCHAR(100),
    activity_description TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE rewards_catalog (
    id UUID PRIMARY KEY,
    name VARCHAR(255),
    description TEXT,
    points_cost INTEGER,
    reward_type VARCHAR(100),
    reward_value DECIMAL(10,2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE reward_redemptions (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    reward_id UUID REFERENCES rewards_catalog(id),
    points_spent INTEGER,
    status VARCHAR(50),
    redeemed_at TIMESTAMP DEFAULT NOW()
);
```

### Comunidade
```sql
CREATE TABLE community_posts (
    id UUID PRIMARY KEY,
    user_id UUID REFERENCES users(id),
    title VARCHAR(255),
    content TEXT,
    post_type VARCHAR(50),
    likes_count INTEGER DEFAULT 0,
    comments_count INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT NOW()
);

CREATE TABLE community_comments (
    id UUID PRIMARY KEY,
    post_id UUID REFERENCES community_posts(id),
    user_id UUID REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT NOW()
);
```

## 🔄 Fluxo de Dados

### 1. Geração de Plano Semanal
```
User Request → User Service → AI Service → Recipe Service → Meal Plan Service → Response
```

### 2. Geração de Lista de Compras
```
Meal Plan → Recipe Service → Shopping List Service → E-commerce Integration → Response
```

### 3. Sistema de Pontos
```
User Activity → User Service → Points Calculation → Rewards Service → Database Update
```

### 4. Recomendação de Receitas
```
User Profile → AI Service → Recipe Filtering → Personalization → Response
```

## 🔒 Segurança

### Autenticação
- JWT tokens para autenticação
- Refresh tokens para renovação
- Rate limiting para proteção contra ataques
- Validação de entrada em todas as APIs

### Autorização
- RBAC (Role-Based Access Control)
- Permissões granulares por recurso
- Auditoria de ações administrativas

### Dados
- Criptografia em trânsito (HTTPS/TLS)
- Criptografia em repouso
- Backup automático
- Conformidade com LGPD

## 📊 Monitoramento

### Métricas
- Latência de resposta
- Taxa de erro
- Throughput
- Uso de recursos

### Logs
- Logs estruturados (JSON)
- Centralização com ELK Stack
- Alertas automáticos
- Análise de performance

### Health Checks
- Endpoints de saúde para cada serviço
- Monitoramento de dependências
- Auto-healing com Kubernetes

## 🚀 Deploy e CI/CD

### Pipeline
```
Code Commit → Tests → Build → Security Scan → Deploy to Staging → Deploy to Production
```

### Infraestrutura
- Kubernetes clusters
- Auto-scaling baseado em demanda
- Load balancing
- CDN para assets estáticos

### Backup e DR
- Backup automático diário
- Replicação cross-region
- Plano de disaster recovery
- Testes de recuperação mensais

---

**NutriPlan** - Arquitetura escalável e moderna para a próxima geração de plataformas culinárias. 