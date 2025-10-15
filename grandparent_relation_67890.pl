% Define parent relationships
parent(john, mary).
parent(john, steve).
parent(mary, lisa).
parent(mary, paul).
parent(steve, emma).
parent(lisa, david).

% Define grandparent relationship
% X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Additional specific relations
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Gender facts
male(john).
male(steve).
male(paul).
male(david).
female(mary).
female(lisa).
female(emma).