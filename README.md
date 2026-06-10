# Controle Financeiro Pessoal

Aplicativo Flutter desenvolvido para gerenciamento financeiro pessoal, permitindo o cadastro e controle de receitas e despesas com persistência local utilizando SQLite através do ORM Floor.

O sistema permite organizar lançamentos financeiros por categoria, calcular saldo automaticamente e visualizar os dados em tempo real utilizando StreamBuilder.

---

# Funcionalidades

## Cadastro de lançamentos

O aplicativo permite registrar:

- receitas;
- despesas;
- descrição do lançamento;
- valor;
- data;
- categoria.

---

## Persistência local com SQLite

Os dados são armazenados localmente no dispositivo utilizando:

- SQLite;
- ORM Floor;
- DAOs;
- Repository Pattern.

Todos os registros permanecem salvos mesmo após fechar o aplicativo.

---

## Controle de saldo total

O sistema realiza automaticamente o cálculo do saldo total com:

- soma de receitas;
- subtração de despesas.

O cálculo é realizado diretamente no banco utilizando rawQuery.

---

## Filtros por tipo

O usuário pode visualizar:

- todos os lançamentos;
- apenas receitas;
- apenas despesas.

---

## Atualização em tempo real

A lista de lançamentos utiliza StreamBuilder para atualização automática da interface sempre que novos dados são inseridos ou removidos.

---

## Exclusão de lançamentos

Os registros podem ser removidos individualmente através de confirmação utilizando AlertDialog.

---

# Tecnologias Utilizadas

- Flutter
- Dart
- SQLite
- Floor ORM
- StreamBuilder
- Material Design 3

---

# Estrutura do Projeto

```text
lib/
├── database/
│   ├── app_database.dart
│   └── app_database.g.dart
│
├── dao/
│   ├── categoria_dao.dart
│   └── lancamento_dao.dart
│
├── models/
│   ├── categoria.dart
│   └── lancamento.dart
│
├── repositories/
│   └── lancamento_repository.dart
│
├── screens/
│   ├── home_screen.dart
│   └── lancamento_form_screen.dart
│
├── widgets/
│   ├── filtro_tipo.dart
│   ├── lancamento_tile.dart
│   └── saldo_card.dart
│
└── main.dart