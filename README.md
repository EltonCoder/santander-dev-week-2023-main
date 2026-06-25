# Santander-api-de-Elton

API de simulação bancária com usuários, contas, cartões, recursos e notícias. Este projeto demonstra um back-end Java moderno com Spring Boot, OpenAPI e cobertura de testes.

**Autor**: Elton Tavares de Souza  
**Email**: elton.develop@hotmail.com

## Visão geral

Esta API foi construída para simular funcionalidades de um aplicativo bancário: gerenciamento de contas, cartões, recursos especiais e notícias associadas ao usuário.

## Tecnologias
- Java 17
- Spring Boot 3
- Spring Data JPA
- H2 (memória) para desenvolvimento
- PostgreSQL para produção
- Springdoc OpenAPI / Swagger
- JUnit 5 + MockMvc para testes
- GitHub Actions para CI/CD
- Docker para containerização

## Funcionalidades principais
- CRUD de usuários
- Validação de integridade de IDs de usuário
- Documentação API via Swagger UI
- Configuração de perfis `dev` e `prd`
- Relatório de cobertura de testes com JaCoCo

## Endpoints disponíveis
- `GET /users` — lista todos os usuários
- `GET /users/{id}` — obtém um usuário por ID
- `POST /users` — cria um novo usuário
- `PUT /users/{id}` — atualiza um usuário existente
- `DELETE /users/{id}` — remove um usuário

## Como rodar localmente

Pré-requisitos:
- Java 17
- Gradle Wrapper (`./gradlew` ou `gradlew.bat`)

No terminal (Linux/macOS):
```bash
./gradlew clean bootRun
```

No PowerShell (Windows):
```powershell
.\gradlew.bat clean bootRun
```

A API estará disponível em `http://localhost:8080`.

> Dica: use o perfil `dev` para executar com H2 e configurações de desenvolvimento.

## Variáveis de ambiente

Este projeto oferece suporte a perfis `dev` e `prd`.
- `dev` usa H2 em memória e é ideal para desenvolvimento local.
- `prd` usa PostgreSQL e deve ser usado em produção/Railway.

Copie o exemplo de variáveis:
```bash
cp .env.example .env
```

## Deploy no Railway

Para publicar no Railway, siga estes passos:

1. Crie um novo projeto Railway e conecte este repositório ou faça deploy direto do código.
2. Adicione o plugin PostgreSQL ou um banco de dados externo.
3. Configure as variáveis de ambiente:
   - `SPRING_PROFILES_ACTIVE=prd`
   - `PGHOST`
   - `PGPORT`
   - `PGDATABASE`
   - `PGUSER`
   - `PGPASSWORD`

4. Defina o comando de build do Railway como:
```bash
./gradlew clean bootJar
```

5. Defina o comando de start como:
```bash
java -jar build/libs/Santander-api-de-Elton-0.0.1-SNAPSHOT.jar
```

6. Confirme que o `Procfile` existente está no projeto:
```text
web: java -jar build/libs/Santander-api-de-Elton-0.0.1-SNAPSHOT.jar
```

> Observação: este projeto lê conexão PostgreSQL a partir das variáveis `PGHOST`, `PGPORT`, `PGDATABASE`, `PGUSER` e `PGPASSWORD` no perfil `prd`.

## Preparar para GitHub

1. Crie um repositório no GitHub.
2. Inicialize o repositório localmente:
```bash
git init
git add .
git commit -m "Initial project setup"
```
3. Adicione o remote e envie para GitHub:
```bash
git remote add origin https://github.com/<seu_usuario>/<seu_repositorio>.git
git branch -M main
git push -u origin main
```

## Como contribuir

- Abra uma issue para bugs ou melhorias.
- Crie um branch com nome descritivo (`feature/novo-endpoint`, `fix/bug-123`).
- Sempre rode os testes antes do push: `./gradlew test`.
- Faça pull request para a branch `main`.

## Swagger / OpenAPI

Documentação interativa:
- Local: `http://localhost:8080/swagger-ui.html`
- Produção Railway: `https://<seu-app>.railway.app/swagger-ui.html`

## Executar testes

```bash
./gradlew test
```

Relatório de cobertura:
- `build/reports/jacoco/test/html/index.html`

## Docker

Construir a imagem:
```bash
docker build -t santander-api-elton .
```

Executar o container:
```bash
docker run -p 8080:8080 santander-api-elton
```

Ou com Docker Compose:
```bash
docker compose up --build
```

## Integração contínua

O projeto já inclui um fluxo de CI com GitHub Actions que executa:
- compilação Gradle
- testes unitários
- geração de relatório JaCoCo

## Licença

Licença MIT. Veja o arquivo `LICENSE` para detalhes.

## Diagrama de Classes (Domínio da API)

```mermaid
classDiagram
  class User {
    -String name
    -Account account
    -Feature[] features
    -Card card
    -News[] news
  }

  class Account {
    -String number
    -String agency
    -Number balance
    -Number limit
  }

  class Feature {
    -String icon
    -String description
  }

  class Card {
    -String number
    -Number limit
  }

  class News {
    -String icon
    -String description
  }

  User "1" *-- "1" Account
  User "1" *-- "N" Feature
  User "1" *-- "1" Card
  User "1" *-- "N" News
```

## Documentação da API (Swagger)

Acesse a documentação interativa da API através do Swagger UI quando o servidor estiver em execução:
- **Local**: http://localhost:8080/swagger-ui.html
- **Produção Railway**: `https://<seu-app>.railway.app/swagger-ui.html`

> Observação: o link público do Railway é gerado automaticamente após o deploy do projeto.
