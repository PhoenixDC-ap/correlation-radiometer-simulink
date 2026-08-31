clear all
close all

% === System Parameters ===
k = 1.380649e-23;   % Boltzmann constant
Gs = sqrt(2)/2;
fmax = 4*5e7;
fclc = 1.5e7;
Nf = 1*ones(21,1);
T_recv = 365;       % Receiver Noise Temperature [K]
T_ant = 10000;      % Antenna Temperature [K]
T_ref = 290;        % Reference Temperature [K]
gain_lna = 1e7;    % LNA Gain (linear)

fc = 4e7;           % Center frequency [Hz]


phase_shift = 0;    % will be overwritten

% Phase sweep

% 2. 定义相位扫描范围
temp = (16500:500:20000);
numSims = length(temp);
phase_shift_values = [0,45,135,225,315] * pi / 180;
% Result directory
resultDir = fullfile(pwd, 'simulation_results_225');
if ~exist(resultDir, 'dir')
    mkdir(resultDir);
end

% Open model
modelName = 'temp_swap';
open_system(modelName);

% Start parallel pool (adjust as needed)
numWorkers = 8;
if isempty(gcp('nocreate'))
    parpool(numWorkers);
end

% ---- Attached files for workers (postSimFcn dependencies) ----
% Both .m files must exist in the current folder
filesToAttach = {which('save_and_cleanup'), which('extract_simulation_data')};

% Configure simulation inputs
simIn(1:numSims) = Simulink.SimulationInput(modelName);

parfor i = 1:numSims
    current_phase = phase_shift_values(4);
    T_ant=temp(i);
    % Set model parameters
    simIn(i) = simIn(i).setVariable('phase_shift', current_phase);
    simIn(i) = simIn(i).setModelParameter('SaveOutput', 'on');
    simIn(i) = simIn(i).setModelParameter('SaveFormat', 'Dataset');
    
    % Set system parameters
    simIn(i) = simIn(i).setVariable('fmax', fmax);
    simIn(i) = simIn(i).setVariable('k', k);
    simIn(i) = simIn(i).setVariable('fc', fc);
    simIn(i) = simIn(i).setVariable('fclc', fclc);
    simIn(i) = simIn(i).setVariable('T_recv', T_recv);
    simIn(i) = simIn(i).setVariable('T_ant', T_ant);
    simIn(i) = simIn(i).setVariable('T_ref', T_ref);
    simIn(i) = simIn(i).setVariable('gain_lna', gain_lna);

    
    % Post-simulation callback: save data and release memory
    simIn(i) = simIn(i).setPostSimFcn(...
        @(simOut) save_and_cleanup(simOut, i, temp(i), resultDir));
    
    fprintf('配置仿真 %d: T_ant = %.1f°\n', i, temp(i));
end

fprintf('开始并行仿真...\n');

% --- parsim call (removed unsupported 'ReturnWorkspaceOutputs') ---
simOut = parsim(simIn, ...
    'ShowProgress', 'on', ...
    'StopOnError', 'on', ...
    'ShowSimulationManager', 'on', ...
    'AttachedFiles', filesToAttach);   % 将函数文件发送给 worker

% (Optional) Clear the simOut array from main process to release memory
% simOut = [];   % Uncomment if you don’t need the array after this point

% Save configuration info
configInfo = struct();
configInfo.PhaseValues = temp;
configInfo.numSims = numSims;
configInfo.simulationDate = datetime;
save(fullfile(resultDir, 'simulation_config.mat'), 'configInfo');

fprintf('所有仿真完成！结果保存在 %s 目录中\n', resultDir);