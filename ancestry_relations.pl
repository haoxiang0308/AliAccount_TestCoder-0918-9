% 定义父母关系（示例事实）
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义孙子/孙女关系规则（与祖父母关系是对称的）
grandchild(Z, X) :-
    grandparent(X, Z).

% 定义祖父关系规则（祖父是男性祖父母）
grandfather(X, Z) :-
    grandparent(X, Z),
    male(X).

% 定义祖母关系规则（祖母是女性祖父母）
grandmother(X, Z) :-
    grandparent(X, Z),
    female(X).

% 定义性别（示例事实）
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 查询示例：
% ?- grandparent(tom, ann).  % 汤姆是安的祖父母吗？
% ?- grandchild(jim, tom).   % 吉姆是汤姆的孙子吗？
% ?- grandfather(tom, jim).  % 汤姆是吉姆的祖父吗？
% ?- grandmother(X, jim).    % 谁是吉姆的祖母？