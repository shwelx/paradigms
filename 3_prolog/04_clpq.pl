% Self-driving car: exact battery calculation with fractions.
:- use_module(library(clpq)).
:- initialization(main, main).

main :-
    { Left = 3/4 - 1/6 - 1/12 },
    format("battery left: ~w~n", [Left]).
