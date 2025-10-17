function x = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵
%   b - 常数向量
% 输出:
%   x - 方程组的解向量
%
% 示例:
%   A = [2 1; 1 -1];
%   b = [3; 0];
%   x = solve_linear_system(A, b);

    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if length(b) ~= m
        error('系数矩阵A的行数必须与常数向量b的长度相等');
    end
    
    % 检查矩阵是否为方阵
    if m ~= n
        warning('系数矩阵不是方阵，使用最小二乘解');
        x = A \ b;  % 使用最小二乘法求解
        return;
    end
    
    % 计算矩阵的行列式，检查是否为奇异矩阵
    detA = det(A);
    if abs(detA) < eps
        warning('系数矩阵接近奇异，解可能不准确或不存在');
        % 尝试使用伪逆求解
        x = pinv(A) * b;
        return;
    end
    
    % 使用高斯消元法求解（MATLAB的反斜杠操作符实现）
    x = A \ b;
end