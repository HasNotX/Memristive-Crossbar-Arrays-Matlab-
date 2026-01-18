function I_out = crossbarVMM(R_mat, V_in)
    % Memristor crossbar Vector–Matrix Multiplication
    % R_mat: M×N resistance matrix (Ohms)
    % V_in:  1×N or N×1 input voltage vector (Volts)
    % I_out: M×1 output current vector (Amps)

    [M, N] = size(R_mat);

    % Ensure column vector
    V_in = V_in(:);

    I_out = zeros(M, 1);

    for row = 1:M
        for col = 1:N
            I_out(row) = I_out(row) + multiply(R_mat(row, col), V_in(col));
        end
    end
end
