clear; clc; close;

// Trục tần số chuẩn hóa omega trên [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// Biến đổi Fourier rời rạc thời gian (DTFT)
// x1(n) = 0.1^n * u(n)  ==>  X1(w) = 1 / (1 - 0.1 * e^(-j*w))
X1 = 1 ./ (1 - 0.1 * exp(-%i * w));
mag_X1 = abs(X1);
phase_X1 = atan(imag(X1), real(X1));

// x2(n) = delta(n) + delta(n-1) + delta(n-2) + delta(n-3)
// ==> X2(w) = 1 + e^(-j*w) + e^(-j*2*w) + e^(-j*3*w)
X2 = 1 + exp(-%i * w) + exp(-%i * 2 * w) + exp(-%i * 3 * w);
mag_X2 = abs(X2);
phase_X2 = atan(imag(X2), real(X2));

// Vẽ phổ của X1(w)
scf(1);
subplot(2, 1, 1);
plot(w, mag_X1, 'b', 'LineWidth', 2);
title('Pho bien do |X1(e^{j\omega})|');
xlabel('\omega (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_X1, 'r', 'LineWidth', 2);
title('Pho pha \angle X1(e^{j\omega})');
xlabel('\omega (rad/mau)');
ylabel('Pha (rad)');
xgrid();

// Vẽ phổ của X2(w)
scf(2);
subplot(2, 1, 1);
plot(w, mag_X2, 'b', 'LineWidth', 2);
title('Pho bien do |X2(e^{j\omega})|');
xlabel('\omega (rad/mau)');
ylabel('Bien do');
xgrid();

subplot(2, 1, 2);
plot(w, phase_X2, 'r', 'LineWidth', 2);
title('Pho pha \angle X2(e^{j\omega})');
xlabel('\omega (rad/mau)');
ylabel('Pha (rad)');
xgrid();
