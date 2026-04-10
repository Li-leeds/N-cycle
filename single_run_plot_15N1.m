% % 加载数据
% load('15N.mat');
% N_15Ntime = -1 * data(:,1); % 时间 (Ma)
% N_15Norg = data(:,2); % δ^15N (‰) 原始数据
% N_15Nbulk = data(:,3); % δ^15N (‰) 批量数据
% 
% valid_idx = ~isnan(N_15Ntime) & ~(isnan(N_15Norg) & isnan(N_15Nbulk)); % 保留 org 或 bulk 有数据的点
% N_15Ntime = N_15Ntime(valid_idx);
% N_15Ncombined = [N_15Norg(valid_idx), N_15Nbulk(valid_idx)];
% 
% % 设置 150 Ma 分箱
% bin_size = 100;
% bin_edges = min(N_15Ntime):bin_size:max(N_15Ntime);
% num_bins = length(bin_edges) - 1;
% 
% % 初始化存储数据的数组
% means_combined = nan(num_bins, 1);
% stds_combined = nan(num_bins, 1);
% bin_centers = zeros(num_bins, 1);
% 
% % **数据分箱**
% for i = 1:num_bins
%     % 找到属于当前 bin 的所有数据点
%     in_bin = (N_15Ntime >= bin_edges(i)) & (N_15Ntime < bin_edges(i+1));
%     
%     if sum(in_bin) > 0
%         bin_values = N_15Ncombined(in_bin, :);  % 提取当前 bin 内的 org 和 bulk 数据
%         bin_values = bin_values(:);  % 转换为一维向量（包含 org 和 bulk）
%         bin_values = bin_values(~isnan(bin_values));  % 去掉 NaN
%         
%         if length(bin_values) > 1  % 确保至少有两个数据点
%             means_combined(i) = mean(bin_values);
%             stds_combined(i) = std(bin_values);
%         else
%             means_combined(i) = mean(bin_values);
%             stds_combined(i) = 0;  % 只有一个数据点时，标准差设为 0
%         end
%     end
%     
%     % 计算 bin 中心点（用于 X 轴）
%     bin_centers(i) = (bin_edges(i) + bin_edges(i+1)) / 2;
% end
% 
% 
% % 移除无数据的 bin
% valid_bins = ~isnan(means_combined);
% bin_centers = bin_centers(valid_bins);
% means_combined = means_combined(valid_bins);
% stds_combined = stds_combined(valid_bins);
% 
% % **绘制矩形框**
% figure;
% subplot(1, 2, 1);
% hold on;
% 
% bar_width = 100; % 调整矩形宽度
% line_width = 1;  % 调整线条粗细
% 
% for i = 1:length(bin_centers)
%     % **计算顶部和底部横线坐标**
%     x_left = bin_centers(i) - bar_width / 2;
%     x_right = bin_centers(i) + bar_width / 2;
%     y_top = means_combined(i) + stds_combined(i);
%     y_bottom = means_combined(i) - stds_combined(i);
%     
%     % **绘制矩形框**
%     plot([x_left, x_right], [y_top, y_top], 'k', 'LineWidth', line_width); % 顶部横线
%     plot([x_left, x_right], [y_bottom, y_bottom], 'k', 'LineWidth', line_width); % 底部横线
%     plot([x_left, x_left], [y_bottom, y_top], 'k', 'LineWidth', line_width); % 左侧竖线
%     plot([x_right, x_right], [y_bottom, y_top], 'k', 'LineWidth', line_width); % 右侧竖线
% 
%     % **均值横线**
%     plot([x_left, x_right], [means_combined(i), means_combined(i)], 'k', 'LineWidth', line_width);
% end
load('15N.mat'); % 你的15N背景数据

% 提取时间和δ15N
time_original = data(:,1);
N_15Norg = data(:,2);
N_15Nbulk = data(:,3);

