function final_R = ProgramMemristor(target_R, tolerance)
    % Memristor Parameters
    Ron = 100;
    Roff = 10000;
    D = 2e-8;
    uv = 1e-14;
    w0 = D/2;
    p = 5;

    % Joglekar Window Function Handle
    jogfunc = @(width) 1 - (2*width/D - 1).^(2*p);

    % Time Parameters
    t_end = 1;
    dt = 1e-4;
    t = 0:dt:t_end;

    % Pre-allocate arrays
    w = zeros(1, length(t));
    M = zeros(1, length(t));
    v = zeros(1, length(t));
    i = zeros(1, length(t));

    % Initial State (MATLAB starts at index 1)
    w(1) = w0;
    M(1) = Ron*(w(1)/D) + Roff*(1 - w(1)/D);

    for k = 1:(length(t)-1)
        current_R = M(k);
        
        % Control Logic (Pulse Generation)
        if current_R > (target_R + tolerance)
            v(k) = 2.0;  % Lower resistance
        elseif current_R < (target_R - tolerance)
            v(k) = -2.0; % Raise resistance
        else
            v(k) = 0.0;  % Target reached
        end

        i(k) = v(k)/M(k);
        
        % State derivative and update
        dw = (uv * Ron / D) * i(k) * jogfunc(w(k)) * dt;
        w(k+1) = w(k) + dw;

        % Bound state variable [0, D]
        w(k+1) = max(0, min(D, w(k+1)));
        
        M(k+1) = Ron*(w(k+1)/D) + Roff*(1 - w(k+1)/D);
    end
    final_R = M(end);
end