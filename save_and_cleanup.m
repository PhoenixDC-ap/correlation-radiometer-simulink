function simOut_processed = save_and_cleanup(simOut, simIndex, phase_deg, resultDir)
    % 确保目标目录存在
    if ~exist(resultDir, 'dir')
        mkdir(resultDir);
    end

    try
        % 提取仿真结果数据
        resultData = extract_simulation_data(simOut, simIndex, phase_deg);
        
        % 保存到文件
        filename = fullfile(resultDir, sprintf('sim_result_phase_%.1f_deg.mat', phase_deg));
        save(filename, 'resultData');
        
        fprintf('仿真 %d (%.1f°) 结果已保存: %s\n', simIndex, phase_deg, filename);
        
    catch ME
        fprintf('保存仿真 %d 结果时出错: %s\n', simIndex, ME.message);
        
        % 保存错误信息
        if ~exist(resultDir, 'dir')
            mkdir(resultDir);
        end
        errorData = struct();
        errorData.simIndex = simIndex;
        errorData.phase_deg = phase_deg;
        errorData.errorMsg = ME.message;
        errorData.timestamp = datetime;
        
        errorFilename = fullfile(resultDir, sprintf('error_phase_%.1f_deg.mat', phase_deg));
        save(errorFilename, 'errorData');
    end
    
    % === 关键修复：不构造新对象，而是清空原对象的重量级字段后返回 ===
    % 这样既释放内存，又 100% 兼容所有版本
    simOut_processed = simOut;   % 直接使用原对象
    
    % 清空所有已知的大体积字段（可以根据你的模型增加字段名）
    flds = {'yout', 'logsout', 'dsout'};
    for idx = 1:length(flds)
        fld = flds{idx};
        if isprop(simOut_processed, fld) || isfield(simOut_processed, fld)
            simOut_processed.(fld) = [];
        end
    end
end