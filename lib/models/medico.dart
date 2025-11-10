class Medico {
  final int id;
  final String nome;
  final String crm;

  Medico({required this.id, required this.nome, required this.crm});

  factory Medico.fromJson(Map<String, dynamic> json) {
    return Medico(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      nome: json['nome'] ?? '',
      crm: json['crm'] ?? '',
    );
  }
}
