% Prolog规则：判断祖孙关系

% 示例父母关系事实
parent(john, mary).
parent(john, steve).
parent(mary, lisa).
parent(mary, paul).
parent(steve, emma).

% 性别定义（可选）
male(john).
male(steve).
male(paul).
male(emma).

female(mary).
female(lisa).

% 祖父关系定义：如果X是Y的父亲且Y是Z的父母，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    male(X),
    parent(Y, Z).

% 祖母关系定义：如果X是Y的母亲且Y是Z的父母，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    female(X),
    parent(Y, Z).

% 祖父母关系定义：如果X是Y的父母且Y是Z的父母，则X是Z的祖父母（不分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 反向祖孙关系：如果X是Z的祖父母，则Z是X的孙子/孙女
grandchild(Z, X) :-
    grandparent(X, Z).

% 曾祖父母关系（扩展）：如果W是X的祖父母且X是Y的父母，则W是Y的曾祖父母
great_grandparent(W, Y) :-
    grandparent(W, X),
    parent(X, Y).