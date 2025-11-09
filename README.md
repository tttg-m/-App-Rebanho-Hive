🐑 Rebanho • Hive

Aplicativo Flutter para controle local de um rebanho de ovelhas, com persistência de dados usando o Hive.
Permite cadastrar, visualizar e editar informações das ovelhas diretamente no dispositivo — mesmo offline.

💡 Visão geral

O Rebanho Hive foi desenvolvido com o objetivo de demonstrar o uso do armazenamento local reativo no Flutter.
Os dados são salvos em uma box Hive e atualizados automaticamente na tela com ValueListenableBuilder.

🧩 Funcionalidades

Listagem automática das ovelhas ordenadas por RFID.
Cadastro de novas ovelhas.
Edição de registros existentes. 
Máscara personalizada para o campo RFID (999-000000000000).
Raças exclusivas: Santa Inês, Dorper, Texel.
Indicador de vacinação (switch on/off).
Sem exclusão de registros (dados sempre mantidos).
Botão para fechar o app no rodapé.

⚙️ Estrutura do projeto
lib/
├── main.dart
├── models/
│   └── ovelha.dart              → modelo + adapter Hive manual
├── data/
│   ├── datasource/ovelha_hive.dart → inicialização do Hive
│   └── repository/ovelha_repository.dart → persistência e reatividade
└── ui/
├── list_page.dart           → lista reativa e botão adicionar
└── form_page.dart           → formulário com validações e máscara

🧠 Tecnologias e conceitos

Flutter (Material 3)

Hive / hive_flutter para persistência local

Arquitetura em camadas: DataSource → Repository → UI

Reatividade: ValueListenableBuilder

Validação e formatação customizadas (TextInputFormatter)

🏗️ Como executar
flutter pub get
flutter run


Requisitos:

Flutter 3.24 ou superior


🖼️ Exemplo de uso

Fluxo principal:

Abrir o app → lista vazia

Adicionar nova ovelha

Voltar à lista (atualiza automaticamente)

Editar o registro

Fechar o app pelo botão inferior