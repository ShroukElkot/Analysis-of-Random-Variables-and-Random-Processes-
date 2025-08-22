% % Generate random numbers from a Uniform Distribution
% lower_bound = -3;
% upper_bound = 5;
% num_samples = 1000; % Number of samples
% 
% % Generate random numbers from U(-3, 5)
% X = (upper_bound - lower_bound) * rand(1, num_samples) + lower_bound;
% Define parameters
mu = -8; % Mean
sigma = sqrt(4); % Standard deviation (Square root of variance)

% Generate random samples from the normal distribution
numSamples = 1000; % Number of samples
Y = mu + sigma * randn(1, numSamples); % Generating samples