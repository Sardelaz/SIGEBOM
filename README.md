# 🚒 SIGEBOM — Sistema Integrado de Gestão do Corpo de Bombeiros

O **SIGEBOM** é uma aplicação web desenvolvida para otimizar o gerenciamento operacional e administrativo do Corpo de Bombeiros. O sistema centraliza o controle de ocorrências, despacho e auditoria de acionamentos, gestão de viaturas, efetivo (bombeiros), montagem de equipes, emissão de boletins de ocorrência e geração de relatórios gerenciais.

🔗 **Repositório:** [github.com/Sardelaz/SIGEBOM](https://github.com/Sardelaz/SIGEBOM)

---

## 📋 Índice

- [Sobre o Projeto](#-sobre-o-projeto)
- [Tecnologias e Infraestrutura](#️-tecnologias-e-infraestrutura)
- [User Stories (Product Backlog)](#-user-stories-product-backlog)
- [Funcionalidades Principais](#️-funcionalidades-principais)
- [Arquitetura do Projeto](#️-arquitetura-do-projeto)
- [Metodologia de Desenvolvimento](#-metodologia-de-desenvolvimento)
- [Como Executar Localmente](#-como-executar-localmente)

---

## 🎯 Sobre o Projeto

O **SIGEBOM** nasceu com o objetivo de modernizar o fluxo de atendimento de emergências e a gestão de recursos de quartéis do Corpo de Bombeiros. Através de uma interface intuitiva e controle de acesso baseado em perfis, o sistema garante rastreabilidade completa desde a abertura de uma ocorrência até o seu encerramento e emissão do boletim oficial.

## 🛠️ Tecnologias e Infraestrutura

### Front-end

- **HTML5:** Estruturação semântica das páginas e templates integrados ao Spring Boot (Thymeleaf).
- **CSS3:** Estilização responsiva e identidade visual personalizada (`estilo.css` e `equipes.css`).
- **JavaScript:** Interatividade no lado do cliente, validações e dinamismo nas telas de cadastro e listagem.

### Back-end

- **Java:** Linguagem principal de desenvolvimento.
- **Spring Boot:** Framework para criação da aplicação web, englobando:
  - **Spring Web (MVC):** Gerenciamento de rotas e controladores.
  - **Spring Security:** Autenticação, autorização e controle de perfis de acesso (`PerfilAcesso`).
  - **Spring Data JPA:** Persistência de dados e mapeamento objeto-relacional.
- **Maven:** Gerenciamento de dependências e build do projeto.

### Banco de Dados e Hospedagem (Cloud)

- **PostgreSQL:** Sistema gerenciador de banco de dados relacional.
- **Aiven:** Plataforma em nuvem utilizada para hospedar e gerenciar a instância do banco de dados PostgreSQL.
- **Render:** Plataforma gratuita utilizada para a hospedagem e deploy contínuo da aplicação web.

---

## 📖 User Stories (Product Backlog)

As funcionalidades do SIGEBOM foram planejadas e entregues de forma incremental com base nas seguintes *User Stories*:

### 🔐 Autenticação e Segurança

- **US01 — Login e Controle de Acesso:** *Como usuário do sistema (Administrador, Operador ou Bombeiro), quero me autenticar com minhas credenciais para acessar apenas as funcionalidades permitidas ao meu perfil de acesso.*

- **US02 — Recuperação de Senha:** *Como usuário cadastrado, quero poder solicitar a recuperação da minha senha caso a esqueça, para restabelecer meu acesso ao sistema com segurança.*

### 🚨 Gestão de Ocorrências e Acionamentos

- **US03 — Registro de Ocorrências:** *Como operador de despacho, quero cadastrar novas ocorrências informando gravidade, localização e detalhes do chamado, para agilizar o atendimento à população.*

- **US04 — Acompanhamento de Status:** *Como operador, quero visualizar e atualizar o status das ocorrências em andamento (aberta, em atendimento, finalizada etc.), para manter o controle operacional em tempo real.*

- **US05 — Auditoria de Acionamentos:** *Como comandante/administrador, quero que o sistema registre automaticamente a auditoria dos acionamentos realizados, para garantir transparência e rastreabilidade das operações.*

- **US06 — Emissão de Boletim de Ocorrência:** *Como bombeiro ou operador, quero gerar e visualizar o boletim detalhado de uma ocorrência, para formalizar o registro do atendimento prestado.*

### 🚒 Gestão de Recursos (Efetivo, Viaturas e Equipes)

- **US07 — Cadastro e Gestão de Bombeiros:** *Como administrador, quero cadastrar, listar e gerenciar os dados dos bombeiros do quartel, para manter o registro do efetivo sempre atualizado.*

- **US08 — Cadastro e Controle de Viaturas:** *Como administrador, quero cadastrar viaturas especificando seu tipo e controlar seu status (disponível, em ocorrência, em manutenção), para saber quais veículos podem ser despachados.*

- **US09 — Montagem de Equipes:** *Como gestor operacional, quero organizar os bombeiros em equipes de plantão, para facilitar a alocação de pessoal nas ocorrências.*

### 📊 Monitoramento e Relatórios

- **US10 — Painel de Controle (Dashboard):** *Como usuário autenticado, quero visualizar um painel inicial com o resumo das operações, para ter uma visão rápida da situação atual do quartel.*

- **US11 — Relatórios Gerenciais:** *Como comandante/administrador, quero gerar relatórios consolidados (como distribuição de ocorrências por gravidade), para apoiar a tomada de decisões estratégicas.*

---

## ⚙️ Funcionalidades Principais

- **Painel Principal (`painel.html`):** Visão geral e navegação rápida entre os módulos.
- **Módulo de Ocorrências (`ocorrencias.html`, `cadastro-ocorrencia.html`, `boletim.html`):** Ciclo completo de atendimento, classificação por `Gravidade`, controle de `StatusOcorrencia`, auditoria (`AuditoriaAcionamento`) e geração de boletim.
- **Módulo de Efetivo (`bombeiros.html`, `cadastro-bombeiro.html`):** Gerenciamento de militares e seus perfis de acesso.
- **Módulo de Viaturas (`viaturas.html`, `cadastro-viatura.html`):** Controle de frota por `TipoViatura` e `StatusViatura`.
- **Módulo de Equipes (`equipes.html`):** Formação e gerenciamento de membros das equipes (`MembroEquipe`).
- **Módulo de Relatórios (`relatorios.html`):** Métricas operacionais e análise de ocorrências por nível de gravidade.

---

## 🏗️ Arquitetura do Projeto

O projeto segue o padrão **MVC (Model-View-Controller)**, com camadas de serviços e repositórios para organizar as responsabilidades da aplicação.

```text
src/
└── main/
    ├── java/com/example/sigebom/
    │   ├── config/          # Configurações de segurança (SecurityConfig) e carga inicial (DataInitializer)
    │   ├── controller/      # Controladores MVC (Main, Ocorrencia, Bombeiro, Viatura, Equipe, Relatorio, Senha)
    │   ├── model/           # Entidades JPA (Ocorrencia, Bombeiro, Viatura, MembroEquipe, AuditoriaAcionamento)
    │   │   └── enums/       # Enumerações (Gravidade, PerfilAcesso, StatusOcorrencia, StatusViatura, TipoViatura)
    │   ├── repository/      # Interfaces Spring Data JPA
    │   ├── service/         # Regras de negócio (AutenticacaoService, EquipeService, OcorrenciaService)
    │   └── SigebomApplication.java
    └── resources/
        ├── static/          # Arquivos estáticos (CSS e logo)
        ├── templates/       # Páginas HTML (Thymeleaf)
        └── application.properties
```

---

## 📈 Metodologia de Desenvolvimento

O sistema foi desenvolvido utilizando a metodologia ágil **Scrum**, dividido em **4 ciclos (Sprint 0 a Sprint 3)**, contemplando:

- Levantamento de Requisitos Funcionais e Visão do Protótipo;
- Elaboração do Product Backlog e acompanhamento via **Burndown Charts**;
- Modelagem UML (Diagramas de Casos de Uso, Classes, Estados e Sequência);
- Entregas incrementais e revisões ao final de cada Sprint.

---

## 🚀 Como Executar Localmente

### Pré-requisitos

- **Java JDK 17+** instalado;
- **Maven** instalado (ou utilização do wrapper `./mvnw`);
- Instância do **PostgreSQL** (local ou na nuvem via Aiven).

### Passo a passo

**1. Clone o repositório:**

```bash
git clone https://github.com/Sardelaz/SIGEBOM.git
cd SIGEBOM
```

**2. Configure o banco de dados:**

No arquivo `src/main/resources/application.properties`, configure as credenciais do seu banco PostgreSQL ou defina as variáveis de ambiente correspondentes.

Exemplo de configuração:

```ini
spring.datasource.url=jdbc:postgresql://<HOST>:<PORT>/<DATABASE>?sslmode=require
spring.datasource.username=<SEU_USUARIO>
spring.datasource.password=<SUA_SENHA>
spring.jpa.hibernate.ddl-auto=update
```

**3. Execute a aplicação:**

No Linux ou macOS:

```bash
./mvnw spring-boot:run
```

No Windows:

```powershell
mvnw.cmd spring-boot:run
```

**4. Acesse no navegador:**

Abra o endereço abaixo para visualizar a tela de login do SIGEBOM:

```text
http://localhost:8080
```

---

**SIGEBOM — Tecnologia e inovação a serviço da gestão do Corpo de Bombeiros.**
