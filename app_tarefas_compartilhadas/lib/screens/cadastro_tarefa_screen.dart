import 'package:flutter/material.dart';

import '../models/tarefa.dart';
import '../services/api_service.dart';

class CadastroTarefaScreen extends StatefulWidget {
  const CadastroTarefaScreen({super.key});

  @override
  State<CadastroTarefaScreen> createState() => _CadastroTarefaScreenState();
}

class _CadastroTarefaScreenState extends State<CadastroTarefaScreen> {
  final idUsuarioController = TextEditingController();
  final tituloController = TextEditingController();
  final descricaoController = TextEditingController();
  final dataLimiteController = TextEditingController();

  final apiService = ApiService();

  bool carregando = false;

  Future<void> cadastrar() async {
    final idUsuario = int.tryParse(idUsuarioController.text);

    if (idUsuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Informe um ID de usuário válido.')),
      );
      return;
    }

    setState(() {
      carregando = true;
    });

    final tarefa = Tarefa(
      titulo: tituloController.text,
      descricao: descricaoController.text,
      dataLimite: dataLimiteController.text,
    );

    final resultado = await apiService.cadastrarTarefa(idUsuario, tarefa);

    setState(() {
      carregando = false;
    });

    if (!mounted) return;

    if (resultado != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tarefa cadastrada com sucesso!')),
      );

      idUsuarioController.clear();
      tituloController.clear();
      descricaoController.clear();
      dataLimiteController.clear();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao cadastrar tarefa.')),
      );
    }
  }

  @override
  void dispose() {
    idUsuarioController.dispose();
    tituloController.dispose();
    descricaoController.dispose();
    dataLimiteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar Tarefa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            TextField(
              controller: idUsuarioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'ID do usuário criador',
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: tituloController,
              decoration: const InputDecoration(labelText: 'Título'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descricaoController,
              decoration: const InputDecoration(labelText: 'Descrição'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dataLimiteController,
              decoration: const InputDecoration(
                labelText: 'Data limite',
                hintText: 'Exemplo: 2026-05-15',
              ),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: carregando ? null : cadastrar,
              child: carregando
                  ? const CircularProgressIndicator()
                  : const Text('Cadastrar Tarefa'),
            ),
          ],
        ),
      ),
    );
  }
}
