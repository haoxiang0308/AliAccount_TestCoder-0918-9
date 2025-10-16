% 定义父母关系（示例事实）
parent(john, mary).
parent(john, david).
parent(mary, lisa).
parent(mary, paul).
parent(david, sarah).
parent(sarah, tom).
parent(sarah, amy).

% 祖父母关系规则：X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 孙子/孙女关系规则：Z是X的孙子/孙女
grandchild(X, Z) :-
    grandparent(Z, X).

% 曾祖父母关系规则（扩展功能）
great_grandparent(X, Z) :-
    parent(X, Y),
    grandparent(Y, Z).

% 祖父关系规则：X是Z的祖父（X是男性祖父母）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 祖母关系规则：X是Z的祖母（X是女性祖父母）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义性别（示例事实）
male(john).
male(david).
male(paul).
male(tom).
female(mary).
female(lisa).
female(sarah).
female(amy).

% 测试查询示例：
% ?- grandparent(john, lisa).     % 约翰是丽莎的祖父母吗？
% ?- grandfather(john, tom).      % 约翰是汤姆的祖父吗？
% ?- grandchild(mary, john).      % 玛丽是约翰的孙子/孙女吗？
% ?- great_grandparent(john, tom). % 约翰是汤姆的曾祖父母吗？