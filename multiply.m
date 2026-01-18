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
