% Self-driving car: statistics over detected vehicles.
:- use_module(library(aggregate)).
:- initialization(main, main).

vehicle(car,   60).
vehicle(truck, 45).
vehicle(car,   72).
vehicle(bike,  20).

main :-
    aggregate_all(count, vehicle(_, _), N),        format("vehicles: ~w~n", [N]),
    aggregate_all(count, vehicle(car, _), Cars),   format("cars: ~w~n", [Cars]),
    aggregate_all(max(S), vehicle(_, S), Max),     format("fastest: ~w km/h~n", [Max]).
