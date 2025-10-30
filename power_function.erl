-module(power_function).
-export([power/2]).

%% Función recursiva para calcular la potencia de un número
%% power(Base, Exponent)
power(_, 0) -> 1;
power(Base, N) when N > 0 -> Base * power(Base, N-1);
power(Base, N) when N < 0 -> 1 / power(Base, -N).