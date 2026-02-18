function simOut_processed = save_and_cleanup(simOut, simIndex, phase_deg, resultDir)
    try
        % 提取关键结果数据
        resultData = extract_simulation_data(simOut, simIndex, phase_deg);
        
        % 保存到文件
        filename = fullfile(resultDir, sprintf('sim_result_phase_%.1f_deg.mat', phase_deg));
        save(filename, 'resultData');
        
        fprintf('仿真 %d (%.1f°) 结果已保存: %s\n', simIndex, phase_deg, filename);
        
        % 清理内存 - 释放大对象
        if isfield(simOut, 'yout')
            simOut.yout = [];
        end
        if isfield(simOut, 'logsout')
            simOut.logsout = [];
        end
        
    catch ME
        fprintf('保存仿真 %d 结果时出错: %s\n', simIndex, ME.message);
        
        % 保存错误信息
        errorData = struct();
        errorData.simIndex = simIndex;
        errorData.phase_deg = phase_deg;
        errorData.errorMsg = ME.message;
        errorData.timestamp = datetime;
        
        errorFilename = fullfile(resultDir, sprintf('error_phase_%.1f_deg.mat', phase_deg));
        save(errorFilename, 'errorData');
    end
    
    % 返回清理后的simOut（最小化内存占用）
    simOut_processed = simOut;
end