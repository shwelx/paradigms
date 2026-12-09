% Self-driving car: map of car id -> current lane.
:- use_module(library(assoc)).
:- initialization(main, main).

main :-
    list_to_assoc([car1-1, car2-2], Lanes0),
    put_assoc(car1, Lanes0, 3, Lanes),       % car1 changes lane
    get_assoc(car1, Lanes, L),               format("car1 lane: ~w~n", [L]),
    assoc_to_list(Lanes, All),               format("all: ~w~n", [All]).
