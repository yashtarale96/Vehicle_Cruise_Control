% Vehicle parameters
m = 1000;    % kg
b = 50;      % N.s/m

% PID gains
Kp = 500;
Ki = 40;
Kd = 10;

% Simulation settings
dt = 0.01;
t = 0:dt:20;
v = zeros(size(t));
e_prev = 0;
e_int = 0;

% Desired speed
v_ref = 75;

% Maximum throttle force (fuel economy limit)
max_u = 4000;  % N
min_u = 0;     % N (no reverse throttle)

for i = 2:length(t)
    e = v_ref - v(i-1);
    e_int = e_int + e * dt;
    e_der = (e - e_prev) / dt;
    
    u = Kp * e + Ki * e_int + Kd * e_der;
    u = min(max(u, min_u), max_u);  % Saturation (throttle limits)

    a = (u - b * v(i-1)) / m;
    v(i) = v(i-1) + a * dt;
    
    e_prev = e;
end

% Plot results
figure;
plot(t, v, 'b', 'LineWidth', 1.5); grid on;
xlabel('Time (s)');
ylabel('Speed (km/h)');
title('Cruise Control with Limited Acceleration (Fuel Economy Mode)');
