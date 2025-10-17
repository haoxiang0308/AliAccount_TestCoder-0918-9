% 定义父子关系的基本事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, jack).
parent(tom, ann).
parent(tom, sam).
parent(lisa, ben).
parent(jack, sara).

% 定义祖父关系：X是Z的祖父，如果X是Y的父亲，且Y是Z的父亲
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义祖母关系：X是Z的祖母，如果X是Y的母亲，且Y是Z的母亲或父亲
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父或祖母关系（统称祖父母关系）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 辅助谓词定义性别
male(john).
male(tom).
male(jack).
male(ben).
female(mary).
female(lisa).
female(ann).
female(sam).
female(sara).