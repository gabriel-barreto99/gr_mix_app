import 'package:flutter/material.dart';
import '../models/contato.dart';
import '../repositories/contato_repository.dart';

class ListaContatosScreen extends StatefulWidget {
  const ListaContatosScreen({super.key});

  @override
  State<ListaContatosScreen> createState() => _ListaContatosScreenState();
}

class _ListaContatosScreenState extends State<ListaContatosScreen> {
  final _repositorio = ContatoRepository();
  List<Contato> _contatos = [];

  @override
  void initState() {
    super.initState();
    _carregar();
  }

  Future<void> _carregar() async {
    final lista = await _repositorio.listar();
    setState(() => _contatos = lista);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contatos GR-mix')),
      body: _contatos.isEmpty
          ? const Center(child: Text('Nenhum contato cadastrado'))
          : ListView.builder(
              itemCount: _contatos.length,
              itemBuilder: (context, index) {
                final contato = _contatos[index];
                return ListTile(
                  title: Text(contato.nome),
                  subtitle: Text('${contato.tipo} • ${contato.telefone}'),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}