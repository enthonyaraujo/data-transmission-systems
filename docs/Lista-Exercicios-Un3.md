# Lista de exercícios — Unidade 3

Universidade Federal Rural do Semi-Árido (UFERSA) — STD — Professor Francisco Segundo.

> Transcrição do PDF ExercicioDeAcompanhamento6_2026_2-1.pdf. A numeração original foi mantida: o número 10 aparece duas vezes; as duas questões são diferentes. Os diagramas foram substituídos por descrições e tabelas em Markdown. As resoluções teóricas serão desenvolvidas posteriormente; o código da questão 9 está disponível como apoio.

**Notação adotada nas resoluções:** $n=\log_2 M$ é a quantidade de bits por símbolo, de modo que $R_b=nR_s$ e $E_s=nE_b$. As expressões fornecidas nos enunciados são mantidas.

## Questão 1

De acordo com o diagrama de constelação abaixo, responda:

O desenho contém 16 pontos igualmente espaçados em um círculo, com os eixos indicando 0°, 90°, 180° e 270°. Os pontos estão nas posições angulares $k\times22{,}5^\circ$, para $k=0,\ldots,15$. O raio não é especificado.

a) Qual tipo de modulação está representada?

b) Quantos símbolos são representados?

c) Quantos bits por símbolo são utilizados?

d) Qual a taxa de bits sabendo que a taxa de símbolo é de 10.000 bauds?

e) A modulação 16-QAM é mais ou menos susceptível ao ruído que esta modulação?

## Questão 2

Considere um sistema de comunicação em banda passante que transmite símbolos M-QAM a uma taxa de símbolo de 5 Mbaud sobre um canal gaussiano com $E_b/N_0=27{,}5\,\mathrm{dB}$. Deseja-se que a probabilidade média de erro de símbolo deste sistema seja $P_e\leq10^{-6}$.

a) Qual será a máxima taxa de transmissão em bits/segundo que pode ser atingida?

b) Se quisermos aumentar a taxa de transmissão em 5 Mbps, qual terá que ser a relação sinal-ruído ($E_b/N_0$) sem alterar os valores de taxa de símbolos e probabilidade de erro de símbolos?

## Questão 3

Deseja-se projetar um sistema que seja capaz de transmitir 7500 bps através de um canal AWGN com $N_0=10^{-8}\,\mathrm{W/Hz}$. A taxa de erro de bits deve ser $BER\leq10^{-5}$. Deseja-se que o sistema seja o mais eficiente possível tanto em potência quanto espectralmente.

a) Determine o diagrama de espaço de sinal a ser utilizado considerando que o canal de comunicação é passa-baixa com 1 kHz de largura de banda.

b) Repita o item (a) supondo um canal passa-faixa com 1 kHz de largura de banda.

c) Compare a eficiência de potência e a eficiência espectral em (a) e (b). Comente.

## Questão 4

Você precisa transmitir um sinal FSK com $f_1=500\,\mathrm{kHz}$ e $f_0=380\,\mathrm{kHz}$ com taxa de transmissão de 10 kbps. Quanto de largura de banda é necessário para transmissão?

## Questão 5

Precisamos transmitir $2{,}08\times10^6$ bps com $P_b\leq10^{-6}$. Considera-se três esquemas:

a) Binário.

b) 16-ASK.

c) 16-PSK.

O ruído do canal possui DEP igual a $10^{-8}$. A DEP é igual a $N_0/2$. Considere o filtro de transmissão com fator roll-off igual a 1. Determine a largura de banda de transmissão e a potência do sinal requerida na entrada do receptor em cada caso.

## Questão 6

Um padrão de comunicação Bluetooth utiliza uma modulação 16-PSK para atingir sua taxa máxima de transferência de dados, 3 Mbps. Considere essa taxa de transferência de bits e responda:

a) Qual parâmetro da portadora é modulado?

