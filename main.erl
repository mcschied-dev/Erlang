-module(main).
-export([start/0, loop/0]).

%% start/0 startet die Statusausgabe.
start() ->
    spawn(?MODULE, loop, []).

%% loop/0 gibt alle 5 Sekunden den Status "ok" aus.
loop() ->
    io:format("Status: ok~n"),
    timer:sleep(5000),
    loop().
