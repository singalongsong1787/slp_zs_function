function plot_multi_erp_comparison(erp_list1, erp_list2, range, color_list, ...
                        name_list1, name_list2, title_name, save_path)
% plot_multi_erp
% ----------------
% 在同一张图中绘制两组 ERP
%
% 输入：
%   erp_list1   - cell，ERP 组1（虚线）
%   erp_list2   - cell，ERP 组2（实线）
%   range       - 绘制范围
%   color_list  - cell，颜色
%   name_list1  - cell，组1图例名称
%   name_list2  - cell，组2图例名称
%   title_name  - 图标题
%   save_path   - （可选）保存路径

    N1 = length(erp_list1);
    N2 = length(erp_list2);

    if N1 ~= N2
        error('erp_list1 与 erp_list2 长度必须一致');
    end

    if length(color_list) ~= N1
        error('color_list 长度必须与 erp_list 一致');
    end

    if length(name_list1) ~= N1 || length(name_list2) ~= N2
        error('name_list 长度必须与 erp_list 一致');
    end

    figure('Color','w'); hold on;

    for i = 1:N1
        erp1 = erp_list1{i};
        erp2 = erp_list2{i};
        c    = color_list{i};

        % ===== 组1：虚线 =====
        if ischar(c) || isstring(c)
            plot(erp1(range), ...
                c, ...
                'LineStyle','--', ...
                'LineWidth',1.5, ...
                'DisplayName', name_list1{i});
        else
            plot(erp1(range), ...
                'Color',c, ...
                'LineStyle','--', ...
                'LineWidth',1.5, ...
                'DisplayName', name_list1{i});
        end

        % ===== 组2：实线 =====
        if ischar(c) || isstring(c)
            plot(erp2(range), ...
                c, ...
                'LineStyle','-', ...
                'LineWidth',1.5, ...
                'DisplayName', name_list2{i});
        else
            plot(erp2(range), ...
                'Color',c, ...
                'LineStyle','-', ...
                'LineWidth',1.5, ...
                'DisplayName', name_list2{i});
        end
    end

    legend('Location','best');
    box off;
    grid on;

    xlabel('Time (points)');
    ylabel('Amplitude');
    title(title_name);

    % ================= 保存功能 =================
    if nargin >= 8 && ~isempty(save_path)
        save_dir = fileparts(save_path);
        if ~isempty(save_dir) && ~exist(save_dir, 'dir')
            mkdir(save_dir);
        end
        exportgraphics(gcf, save_path, 'Resolution', 300);
    end
end

