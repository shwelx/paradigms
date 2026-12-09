% Self-driving car: objects seen by the camera and by the lidar.
:- use_module(library(ordsets)).
:- initialization(main, main).

main :-
    list_to_ord_set([car, person, sign], Camera),
    list_to_ord_set([car, person, wall], Lidar),
    ord_intersection(Camera, Lidar, Both), format("both sensors: ~w~n", [Both]),
    ord_union(Camera, Lidar, All),         format("all objects: ~w~n", [All]),
    ord_subtract(Camera, Lidar, OnlyCam),  format("camera only: ~w~n", [OnlyCam]).
