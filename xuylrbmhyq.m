function avg = calculateMean(arr)
    % Функция для вычисления среднего значения массива
    if isempty(arr)
        avg = 0; % или можно выбросить ошибку
    else
        avg = sum(arr) / length(arr);
    end
end