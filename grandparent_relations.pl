% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义男性和女性的事实（可选，用于区分祖父母/外祖父母）
male(tom).
male(bob).
male(pat).
male(jim).

female(liz).
female(ann).

% 祖父关系：如果X是Y的父（男性）且Y是Z的父或母，则X是Z的祖父
grandfather(X, Z) :- 
    parent(X, Y), 
    male(X), 
    parent(Y, Z).

% 祖母关系：如果X是Y的母（女性）且Y是Z的父或母，则X是Z的祖母
grandmother(X, Z) :- 
    parent(X, Y), 
    female(X), 
    parent(Y, Z).

% 祖父母关系：X是Z的祖父或祖母
grandparent(X, Z) :- 
    parent(X, Y), 
    parent(Y, Z).

% 祖父关系（更严格的定义，仅男性）
paternal_grandfather(X, Z) :- 
    parent(X, Y), 
    male(X), 
    parent(Y, Z).

% 祖母关系（更严格的定义，仅女性）
paternal_grandmother(X, Z) :- 
    parent(X, Y), 
    female(X), 
    parent(Y, Z).

% 询问祖父关系
% ?- grandfather(X, Y).
% 询问祖母关系
% ?- grandmother(X, Y).
% 询问祖父母关系
% ?- grandparent(X, Y).