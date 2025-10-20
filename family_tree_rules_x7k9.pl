% Prolog程序：祖孙关系判断规则

% 基础父母关系事实示例
parent(david, sarah).
parent(david, michael).
parent(sarah, jennifer).
parent(sarah, robert).
parent(michael, linda).
parent(jennifer, daniel).

% 性别定义
male(david).
male(michael).
male(robert).
male(daniel).

female(sarah).
female(jennifer).
female(linda).

% 祖父关系：如果X是男性且是Y的父母，且Y是Z的父母，则X是Z的祖父
grandfather(X, Z) :-
    parent(X, Y),
    male(X),
    parent(Y, Z).

% 祖母关系：如果X是女性且是Y的父母，且Y是Z的父母，则X是Z的祖母
grandmother(X, Z) :-
    parent(X, Y),
    female(X),
    parent(Y, Z).

% 祖父母关系：如果X是Y的父母，且Y是Z的父母，则X是Z的祖父母（不区分性别）
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子/孙女关系：如果Z是X的孙子或孙女，则X是Z的祖父母
grandchild(Z, X) :-
    parent(Y, Z),
    parent(X, Y).

% 曾祖父母关系
great_grandparent(A, D) :-
    grandparent(A, B),
    parent(B, D).

% 曾祖母关系
great_grandmother(A, D) :-
    great_grandparent(A, D),
    female(A).

% 曾祖父关系
great_grandfather(A, D) :-
    great_grandparent(A, D),
    male(A).