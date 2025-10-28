function result = calculate_mean(arr)
    % Функция для вычисления среднего значения массива
    if isempty(arr)
        result = NaN; % Возвращаем NaN, если массив пуст
    else
        result = sum(arr) / length(arr); % Вычисляем среднее значение
    end
end