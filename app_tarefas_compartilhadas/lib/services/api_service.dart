import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/tarefa.dart';
import '../models/usuario.dart';
import 'api_config.dart';

class ApiService {
  Future<Usuario?> cadastrarUsuario(Usuario usuario) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/usuarios'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(usuario.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Usuario.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<List<Usuario>> listarUsuarios() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/usuarios'),
    );

    if (response.statusCode == 200) {
      final List dados = jsonDecode(response.body);
      return dados.map((item) => Usuario.fromJson(item)).toList();
    }

    return [];
  }

  Future<Tarefa?> cadastrarTarefa(int idUsuario, Tarefa tarefa) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/tarefas/usuario/$idUsuario'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(tarefa.toJson()),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return Tarefa.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<List<Tarefa>> listarTarefas() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/tarefas'),
    );

    if (response.statusCode == 200) {
      final List dados = jsonDecode(response.body);
      return dados.map((item) => Tarefa.fromJson(item)).toList();
    }

    return [];
  }

  Future<Tarefa?> atualizarStatus(int idTarefa, String status) async {
    final response = await http.put(
      Uri.parse('${ApiConfig.baseUrl}/tarefas/$idTarefa/status/$status'),
    );

    if (response.statusCode == 200) {
      return Tarefa.fromJson(jsonDecode(response.body));
    }

    return null;
  }

  Future<Tarefa?> compartilharTarefa(int idTarefa, int idAmigo) async {
    final response = await http.put(
      Uri.parse('${ApiConfig.baseUrl}/tarefas/$idTarefa/compartilhar/$idAmigo'),
    );

    if (response.statusCode == 200) {
      return Tarefa.fromJson(jsonDecode(response.body));
    }

    return null;
  }
}
