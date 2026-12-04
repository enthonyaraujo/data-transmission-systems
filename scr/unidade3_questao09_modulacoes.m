% Unidade 3 - questao 9: formas de onda ASK, FSK, PSK e QAM
% Exemplo didatico criado para a lista. Nao requer toolbox.
clear; clc; close all;
bits = [1 0 0 1 1 1 0 0];
Tb = 1e-3;
N = 200;
Fs = N/Tb;
t = (0:numel(bits)*N-1)/Fs;
b = repelem(bits,N);
fc = 10000; f0 = 6000; f1 = 14000;
ask = b.*cos(2*pi*fc*t);
f = f0+(f1-f0)*b;
fase = 2*pi*[0 cumsum(f(1:end-1))]/Fs;
fsk = cos(fase);
psk = (2*b-1).*cos(2*pi*fc*t);
% 16-QAM: quatro bits por simbolo, dois por eixo
% Gray 00=-3, 01=-1, 11=+1, 10=+3
grupos = reshape(bits,4,[]).';
niveis = [-3 -1 3 1];
I = niveis(2*grupos(:,1)+grupos(:,2)+1);
Q = niveis(2*grupos(:,3)+grupos(:,4)+1);
I = repelem(I(:).',4*N);
Q = repelem(Q(:).',4*N);
qam = (I.*cos(2*pi*fc*t)-Q.*sin(2*pi*fc*t))/sqrt(10);
figure;
sinais = {b,ask,fsk,psk,qam};
titulos = {'Bits','ASK','FSK','BPSK','16-QAM (quatro bits por simbolo)'};
for k=1:5
    subplot(5,1,k);
    plot(t*1000,sinais{k}); grid on;
    ylabel(titulos{k});
    xlim([0 numel(bits)*Tb*1000]);
end
xlabel('Tempo (ms)');
