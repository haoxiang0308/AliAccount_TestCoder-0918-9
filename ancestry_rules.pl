% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分）
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父关系规则（如果需要区分）
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 性别定义（可选，用于区分祖父母类型）
female(ann).
female(liz).
male(tom).
male(bob).
male(pat).
male(jim).

% 祖孙关系（通用）- X是Z的祖父母
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 祖父/祖母关系（更具体）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 曾祖父母关系（扩展）
great_grandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).