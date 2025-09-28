% Vehicle parameters
m = 1000;   % mass (kg)
b = 50;     % damping coefficient (N.s/m)
Kp = 500;
Ki = 40;
Kd = 10;

% Simulation settings
dt = 0.01;
t = 0:dt:20;
v = zeros(size(t));    % vehicle speed
e_int = 0;             % integral of error
e_prev = 0;
v_ref = 75;            % desired speed (km/h)

for i = 2:length(t)
    e = v_ref - v(i-1);             % error
    e_int = e_int + e * dt;         % integral
    e_der = (e - e_prev) / dt;      % derivative
    u = Kp * e + Ki * e_int + Kd * e_der;   % PID output
    a = (u - b*v(i-1)) / m;         % acceleration
    v(i) = v(i-1) + a * dt;         % speed update
    e_prev = e;
end

plot(t, v), grid on
xlabel('Time (s)'), ylabel('Speed (km/h)')
title('Cruise Control using PID')
