% Self-driving car: distance = speed * time, solved in either direction.
:- use_module(library(clpr)).
:- initialization(main, main).

trip(Distance, Speed, Time) :- { Distance = Speed * Time }.

main :-
    trip(40, 20, T), format("time to obstacle: ~w s~n", [T]),
    trip(40, S, 4),  format("speed needed: ~w m/s~n", [S]).
