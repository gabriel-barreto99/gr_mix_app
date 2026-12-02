import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/contato.dart';
import '../repositories/contato_repository.dart';

import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CadastroContatoScreen extends StatefulWidget {
  final Contato? contato;

  const CadastroContatoScreen({super.key, this.contato});

  @override
  State<CadastroContatoScreen> createState() => _CadastroContatoScreenState();
}

class _CadastroContatoScreenState extends State<CadastroContatoScreen> {
  final _repositorio = ContatoRepository();

  late final _nome = TextEditingController(text: widget.contato?.nome);
  late final _telefone = TextEditingController(
    text: telefoneFormatter.maskText(widget.contato?.telefone ?? ''),
  );
  late final _email = TextEditingController(text: widget.contato?.email);
  late final _endereco = TextEditingController(text: widget.contato?.endereco);
  late String _tipo = widget.contato?.tipo ?? 'cliente';
  final telefoneFormatter = MaskTextInputFormatter(
    mask: '(##) # ####-####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  Future<void> _salvar() async {
    if (_nome.text.isEmpty || _telefone.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Preencha nome e telefone')));
      return;
    }

    final contato = Contato(
      id: widget.contato?.id,
      nome: _nome.text,
      telefone: _telefone.text.replaceAll(RegExp(r'\D'), ''),
      email: _email.text,
      endereco: _endereco.text,
      tipo: _tipo,
    );

    if (widget.contato == null) {
      await _repositorio.inserir(contato);
    } else {
      await _repositorio.atualizar(contato);
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.contato == null ? 'Novo contato' : 'Editar contato'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'cliente', label: Text('Cliente')),
              ButtonSegment(value: 'fornecedor', label: Text('Fornecedor')),
            ],
            selected: {_tipo},
            onSelectionChanged: (s) => setState(() => _tipo = s.first),
          ),
          TextField(
            controller: _nome,
            decoration: const InputDecoration(labelText: 'Nome'),
          ),
          TextField(
            controller: _telefone,
            decoration: const InputDecoration(labelText: 'Telefone'),
            keyboardType: TextInputType.phone,
            inputFormatters: [telefoneFormatter],
          ),
          TextField(
            controller: _email,
            decoration: const InputDecoration(labelText: 'E-mail'),
          ),
          TextField(
            controller: _endereco,
            decoration: const InputDecoration(labelText: 'Endereço'),
          ),
          const SizedBox(height: 24),
          FilledButton(onPressed: _salvar, child: const Text('Salvar')),
        ],
      ),
    );
  }
}
