function appendToExcel(xlsxPath, dataRow, colNames)
% appendToExcel 追加写入 Excel（现代 MATLAB 稳定版）
%
% xlsxPath : Excel 文件路径（string / char）
% dataRow  : 1×N 行数据（cell / numeric / string）
% colNames : 1×N 列标题（仅在文件不存在时写入表头）

    % --- 统一数据格式 ---
    if ~iscell(dataRow)
        dataRow = num2cell(dataRow);
    end

    if nargin >= 3 && isstring(colNames)
        colNames = cellstr(colNames);
    end

    % --- 创建 table ---
    if nargin >=3 && ~isempty(colNames)
        T_new = cell2table(dataRow, 'VariableNames', colNames);
    else
        T_new = cell2table(dataRow);
    end

    % --- 判断文件是否存在 ---
    if ~isfile(xlsxPath)
        % 文件不存在：写入表头 + 数据
        writetable(T_new, xlsxPath);
    else
        % 文件存在：直接追加，不写表头
        writetable(T_new, xlsxPath, 'WriteMode', 'append', 'WriteVariableNames', false);
    end
end
