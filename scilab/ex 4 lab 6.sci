clear; clc; close;

// Trục tần số chuẩn hóa omega từ -pi đến pi
w = linspace(-%pi, %pi, 1000);

// Đáp ứng tần số H(w) = 1 / (1 + 0.1*e^(-jw) + 0.2*e^(-j2w))
H = 1 ./ (1 + 0.1 * exp(-%i * w) + 0.2 * exp(-%i * 2 * w));

// Tính phổ biên độ và phổ pha (rad)
mag_H = abs(H);
phase_H = atan(imag(H), real(H));

// Vẽ đồ thị
scf(1);
subplot(2, 1, 1);
plot(w, mag_H, 'b', 'LineWidth', 2);
title('Pho bien do |H(\omega)|');
xlabel('\omega (rad/mau)');
ylabel('|H(\omega)|');
xgrid();

subplot(2, 1, 2);
plot(w, phase_H, 'r', 'LineWidth', 2);
title('Pho pha \angle H(\omega)');
xlabel('\omega (rad/mau)');
ylabel('Pha (rad)');
xgrid();
