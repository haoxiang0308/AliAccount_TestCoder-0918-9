function result = calculate_mean(data)
    % Функция для вычисления среднего значения
    % Вход: data - вектор или матрица чисел
    % Выход: result - среднее значение
    
    if isempty(data)
        result = NaN; % Возвращаем NaN, если входные данные пусты
    else
        result = sum(data(:)) / numel(data); % Вычисляем среднее значение
    end
end