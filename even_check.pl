% Prolog predicate to check if a number is even
is_even(N) :-
    N mod 2 =:= 0.

% Alternative implementation with explicit check for integer
is_even_safe(N) :-
    integer(N),
    N mod 2 =:= 0.