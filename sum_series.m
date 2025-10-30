% MATLAB script to calculate the sum of a series and save to a random filename
series_sum = 0;
for i = 1:10
    series_sum = series_sum + 1/i^2;  % Example series: sum of 1/i^2
end

% Generate a random filename
random_filename = ['result_' num2str(randi(10000)) '.txt'];

% Save the result to the random filename
fid = fopen(random_filename, 'w');
fprintf(fid, 'Sum of the series: %.6f\n', series_sum);
fclose(fid);

fprintf('Sum calculated: %.6f\n', series_sum);
fprintf('Result saved to: %s\n', random_filename);