import 'package:flutter/material.dart';

import 'atualizar_status_screen.dart';
import 'cadastro_tarefa_screen.dart';
import 'cadastro_usuario_screen.dart';
import 'compartilhar_tarefa_screen.dart';
import 'lista_tarefas_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  void abrirTela(BuildContext context, Widget tela) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => tela),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tarefas Compartilhadas'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: ListView(
          children: [
            const Icon(
              Icons.task_alt,
              size: 80,
              color: Colors.deepPurple,
            ),
            const SizedBox(height: 16),
            const Text(
              'Gerencie tarefas com seus amigos',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 28),
            FilledButton.icon(
              onPressed: () =>
                  abrirTela(context, const CadastroUsuarioScreen()),
              icon: const Icon(Icons.person_add),
              label: const Text('Cadastrar Usuário'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => abrirTela(context, const CadastroTarefaScreen()),
              icon: const Icon(Icons.add_task),
              label: const Text('Cadastrar Tarefa'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => abrirTela(context, const ListaTarefasScreen()),
              icon: const Icon(Icons.list_alt),
              label: const Text('Listar Tarefas'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () =>
                  abrirTela(context, const AtualizarStatusScreen()),
              icon: const Icon(Icons.update),
              label: const Text('Atualizar Status'),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () =>
                  abrirTela(context, const CompartilharTarefaScreen()),
              icon: const Icon(Icons.share),
              label: const Text('Compartilhar Tarefa'),
            ),
          ],
        ),
      ),
    );
  }
}
