function plot_multi_line(erp_list, range, color_list, name_list, title_name, line_type, save_path)
% plot_multi_erp
% ----------------
% 在同一张图中绘制多种 ERP
%
% 输入：
%   erp_list   - cell，每个元素是一条 ERP
%   range      - 绘制范围
%   color_list - cell，颜色（'r' 或 [R G B]）
%   name_list  - cell，图例名称
%   title_name - 图标题
%   save_path  - （可选）保存路径，如 'D:\figures\erp.png'
%
% 若 save_path 为空或未提供，则不保存

    N = length(erp_list);

    if length(color_list) ~= N
        error('color_list 长度必须与 erp_list 一致');
    end

    if length(name_list) ~= N
        error('name_list 长度必须与 erp_list 一致');
    end

    figure('Color','w'); hold on;

    for i = 1:N

        
        erp = erp_list{i};
        c   = color_list{i};

        if ischar(c) || isstring(c)
            if line_type{i} == 1
                 plot(erp(range), ...
                c, ...
                'LineWidth', 1.5, ...
                'DisplayName', name_list{i});
            else
                plot(erp(range), ...
                c, ...
                'LineStyle', '--', ...
                'LineWidth', 1.5, ...
                'DisplayName', name_list{i});
            end
           
           
        elseif isnumeric(c) && numel(c) == 3
            if line_type{i} == 1
                 plot(erp(range), ...
                'Color', c, ...
                'LineWidth', 1.5, ...
                'DisplayName', name_list{i});
            else
                 plot(erp(range), ...
                c, ...
                'LineStyle', '--', ...
                'LineWidth', 1.5, ...
                'DisplayName', name_list{i});
            end
           
        else
            error('color_list 中的第 %d 个颜色格式不支持', i);
        end
    end

    legend('Location','best');
    box off;
    grid on;

    xlabel('Time (points)');
    ylabel('Amplitude');
    title(title_name);

    % ================= 保存功能 =================
    if nargin >= 6 && ~isempty(save_path)
        % 自动创建文件夹
        save_dir = fileparts(save_path);
        if ~isempty(save_dir) && ~exist(save_dir, 'dir')
            mkdir(save_dir);
        end

        % 推荐的保存方式（MATLAB 新版）
        exportgraphics(gcf, save_path, 'Resolution', 300);
    end
end