function current_out= memFull(R, v)
    % Main script to run the simulation
    target_R = R;
    tolerance = 10;
    
    % Step 1: Program the memristor
    new_mem = ProgramMemristor(target_R, tolerance);
    
    % Step 2: Perform multiplication
    Vin = v;
    current_out = multiply(new_mem, Vin);
    
    fprintf('Programmed Resistance: %.2f Ohms\n', new_mem);
    fprintf('Output Current: %e Amps\n', current_out);
end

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
        dw = (uv * Ron / D^2) * i(k) * jogfunc(w(k)) * dt;
        w(k+1) = w(k) + dw;

        % Bound state variable [0, D]
        w(k+1) = max(0, min(D, w(k+1)));
        
        M(k+1) = Ron*(w(k+1)/D) + Roff*(1 - w(k+1)/D);
    end
    final_R = M(end);
end

function current_val = multiply(memris, Vin)
    % Memristor Params
    Ron = 100; Roff = 10000; D = 2e-8; uv = 1e-14;
    dt = 1e-4; p = 5;
    jogfunc = @(width) 1 - (2*width/D - 1).^(2*p);

    % Map resistance back to state variable w
    w_initial = D * (Roff - memris) / (Roff - Ron);
    M_initial = memris;
    
    Vth = 0.1;

    % Logic for the first step (as per original return logic)
    vk = Vin;
    ik = vk / M_initial;

    % Note: In Python, you returned i[k] inside the loop immediately.
    % This calculates the current for the given resistance.
    current_val = ik;
end