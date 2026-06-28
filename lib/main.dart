import 'package:flutter/material.dart';

void main() {
  runApp(const MeuDinDinApp());
}

class MeuDinDinApp extends StatelessWidget {
  const MeuDinDinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MeuDinDin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.green,
      ),
      home: const LoginPage(),
    );
  }
}

class Movimentacao {
  final String tipo;
  final String descricao;
  final String categoria;
  final double valor;
  final DateTime data;
  final String banco;
  final String conta;
  final String formaPagamento;

  Movimentacao({
    required this.tipo,
    required this.descricao,
    required this.categoria,
    required this.valor,
    required this.data,
    required this.banco,
    required this.conta,
    required this.formaPagamento,
  });
}

class BancoConectado {
  final String nome;
  final String status;

  BancoConectado({required this.nome, required this.status});
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController(text: 'usuario@email.com');
    final senhaController = TextEditingController(text: '123456');

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.account_balance_wallet, size: 64),
                    const SizedBox(height: 16),
                    const Text(
                      'MeuDinDin',
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Meu DinDin, meu controle',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    TextField(
                      controller: emailController,
                      decoration: const InputDecoration(
                        labelText: 'E-mail',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: senhaController,
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Senha',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(builder: (_) => const HomePage()),
                          );
                        },
                        child: const Text('Entrar'),
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Criar conta ou recuperar senha'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int paginaAtual = 0;

  final List<Movimentacao> movimentacoes = [
    Movimentacao(
      tipo: 'Receita',
      descricao: 'Salário',
      categoria: 'Trabalho',
      valor: 3500.00,
      data: DateTime.now(),
      banco: 'Banco A',
      conta: 'Conta corrente',
      formaPagamento: 'Transferência',
    ),
    Movimentacao(
      tipo: 'Despesa',
      descricao: 'Supermercado',
      categoria: 'Alimentação',
      valor: 420.75,
      data: DateTime.now(),
      banco: 'Banco B',
      conta: 'Cartão principal',
      formaPagamento: 'Crédito',
    ),
    Movimentacao(
      tipo: 'Despesa',
      descricao: 'Combustível',
      categoria: 'Transporte',
      valor: 180.00,
      data: DateTime.now(),
      banco: 'Banco A',
      conta: 'Conta corrente',
      formaPagamento: 'Pix',
    ),
  ];

  final List<BancoConectado> bancos = [];

  double get totalReceitas {
    return movimentacoes
        .where((mov) => mov.tipo == 'Receita')
        .fold(0.0, (soma, mov) => soma + mov.valor);
  }

  double get totalDespesas {
    return movimentacoes
        .where((mov) => mov.tipo == 'Despesa')
        .fold(0.0, (soma, mov) => soma + mov.valor);
  }

  double get saldo => totalReceitas - totalDespesas;

  void adicionarMovimentacao(Movimentacao movimentacao) {
    setState(() {
      movimentacoes.add(movimentacao);
      paginaAtual = 1;
    });
  }

  void conectarBanco(String nomeBanco) {
    setState(() {
      final jaExiste = bancos.any((banco) => banco.nome == nomeBanco);
      if (!jaExiste) {
        bancos.add(BancoConectado(
          nome: nomeBanco,
          status: 'Consentimento simulado ativo',
        ));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final telas = [
      ResumoPage(
        receitas: totalReceitas,
        despesas: totalDespesas,
        saldo: saldo,
        totalLancamentos: movimentacoes.length,
        movimentacoes: movimentacoes,
      ),
      LancamentosPage(movimentacoes: movimentacoes),
      CadastroPage(onSalvar: adicionarMovimentacao),
      OpenFinancePage(bancos: bancos, onConectar: conectarBanco),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('MeuDinDin'),
        centerTitle: true,
      ),
      body: telas[paginaAtual],
      bottomNavigationBar: NavigationBar(
        selectedIndex: paginaAtual,
        onDestinationSelected: (index) {
          setState(() {
            paginaAtual = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Resumo',
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt_outlined),
            selectedIcon: Icon(Icons.list_alt),
            label: 'Lançamentos',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(Icons.add_circle),
            label: 'Cadastrar',
          ),
          NavigationDestination(
            icon: Icon(Icons.account_balance_outlined),
            selectedIcon: Icon(Icons.account_balance),
            label: 'Bancos',
          ),
        ],
      ),
    );
  }
}

class ResumoPage extends StatelessWidget {
  final double receitas;
  final double despesas;
  final double saldo;
  final int totalLancamentos;
  final List<Movimentacao> movimentacoes;

  const ResumoPage({
    super.key,
    required this.receitas,
    required this.despesas,
    required this.saldo,
    required this.totalLancamentos,
    required this.movimentacoes,
  });

  String formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  Widget build(BuildContext context) {
    final ultimos = movimentacoes.reversed.take(3).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Resumo financeiro',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text('Visão geral das movimentações cadastradas no aplicativo.'),
        const SizedBox(height: 20),
        CardResumo(titulo: 'Receitas', valor: formatarMoeda(receitas), icone: Icons.arrow_downward),
        CardResumo(titulo: 'Despesas', valor: formatarMoeda(despesas), icone: Icons.arrow_upward),
        CardResumo(titulo: 'Saldo atual', valor: formatarMoeda(saldo), icone: Icons.account_balance_wallet),
        CardResumo(titulo: 'Total de lançamentos', valor: totalLancamentos.toString(), icone: Icons.receipt_long),
        const SizedBox(height: 16),
        const Text('Últimos lançamentos', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (final mov in ultimos)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(mov.tipo == 'Receita' ? Icons.trending_up : Icons.trending_down),
            title: Text(mov.descricao),
            subtitle: Text('${mov.banco} • ${mov.formaPagamento}'),
            trailing: Text(formatarMoeda(mov.valor), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
      ],
    );
  }
}

class CardResumo extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icone;

  const CardResumo({super.key, required this.titulo, required this.valor, required this.icone});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icone),
        title: Text(titulo),
        trailing: Text(valor, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}

