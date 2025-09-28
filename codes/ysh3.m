v_ref = zeros(size(t));
v_ref(t <= 10) = 60;
v_ref(t > 10) = 90;

for i = 2:length(t)
    e = v_ref(i) - v(i-1);
    e_int = e_int + e * dt;
    e_der = (e - e_prev) / dt;
    u = Kp * e + Ki * e_int + Kd * e_der;
    a = (u - b*v(i-1)) / m;
    v(i) = v(i-1) + a * dt;
    e_prev = e;
end

plot(t, v, t, v_ref, '--'), grid on
legend('Actual Speed', 'Reference Speed')
title('Step Change in Desired Speed')
