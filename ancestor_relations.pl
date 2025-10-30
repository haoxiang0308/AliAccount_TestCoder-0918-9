% 定义父子关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系规则：X是Z的祖母，如果X是Y的母亲，且Y是Z的父亲或母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖孙关系规则（不区分性别）：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义性别事实（用于示例）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 定义孙子/孙女关系：Z是X的孙子/孙女，如果X是Z的祖父母
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义兄弟姐妹关系（额外功能）
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% 定义叔叔/舅舅关系
uncle(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    male(X).

% 定义阿姨/姑姑关系
aunt(X, Z) :-
    sibling(X, Y),
    parent(Y, Z),
    female(X).