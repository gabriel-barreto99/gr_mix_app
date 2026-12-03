# Contatos GR-mix

Aplicativo móvel de cadastro de clientes e fornecedores desenvolvido para a **GR-mix**, empresa de comunicação visual. Projeto Integrador V-A do curso de Análise e Desenvolvimento de Sistemas (EAD) da PUC Goiás.

## Funcionalidades

- Cadastrar contatos (cliente ou fornecedor) com nome, telefone, e-mail e endereço
- Listar contatos em ordem alfabética
- Editar um contato (toque no item da lista)
- Excluir um contato, com confirmação
- Buscar por nome
- Filtrar por tipo: Todos, Clientes ou Fornecedores
- Contadores no topo: total de contatos, clientes e fornecedores
- Dados salvos no aparelho (SQLite), sem necessidade de internet

## Tecnologias

- [Flutter](https://flutter.dev) (Dart), com Material 3
- [sqflite](https://pub.dev/packages/sqflite) para persistência em SQLite (Android e iOS)
- [sqflite_common_ffi](https://pub.dev/packages/sqflite_common_ffi) para testes no desktop (Windows/Linux)
- Metodologia ágil XP (Extreme Programming)

## Estrutura do projeto

```
lib/
├── main.dart                         # ponto de entrada e tema do app
├── models/
│   └── contato.dart                  # classe Contato (dados e conversão Map)
├── database/
│   └── app_database.dart             # conexão e criação da tabela SQLite
├── repositories/
│   └── contato_repository.dart       # CRUD: inserir, listar, atualizar, excluir
└── screens/
    ├── lista_contatos_screen.dart    # tela inicial: lista, busca e filtro
    └── cadastro_contato_screen.dart  # tela de cadastro e edição
```

A tela nunca acessa o banco diretamente: ela chama o repositório, que usa o banco.

## Banco de dados

Tabela `contatos`:

| Coluna     | Tipo    | Observação                          |
|------------|---------|-------------------------------------|
| `id`       | INTEGER | chave primária, gerada pelo banco   |
| `nome`     | TEXT    | obrigatório                         |
| `telefone` | TEXT    | obrigatório                         |
| `email`    | TEXT    | opcional                            |
| `endereco` | TEXT    | opcional                            |
| `tipo`     | TEXT    | obrigatório: `cliente` ou `fornecedor` |


## Como executar

Pré-requisito: [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado (confira com `flutter doctor`).

```bash
git clone <url-do-repositorio>
cd gr_mix_app
flutter pub get
```

## Equipe

- Gabriel Barreto de Azevedo
- Danilo Tielles de Sousa
- Marcus Winnicius Pereira da Silva

## Informações acadêmicas

- Instituição: PUC Goiás
- Curso: Análise e Desenvolvimento de Sistemas (EAD)
- Disciplina: Projeto Integrador V-A
- Parceria: GR-Mix comunicação visual
- Entrega final: 07/12/2026
