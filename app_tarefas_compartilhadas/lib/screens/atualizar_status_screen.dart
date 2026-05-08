import 'package:flutter/material.dart';

import '../services/api_service.dart';

class AtualizarStatusScreen extends StatefulWidget {
  const AtualizarStatusScreen({super.key});

  @override
  State<AtualizarStatusScreen> createState() => _AtualizarStatusScreenState();
}

class _AtualizarStatusScreenState extends State<AtualizarStatusScreen> {
  final idTarefaController = TextEditingController();
  final apiService = ApiService();

  String statusSelecionado = 'PENDENTE';
  bool carregando = false;

  final statusDisponiveis = [
    'PENDENTE',
    'EM_ANDAMENTO',
    'CONCLUIDA',
    'CANCELADA',
  ];

  Future<void> atualizarStatus() async {
    final idTarefa = int.tryParse(idTarefaController.text);

    if (idTarefa == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um ID de tarefa válido.')),
      );
      return;
    }

    setState(() {
      carregando = true;
    });

    final resultado = await apiService.atualizarStatus(
      idTarefa,
      statusSelecionado,
    );

    setState(() {
      carregando = false;
    });

    if (!mounted) return;

    if (resultado != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Status atualizado com sucesso!')),
      );

      idTarefaController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao atualizar status.')),
      );
    }
  }

  @override
  void dispose() {
    idTarefaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atualizar Status'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            TextField(
              controller: idTarefaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ID da tarefa',
              ),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: statusSelecionado,
              decoration: const InputDecoration(
                labelText: 'Novo status',
              ),
              items: statusDisponiveis.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (valor) {
                if (valor != null) {
                  setState(() {
                    statusSelecionado = valor;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: carregando ? null : atualizarStatus,
              child: carregando
                  ? const CircularProgressIndicator()
                  : const Text('Atualizar'),
            ),
          ],
        ),
      ),
    );
  }
}
