function result = calculateMean(inputArray)
% This function calculates the mean of an input array
% Usage: result = calculateMean(inputArray)
% Input: inputArray - numeric array
% Output: result - mean value of the array

    if isempty(inputArray)
        result = NaN; % Return NaN for empty arrays
    else
        result = sum(inputArray(:)) / numel(inputArray); % Calculate mean
    end
end