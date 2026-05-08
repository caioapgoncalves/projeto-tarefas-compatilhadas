import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../services/api_service.dart';

class ListaTarefasScreen extends StatefulWidget {
  const ListaTarefasScreen({super.key});

  @override
  State<ListaTarefasScreen> createState() => _ListaTarefasScreenState();
}

class _ListaTarefasScreenState extends State<ListaTarefasScreen> {
  final apiService = ApiService();

  late Future<List<Tarefa>> tarefasFuture;

  @override
  void initState() {
    super.initState();
    tarefasFuture = apiService.listarTarefas();
  }

  Future<void> atualizarLista() async {
    setState(() {
      tarefasFuture = apiService.listarTarefas();
    });
  }

  Color corStatus(String? status) {
    switch (status) {
      case 'CONCLUIDA':
        return Colors.green;
      case 'EM_ANDAMENTO':
        return Colors.orange;
      case 'CANCELADA':
        return Colors.red;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tarefas'),
        actions: [
          IconButton(
            onPressed: atualizarLista,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: FutureBuilder<List<Tarefa>>(
          future: tarefasFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final tarefas = snapshot.data ?? [];

            if (tarefas.isEmpty) {
              return const Center(
                child: Text('Nenhuma tarefa cadastrada.'),
              );
            }

            return ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                final tarefa = tarefas[index];

                final amigos = tarefa.amigosCompartilhados.isEmpty
                    ? 'Não compartilhada'
                    : tarefa.amigosCompartilhados
                        .map((usuario) => usuario.nome)
                        .join(', ');

                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${tarefa.id ?? '-'}'),
                    ),
                    title: Text(tarefa.titulo),
                    subtitle: Text(
                      'Descrição: ${tarefa.descricao}\n'
                      'Criador: ${tarefa.criador?.nome ?? 'Não informado'}\n'
                      'Compartilhada com: $amigos\n'
                      'Data limite: ${tarefa.dataLimite ?? 'Sem data'}',
                    ),
                    trailing: Chip(
                      label: Text(
                        tarefa.status ?? 'PENDENTE',
                        style: const TextStyle(color: Colors.white),
                      ),
                      backgroundColor: corStatus(tarefa.status),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
