t = 0:0.1:2;

% Define the number of sample functions (ensemble size)
num_samples = 100;

% Initialize a matrix to hold the ensemble of sample functions for W(t)
W = zeros(num_samples, length(t));

for i = 1:num_samples
    % Generate random value for A following a normal distribution
    A = -5 + 5 * randn; % Random value from a normal distribution with mean -5 and std dev 5
    
    % Calculate each sample function W(t) and store it in the ensemble
    W(i, :) = A * cos(4 * pi * t);
end

% Save the time vector t and ensemble of W(t) values to a MATLAB file
save('normal_RP.mat', 't', 'W');