function [x, info] = solve_linear_system(A, b)
% SOLVE_LINEAR_SYSTEM 求解线性方程组 Ax = b
% 输入:
%   A - 系数矩阵 (n x n)
%   b - 常数向量 (n x 1)
% 输出:
%   x - 解向量
%   info - 求解信息结构体，包含解的状态

    % 检查输入参数
    if nargin ~= 2
        error('需要两个输入参数: A (系数矩阵) 和 b (常数向量)');
    end
    
    % 检查矩阵维度是否匹配
    [m, n] = size(A);
    if m ~= n
        error('系数矩阵A必须是方阵');
    end
    
    if length(b) ~= m
        error('常数向量b的长度必须与矩阵A的行数相同');
    end
    
    % 初始化信息结构体
    info = struct();
    
    % 检查矩阵是否为方阵
    [rows, cols] = size(A);
    if rows ~= length(b)
        error('系数矩阵A的行数必须与常数向量b的长度相同');
    end
    
    % 检查矩阵的条件数
    cond_num = cond(A);
    info.condition_number = cond_num;
    
    if cond_num > 1e12
        warning('矩阵条件数很大，可能导致数值不稳定');
        info.warning = '矩阵条件数很大，可能导致数值不稳定';
    end
    
    % 尝试使用左除求解
    try
        x = A \ b;
        info.success = true;
        info.method = 'left division';
        
        % 验证解的正确性
        residual = norm(A * x - b);
        info.residual = residual;
        
        if residual < 1e-10
            info.solution_status = '精确解';
        else
            info.solution_status = '近似解';
        end
        
    catch ME
        % 如果直接求解失败，尝试使用伪逆
        if strcmp(ME.identifier, 'MATLAB:matrix:singularMatrix')
            x = pinv(A) * b;  % 使用伪逆
            info.success = true;
            info.method = 'pseudoinverse';
            info.solution_status = 'Least-squares solution for singular matrix';
            
            % 验证解
            residual = norm(A * x - b);
            info.residual = residual;
        else
            % 其他错误则抛出异常
            rethrow(ME);
        end
    end
end

% 示例用法函数
function example_usage()
    fprintf('=== 线性方程组求解示例 ===\n');
    
    % 示例1: 简单的3x3系统
    fprintf('\n示例1: 3x3线性方程组\n');
    A1 = [2, 1, 1; 
          1, 3, 2; 
          1, 0, 0];
    b1 = [4; 5; 1];
    
    [x1, info1] = solve_linear_system(A1, b1);
    fprintf('系数矩阵 A:\n');
    disp(A1);
    fprintf('常数向量 b:\n');
    disp(b1);
    fprintf('解向量 x:\n');
    disp(x1);
    fprintf('残差: %e\n', info1.residual);
    
    % 示例2: 带有小条件数的系统
    fprintf('\n示例2: 条件数较大的系统\n');
    A2 = [1, 2, 3; 
          4, 5, 6; 
          7, 8, 9.001];  % 接近奇异的矩阵
    b2 = [1; 2; 3];
    
    [x2, info2] = solve_linear_system(A2, b2);
    fprintf('系数矩阵 A:\n');
    disp(A2);
    fprintf('常数向量 b:\n');
    disp(b2);
    fprintf('解向量 x:\n');
    disp(x2);
    fprintf('条件数: %.2f\n', info2.condition_number);
    fprintf('残差: %e\n', info2.residual);
    
    % 示例3: 奇异矩阵
    fprintf('\n示例3: 奇异矩阵（最小二乘解）\n');
    A3 = [1, 2; 
          2, 4];  % 行列式为0的奇异矩阵
    b3 = [3; 6];
    
    [x3, info3] = solve_linear_system(A3, b3);
    fprintf('系数矩阵 A:\n');
    disp(A3);
    fprintf('常数向量 b:\n');
    disp(b3);
    fprintf('解向量 x (最小二乘解):\n');
    disp(x3);
    fprintf('方法: %s\n', info3.method);
    fprintf('残差: %e\n', info3.residual);
end