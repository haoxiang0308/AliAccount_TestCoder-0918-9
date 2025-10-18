% 定义父子关系的示例事实
parent(john, mary).
parent(john, tom).
parent(mary, lisa).
parent(mary, jack).
parent(tom, ann).
parent(tom, sam).
parent(lisa, ben).
parent(jack, rose).

% 定义祖孙关系规则
% X是Y的祖父/祖母，如果X是Z的父/母，且Z是Y的父/母
grandparent(X, Y) :- 
    parent(X, Z), 
    parent(Z, Y).

% 定义曾祖孙关系（如果需要更远的祖先关系）
greatgrandparent(X, Y) :-
    parent(X, Z),
    grandparent(Z, Y).