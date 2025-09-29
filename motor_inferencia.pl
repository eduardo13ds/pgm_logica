:- consult('Base_conhecimento.pl').
:- use_module(library(lists)).
:- dynamic resposta/2.

caracteristica_contribui(Caracteristica, PesoEsperado) :-
    perfil(_, Caracteristica, PesoEsperado),
    pergunta(ID_pergunta, _, Caracteristica),
    resposta(ID_pergunta, s).

calcula_pontuacao(Trilha, PontuacaoTotal, CaracteristicasPositivas) :-
    findall(
        (Peso, Caracteristica),
        (
            perfil(Trilha, Caracteristica, Peso),
            caracteristica_contribui(Caracteristica, _)
        ),
        ListaPesosECaracteristicas
    ),
    ( ListaPesosECaracteristicas = [] ->
        PontuacaoTotal = 0,
        CaracteristicasPositivas = []
    ;
        maplist(arg(1), ListaPesosECaracteristicas, ListaPesos),
        sum_list(ListaPesos, PontuacaoTotal),
        maplist(arg(2), ListaPesosECaracteristicas, CaracteristicasPositivas)
    ).

recomenda(ListaDeRecomendacoesOrdenadas) :-
    findall(
        (Pontuacao, Trilha, CaracteristicasContribuintes),
        (
            trilha(Trilha, _),
            calcula_pontuacao(Trilha, Pontuacao, CaracteristicasContribuintes)
        ),
        ListaRecomendacoesBrutas
    ),
    sort(1, @>=, ListaRecomendacoesBrutas, ListaDeRecomendacoesOrdenadas).
