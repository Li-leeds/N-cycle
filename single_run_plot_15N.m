figure
% load('15N.mat')
% d15Ntime = -1 * data(:,1);
% d15Norg = data(:,2);
% d15Nbulk = data(:,3);

subplot(2, 4, 1); % 创建 4 行 1 列的子图，第一行
hold on; % 保持图像
% scatter(d15Ntime, d15Norg,5,'o')
% hold on
% scatter(d15Ntime, d15Nbulk,5,'+')
% hold on

plot(state.time/10e5, state.totalN_P, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('TN mol');
title('Proximal');

grid on;

% 绘制 D 图

subplot(2, 4, 2); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.totalN_D, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('TN mol');
title('Distal');
grid on;
%%%%%%%%%%%%%%
subplot(2, 4, 3); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.totalN_S, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('TN mol');
title('surface');
grid on;
%%%%%%%%%%%%%%%%%%%%%%%%%
subplot(2, 4, 4); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.totalN_DP, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('TN mol');
title('Deep ocean');
grid on;
% %%%%%%%%%%%%%%%%%%%%%%%%%
subplot(2,4, 5); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.N_15N_P, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('δ^{15}N (‰)');
title('Proximal');
grid on;
% %%%%%%%%%%%%%%%%%%%%%%%%%
subplot(2, 4, 6); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.N_15N_D, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('δ^{15}N (‰)');
title('Distal');
grid on;
%%%%%%%%%%%%%%%%%%%%%%%%%
subplot(2, 4, 7); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.N_15N_S, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('δ^{15}N (‰)');
title('surface');
grid on;
%%%%%%%%%%%%%%%%%%%%%%%%%
subplot(2, 4, 8); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.N_15N_DP, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('δ^{15}N (‰)');
title('Deep ocean');
grid on;
