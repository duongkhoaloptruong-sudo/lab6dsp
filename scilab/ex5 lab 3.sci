clear; clc; close;

// Trục tần số chuẩn hóa omega trên [-pi, pi]
w = linspace(-%pi, %pi, 1000);

// Đáp ứng tần số hệ thống H(w) và phổ tín hiệu ngõ vào X(w)
H = 1 + exp(-%i * w);
X = 1 ./ (1 - 0.5 * exp(-%i * w));

// Phổ tín hiệu ngõ ra Y(w) = H(w) * X(w)
Y = H .* X;

// Phổ biên độ và phổ pha (rad)
mag_Y = abs(Y);
phase_Y = atan(imag(Y), real(Y));

// Vẽ đồ thị phổ của Y(w)
scf(1);
subplot(2, 1, 1);
plot(w, mag_Y, 'b', 'LineWidth', 2);
title('Pho bien do |Y(\omega)|');
xlabel('\omega (rad/mau)');
ylabel('|Y(\omega)|');
xgrid();

subplot(2, 1, 2);
plot(w, phase_Y, 'r', 'LineWidth', 2);
title('Pho pha \angle Y(\omega)');
xlabel('\omega (rad/mau)');
ylabel('Pha (rad)');
xgrid();
