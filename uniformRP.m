
t = 0:0.1:2;

% Define the number of sample functions (ensemble size)
num_samples = 100;

% Initialize a matrix to hold the ensemble of sample functions
Z = zeros(num_samples, length(t));

for i = 1:num_samples
    % Generate random values for theta for each sample function
    theta = rand * pi; % Random value between 0 and pi
    
    % Calculate each sample function Z(t) and store it in the ensemble
    Z(i, :) = cos(4 * pi * t + theta);
end

% Save the time vector t and ensemble of Z(t) values to a MATLAB file
save('uniform_RP.mat', 't', 'Z');