% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(pam, bob).
parent(liz, john).
parent(john, ann).
parent(john, pat).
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

% 定义祖父母关系规则（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义男性示例事实
male(tom).
male(bob).
male(john).
male(jim).

% 定义女性示例事实
female(pam).
female(liz).
female(ann).
female(pat).

% 定义孙子/孙女关系规则
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系辅助规则
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 定义叔叔/舅舅关系规则
uncle(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    male(X).

% 定义姑姑/阿姨关系规则
aunt(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    female(X).