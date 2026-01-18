
function y = memVMM(R_vec, V_vec)
    % One neuron computed by memristors
    % R_vec: 1×N resistances
    % V_vec: 1×N voltages

    y = 0;
    for k = 1:length(R_vec)
        y = y + multiply(R_vec(k), V_vec(k));
    end
end








