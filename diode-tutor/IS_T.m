function IS = IS_T(IS0, T, T0, Eg, n)
% SPICE temperature scaling of saturation current.
%   IS(T) = IS0 * (T/T0)^(3/n) * exp(Eg*q/(n*k_B) * (1/T0 - 1/T))   (n = ideality factor, default 1)
    if nargin < 5, n = 1; end
    k_B = 1.38e-23; q = 1.602e-19;
    % SPICE: IS(T) = IS0 * (T/T0)^(XTI/n) * exp(Eg*q/(n*k_B) * (1/T0 - 1/T)),  XTI = 3.
    % The ideality factor n divides both terms; leaving it out overstates the leakage
    % rise by ~100x over 27 -> 125 C for the 1N4148 (n = 1.75).
    IS = IS0 .* (T./T0).^(3./n) .* exp(Eg.*q./(n.*k_B) .* (1/T0 - 1./T));
end

% ─────────────────────────────────────────────────────────────────────────────
