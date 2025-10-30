% 定义基本的父子关系
parent(harry, ron).
parent(harry, ginny).
parent(ron, rose).
parent(ron, hugo).
parent(ginny, lily).
parent(ginny, james).

% 定义男性和女性
male(harry).
male(ron).
male(hugo).
male(james).

female(ginny).
female(rose).
female(lily).

% 祖父关系：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲或母亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 祖母关系：X是Z的祖母，如果X是Y的母亲，且Y是Z的父亲或母亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 祖父母关系（不区分性别）：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子/孙女关系：Z是X的孙子/孙女，如果X是Z的祖父母
grandchild(Z, X) :-
    grandparent(X, Z).