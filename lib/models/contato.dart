class Contato {
  final int? id;
  final String nome;
  final String telefone;
  final String email;
  final String endereco;
  final String tipo;

  Contato({
    this.id,
    required this.nome,
    required this.telefone,
    this.email = '',
    this.endereco = '',
    required this.tipo,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'telefone': telefone,
      'email': email,
      'endereco': endereco,
      'tipo': tipo,
    };
  }

  factory Contato.fromMap(Map<String, dynamic> map) {
    return Contato(
      id: map['id'] as int?,
      nome: map['nome'] as String,
      telefone: map['telefone'] as String,
      email: map['email'] as String? ?? '',
      endereco: map['endereco'] as String? ?? '',
      tipo: map['tipo'] as String,
    );
  }
}