%% 生成所有符合条件的subject_id列表
% 1. 生成xx部分（08-39，排除09，格式为两位数字符串）
xx_nums = [17:39];  % 数值：8（对应08）、10-39（排除9）
xx_strs = arrayfun(@(x) sprintf('%02d', x), xx_nums, 'UniformOutput', false);  % 转换为两位数字符串：'08','10',...,'39'

% 2. 定义yyy部分
yyy_list = {'up', 'down'};
% yyy_list = {'base'};
% 3. 组合生成所有subject_id
subject_ids = {};
for i = 1:length(xx_strs)
    for j = 1:length(yyy_list)
        subject_id = sprintf('SLP0%s_%s', xx_strs{i}, yyy_list{j});
        subject_ids{end+1} = subject_id;
    end
end


% 定义被试范围: SLP008至SLP038，排除SLP009
start_num = 8;
end_num = 39;
exclude_num = [9, 10];
for num = start_num:end_num


    % 跳过需要排除的被试
    if ismember(num, exclude_num)
        continue;
    end
end