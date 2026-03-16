% Step 0: Clean up previous figure files
delete figure*.fig
delete figure*.jpg
delete figure*.png
delete figure*.pdf
delete figure*.eps
delete bar_*.fig
delete per_capita.fig

% Step 1: Clear workspace and close all figures
clear;
close all;

% Step 2: Load data
load datatraffic.mat;

% Step 3: Display data
disp("Year vector:");
disp(years);
disp("Traffic volume matrix:");
disp(traffic);

% Step 4: Compute total traffic
totalTraffic = sum(traffic, 2);

% Step 5: Plot line chart for three traffic types
figure;
     % solid black

plot(years, traffic(:,2), '--r', 'LineWidth', 1.5); 
hold on;% dashed red
plot(years, traffic(:,3), ':b', 'LineWidth', 1.5);
plot(years, traffic(:,1), '-k', 'LineWidth', 1.5); % dotted blue
title('Traffic Volume by Type');
xlabel('Year');
ylabel('Traffic Volume (Exabyte/month)');
legend('５Ｇ', 'Ｆｉｘｅｄ', '２／３／４Ｇ');
grid on;
saveas(gcf, 'figure1.fig');
saveas(gcf, 'figure1.jpg');
saveas(gcf, 'figure1.png');
saveas(gcf, 'figure1.pdf');
saveas(gcf, 'figure1.eps');

% Step 6: Plot total traffic volume
figure;
plot(years, totalTraffic, '-d', 'LineWidth', 2, 'Color', [0.8500 0.3250 0.0980]);
title('Total Traffic Volume Over Time');
xlabel('Year');
ylabel('Total Traffic Volume (Exabyte/month)');
grid on;
saveas(gcf, 'figure2.fig');
saveas(gcf, 'figure2.jpg');
saveas(gcf, 'figure2.png');
saveas(gcf, 'figure2.pdf');
saveas(gcf, 'figure2.eps');

% Step 7: Calculate year-over-year growth rate
growthRate = [NaN; diff(totalTraffic) ./ totalTraffic(1:end-1) * 100];
disp('Annual Growth Rate of Total Traffic Volume (%):');
disp(growthRate);

% Step 8: Plot growth rate
figure;
plot(years, growthRate, '-x', 'LineWidth', 1.5, 'Color', [0.4660 0.6740 0.1880]);
title('Year-over-Year Growth Rate (Total Traffic)');
xlabel('Year');
ylabel('Growth Rate (%)');
grid on;
saveas(gcf, 'figure3.fig');
saveas(gcf, 'figure3.jpg');
saveas(gcf, 'figure3.png');
saveas(gcf, 'figure3.pdf');
saveas(gcf, 'figure3.eps');

% Step 9: Grouped bar chart
figure;
bar(years,traffic, 'grouped');
xlabel('Year');
ylabel('Traffic Volume (Exabyte/month)');
title('Grouped Bar Chart of Traffic Types');
legend('Type 1', 'Type 2', 'Type 3');
grid on;
saveas(gcf, 'bar_grouped.fig');

% Step 10: Grouped vs Stacked bar comparison
figure;
subplot(2,1,1);
bar(years, traffic, 'grouped');
title('Grouped Bar Chart');
xlabel('Year'); ylabel('Traffic Volume');
legend('Type 1', 'Type 2', 'Type 3');
grid on;

subplot(2,1,2);
bar(years, traffic, 'stacked');
title('Stacked Bar Chart');
xlabel('Year'); ylabel('Traffic Volume');
legend('Type 1', 'Type 2', 'Type 3');
saveas(gcf, 'bar_compare.fig');
saveas(gcf, 'bar_compare.jpg');
saveas(gcf, 'bar_compare.png');
saveas(gcf, 'bar_compare.pdf');
saveas(gcf, 'bar_compare.eps');
grid on;

% Step 11: Per capita data usage (Exabyte -> Gigabyte)
population = 8e9;  % 8 billion
traffic_per_person= traffic * 1e9 / population;
totaltraffic_per_person = sum(traffic_per_person,2);
figure;
plot(years, totaltraffic_per_person , 'LineWidth', 1.5);
hold on;


plot(years, traffic_per_person(:,2), 'LineWidth', 1.5);
plot(years, traffic_per_person(:,3), 'LineWidth', 1.5);
plot(years, traffic_per_person(:,1), 'LineWidth', 1.5);



title('Per Capita Monthly Data Usage (GB)');
xlabel('Year'); ylabel('Traffic per Person (GB)');
legend('Total', '5G', 'Fiexed ','2/3/4G');
grid on;
saveas(gcf, 'per_capita.fig');
saveas(gcf, 'per_capita.jpg');
saveas(gcf, 'per_capita.pdf');
saveas(gcf, 'per_capita.png');
saveas(gcf, 'per_capita.eps');
