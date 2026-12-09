% Self-driving car: simulate random sensor readings.
:- use_module(library(random)).
:- initialization(main, main).

main :-
    random_between(1, 100, Distance),        format("obstacle at ~w m~n", [Distance]),
    random_member(Light, [red, yellow, green]), format("traffic light: ~w~n", [Light]),
    random_permutation([a, b, c, d], Route), format("route order: ~w~n", [Route]).
