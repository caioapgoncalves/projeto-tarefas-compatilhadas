import 'usuario.dart';

class Tarefa {
  final int? id;
  final String titulo;
  final String descricao;
  final String? dataCriacao;
  final String? dataLimite;
  final String? status;
  final Usuario? criador;
  final List<Usuario> amigosCompartilhados;

  Tarefa({
    this.id,
    required this.titulo,
    required this.descricao,
    this.dataCriacao,
    this.dataLimite,
    this.status,
    this.criador,
    this.amigosCompartilhados = const [],
  });

  factory Tarefa.fromJson(Map<String, dynamic> json) {
    return Tarefa(
      id: json['id'],
      titulo: json['titulo'] ?? '',
      descricao: json['descricao'] ?? '',
      dataCriacao: json['dataCriacao'],
      dataLimite: json['dataLimite'],
      status: json['status'],
      criador:
          json['criador'] != null ? Usuario.fromJson(json['criador']) : null,
      amigosCompartilhados: json['amigosCompartilhados'] != null
          ? List<Usuario>.from(
              json['amigosCompartilhados'].map(
                (item) => Usuario.fromJson(item),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'titulo': titulo,
      'descricao': descricao,
      'dataLimite': dataLimite,
    };
  }
}
