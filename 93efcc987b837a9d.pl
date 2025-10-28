% База фактов Prolog о семье

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, oleg).
parent(maria, svetlana).
parent(ivan, dmitriy).
parent(ivan, ekaterina).
parent(oleg, alex).
parent(oleg, natalia).
parent(svetlana, elena).
parent(dmitriy, viktor).
parent(ekaterina, irina).

% Предикаты для брака
married(anna, petr).
married(maria, oleg).
married(ivan, olga).
married(svetlana, andrey).
married(ekaterina, mikhail).

% Пол
male(petr).
male(ivan).
male(oleg).
male(dmitriy).
male(alex).
male(viktor).
male(andrey).
male(mikhail).

female(anna).
female(maria).
female(sveta).
female(ekaterina).
female(svetlana).
female(elena).
female(natalia).
female(irina).

% Правила
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, X), parent(X, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, X), parent(X, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).