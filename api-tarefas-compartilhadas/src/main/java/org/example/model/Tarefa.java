package org.example.model;

import jakarta.persistence.*;

import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;

@Entity
public class Tarefa {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String titulo;

    private String descricao;

    private LocalDate dataCriacao;

    private LocalDate dataLimite;

    @Enumerated(EnumType.STRING)
    private StatusTarefa status;

    @ManyToOne
    private Usuario criador;

    @ManyToMany
    private List<Usuario> amigosCompartilhados = new ArrayList<>();

    public Tarefa() {
    }

    public Tarefa(Long id, String titulo, String descricao, LocalDate dataCriacao, LocalDate dataLimite, StatusTarefa status, Usuario criador) {
        this.id = id;
        this.titulo = titulo;
        this.descricao = descricao;
        this.dataCriacao = dataCriacao;
        this.dataLimite = dataLimite;
        this.status = status;
        this.criador = criador;
    }

    public Long getId() {
        return id;
    }

    public String getTitulo() {
        return titulo;
    }

    public String getDescricao() {
        return descricao;
    }

    public LocalDate getDataCriacao() {
        return dataCriacao;
    }

    public LocalDate getDataLimite() {
        return dataLimite;
    }

    public StatusTarefa getStatus() {
        return status;
    }

    public Usuario getCriador() {
        return criador;
    }

    public List<Usuario> getAmigosCompartilhados() {
        return amigosCompartilhados;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public void setDescricao(String descricao) {
        this.descricao = descricao;
    }

    public void setDataCriacao(LocalDate dataCriacao) {
        this.dataCriacao = dataCriacao;
    }

    public void setDataLimite(LocalDate dataLimite) {
        this.dataLimite = dataLimite;
    }

    public void setStatus(StatusTarefa status) {
        this.status = status;
    }

    public void setCriador(Usuario criador) {
        this.criador = criador;
    }

    public void setAmigosCompartilhados(List<Usuario> amigosCompartilhados) {
        this.amigosCompartilhados = amigosCompartilhados;
    }
}