function result = getSubDataByIdx(filePath, subID_col, targetSubID, targetColIdx)
    % GETSUBDATABYIDX 从Excel中根据subID和列编号获取数据
    % 输入:
    %   filePath      - Excel文件的完整路径
    %   targetSubID   - 要查询的受试者ID (如 'SLP001' 或 1)
    %   targetColIdx  - 目标数据所在的列号 (数字，例如 2 代表第二列)
    % 输出:
    %   result        - 对应单元格的结果

    % 1. 检查文件是否存在
    if ~exist(filePath, 'file')
        error('错误: 文件不存在，请检查路径：%s', filePath);
    end

    % 2. 读取表格
    % 使用 preserve 规则确保数据完整性
    opts = detectImportOptions(filePath);
    opts.VariableNamingRule = 'preserve'; 
    T = readtable(filePath, opts);

    % 3. 提取第一列作为 subID 列进行匹配
    % 无论 Excel 第一列标题是什么，这里都取第一列 T{:, 1}
    tableIDs = string(T{:, subID_col}); 
    searchID = string(targetSubID);

    % 4. 查找匹配的行
    rowIdx = find(tableIDs == searchID, 1); % 只取第一个匹配项

    if isempty(rowIdx)
        error('错误: 在第一列中未找到 subID 为 "%s" 的记录。', searchID);
    end

    % 5. 检查列索引是否越界
    numCols = size(T, 2);
    if targetColIdx > numCols || targetColIdx < 1
        error('错误: 指定的列号 %d 越界。该表格共有 %d 列。', targetColIdx, numCols);
    end

    % 6. 根据行号和列号提取数据
    result = T{rowIdx, targetColIdx};

    % 如果结果是 cell 类型（通常是字符串），则提取出内容
    if iscell(result)
        result = result{1};
    end
end

