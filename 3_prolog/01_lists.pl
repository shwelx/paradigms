% Self-driving car: distances (m) to obstacles from the sensors.
:- use_module(library(lists)).
:- initialization(main, main).

main :-
    Distances = [12, 5, 30, 8],
    min_list(Distances, Closest),       format("closest obstacle: ~w m~n", [Closest]),
    msort(Distances, Sorted),           format("sorted: ~w~n", [Sorted]),
    append(Distances, [3], Updated),    format("new reading: ~w~n", [Updated]),
    length(Updated, N),                 format("obstacles: ~w~n", [N]).
