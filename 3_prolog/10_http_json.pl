% Self-driving car: get the current weather (JSON) to decide how to drive.
:- use_module(library(http/http_open)).
:- use_module(library(http/json)).
:- initialization(main, main).

main :-
    URL = 'https://api.open-meteo.com/v1/forecast?latitude=41.7&longitude=44.8&current=temperature_2m,rain',
    http_open(URL, In, []),
    json_read_dict(In, Data),
    close(In),
    Temp = Data.current.temperature_2m,
    Rain = Data.current.rain,
    format("temperature: ~w C, rain: ~w mm~n", [Temp, Rain]),
    ( Rain > 0 -> writeln("mode: slow, wet road") ; writeln("mode: normal") ).
