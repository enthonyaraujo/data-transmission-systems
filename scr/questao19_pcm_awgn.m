% QUESTAO 19 - PCM com lei mu e transmissao polar em canal AWGN
% ENTHONY ARAUJO DE OLIVEIRA
% DOUGLAS PATRICK CARDOZO FREITAS 
% FRANCISCO VINÍCIUS DE BRITO ALENCAR
% Uma amostra do canal corresponde a UM bit, conforme o enunciado.
clear; clc; close all;
rng(2026);                         % resultados reproduziveis
nomeAudio = 'audio.wav';
if ~isfile(nomeAudio)
    error('Coloque audio.wav na pasta atual antes de executar.');
end

% 1) Leitura, conversao para mono e normalizacao
[x, Fs] = audioread(nomeAudio);
if size(x, 2) > 1
    x = mean(x, 2);                 % canais estereo -> mono
end
x = double(x(:));
if isempty(x) || max(abs(x)) == 0
    error('O arquivo esta vazio ou contem apenas silencio.');
end
Nmax = min(numel(x), round(3 * Fs)); % primeiros 3 s do audio
x = x(1:Nmax);
x = x / max(abs(x));                % faixa [-1, +1]

% 2) Compressao pela lei mu
mu = 255;
y = sign(x) .* log(1 + mu * abs(x)) / log(1 + mu);

% 3) Quantizacao uniforme de 8 bits APOS compressao
nBits = 8;
L = 2^nBits;
indices = floor((y + 1) * L / 2);
indices = min(max(indices, 0), L - 1); % protege os extremos
centros = -1 + (double(indices) + 0.5) * (2 / L);

% 4) Codificacao binaria e mapeamento polar (+1 / -1 V)
palavras = dec2bin(indices, nBits);  % matriz N x 8
bitsTx = reshape(palavras.' - '0', [], 1);
sTx = 2 * bitsTx - 1;               % bit 0 -> -1, bit 1 -> +1 V
potenciaTx = mean(sTx.^2);           % exatamente 1 para +/- 1

% 5) Canal AWGN, detector por limiar zero e calculo da BER
SNRdB = 0:15;
BER = zeros(size(SNRdB));
BERteorica = zeros(size(SNRdB));
xRec10dB = [];

for k = 1:numel(SNRdB)
    snrLinear = 10^(SNRdB(k) / 10);
    varRuido = potenciaTx / snrLinear;
    r = sTx + sqrt(varRuido) * randn(size(sTx));
    bitsRx = double(r >= 0);

    % Contagem de erros bit a bit
    erros = sum(bitsRx ~= bitsTx);
    BER(k) = erros / numel(bitsTx);
    BERteorica(k) = 0.5 * erfc(sqrt(snrLinear / 2));

    % 6) Decodificador PCM e expansor da lei mu (exemplo: 10 dB)
    if SNRdB(k) == 10
        matrizBits = reshape(bitsRx, nBits, []).';
        pesos = (2.^(nBits-1:-1:0)).';
        indicesRx = matrizBits * pesos;
        yRec = -1 + (indicesRx + 0.5) * (2 / L);
        xRec10dB = sign(yRec) .* ...
            ((1 + mu).^abs(yRec) - 1) / mu;
    end
end

% 7) Tabela de resultados
fprintf('SNR (dB)   BER medida     BER teorica\n');
for k = 1:numel(SNRdB)
    fprintf('%3d       %.7e    %.7e\n', ...
        SNRdB(k), BER(k), BERteorica(k));
end
fprintf('Bits transmitidos por SNR: %d\n', numel(bitsTx));

% 8) Grafico BER x SNR (semilogaritmico)
figure;
semilogy(SNRdB, BERteorica, '-', 'LineWidth', 1.6);
hold on;
validos = BER > 0;
semilogy(SNRdB(validos), BER(validos), 'o', ...
    'LineWidth', 1.2, 'MarkerSize', 5);
grid on;
xlabel('SNR por simbolo (dB)');
ylabel('Taxa de erro de bit (BER)');
title('PCM 8 bits, lei \mu, polar e canal AWGN');
legend('Teoria (limiar zero)', 'Simulacao (BER > 0)', ...
    'Location', 'southwest');
% BER=0 significa que nenhum erro foi observado na amostra finita.

% 9) Comparacao entre forma de onda original e reconstrucao
Nshow = min(numel(x), max(1, round(0.03 * Fs)));
t = (0:Nshow-1)' / Fs;
figure;
plot(t, x(1:Nshow), 'LineWidth', 1.0);
hold on;
plot(t, xRec10dB(1:Nshow), 'LineWidth', 1.0);
grid on;
xlabel('Tempo (s)'); ylabel('Amplitude normalizada');
title('Original x reconstruido em SNR = 10 dB');
legend('Original', 'Reconstruido', 'Location', 'best');

% 10) Exporta reconstrucao para escuta
xRec10dB = min(max(xRec10dB, -1), 1);
audiowrite('audio_pcm_recuperado_10dB.wav', xRec10dB, Fs);
MSE10 = mean((x - xRec10dB).^2);
fprintf('MSE audio reconstruido a 10 dB: %.8g\n', MSE10);
