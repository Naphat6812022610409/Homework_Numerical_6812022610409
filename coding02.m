clc;
clear;

R = 200;
L = 5;
C = 10^-4;

h = 0.01;
t = 0:h:0.1;

i = zeros(size(t));
q = zeros(size(t));

i(1) = 0;
q(1) = 1;

for k = 1:length(t)-1

    didt = -(R/L)*i(k) - (1/(L*C))*q(k);
    dqdt = i(k);

    i(k+1) = i(k) + h*didt;
    q(k+1) = q(k) + h*dqdt;

end

fprintf('     t          i(t)          q(t)\n');

for k = 1:length(t)
    fprintf('%8.2f %13.5f %13.5f\n', ...
        t(k), i(k), q(k));
end


figure;

subplot(2,1,1);
plot(t,i,'-o','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Current i (A)');
title('Current vs Time');

subplot(2,1,2);
plot(t,q,'-o','LineWidth',1.5);
grid on;
xlabel('Time (s)');
ylabel('Charge q (C)');
title('Charge vs Time');

