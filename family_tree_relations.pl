% 定义基本的父子关系
parent(john, mary).
parent(john, david).
parent(mary, lisa).
parent(mary, paul).
parent(david, sarah).
parent(sarah, tom).
parent(sarah, ann).

% 定义男性和女性
male(john).
male(david).
male(paul).
male(tom).

female(mary).
female(lisa).
female(sarah).
female(ann).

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

% 曾祖父母关系：X是Z的曾祖父母，如果X是Y的祖父母，且Y是Z的父母
greatgrandparent(X, Z) :-
    grandparent(X, Y),
    parent(Y, Z).

% 基本的祖先关系：X是Z的祖先，如果X是Y的父母，且Y是Z的祖先
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).