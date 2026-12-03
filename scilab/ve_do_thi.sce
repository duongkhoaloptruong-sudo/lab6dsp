// ================================================================
// ve_do_thi.sce
// Tao cac hinh PNG cho cac bai 4.1 - 4.11 trong tai lieu LaTeX.
// Yeu cau: Scilab 6.x. Chay file trong thu muc muon luu cac PNG.
// ================================================================
clear; clc;
try
    funcprot(0);
catch
end

function finish_plot(fname)
    xs2png(gcf(), fname);
    close(gcf());
endfunction

function stem_plot(k, y, ttl, fname, xlab, ylab)
    scf();
    plot2d3(k(:), y(:), style=2);
    xtitle(ttl, xlab, ylab);
    xgrid();
    finish_plot(fname);
endfunction

function line_plot(x, y, ttl, fname, xlab, ylab)
    scf();
    plot(x(:), y(:));
    xtitle(ttl, xlab, ylab);
    xgrid();
    finish_plot(fname);
endfunction

// ------------------------- BAI 4.1 -------------------------------
k = -4:4;
ck2 = 4 ./ (%pi^2 * (1 - 4*k.^2).^2);
stem_plot(k, ck2, "4.1 - Pho mat do cong suat |c_k|^2, A=1", ..
          "graph_01.png", "k (F=k/tau)", "|c_k|^2");

// ------------------------- BAI 4.2 -------------------------------
F = linspace(-2, 2, 801);
mag_a = 1 ./ sqrt(1 + 4*%pi^2*F.^2);
phase_a = -atan(2*%pi*F);
mag_b = 2 ./ (1 + 4*%pi^2*F.^2);
phase_b = zeros(F);

line_plot(F, mag_a, "4.2(a) - Pho bien do", "graph_02.png", "F", "|X_a(F)|");
line_plot(F, phase_a, "4.2(a) - Pho pha", "graph_03.png", "F", "Pha (rad)");
line_plot(F, mag_b, "4.2(b) - Pho bien do", "graph_04.png", "F", "|X_a(F)|");
line_plot(F, phase_b, "4.2(b) - Pho pha", "graph_05.png", "F", "Pha (rad)");

// ------------------------- BAI 4.3 -------------------------------
v = linspace(-4, 4, 1201); // v = F*tau
sincv = ones(v);
idx = find(abs(v) > 1d-10);
sincv(idx) = sin(%pi*v(idx)) ./ (%pi*v(idx));
line_plot(v, sincv.^2, "4.3(a) - |X_a(F)|/tau = sinc^2(F*tau)", ..
          "graph_06.png", "F*tau", "|X_a(F)|/tau");

// ------------------------- BAI 4.4 -------------------------------
n = -6:6;
xperiodic = [3 2 1 0 1 2 3 2 1 0 1 2 3];
stem_plot(n, xperiodic, "4.4 - Tin hieu x(n)", "graph_07.png", "n", "x(n)");

// ------------------------- BAI 4.5 -------------------------------
k8 = -3:3;
p8 = [1/16 1/4 1 4 1 1/4 1/16];
stem_plot(k8, p8, "4.5 - Pho mat do cong suat |c_k|^2", ..
          "graph_08.png", "omega = k*pi/4", "|c_k|^2");

// ------------------------- BAI 4.6: HAM VE PHO -------------------
function spectrum_pair(k, mag, ph, ttl, fname)
    scf();
    subplot(1,2,1);
    plot2d3(k(:), mag(:), style=2);
    xtitle(ttl + " - Pho bien do", "k", "|c_k|");
    xgrid();
    subplot(1,2,2);
    nz = find(mag > 1d-10);
    if size(nz, "*") > 0 then
        plot2d3(k(nz)', ph(nz)', style=3);
    end
    xtitle(ttl + " - Pho pha (chi tai he so khac 0)", "k", "Pha (rad)");
    xgrid();
    xs2png(gcf(), fname);
    close(gcf());
endfunction

// 4.4: pho bien do va pha cua he so Fourier
spectrum_pair(0:5, [1.5 2/3 0 1/6 0 2/3], [0 0 0 0 0 0], ..
              "4.4", "graph_17.png");

// 4.6(a)
spectrum_pair(0:5, [0 2 0 0 0 2], [0 5*%pi/6 0 0 0 -5*%pi/6], ..
              "4.6(a)", "graph_18.png");

