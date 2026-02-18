matlab
clear all
close all

% === System Parameters ===
k = 1.380649e-23;   % Boltzmann constant
Gs = sqrt(2)/2;
fmax = 4*5e7;
fclc = 1e7;
Nf = 1*ones(21,1);
T_recv = 365;       % Receiver Noise Temperature [K]
%  T_ant = 6000;        % Antenna Temperature [K]
T_ref = 290;        % Antenna Temperature [K]
gain_lna = 1000;      % LNA Gain (linear)

% 1. 定义系统参数
fc = 4e7;           % 中心频率 [Hz]
B = 1e7;            % 带宽 [Hz]
f_lower = fc - B/2; % 带宽下限频率
f_upper = fc + B/2; % 带宽上限频率
Z0 = 50;            % 参考阻抗 [Ohm]
phase_shift=0;
% 2. 定义相位扫描范围
temp = (500:500:20000);
numSims = length(temp);
phase_shift_values = [0,45,135,225,315] * pi / 180;

% 3. 创建结果目录
resultDir = './simulation_results_0';
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% 4. 打开模型
modelName = 'temp_swap';
open_system(modelName);
numWorkers = 10;  % 限制为4个并行工作进程
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end
% 5. 配置并行仿真输入
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    % 设置当前相位值
    current_phase = phase_shift_values(1);
    T_ant=temp(i);
    % 配置仿真输入
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % 设置系统参数
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);
    simIn(i) = simIn(i).setVariable('B', B);
    simIn(i) = simIn(i).setVariable('f_lower', f_lower);
    simIn(i) = simIn(i).setVariable('f_upper', f_upper);
    
    % 设置后处理函数 - 关键：实时保存并清理
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: temp = %.1f°\n', i, temp(i));
end

% 6. 执行并行仿真
fprintf('开始并行仿真...\n');
simOut = parsim(simIn, 'ShowProgress', 'on', 'StopOnError', 'off', ...
    'ShowSimulationManager', 'on');

% 7. 保存仿真配置信息
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);


% 3. 创建结果目录
resultDir = './simulation_results_45';
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% 4. 打开模型
modelName = 'temp_swap';
open_system(modelName);
numWorkers = 10;  % 限制为4个并行工作进程
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end
% 5. 配置并行仿真输入
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    % 设置当前相位值
    current_phase = phase_shift_values(2);
    T_ant=temp(i);
    % 配置仿真输入
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % 设置系统参数
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);
    simIn(i) = simIn(i).setVariable('B', B);
    simIn(i) = simIn(i).setVariable('f_lower', f_lower);
    simIn(i) = simIn(i).setVariable('f_upper', f_upper);
    
    % 设置后处理函数 - 关键：实时保存并清理
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: temp = %.1f°\n', i, temp(i));
end

% 6. 执行并行仿真
fprintf('开始并行仿真...\n');
simOut = parsim(simIn, 'ShowProgress', 'on', 'StopOnError', 'off', ...
    'ShowSimulationManager', 'on');

% 7. 保存仿真配置信息
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);
% 3. 创建结果目录
resultDir = './simulation_results_135';
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% 4. 打开模型
modelName = 'temp_swap';
open_system(modelName);
numWorkers = 10;  % 限制为4个并行工作进程
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end
% 5. 配置并行仿真输入
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    % 设置当前相位值
    current_phase = phase_shift_values(3);
    T_ant=temp(i);
    % 配置仿真输入
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % 设置系统参数
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);
    simIn(i) = simIn(i).setVariable('B', B);
    simIn(i) = simIn(i).setVariable('f_lower', f_lower);
    simIn(i) = simIn(i).setVariable('f_upper', f_upper);
    
    % 设置后处理函数 - 关键：实时保存并清理
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: temp = %.1f°\n', i, temp(i));
end

% 6. 执行并行仿真
fprintf('开始并行仿真...\n');
simOut = parsim(simIn, 'ShowProgress', 'on', 'StopOnError', 'off', ...
    'ShowSimulationManager', 'on');

% 7. 保存仿真配置信息
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);
% 3. 创建结果目录
resultDir = './simulation_results_225';
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% 4. 打开模型
modelName = 'temp_swap';
open_system(modelName);
numWorkers = 10;  % 限制为4个并行工作进程
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end
% 5. 配置并行仿真输入
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    % 设置当前相位值
    current_phase = phase_shift_values(4);
    T_ant=temp(i);
    % 配置仿真输入
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % 设置系统参数
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);
    simIn(i) = simIn(i).setVariable('B', B);
    simIn(i) = simIn(i).setVariable('f_lower', f_lower);
    simIn(i) = simIn(i).setVariable('f_upper', f_upper);
    
    % 设置后处理函数 - 关键：实时保存并清理
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: temp = %.1f°\n', i, temp(i));
end

% 6. 执行并行仿真
fprintf('开始并行仿真...\n');
simOut = parsim(simIn, 'ShowProgress', 'on', 'StopOnError', 'off', ...
    'ShowSimulationManager', 'on');

% 7. 保存仿真配置信息
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);
% 3. 创建结果目录
resultDir = './simulation_results_315';
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% 4. 打开模型
modelName = 'temp_swap';
open_system(modelName);
numWorkers = 10;  % 限制为4个并行工作进程
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end
% 5. 配置并行仿真输入
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    % 设置当前相位值
    current_phase = phase_shift_values(5);
    T_ant=temp(i);
    % 配置仿真输入
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % 设置系统参数
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);
    simIn(i) = simIn(i).setVariable('B', B);
    simIn(i) = simIn(i).setVariable('f_lower', f_lower);
    simIn(i) = simIn(i).setVariable('f_upper', f_upper);
    
    % 设置后处理函数 - 关键：实时保存并清理
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: temp = %.1f°\n', i, temp(i));
end

% 6. 执行并行仿真
fprintf('开始并行仿真...\n');
simOut = parsim(simIn, 'ShowProgress', 'on', 'StopOnError', 'off', ...
    'ShowSimulationManager', 'on');

% 7. 保存仿真配置信息
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);