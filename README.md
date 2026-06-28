# MeuDinDin - Controle Financeiro Pessoal

Protótipo acadêmico de aplicativo multiplataforma para controle financeiro pessoal, desenvolvido como parte do TCC II do curso de Engenharia de Software.

O objetivo do projeto é demonstrar uma solução simples para registro, consulta e acompanhamento de receitas e despesas, utilizando uma interface móvel de fácil uso. O aplicativo também apresenta uma tela representativa para conexão com bancos via Open Finance, simulando a ideia de autorização do usuário e vinculação de instituições financeiras.

## Funcionalidades do protótipo

- Tela de login representativa.
- Tela inicial com resumo financeiro.
- Cadastro manual de receitas e despesas.
- Listagem de lançamentos financeiros.
- Classificação por categoria.
- Registro de banco, conta/cartão e forma de pagamento.
- Tela representativa de conexão com bancos via Open Finance.
- Armazenamento temporário em memória durante a execução do aplicativo.

## Observação sobre Open Finance

A funcionalidade de Open Finance implementada neste protótipo é apenas demonstrativa. Ela não realiza comunicação real com APIs bancárias e não acessa dados reais de instituições financeiras.

A tela foi criada para representar como uma versão futura do aplicativo poderia apresentar ao usuário a opção de conectar bancos mediante autorização. Uma integração real exigiria uso de APIs oficiais, requisitos de segurança, consentimento do usuário e adequação às regras do ecossistema Open Finance.

## Tecnologias utilizadas

- Flutter
- Dart
- Material Design
- Git e GitHub

## Estrutura do projeto

```text
controle-financeiro-pessoal/
├── lib/
│   └── main.dart
├── docs/
│   ├── diagramas/
│   │   └── diagrama_caso_uso.mmd
│   ├── figuras/
│   │   ├── figura1_diagrama_caso_uso.png
│   │   ├── figura2_tela_login.png
│   │   ├── figura3_tela_resumo.png
│   │   ├── figura4_tela_cadastro.png
│   │   ├── figura5_tela_listagem.png
│   │   └── figura6_tela_open_finance.png
│   └── quadros/
│       ├── quadro1_classe_movimentacao.txt
│       ├── quadro2_funcao_salvar_lancamento.txt
│       └── quadro3_conexao_openfinance_simulada.txt
├── pubspec.yaml
├── .gitignore
└── README.md
```

## Como executar

Para executar o projeto, é necessário ter o Flutter instalado e configurado no computador.

Após clonar o repositório, acesse a pasta do projeto e execute:

```bash
flutter pub get
flutter run
```

Caso o projeto seja aberto em uma pasta sem as estruturas nativas do Flutter, gere os arquivos de plataforma com:

```bash
flutter create .
flutter pub get
flutter run
```

## Limitações da versão atual

Esta é uma versão inicial do protótipo. Por isso, algumas funcionalidades possuem caráter demonstrativo.

- O login não possui autenticação real.
- Os dados ficam salvos apenas em memória enquanto o aplicativo está aberto.
- Não há integração real com bancos, cartões ou APIs externas.
- A conexão via Open Finance é simulada.
- Não há OCR, chatbot ou leitura automática de comprovantes nesta versão.

## Possíveis melhorias futuras

- Implementar autenticação real de usuários.
- Adicionar banco de dados local, como SQLite.
- Criar filtros por período, categoria e forma de pagamento.
- Implementar gráficos financeiros.
- Evoluir a integração com Open Finance de forma real e segura.
- Adicionar leitura automática de comprovantes ou notificações bancárias.
- Implementar integração com chatbot para cadastro de lançamentos.

## Autor

Gabriel de Souza Almeida
