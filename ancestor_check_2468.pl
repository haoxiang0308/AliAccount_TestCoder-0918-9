% Facts about parent-child relationships
parent(alice, bob).
parent(alice, carol).
parent(bob, dan).
parent(bob, eve).
parent(carol, frank).
parent(dan, grace).
parent(eve, henry).

% Grandparent rule: X is grandparent of Z if X is parent of Y and Y is parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% More specific relations
grandfather(X, Z) :- grandparent(X, Z), male(X).
grandmother(X, Z) :- grandparent(X, Z), female(X).

% Gender facts
male(alice).
male(bob).
male(dan).
male(frank).
male(henry).
female(carol).
female(eve).
female(grace).