b) Quantos símbolos possui a constelação 16-PSK?

c) Quantos bits são transmitidos em cada símbolo?

d) Qual é a taxa de transferência de símbolos?

e) Desenhe a constelação da modulação 16-PSK. Considere o raio da constelação unitário e mapeamento Gray das sequências de bit da constelação.

f) Usando a sua constelação do item (e), para um sinal recebido $y=0{,}8623-0{,}5064i$, qual será o símbolo estimado pelo receptor? Qual a sequência de bits correspondente?

## Questão 7

Um sistema a transmitir 100 kbits/s através de um canal AWGN usando modulação MPSK detectada coerentemente requer uma probabilidade de bit errado $P_b=10^{-3}$. A largura de banda do sistema é 50 kHz e o filtro tem um fator de roll-off unitário. Para a atribuição de símbolos a bits usa-se o código de Gray.

a) Qual é a relação $E_s/N_0$ necessária para garantir a probabilidade $P_b$ especificada?

b) E qual é a relação $E_b/N_0$ necessária?

## Questão 10 — modelos de equipamentos 2-PAM e 4-PAM (numeração original)

Um serviço de comunicação de dados via cabo pode ser oferecido usando dois modelos de equipamentos. O modelo A utiliza modulação 2-PAM, enquanto o modelo B utiliza modulação 4-PAM. O cabo utilizado para conectar o transmissor ao receptor apresenta uma atenuação de 6 dB/km e nas condições onde é instalado o ruído AWGN possui $N_0=10^{-9}\,\mathrm{W/Hz}$. Os equipamentos transmitem uma taxa de bits $R_b=1\,\mathrm{Mbps}$ com uma potência de transmissão igual a 10 W. A Figura 2 apresenta a curva de BER pela relação $E_b/N_0$ para ambas as modulações.

Figura 2 — representação em tabela de pontos lidos aproximadamente da curva original (eixo horizontal em dB; BER em escala logarítmica). Valores aproximados, não resultados de resolução:

| $E_b/N_0$ (dB) | BER 2-PAM | BER 4-PAM |
| ---: | ---: | ---: |
| 7,5 | 0,0004 | 0,013 |
| 8,0 | 0,00019 | 0,0095 |
| 8,5 | 0,00008 | 0,0065 |
| 9,5 | 0,000012 | 0,0028 |
| 11,5 | — | 0,00029 |
| 12,0 | — | 0,00014 |
| 12,5 | — | 0,00006 |

Para valores intermediários, interpolar em escala logarítmica. O traço 4-PAM fica acima/à direita do 2-PAM.

a) Sabemos que o modelo B (4-PAM) gasta mais energia que o modelo A (2-PAM) para ter a mesma BER. Para uma $BER=2\times10^{-4}$, quantas vezes deve ser maior a energia gasta pelo modelo B com relação ao modelo A?

b) Determine o comprimento de cabo máximo que pode ser utilizado para cada modelo para garantir uma $BER\leq2\times10^{-4}$.

## Questão 8

Em sistemas norte-americanos de televisão digital com distribuição via cabo, o uso de modulações digitais QAM (64-QAM ou 256-QAM) é padronizado pelo órgão SCTE, a fim de respeitar os padrões abertos internacionais de radiodifusão de vídeo digital (DVB - Digital Video Broadcasting). Da mesma forma, existe o padrão europeu DVB-T, o qual também utiliza modulações QAM. Nas questões a seguir, considere um esquema de modulação digital para DVB-T com taxa de transmissão $R_b=29{,}273\,\mathrm{Mbps}$ usando a modulação digital 64-QAM.

a) Qual(is) parâmetro(s) da portadora é(são) modulado(s)?

b) Quantos símbolos possui a constelação 64-QAM?

c) Quantos bits são transmitidos em cada símbolo?

d) Qual é a taxa de transferência de símbolos?

