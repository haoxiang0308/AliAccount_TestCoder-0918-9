% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母（祖父母）关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系（递归定义，包括父母、祖父母、曾祖父母等）
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 定义性别事实
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 定义孙子/孙女关系
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系（用于扩展）
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.