import 'package:flutter/material.dart';

import '../models/contato.dart';
import '../repositories/contato_repository.dart';
import 'cadastro_contato_screen.dart';

class ListaContatosScreen extends StatefulWidget {
  const ListaContatosScreen({super.key});

  @override
  State<ListaContatosScreen> createState() => _ListaContatosScreenState();
}

class _ListaContatosScreenState extends State<ListaContatosScreen> {
  final _repositorio = ContatoRepository();
  List<Contato> _contatos = [];
  String _busca = '';
  String _filtro = 'todos';

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await _repositorio.listar();
    setState(() => _contatos = lista);
  }

  Future<void> _abrirFormulario([Contato? contato]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CadastroContatoScreen(contato: contato),
      ),
    );
    _carregar();
  }

  Future<void> _excluir(Contato contato) async {
    final confirmou = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Excluir ${contato.nome}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmou == true) {
      await _repositorio.excluir(contato.id!);
      _carregar();
    }
  }

  Widget _contador(String rotulo, int valor) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '$valor',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          rotulo,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final clientes = _contatos.where((c) => c.tipo == 'cliente').length;
    final fornecedores = _contatos.where((c) => c.tipo == 'fornecedor').length;

    final visiveis = _contatos.where((c) {
      final tipoOk = _filtro == 'todos' || c.tipo == _filtro;
      final nomeOk = c.nome.toLowerCase().contains(_busca.toLowerCase());
      return tipoOk && nomeOk;
    }).toList();

    return Scaffold(
      // AppBar colorida com título e contadores
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text(
          'Contatos GR-Mix',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _contador('Total', _contatos.length),
                _contador('Clientes', clientes),
                _contador('Fornecedores', fornecedores),
              ],
            ),
          ),
        ),
      ),

      // Corpo da tela com campo de busca, filtro e lista de contatos
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Buscar por nome',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (texto) => setState(() => _busca = texto),
            ),
          ),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'todos', label: Text('Todos')),
              ButtonSegment(value: 'cliente', label: Text('Clientes')),
              ButtonSegment(value: 'fornecedor', label: Text('Fornecedores')),
            ],
            showSelectedIcon: false,
            selected: {_filtro},
            onSelectionChanged: (s) => setState(() => _filtro = s.first),
          ),
          Expanded(
            child: visiveis.isEmpty
                ? const Center(child: Text('Nenhum contato encontrado'))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 88),
                    itemCount: visiveis.length,
                    itemBuilder: (context, index) {
                      final contato = visiveis[index];
                      final ehCliente = contato.tipo == 'cliente';
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: ehCliente
                                ? Colors.blue
                                : Colors.orange,
                            foregroundColor: Colors.white,
                            child: Text(contato.nome[0].toUpperCase()),
                          ),
                          title: Text(
                            contato.nome,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            '${ehCliente ? 'Cliente' : 'Fornecedor'} • ${contato.telefone}',
                          ),
                          onTap: () => _abrirFormulario(contato),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _excluir(contato),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // Botão flutuante para adicionar novo contato
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Novo contato'),
      ),
    );
  }
}
