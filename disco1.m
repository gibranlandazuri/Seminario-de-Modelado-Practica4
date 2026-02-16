clc; clear; close all

m = 10;      
k = 100;      

theta0 = 0;      
thetadot0 = 2;  
x0 = [theta0; thetadot0];

tspan = [0 10];

[t, x] = ode45(@(t,x) disco2(t,x,m,k), tspan, x0);

theta = x(:,1);
thetadot = x(:,2);

figure
subplot(2,1,1)
plot(t, theta, 'LineWidth', 1.5)
grid on
ylabel('\theta')
xlabel('Tiempo')
title('Disco')

subplot(2,1,2)
plot(t, thetadot, 'LineWidth', 1.5)
grid on
ylabel('\theta y rad/s')
xlabel('Tiempo')