e) Observe o desenho da modulação digital 64-QAM na figura abaixo. No primeiro quadrante, marque as amplitudes e ângulo (na forma polar) de cada símbolo complexo.

Figura — grade quadrada de 8 por 8. Os níveis dos eixos I e Q são −7, −5, −3, −1, +1, +3, +5 e +7. Os 16 rótulos do primeiro quadrante, os necessários para o item (e), são:

| Q / I | +1 | +3 | +5 | +7 |
| ---: | :---: | :---: | :---: | :---: |
| +7 | 000110 | 000111 | 000101 | 000100 |
| +5 | 001110 | 001111 | 001101 | 001100 |
| +3 | 011110 | 011111 | 011101 | 011100 |
| +1 | 010110 | 010111 | 010101 | 010100 |

## Questão 9

Gere as formas de onda no MATLAB ou qualquer outro software matemático para ASK, FSK, PSK e QAM.

**Apoio:** [script MATLAB da questão 9](../src/unidade3_questao09_modulacoes.m), produzido para este enunciado. Parâmetros e dados de exemplo são escolhidos no script; não foram fornecidos pelo professor.

## Questão 10 — rede de câmeras industriais

Uma rede de câmeras industriais transmite dados utilizando modulação 16-QAM a uma taxa de 12 Mbps. O transmissor utiliza um filtro cosseno levantado com fator de roll-off igual a 0,25. O canal disponibiliza uma largura de banda passante de 4 MHz.

Determine:

a) O número de bits transmitidos por símbolo.

b) A taxa de símbolos, em Mbaud.

c) A largura de banda ocupada pelo sinal.

d) Se o sinal pode ser transmitido no canal disponível.

e) A eficiência espectral $R_b/BW$.

f) Se o sistema continuaria atendendo ao canal caso o roll-off fosse alterado para $\alpha=0{,}35$. Justifique quantitativamente.

## Questão 11

Um sistema de comunicação utiliza modulação 16-QAM com mapeamento Gray e detecção coerente em um canal AWGN. No receptor, $E_b/N_0=10\,\mathrm{dB}$, a taxa de transmissão é igual a 2 Mbps e o enlace opera continuamente durante 5 s.

Para 16-QAM, considere:

$$
P_b\approx0{,}375\operatorname{erfc}\left(\sqrt{0{,}4\frac{E_b}{N_0}}\right)
$$

Determine:

a) A probabilidade de erro de bit.

b) A BER em porcentagem.

c) O número total de bits transmitidos durante os 5 segundos.

d) O número esperado de bits recebidos incorretamente.

e) Explique por que o número calculado no item (d) representa um valor estatístico esperado e não necessariamente a quantidade exata de erros em uma transmissão real.

## Questão 12

Um enlace sem fio utiliza QPSK para transmitir dados provenientes de sensores de uma unidade industrial.

| Requisito | Valor |
| --- | ---: |
| $R_b$ | 4 Mbps |
| BER | $\leq10^{-5}$ |
| $N_0$ | $4\times10^{-21}\,\mathrm{W/Hz}$ |
| Perda de propagação | 110 dB |
| Ganho da antena transmissora | 6 dBi |
| Ganho da antena receptora | 6 dBi |
| Perdas adicionais | 2 dB |
| Margem de projeto | 3 dB |

Para QPSK com mapeamento Gray:

$$
P_b\approx0{,}5\operatorname{erfc}\left(\sqrt{\frac{E_b}{N_0}}\right)
$$

Considere:

$$
\frac{E_b}{N_0}=\frac{P_r}{R_bN_0}
$$

Determine:

a) O valor mínimo de $E_b/N_0$, em escala linear.

b) O valor correspondente em dB.

c) A potência mínima que deve chegar ao receptor.

d) A potência mínima recebida em dBm.

e) A potência mínima que deverá ser fornecida pelo transmissor considerando o balanço de enlace e a margem de projeto.

