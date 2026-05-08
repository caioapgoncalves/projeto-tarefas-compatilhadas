# ✅ Tarefas Compartilhadas

Projeto desenvolvido para gerenciamento de tarefas compartilhadas entre amigos, utilizando uma **API REST em Java com Spring Boot** e um **aplicativo mobile/web em Flutter**.

A aplicação permite cadastrar usuários, criar tarefas, compartilhar tarefas com amigos, atualizar o status das tarefas e consultar as informações cadastradas.

---

## 📌 Objetivo do Projeto

O objetivo deste projeto é desenvolver uma solução simples para organização de tarefas entre amigos, permitindo que usuários possam criar atividades e compartilhá-las com outras pessoas.

A aplicação foi dividida em duas partes:

- **API REST**: responsável pelas regras de negócio e persistência dos dados.
- **Aplicativo Flutter**: responsável pela interface visual e comunicação com a API.

---

## 🚀 Funcionalidades

- 👤 Cadastro de usuários;
- 📝 Cadastro de tarefas;
- 🤝 Compartilhamento de tarefas entre amigos;
- 🔄 Atualização do status das tarefas;
- 📋 Listagem de tarefas cadastradas;
- 🔎 Consulta de tarefas por usuário;
- 📊 Consulta de tarefas por status;
- 💾 Persistência dos dados em banco H2.

---

## 🛠️ Tecnologias Utilizadas

### Back-end

- Java 17
- Spring Boot
- Spring Web
- Spring Data JPA
- H2 Database
- Swagger / OpenAPI
- Maven

### Front-end / Mobile

- Flutter
- Dart
- HTTP Package
- Material Design

---

## 📁 Estrutura do Projeto

```text
tarefas-compartilhadas
│
├── api-tarefas-compartilhadas
│   └── Projeto Spring Boot
│
└── app_tarefas_compartilhadas
    └── Projeto Flutter