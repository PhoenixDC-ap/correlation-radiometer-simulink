function resultData = extract_simulation_data(simOut, simIndex, phase_deg)
    resultData = struct();
    resultData.simIndex = simIndex;
    resultData.I = simOut.In_phase;
    resultData.Q = simOut.Quadrature;
    resultData.Re = simOut.Vout;
    

    
% resultData.Q_det=simOut.Quadrature1;
%    resultData.s1=simOut.s1;
%    resultData.s2=simOut.s2;
end