f) Explique por que a fórmula da BER permite inicialmente determinar a potência no receptor e não diretamente a potência do transmissor.

## Questão 13

Um receptor BPSK apresenta, no instante de decisão, o seguinte modelo discreto:

$$
y[k]=a[k]+0{,}4a[k-1]-0{,}2a[k-2]+n[k]
$$

Em que $a[k]\in\{-1,+1\}$ e $n[k]$ representa o ruído.

Considere inicialmente $n[k]=0$ e:

$$
a[k]=+1,\qquad a[k-1]=-1,\qquad a[k-2]=+1
$$

Determine:

a) O valor da amostra $y[k]$.

b) Qual seria o valor recebido se não existisse ISI.

c) A contribuição total da interferência intersimbólica.

d) Se o detector com limiar zero decidiria corretamente o símbolo atual.

e) A menor distância entre a amostra recebida e o limiar de decisão.

f) Determine a máxima magnitude que a parcela de ISI pode assumir considerando todas as combinações possíveis dos dois símbolos anteriores.

g) Explique por que o aumento da ISI provoca aumento da BER mesmo sem alteração da potência média transmitida.

## Questão 14

Após o conjunto formado por filtro de transmissão, canal e filtro de recepção, a resposta equivalente de um sistema apresenta os seguintes valores nos múltiplos do período de símbolo:

$$
g(0)=1,\qquad g(\pm T_s)=0{,}05,\qquad g(\pm2T_s)=0{,}01
$$

Considere que os símbolos vizinhos ao símbolo atual sejam todos +1 e que o símbolo atual seja −1.

a) Determine a amostra recebida no instante de decisão, desconsiderando ruído.

b) Determine a parcela correspondente à ISI.

c) O sistema satisfaz o critério de Nyquist para transmissão sem ISI? Justifique.

d) Quais deveriam ser os valores de $g(\pm T_s),g(\pm2T_s),\ldots$ em um sistema ideal sem ISI?

e) Explique por que os pulsos podem se sobrepor no domínio do tempo e, mesmo assim, não provocar ISI nos instantes corretos de amostragem.

## Questão 15

Um enlace QPSK transmite $R_b=8\,\mathrm{Mbps}$. O sistema utiliza filtro cosseno levantado com $\alpha=0{,}25$.

Determine:

a) A quantidade de bits por símbolo.

b) A taxa de símbolos.

c) A largura de banda baseband positiva.

d) A largura de banda aproximada do sinal passabanda.

e) Se o sinal pode ser transmitido em um canal com largura disponível de 5,5 MHz.

f) Determine o maior fator de roll-off que poderia ser utilizado sem ultrapassar os 5,5 MHz.

g) Explique o compromisso de projeto existente entre aumentar $\alpha$ e utilizar eficientemente a largura de banda disponível.

## Questão 16

Um sistema digital opera a $R_s=2\,\mathrm{Mbaud}$ e utiliza filtros Root Raised Cosine (RRC) no transmissor e no receptor, ambos com $\alpha=0{,}35$.

Considere:

$$
H_{RRC}(f)H_{RRC}(f)=H_{RC}(f)
$$

Determine:

a) A largura de banda baseband do sistema.

b) A largura de banda passabanda aproximada.

c) Explique por que se utiliza um filtro RRC no transmissor e outro RRC no receptor em vez de colocar todo o filtro Raised Cosine apenas no transmissor.

d) Qual é a resposta equivalente dos dois filtros em cascata em um canal ideal.

e) Explique por que a resposta equivalente satisfaz o critério de Nyquist.

f) Discuta o que poderá ocorrer se o canal localizado entre os dois filtros possuir forte dispersão ou multipercurso.

## Questão 17

Um transmissor BPSK envia pulsos retangulares de duração $T_b$ e energia $E_b$ através de um canal AWGN cuja densidade espectral de potência bilateral é $N_0/2$. O pulso transmitido é $p(t)$, definido no intervalo $0\leq t\leq T_b$.

