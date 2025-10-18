% 定义父母关系
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义子女关系（父母关系的反向）
child(X, Y) :- parent(Y, X).

% 定义祖父母关系
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖父关系
grandfather(X, Z) :- grandparent(X, Z), male(X).

% 定义祖母关系
grandmother(X, Z) :- grandparent(X, Z), female(X).

% 定义性别
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 定义子女的子女关系（另一种表达祖孙关系的方式）
grandchild(X, Z) :- child(X, Y), child(Y, Z).

% 辅助谓词：显示所有祖孙关系
show_all_grandparents :-
    grandparent(X, Y),
    format('~w is a grandparent of ~w~n', [X, Y]),
    fail.
show_all_grandparents.

% 辅助谓词：显示所有孙子孙女关系
show_all_grandchildren :-
    grandchild(X, Y),
    format('~w is a grandchild of ~w~n', [X, Y]),
    fail.
show_all_grandchildren.