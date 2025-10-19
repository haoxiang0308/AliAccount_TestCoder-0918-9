% База фактов о семье (Family facts database in Prolog)

% Мужчины (Males)
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).
male(фёдор).

% Женщины (Females)
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).
female(дарья).

% Родители (Parents)
% parent(X, Y) означает, что X - родитель Y (X is parent of Y)
parent(иван, сергей).
parent(иван, анна).
parent(мария, сергей).
parent(мария, анна).
parent(пётр, ольга).
parent(пётр, фёдор).
parent(екатерина, ольга).
parent(екатерина, фёдор).
parent(сергей, дарья).
parent(ольга, дарья).
parent(андрей, михаил).
parent(татьяна, михаил).

% Браки (Marriages)
married(иван, мария).
married(пётр, екатерина).
married(сергей, ольга).
married(андрей, татьяна).

% Правила (Rules)
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
son(X, Y) :- male(X), parent(Y, X).
daughter(X, Y) :- female(X), parent(Y, X).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- male(X), grandparent(X, Z).
grandmother(X, Z) :- female(X), grandparent(X, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).