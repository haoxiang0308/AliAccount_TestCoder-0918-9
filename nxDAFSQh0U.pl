% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(михаил).
male(александр).

% Женщины
female(мария).
female(ольга).
female(анна).
female(екатерина).
female(татьяна).
female(юлия).

% Родительские отношения
parent(иван, сергей).
parent(иван, юлия).
parent(мария, сергей).
parent(мария, юлия).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(ольга, андрей).
parent(ольга, екатерина).
parent(сергей, александр).
parent(анна, александр).
parent(михаил, татьяна).

% Браки
married(иван, мария).
married(пётр, ольга).
married(сергей, анна).
married(михаил, татьяна).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandfather(Grandpa, Grandchild) :- male(Grandpa), parent(Grandpa, X), parent(X, Grandchild).
grandmother(Grandma, Grandchild) :- female(Grandma), parent(Grandma, X), parent(X, Grandchild).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).