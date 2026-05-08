package org.example.service;

import org.example.model.StatusTarefa;
import org.example.model.Tarefa;
import org.example.model.Usuario;
import org.example.repository.TarefaRepository;
import org.example.repository.UsuarioRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

@Service
public class TarefaService {

    private final TarefaRepository tarefaRepository;
    private final UsuarioRepository usuarioRepository;

    public TarefaService(TarefaRepository tarefaRepository, UsuarioRepository usuarioRepository) {
        this.tarefaRepository = tarefaRepository;
        this.usuarioRepository = usuarioRepository;
    }

    public Tarefa salvar(Long idCriador, Tarefa tarefa) {
        Usuario criador = usuarioRepository.findById(idCriador)
                .orElseThrow(() -> new RuntimeException("Usuário criador não encontrado"));

        tarefa.setCriador(criador);
        tarefa.setDataCriacao(LocalDate.now());
        tarefa.setStatus(StatusTarefa.PENDENTE);

        return tarefaRepository.save(tarefa);
    }

    public List<Tarefa> listarTodas() {
        return tarefaRepository.findAll();
    }

    public Optional<Tarefa> buscarPorId(Long id) {
        return tarefaRepository.findById(id);
    }

    public List<Tarefa> listarPorStatus(StatusTarefa status) {
        return tarefaRepository.findByStatus(status);
    }

    public List<Tarefa> listarPorCriador(Long idCriador) {
        return tarefaRepository.findByCriadorId(idCriador);
    }

    public Tarefa atualizarStatus(Long idTarefa, StatusTarefa novoStatus) {
        Tarefa tarefa = tarefaRepository.findById(idTarefa)
                .orElseThrow(() -> new RuntimeException("Tarefa não encontrada"));

        tarefa.setStatus(novoStatus);

        return tarefaRepository.save(tarefa);
    }

    public Tarefa compartilharTarefa(Long idTarefa, Long idUsuarioAmigo) {
        Tarefa tarefa = tarefaRepository.findById(idTarefa)
                .orElseThrow(() -> new RuntimeException("Tarefa não encontrada"));

        Usuario amigo = usuarioRepository.findById(idUsuarioAmigo)
                .orElseThrow(() -> new RuntimeException("Usuário amigo não encontrado"));

        tarefa.getAmigosCompartilhados().add(amigo);

        return tarefaRepository.save(tarefa);
    }

    public void deletar(Long id) {
        tarefaRepository.deleteById(id);
    }
}