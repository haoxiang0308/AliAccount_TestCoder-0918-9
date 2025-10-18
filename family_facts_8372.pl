% База фактов о семье

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(татьяна).

% Родители
% Иван и Мария - родители Петра
parent(иван, пётр).
parent(мария, пётр).

% Иван и Мария - родители Ольги
parent(иван, ольга).
parent(мария, ольга).

% Пётр и Анна - родители Андрея
parent(пётр, андрей).
parent(анна, андрей).

% Пётр и Анна - родители Екатерины
parent(пётр, екатерина).
parent(анна, екатерина).

% Сергей и Татьяна - родители Дмитрия
parent(сергей, дмитрий).
parent(татьяна, дмитрий).

% Браки
married(иван, мария).
married(пётр, анна).
married(сергей, татьяна).

% Правила
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

grandfather(Grandfather, Grandchild) :-
    male(Grandfather),
    parent(Grandfather, Parent),
    parent(Parent, Grandchild).

grandmother(Grandmother, Grandchild) :-
    female(Grandmother),
    parent(Grandmother, Parent),
    parent(Parent, Grandchild).

sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

brother(Brother, Sibling) :-
    male(Brother),
    sibling(Brother, Sibling).

sister(Sister, Sibling) :-
    female(Sister),
    sibling(Sister, Sibling).