O receptor deverá utilizar um filtro que maximize a relação sinal-ruído no instante de decisão.

Responda:

a) Escreva a expressão geral da resposta impulsiva do filtro casado a $p(t)$.

b) Indique o instante adequado para amostragem da saída do filtro.

c) Explique fisicamente por que esse filtro maximiza a SNR no instante de decisão.

d) Para BPSK, considere que a SNR de saída no instante ótimo seja:

$$
SNR_{\mathrm{saida}}=2\frac{E_b}{N_0}
$$

Determine seu valor para $E_b/N_0=8\,\mathrm{dB}$.

e) Para BPSK, considere:

$$
P_b\approx0{,}5\operatorname{erfc}\left(\sqrt{\frac{E_b}{N_0}}\right)
$$

Calcule aproximadamente a BER.

f) O filtro casado, sozinho, elimina a ISI introduzida por um canal multipercurso? Explique.

## Questão 18

Durante a análise de dois enlaces digitais com a mesma taxa de símbolos, um engenheiro obtém os seguintes resultados:

| Parâmetro | Sistema A | Sistema B |
| --- | ---: | ---: |
| Abertura vertical do olho | 1,6 V | 0,6 V |
| Abertura horizontal | $0{,}75T_s$ | $0{,}30T_s$ |

Os dois sistemas utilizam o mesmo limiar de decisão.

Responda:

a) Qual sistema apresenta maior margem contra ruído de amplitude?

b) Qual sistema apresenta maior tolerância a erros de sincronização?

c) Qual sistema provavelmente apresenta maior ISI?

d) Em qual sistema se espera maior BER, mantidas as demais condições?

e) Explique o significado físico do fechamento vertical do olho.

f) Explique o significado físico do fechamento horizontal do olho.

g) Indique aproximadamente onde deve ocorrer o instante de amostragem para reduzir a probabilidade de erro.

## Questão 19

Uma empresa deseja transmitir vídeo e dados utilizando modulação 64-QAM através de um enlace sem fio.

| Requisito | Valor |
| --- | ---: |
| $R_b$ | 30 Mbps |
| Largura de banda disponível | 6 MHz |
| Roll-off $\alpha$ | 0,20 |
| BER máxima | $10^{-4}$ |
| $N_0$ | $5\times10^{-21}\,\mathrm{W/Hz}$ |
| Perda de propagação | 100 dB |
| Ganho da antena transmissora | 5 dBi |
| Ganho da antena receptora | 5 dBi |
| Perdas adicionais | 2 dB |
| Margem de projeto | 3 dB |

Considere, para M-QAM quadrada com mapeamento Gray:

$$
P_b\approx\frac{2}{\log_2 M}\left(1-\frac{1}{\sqrt M}\right)
\operatorname{erfc}\left(\sqrt{\frac{3\log_2 M}{2(M-1)}\frac{E_b}{N_0}}\right)
$$

Para $P_b=10^{-4}$, considere $\operatorname{erfc}^{-1}(3{,}429\times10^{-4})\approx2{,}532$.

Determine:

a) Quantos bits são transmitidos por símbolo.

b) A taxa de símbolos.

c) A largura de banda ocupada pelo sinal.

d) Se o sistema atende exatamente à largura de banda disponível.

e) O $E_b/N_0$ mínimo necessário para atingir a BER especificada, em escala linear e em dB.

f) A potência mínima recebida.

g) A potência mínima do transmissor, considerando todos os ganhos, perdas e a margem de projeto.

h) Analise o que aconteceria com a largura de banda se o fator de roll-off fosse aumentado de 0,20 para 0,35.

i) Proponha uma alteração de projeto caso o canal disponível não pudesse fornecer mais que 5 MHz de largura de banda, discutindo o compromisso entre ordem da modulação, BER, potência e eficiência espectral.
