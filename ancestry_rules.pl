% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(tom, ann).
parent(ann, pat).
parent(pat, jim).

% 定义祖孙关系规则
% 如果X是Y的祖先，那么X是Y的祖父或祖母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系规则（更通用的祖先关系）
ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 定义曾祖孙关系（如果需要更深层的关系）
great_grandparent(X, Z) :- parent(X, Y), grandparent(Y, Z).