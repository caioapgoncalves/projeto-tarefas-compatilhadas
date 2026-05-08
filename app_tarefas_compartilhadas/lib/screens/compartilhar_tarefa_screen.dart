import 'package:flutter/material.dart';

import '../services/api_service.dart';

class CompartilharTarefaScreen extends StatefulWidget {
  const CompartilharTarefaScreen({super.key});

  @override
  State<CompartilharTarefaScreen> createState() =>
      _CompartilharTarefaScreenState();
}

class _CompartilharTarefaScreenState extends State<CompartilharTarefaScreen> {
  final idTarefaController = TextEditingController();
  final idAmigoController = TextEditingController();

  final apiService = ApiService();

  bool carregando = false;

  Future<void> compartilhar() async {
    final idTarefa = int.tryParse(idTarefaController.text);
    final idAmigo = int.tryParse(idAmigoController.text);

    if (idTarefa == null || idAmigo == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe IDs válidos.')),
      );
      return;
    }

    setState(() {
      carregando = true;
    });

    final resultado = await apiService.compartilharTarefa(idTarefa, idAmigo);

    setState(() {
      carregando = false;
    });

    if (!mounted) return;

    if (resultado != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tarefa compartilhada com sucesso!')),
      );

      idTarefaController.clear();
      idAmigoController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao compartilhar tarefa.')),
      );
    }
  }

  @override
  void dispose() {
    idTarefaController.dispose();
    idAmigoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compartilhar Tarefa'),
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
            TextField(
              controller: idAmigoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ID do amigo',
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: carregando ? null : compartilhar,
              child: carregando
                  ? const CircularProgressIndicator()
                  : const Text('Compartilhar'),
            ),
          ],
        ),
      ),
    );
  }
}
