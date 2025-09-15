close all
clear all
sim_time = 220;
fs = 24;  %co chu
set(0, 'DefaultAxesFontSize', fs) %font

x1=[-12 12 12 -10 -10 10 10 -8 -8 8 8 -6 -6];
y1=[12 12 -12 -12 10 10 -10 -10 8 8 -8 -8 0];

k_x=10;
k_z=5;
k_e=2;
sigma_x=80;
sigma_z=30;
sigma_e=20;

ax=1;
ay=1;
az=1;
bx=1;
by=1;
bz=1;
V=1;
gamma=0.05;
sim labirint_observe;
%--------------------------------------------------%
figure;
set(gcf, 'Position', [150 200 1500 500]);

subplot(1,2,1);
hold on;
grid on;
axis([0 sim_time 2 5]);
plot(ans.psi.time, ans.psi.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$\psi,\hat{\psi}, rad$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$\psi$','$\hat{\psi}$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;

subplot(1,2,2);
hold on;
grid on;
axis([0 sim_time+20 0 7]);
plot(ans.theta.time, ans.theta.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$\theta,\hat{\theta}, rad$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$\theta$','$\hat{\theta}$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;
%------------------------------------------------------------------
figure;
set(gcf, 'Position', [150 200 1500 500]);

subplot(1,2,1);
hold on;
grid on;
axis([0 sim_time -15 20]);
plot(ans.x.time, ans.x.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$x,\hat{x}, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$x$','$\hat{x}$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;

subplot(1,2,2);
hold on;
grid on;
axis([0 sim_time -15 15]);
plot(ans.y.time, ans.y.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$y,\hat{y}, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$y$','$\hat{y}$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;