class LancamentosPage extends StatelessWidget {
  final List<Movimentacao> movimentacoes;

  const LancamentosPage({super.key, required this.movimentacoes});

  String formatarMoeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  String formatarData(DateTime data) {
    return '${data.day.toString().padLeft(2, '0')}/'
        '${data.month.toString().padLeft(2, '0')}/'
        '${data.year}';
  }

  @override
  Widget build(BuildContext context) {
    if (movimentacoes.isEmpty) {
      return const Center(child: Text('Nenhum lançamento cadastrado.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: movimentacoes.length,
      itemBuilder: (context, index) {
        final mov = movimentacoes[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Icon(mov.tipo == 'Receita' ? Icons.trending_up : Icons.trending_down),
            title: Text(mov.descricao),
            subtitle: Text('${mov.categoria} • ${formatarData(mov.data)}\n${mov.banco} • ${mov.conta} • ${mov.formaPagamento}'),
            isThreeLine: true,
            trailing: Text(formatarMoeda(mov.valor), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        );
      },
    );
  }
}

class CadastroPage extends StatefulWidget {
  final void Function(Movimentacao movimentacao) onSalvar;

  const CadastroPage({super.key, required this.onSalvar});

  @override
  State<CadastroPage> createState() => _CadastroPageState();
}

class _CadastroPageState extends State<CadastroPage> {
  final descricaoController = TextEditingController();
  final valorController = TextEditingController();

  String tipoSelecionado = 'Despesa';
  String categoriaSelecionada = 'Alimentação';
  String bancoSelecionado = 'Banco A';
  String contaSelecionada = 'Conta corrente';
  String formaSelecionada = 'Pix';

  final categorias = ['Alimentação', 'Transporte', 'Saúde', 'Lazer', 'Trabalho', 'Outros'];
  final bancos = ['Banco A', 'Banco B', 'Banco C', 'Carteira'];
  final contas = ['Conta corrente', 'Cartão principal', 'Cartão secundário', 'Dinheiro'];
  final formas = ['Pix', 'Débito', 'Crédito', 'Transferência', 'Dinheiro'];

  void salvarLancamento() {
    final descricao = descricaoController.text.trim();
    final valorTexto = valorController.text.replaceAll(',', '.').trim();
    final valor = double.tryParse(valorTexto);

    if (descricao.isEmpty || valor == null || valor <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe uma descrição e um valor válido.')),
      );
      return;
    }

    final movimentacao = Movimentacao(
      tipo: tipoSelecionado,
      descricao: descricao,
      categoria: categoriaSelecionada,
      valor: valor,
      data: DateTime.now(),
      banco: bancoSelecionado,
      conta: contaSelecionada,
      formaPagamento: formaSelecionada,
    );

    widget.onSalvar(movimentacao);
    descricaoController.clear();
    valorController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Lançamento cadastrado com sucesso.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Novo lançamento', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Cadastre uma receita ou despesa para acompanhar seu saldo.'),
        const SizedBox(height: 20),
        campoSelecao('Tipo de movimentação', tipoSelecionado, ['Receita', 'Despesa'], (valor) => setState(() => tipoSelecionado = valor)),
        const SizedBox(height: 12),
        TextField(controller: descricaoController, decoration: const InputDecoration(labelText: 'Descrição', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        TextField(controller: valorController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Valor', border: OutlineInputBorder())),
        const SizedBox(height: 12),
        campoSelecao('Categoria', categoriaSelecionada, categorias, (valor) => setState(() => categoriaSelecionada = valor)),
        const SizedBox(height: 12),
        campoSelecao('Banco ou instituição', bancoSelecionado, bancos, (valor) => setState(() => bancoSelecionado = valor)),
        const SizedBox(height: 12),
        campoSelecao('Conta ou cartão', contaSelecionada, contas, (valor) => setState(() => contaSelecionada = valor)),
        const SizedBox(height: 12),
        campoSelecao('Forma de pagamento', formaSelecionada, formas, (valor) => setState(() => formaSelecionada = valor)),
        const SizedBox(height: 20),
        FilledButton.icon(onPressed: salvarLancamento, icon: const Icon(Icons.save), label: const Text('Salvar lançamento')),
      ],
    );
  }

  DropdownButtonFormField<String> campoSelecao(String label, String valorAtual, List<String> opcoes, void Function(String) onChanged) {
    return DropdownButtonFormField<String>(
      value: valorAtual,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
      items: opcoes.map((opcao) => DropdownMenuItem(value: opcao, child: Text(opcao))).toList(),
      onChanged: (valor) {
        if (valor != null) onChanged(valor);
      },
    );
  }
}

class OpenFinancePage extends StatelessWidget {
  final List<BancoConectado> bancos;
  final void Function(String nomeBanco) onConectar;

  const OpenFinancePage({super.key, required this.bancos, required this.onConectar});

  @override
  Widget build(BuildContext context) {
    final opcoes = ['Banco A', 'Banco B', 'Banco C'];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text('Open Finance', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Área representativa para conexão com instituições financeiras mediante autorização do usuário.'),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Conectar banco', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                const Text('Nesta versão, a conexão é simulada para demonstrar o fluxo de consentimento.'),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: opcoes.map((banco) {
                    return FilledButton.tonal(
                      onPressed: () {
                        onConectar(banco);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('$banco conectado de forma simulada.')),
                        );
                      },
                      child: Text(banco),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Instituições conectadas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        if (bancos.isEmpty)
          const Card(child: ListTile(leading: Icon(Icons.info_outline), title: Text('Nenhum banco conectado.')))
        else
          for (final banco in bancos)
            Card(
              child: ListTile(
                leading: const Icon(Icons.verified_user_outlined),
                title: Text(banco.nome),
                subtitle: Text(banco.status),
              ),
            ),
      ],
    );
  }
}
