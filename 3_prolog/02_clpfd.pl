% Self-driving car: at what whole-number speeds (km/h, max 50)
% can the car cover 100 km in a whole number of hours?
:- use_module(library(clpfd)).
:- initialization(main, main).

main :-
    Speed in 1..50,
    Hours in 1..10,
    Speed * Hours #= 100,
    findall(Speed-Hours, label([Speed, Hours]), Options),
    format("speed-hours: ~w~n", [Options]).
