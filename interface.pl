:- consult('base_conhecimento.pl').
:- consult('motor_inferencia.pl').
:- use_module(library(lists)).

executar_teste :-
	writeln('\nTeste automatizado de recomendacao:\n'),
	recomenda(ListaRecomendacoes),
	exibe_lista_recomendada(ListaRecomendacoes).

iniciar :-
	limpar_respostas,
	writeln('\nSistema Especialista - Recomendador de Trilhas Academicas\n'),
	faz_perguntas,
	exibe_resultado.

% Pergunta todas na ordem declarada na base
faz_perguntas :-
	pergunta(ID, PerguntaTexto, _Caracteristica),
	 \+ resposta(ID, _),
	% Só pergunta se não tiver sido respondida
	format('\n~w (s/n): ', [PerguntaTexto]),
	read_line_to_string(user_input, Resp),
	string_lower(Resp, RespLow),
	valida_resposta(ID, RespLow),
	fail.
faz_perguntas.

valida_resposta(ID, "s") :-
	assertz(resposta(ID, s)),
	!.
valida_resposta(ID, "n") :-
	assertz(resposta(ID, n)),
	!.
valida_resposta(ID, _) :-
	writeln('Responda apenas com "s" ou "n" (somente a letra, sem ponto).'),
	pergunta(ID, PerguntaTexto, _),
	format('~w (s/n): ', [PerguntaTexto]),
	read_line_to_string(user_input, NovoResp),
	string_lower(NovoResp, RespLow),
	valida_resposta(ID, RespLow).

limpar_respostas :-
	retractall(resposta(_, _)).

% Exibe o ranking final e justificativas
exibe_resultado :-
	recomenda(ListaRecomendacoes),
	writeln('\n--- Resultados ---\n'),
	exibe_lista_recomendada(ListaRecomendacoes).

exibe_lista_recomendada([]).
exibe_lista_recomendada([(Score, Trilha, Caracteristicas)|T]) :-
	trilha(Trilha, Desc),
	format('\nTrilha recomendada: ~w (~w pontos)\n', [Trilha, Score]),
	format('Descricao: ~w\n', [Desc]),
	(Caracteristicas \= [] ->
	format('Motivos: Caracteristicas marcadas: ~w\n', [Caracteristicas]);
	writeln('Motivos: Nenhuma caracteristica forte mapeada')),
	exibe_lista_recomendada(T).
