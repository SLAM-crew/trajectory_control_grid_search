close all
clear all
sim_time = 220;
fs = 24;  %co chu
set(0, 'DefaultAxesFontSize', fs) %font
% A given trajectory
x1=[-12 12 12 -10 -10 10 10 -8 -8 8 8 -6 -6];
y1=[12 12 -12 -12 10 10 -10 -10 8 8 -8 -8 0];
% robot
x2=[-14 -12 -14 -14];
y2=[14 13 12 14];
% mayak
x3=[-1/2 1/2 1/2 -1/2 -1/2];
y3=[1/2 1/2 -1/2 -1/2 1/2];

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

sim labirint;
%--------------------------------------------------%
figure;
set(gcf, 'Position', [150 200 650 500]);

subplot(1,1,1);
hold on;
grid on;
axis([-15 15 -15 15]);
plot(x1,y1,'-b',x2,y2,'-r',x3,y3,'-k','LineWidth', 2);
xlabel('$x, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$y, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
hold off;
%--------------------------------------------------%
figure;
set(gcf, 'Position', [150 200 650 500]);

subplot(1,1,1);
hold on;
grid on;
axis([-15 20 -15 20]);
plot(ans.x_hat.signals.values, ans.y_hat.signals.values,'-r',x1,y1,'--b','LineWidth', 3);
xlabel('$x, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$y, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('Траектория робота','Заданная траектория');
set(legend,'Interpreter', 'latex', 'FontSize', fs-10);
hold off;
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
ylabel('$\theta, \hat{\theta}, rad$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$\theta$','$\hat{\theta}$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;
%------------------------------------------------------------------
figure;
set(gcf, 'Position', [150 200 1500 500]);

subplot(1,2,1);
hold on;
grid on;
axis([0 sim_time -0.5 1.5]);
plot(ans.denta_v.time, ans.denta_v.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$\Delta v, m/s$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$\Delta v$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;

subplot(1,2,2);
hold on;
grid on;
axis([0 sim_time -3 1]);
plot(ans.e.time, ans.e.signals.values, 'LineWidth', 2);
xlabel('$t, c$', 'FontSize', fs+6, 'Interpreter', 'latex');
ylabel('$e, m$', 'FontSize', fs+6, 'Interpreter', 'latex');
legend('$e$');
set(legend,'Interpreter', 'latex', 'FontSize', fs);
hold off;