% База фактов Prolog о семье
% Родители
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, olga).
parent(maria, sergey).
parent(ivан, elena).
parent(ivан, alexei).
parent(olga, dmitry).
parent(sergey, natalia).
parent(sergey, andrey).

% Муж/жена
spouse(anna, petr).
spouse(petr, anna).
spouse(maria, viktor).
spouse(viktor, maria).
spouse(ivан, svetlana).
spouse(svetlana, ivан).
spouse(olga, andrey).
spouse(andrey, olga).

% Пол
male(petr).
male(ivан).
male(sergey).
male(alexey).
male(dmitry).
male(andrey).

female(anna).
female(maria).
female(elena).
female(olga).
female(natalia).
female(svetlana).

% Правила
father(X, Y) :- parent(X, Y), male(X).
mother(X, Y) :- parent(X, Y), female(X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).