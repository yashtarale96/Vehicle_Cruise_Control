% Disturbance force (simulating a hill)
theta = 5 * pi / 180;         % 5-degree slope
g = 9.81;
Fd = m * g * sin(theta);      % disturbance force

for i = 2:length(t)
    e = v_ref - v(i-1);
    e_int = e_int + e * dt;
    e_der = (e - e_prev) / dt;
    u = Kp * e + Ki * e_int + Kd * e_der;
    a = (u - b*v(i-1) - Fd) / m;
    v(i) = v(i-1) + a * dt;
    e_prev = e;
end

plot(t, v), grid on
title('Cruise Control with Road Slope Disturbance')
