%% Motor Vibration Analysis - MATLAB
clear; clc; close all;

%% --- PARAMETERS ---
Fs = 800;           % Sampling rate (Hz) - match ESP32
N  = 2048;          % Number of samples
motor_rpm =1116;   % Your motor's rated RPM
f_motor = motor_rpm / 60;  % Fundamental frequency in Hz

%% --- ACQUIRE DATA FROM ESP32 ---
port = 'COM7';  % Change to your port (Linux: '/dev/ttyUSB0')
s = serialport(port, 115200);
configureTerminator(s, "LF");

write(s, 'S', 'char');  % Trigger ESP32
data = zeros(N, 3);

for i = 1:N
    line = readline(s);
    if strcmp(strtrim(line), 'END'), break; end
    vals = str2double(split(strtrim(line), ','));
    if numel(vals) == 3
        data(i, :) = vals';
    end
end
clear s;

% Use Z-axis (or whichever is radial to motor shaft)
x = data(:, 3);  % Change index: 1=X, 2=Y, 3=Z
t = (0:N-1) / Fs;

%% --- TIME DOMAIN PLOT ---
figure('Name', 'Vibration Analysis');
subplot(3,1,1);
plot(t, x);
xlabel('Time (s)'); ylabel('Acceleration (m/s²)');
title('Time Domain Signal'); grid on;

%% --- FFT ANALYSIS ---
X = fft(x);
f = (0:N-1) * (Fs/N);
magnitude = abs(X(1:N/2)) / N;
f_half = f(1:N/2);

subplot(3,1,2);
plot(f_half, magnitude);
xlabel('Frequency (Hz)'); ylabel('Amplitude');
title('FFT Spectrum'); grid on;
xlim([0 Fs/2]);

% Mark motor fundamental and harmonics
hold on;
for h = 1:5
    xline(h * f_motor, 'r--', sprintf('%dX: %.1f Hz', h, h*f_motor));
end

%% --- RMS & HEALTH INDICATORS ---
rms_val   = rms(x);
peak_val  = max(abs(x));
crest_fac = peak_val / rms_val;
kurtosis_val = kurtosis(x);

fprintf('\n===== VIBRATION HEALTH REPORT =====\n');
fprintf('RMS Acceleration : %.4f m/s²\n', rms_val);
fprintf('Peak Acceleration: %.4f m/s²\n', peak_val);
fprintf('Crest Factor     : %.2f\n', crest_fac);
fprintf('Kurtosis         : %.2f\n', kurtosis_val);

%% --- FAULT DETECTION THRESHOLDS ---
subplot(3,1,3);
metrics = [rms_val, crest_fac, kurtosis_val];
bar(metrics);
set(gca, 'XTickLabel', {'RMS', 'Crest Factor', 'Kurtosis'});
title('Health Metrics'); grid on;

% Basic fault flags
if rms_val > 1.0
    fprintf('[WARNING] High RMS - possible imbalance or looseness\n');
end
if crest_fac > 6
    fprintf('[WARNING] High Crest Factor - possible bearing fault\n');
end
if kurtosis_val > 4
    fprintf('[WARNING] High Kurtosis - possible impulsive fault (bearing/gear)\n');
end
if rms_val < 0.5 && crest_fac < 3
    fprintf('[OK] Motor appears to be running normally\n');
end