% Target weights (Ohms)
targets = 100 + (10000-100)*rand(24,24);

tolerance = 10;

[M, N] = size(targets);
R_mat = zeros(M, N);

for i = 1:M
    for j = 1:N
        R_mat(i, j) = ProgramMemristor(targets(i, j), tolerance);
    end
end

% Input voltages
V_in = (0.1)*rand(24,1);

% Crossbar computation
I_out = crossbarVMM(R_mat, V_in);

disp('Output currents (column vector):')
fprintf('%8.4f\n', I_out);

