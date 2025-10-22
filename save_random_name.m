% Generate a random filename
random_suffix = floor(100000 + rand() * 900000);  % Generate a random number between 100000 and 999999
filename = sprintf('mean_function_%d.m', random_suffix);

% Save the calculate_mean function with the random filename
% Since we're working with a script, we'll copy the content of the original file to the new file
original_content = strread('calculate_mean.m', '%c', 'whitespace', '');
fid = fopen(filename, 'w');
fprintf(fid, '%s', original_content);
fclose(fid);

printf('Function saved to file: %s\n', filename);