// 4.6(b)
m = zeros(1,15); p = zeros(1,15);
m([4 6 11 13]) = 0.5;
p(4) = -%pi/2; p(13) = %pi/2;
spectrum_pair(0:14, m, p, "4.6(b)", "graph_19.png");

// 4.6(c)
m = zeros(1,15); p = zeros(1,15);
m([3 8 9 14]) = 0.25;
p([3 14]) = %pi/2; p([8 9]) = -%pi/2;
spectrum_pair(0:14, m, p, "4.6(c)", "graph_20.png");

// 4.6(d)
spectrum_pair(0:4, [0 0.851 0.526 0.526 0.851], ..
              [0 -%pi/2 %pi/2 -%pi/2 %pi/2], "4.6(d)", "graph_21.png");

// 4.6(e)
spectrum_pair(0:5, [0.5 2/3 0 5/6 0 2/3], [0 0 0 %pi 0 0], ..
              "4.6(e)", "graph_22.png");

// 4.6(f)
spectrum_pair(0:5, [0.5 1/3 0 1/6 0 1/3], ..
              [0 -%pi/3 0 0 0 %pi/3], "4.6(f)", "graph_23.png");

// ------------------------- BAI 4.8(b) -----------------------------
// Ve cac vector s_k(n) trong mat phang phuc, voi k=1,...,6.
scf();
for kk = 1:6
    subplot(2,3,kk);
    z = exp(%i*2*%pi/6*kk*(0:5));
    // Cac diem mau tren duong tron don vi; moi diem la dau vector tu goc.
    a = linspace(0, 2*%pi, 361);
    plot(cos(a), sin(a));
    for ii = 1:length(z)
        xpoly([0 real(z(ii))], [0 imag(z(ii))], "lines");
    end
    plot(real(z), imag(z), "ro");
    isoview("on");
    xgrid();
    xtitle(msprintf("k=%d, |tong|=%.0f", kk, abs(sum(z))), "Re", "Im");
end
xs2png(gcf(), "graph_24.png");
close(gcf());

// ------------------------- BAI 4.9(a) ------------------------------
w = linspace(-%pi, %pi, 1001);
X_a = complex(zeros(1, length(w)), zeros(1, length(w)));
for ii = 1:length(w)
    if abs(sin(w(ii)/2)) < 1d-8 then
        X_a(ii) = 6 * exp(-%i*5*w(ii)/2);
    else
        X_a(ii) = exp(-%i*5*w(ii)/2) * sin(3*w(ii))/sin(w(ii)/2);
    end
end
line_plot(w, abs(X_a), "4.9(a) - Pho bien do", "graph_09.png", "omega (rad)", "|X(omega)|");
line_plot(w, atan(imag(X_a), real(X_a)), "4.9(a) - Pho pha", "graph_10.png", "omega (rad)", "Pha (rad)");

// ------------------------- BAI 4.9(f) ------------------------------
XR = 2 + 4*(cos(w) + cos(2*w) + cos(3*w) + cos(4*w));
XI = sin(w) + 2*sin(2*w) + 3*sin(3*w) + 4*sin(4*w);
Xf = XR + %i*XI;
line_plot(w, abs(Xf), "4.9(f) - Pho bien do", "graph_11.png", "omega (rad)", "|X(omega)|");
line_plot(w, atan(XI, XR), "4.9(f) - Pho pha", "graph_12.png", "omega (rad)", "Pha (rad)");

// ------------------------- BAI 4.9(g) ------------------------------
Sg = -(2*sin(w) + 4*sin(2*w));
line_plot(w, abs(Sg), "4.9(g) - Pho bien do", "graph_13.png", "omega (rad)", "|X(omega)|");
phase_g = (%pi/2) * ones(w);
phase_g(find(Sg > 0)) = -%pi/2;
phase_g(find(abs(Sg) < 1d-8)) = %nan;
line_plot(w, phase_g, "4.9(g) - Pho pha", "graph_14.png", "omega (rad)", "Pha (rad)");

// ------------------------- BAI 4.11 -------------------------------
ny = -5:3;
yr = [0.5 0 1 2 1 0 0.5 0 0];
yi = [0 0 -0.5 0 2 0 -2 0 0.5];
stem_plot(ny, yr, "4.11 - Phan thuc cua y(n)", "graph_15.png", "n", "Re{y(n)}");
stem_plot(ny, yi, "4.11 - Phan ao cua y(n)", "graph_16.png", "n", "Im{y(n)}");

disp("Da tao cac do thi PNG. Luu y: cac hinh 4.8(b) duoc luu rieng graph_31_k1.png ... graph_31_k6.png.");
