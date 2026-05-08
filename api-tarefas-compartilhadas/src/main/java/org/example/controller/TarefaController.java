package org.example.controller;

import org.example.model.StatusTarefa;
import org.example.model.Tarefa;
import org.example.service.TarefaService;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/tarefas")
@CrossOrigin("*")
public class TarefaController {

    private final TarefaService tarefaService;

    public TarefaController(TarefaService tarefaService) {
        this.tarefaService = tarefaService;
    }

    @PostMapping("/usuario/{idCriador}")
    public Tarefa salvar(@PathVariable Long idCriador, @RequestBody Tarefa tarefa) {
        return tarefaService.salvar(idCriador, tarefa);
    }

    @GetMapping
    public List<Tarefa> listarTodas() {
        return tarefaService.listarTodas();
    }

    @GetMapping("/{id}")
    public Optional<Tarefa> buscarPorId(@PathVariable Long id) {
        return tarefaService.buscarPorId(id);
    }

    @GetMapping("/status/{status}")
    public List<Tarefa> listarPorStatus(@PathVariable StatusTarefa status) {
        return tarefaService.listarPorStatus(status);
    }

    @GetMapping("/criador/{idCriador}")
    public List<Tarefa> listarPorCriador(@PathVariable Long idCriador) {
        return tarefaService.listarPorCriador(idCriador);
    }

    @PutMapping("/{idTarefa}/status/{status}")
    public Tarefa atualizarStatus(@PathVariable Long idTarefa, @PathVariable StatusTarefa status) {
        return tarefaService.atualizarStatus(idTarefa, status);
    }

    @PutMapping("/{idTarefa}/compartilhar/{idUsuarioAmigo}")
    public Tarefa compartilharTarefa(@PathVariable Long idTarefa, @PathVariable Long idUsuarioAmigo) {
        return tarefaService.compartilharTarefa(idTarefa, idUsuarioAmigo);
    }

    @DeleteMapping("/{id}")
    public void deletar(@PathVariable Long id) {
        tarefaService.deletar(id);
    }
}