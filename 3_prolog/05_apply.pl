% Self-driving car: process speeds (km/h) of nearby cars.
:- use_module(library(apply)).
:- initialization(main, main).

to_ms(Kmh, Ms) :- Ms is Kmh / 3.6.
too_fast(Kmh) :- Kmh > 50.
add(X, S0, S) :- S is S0 + X.

main :-
    Speeds = [36, 54, 72, 45],
    maplist(to_ms, Speeds, Ms),       format("m/s: ~w~n", [Ms]),
    include(too_fast, Speeds, Fast),  format("over limit: ~w~n", [Fast]),
    foldl(add, Speeds, 0, Total),
    length(Speeds, N),
    Avg is Total / N,                 format("average: ~w km/h~n", [Avg]).