% 筛选：只要org或bulk有一个不是NaN就保留
valid_idx = ~(isnan(N_15Norg) & isnan(N_15Nbulk));
time_valid = time_original(valid_idx);
N_15Norg_valid = N_15Norg(valid_idx);
N_15Nbulk_valid = N_15Nbulk(valid_idx);

% 反转时间（古到今）
N_15Ntime = -1 * time_valid;
N_15Ncombined = [N_15Norg_valid, N_15Nbulk_valid];

%% 分箱统计（每100Ma）
bin_size = 100;
time_min = floor(min(N_15Ntime)/bin_size)*bin_size;
time_max = ceil(max(N_15Ntime)/bin_size)*bin_size;
bin_edges = time_min:bin_size:time_max;
num_bins = length(bin_edges) - 1;

means_combined = nan(num_bins, 1);
stds_combined = nan(num_bins, 1);
bin_centers = zeros(num_bins, 1);

for i = 1:num_bins
    in_bin = (N_15Ntime >= bin_edges(i)) & (N_15Ntime < bin_edges(i+1));
    if sum(in_bin) > 0
        bin_values = N_15Ncombined(in_bin, :);
        bin_values = bin_values(:);
        bin_values = bin_values(~isnan(bin_values));
        if length(bin_values) > 1
            means_combined(i) = mean(bin_values);
            stds_combined(i) = std(bin_values);
        else
            means_combined(i) = mean(bin_values);
            stds_combined(i) = 0;
        end
    end
    bin_centers(i) = (bin_edges(i) + bin_edges(i+1))/2;
end

% 移除无数据bin
valid_bins = ~isnan(means_combined);
bin_centers = bin_centers(valid_bins);
means_combined = means_combined(valid_bins);
stds_combined = stds_combined(valid_bins);

%% 特殊处理2800–2700 Ma区间的数据
special_idx = bin_centers >= -2800 & bin_centers < -2700;

means_combined_special = means_combined;
stds_combined_special = stds_combined;

means_combined_special(special_idx) = means_combined_special(special_idx) / 10;
stds_combined_special(special_idx) = stds_combined_special(special_idx) / 10;

%% 绘制图形
figure;
subplot(1, 2, 1);
hold on;

% 注意：这里绘制的矩形宽度是50 Ma
bar_width = 50;
line_width = 1;

for i = 1:length(bin_centers)
    x_left = bin_centers(i) - bar_width/2;
    x_right = bin_centers(i) + bar_width/2;
    y_top = means_combined_special(i) + stds_combined_special(i);
    y_bottom = means_combined_special(i) - stds_combined_special(i);

    % 检查是否是特殊处理区域
    if special_idx(i)
        box_color = [1 0 0]; % 红色
    else
        box_color = [0 0 0]; % 黑色
    end

    % 绘制矩形框
    plot([x_left, x_right], [y_top, y_top], 'Color', box_color, 'LineWidth', line_width);
    plot([x_left, x_right], [y_bottom, y_bottom], 'Color', box_color, 'LineWidth', line_width);
    plot([x_left, x_left], [y_bottom, y_top], 'Color', box_color, 'LineWidth', line_width);
    plot([x_right, x_right], [y_bottom, y_top], 'Color', box_color, 'LineWidth', line_width);
    plot([x_left, x_right], [means_combined_special(i), means_combined_special(i)], 'Color', box_color, 'LineWidth', line_width);
end

% **叠加模拟数据**
plot(state.time/10e5, state.N_15N, 'r', 'DisplayName', 'P');

hold off;
box on;
xlim([-4500 0]);
xlabel('时间 (Ma)');
ylabel('δ^{15}N (‰)');
grid on;

% 绘制 D 图

subplot(1, 2, 2); % 第二行
hold on; % 保持图像
plot(state.time/10e5, state.N_total, 'r', 'DisplayName', 'P');

hold off;

xlabel('Time');
ylabel('N_total');

grid on;