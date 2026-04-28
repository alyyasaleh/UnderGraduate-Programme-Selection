clc; clear;

% -----------------------------
% WEIGHTS (Table 2)
% -----------------------------
w = [0.30 0.20 0.25 0.10 0.10 0.05];

% -----------------------------
% PROGRAMME NAMES
% -----------------------------
programmes = {
    "Pure Sciences";
    "Applied Sciences";
    "Engineering";
    "Accounting";
    "Management";
    "Arts"
};

n = length(programmes);
data = zeros(n,6);

% -----------------------------
% USER INPUT (TABLE 1 STYLE)
% -----------------------------
disp("Enter ratings (1–5) for each programme:");

for i = 1:n
    fprintf("\n%s\n", programmes{i});

    data(i,1) = input("Interest: ");
    data(i,2) = input("Exam Results: ");
    data(i,3) = input("Career: ");
    data(i,4) = input("Location: ");
    data(i,5) = input("Fees: ");
    data(i,6) = input("Explore: ");
end

% -----------------------------
% UTILITY CALCULATION
% -----------------------------
U = data * w';

disp(" ");
disp("Utility Values:");
disp(U);

% -----------------------------
% MULTINOMIAL LOGIT
% -----------------------------
expU = exp(U);
P = expU ./ sum(expU);

disp(" ");
disp("Probabilities:");
disp(P);

% -----------------------------
% BEST CHOICE
% -----------------------------
[~, idx] = max(P);

fprintf("\nMost likely choice: %s\n", programmes{idx});

% -----------------------------
% BAR CHART
% -----------------------------
figure;
bar(P);
set(gca, 'xticklabel', programmes);
title('Probability of Programme Choice');
ylabel('Probability');
xtickangle(30);
