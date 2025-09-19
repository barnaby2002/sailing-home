%% Solar Radiation Test - Different Models
numpoints = 100000;

% Corrected initialization as row vectors
F1 = zeros(3, numpoints);
F2 = F1;

for i = 1:numpoints
    distance = i * 1000;
    [F1(:,i), F2(:,i)] = radiation([0;0;0;0;0;0], [0;0;distance], [1.496e6;0;0], 2, 10000);
end

% Assuming F1 and F2 are your force arrays
absolute_diff = abs(F1 - F2);
average_value = (F1 + F2) / 2; % Calculate the average

% Avoid division by zero by ensuring the average is not zero
relative_diff = absolute_diff ./ (average_value + eps); % Add eps to prevent division by zero

% Generate x-axis values
x = 1:numpoints; 

% Plot the data
figure;
plot(x*1000, F1, 'b-o', 'LineWidth', 2, 'MarkerSize', 1);
hold on;
plot(x*1000, F2, 'r-s', 'LineWidth', 2, 'MarkerSize', 1);
hold off;

% Labels and title
xlabel('Distance (km)');
ylabel('Values');
title('Solar Radiation Verification');
legend('Ideal', 'Non-Ideal');
grid on;
ylim([0, 1e-4]);

figure;
plot(x*1000, relative_diff, 'b-o', 'LineWidth', 2, 'MarkerSize', 2);
hold on;
xlabel('Distance (km)');
ylabel('Values');
title('Difference between Ideal and Non-Ideal Models');
grid on;