-module(power_calc).
-export([power/2]).

power(_, 0) ->
    1;
power(Base, Exp) when Exp > 0 ->
    Base * power(Base, Exp - 1);
power(Base, Exp) when Exp < 0 ->
    1 / power(Base, -Exp).