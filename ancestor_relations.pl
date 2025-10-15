% 定义基本的父子关系事实
parent(john, mary).
parent(john, bob).
parent(mary, lisa).
parent(mary, tom).
parent(bob, ann).
parent(bob, sam).
parent(lisa, kate).
parent(tom, mike).

% 定义祖孙关系规则
% 祖父或祖母关系：X是Y的祖父或祖母，如果X是Z的父母，且Z是Y的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 曾祖父母关系：更远的祖先关系
greatgrandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).