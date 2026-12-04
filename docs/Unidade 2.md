# Unidade 2 — Sistemas de Transmissão de Dados

> Transcrição das anotações do tablet, sem correções conceituais. Complementos e correções autorizados são identificados no material.

## PCM (Pulse Code Modulation)

Processo de conversão A/D.

### Amostragem

$$
f_N=2f_{\max},\qquad \omega_N=2\omega_{\max}
$$

### Exercício 1 — frequência de Nyquist e período de amostragem

Informe a frequência de Nyquist e o período de amostragem para os seguintes sinais.

**a)**

$$
x(t)=\operatorname{sinc}(200\pi t)
$$

$$
\operatorname{sinc}(\omega t)=\frac{\sin(\omega t)}{\omega t}
$$

$$
\begin{aligned}
\omega&=2\pi f\quad\Rightarrow\quad f=\frac{\omega}{2\pi}\\
f_{\max}&=\frac{200\pi}{2\pi}=100\,\mathrm{Hz}\\
f_N&=2\times100=200\,\mathrm{Hz}\\
T&=\frac1f=\frac1{200}=5\,\mathrm{ms}
\end{aligned}
$$

**b)**

$$
x(t)=\operatorname{sinc}^2(200\pi t)=\left(\frac{\sin(\omega t)}{\omega t}\right)^2=\frac{\sin^2(\omega t)}{(\omega t)^2}
$$

Identidades utilizadas:

$$
\begin{aligned}
\cos(A+B)&=\cos A\cos B-\sin A\sin B\\
\cos(A-B)&=\cos A\cos B+\sin A\sin B\\
A&=B\\
\cos(2A)&=\cos^2 A-\sin^2 A\\
1&=\cos^2 A+\sin^2 A\\
1-\cos(2A)&=2\sin^2 A\\
\sin^2 A&=\frac{1-\cos(2A)}2
\end{aligned}
$$

$$
\begin{aligned}
x(t)&=\frac1{(\omega t)^2}\left[\frac{1-\cos(2\omega t)}2\right]\\
&=\frac{1}{2(200\pi t)^2}[1-\cos(400\pi t)]\\
f_{\max}&=\frac{400\pi}{2\pi}=200\,\mathrm{Hz}\\
f_N&=2\times200=400\,\mathrm{Hz}\\
T_N&=\frac1{400}=2{,}5\,\mathrm{ms}
\end{aligned}
$$

**c)**

$$
x(t)=\operatorname{sinc}(200\pi t)+\operatorname{sinc}^2(200\pi t)
$$

$$
\begin{aligned}
x(t)&=\frac{\sin(200\pi t)}{200\pi t}+\frac{1}{2(200\pi t)^2}[1-\cos(2\times200\pi t)]\\
&=\frac{\sin(200\pi t)}{200\pi t}+\frac{1}{2(200\pi t)^2}[1-\cos(400\pi t)]\\
\omega_{\max}&=\max(\omega_1,\omega_2)=\max(200\pi,400\pi)=400\pi\\
f_{\max}&=\frac{400\pi}{2\pi}=200\,\mathrm{Hz}\\
f_N&=2\times200=400\,\mathrm{Hz}\\
T_N&=\frac1{400}=2{,}5\,\mathrm{ms}
\end{aligned}
$$

### Exemplo — filtro anti-aliasing

Um circuito amostrador possui um período de amostragem de 10 μs. O sinal, antes de ser amostrado, passa por um filtro anti-aliasing. Qual a frequência de corte desse filtro?

$$
\begin{aligned}
f_A&=\frac1T=\frac1{10\times10^{-6}}=100\,\mathrm{kHz}\\
f_c&\leq\frac{f_A}2\\
f_c&=\frac{100\,\mathrm{kHz}}2=50\,\mathrm{kHz}
\end{aligned}
$$

- Amostragem: sinal periodicamente amostrado seguindo o teorema de Nyquist.
- Quantização: amplitude para níveis conhecidos.

### Quantização

No desenho de amostragem, as amplitudes anotadas são 3,54; 4,0; 5,0; 5,7 e 6,7. No desenho quantizado, os níveis vão de $V_0$ a $V_7$ com os códigos abaixo.

| Nível | Código |
| :---: | :---: |
| $V_7$ | `111` |
| $V_6$ | `110` |
| $V_5$ | `101` |
| $V_4$ | `100` |
| $V_3$ | `011` |
| $V_2$ | `010` |
| $V_1$ | `001` |
| $V_0$ | `000` |

Sequência de níveis do desenho: $V_1,V_2,V_2,V_3,V_2,V_1,V_2$.

- $\Delta V$: passo de quantização.
- $L$: quantidade de níveis.
- $m$: número de bits por amostra.

$$
\begin{aligned}
V_{FS}&=V_{\max}-V_{\min}\\
L&=2^m\\
\Delta V&=\frac{V_{FS}}L
\end{aligned}
$$

### Exemplo — ADC

Um ADC de 8 bits trabalha entre −5 e 5 V. Qual o passo de quantização?

$$
\Delta V=\frac{V_{FS}}L=\frac{5-(-5)}{2^m}=\frac{10}{2^8}
$$

$$
\boxed{\Delta V=39\,\mathrm{mV}}
$$

### Erro de quantização

$$
\text{Erro máximo}=\pm\frac{\Delta V}2
$$

Potência média do erro de quantização:

$$
P_q=\frac1{\Delta V}\int_{-\Delta V/2}^{\Delta V/2}q^2\,dq
$$

$$
\begin{aligned}
P_q&=\frac1{\Delta V}\left[\frac{q^3}3\right]_{-\Delta V/2}^{\Delta V/2}\\
&=\frac1{\Delta V}\left[\frac{(\Delta V/2)^3}3-\frac{(-\Delta V/2)^3}3\right]\\
&=\frac1{3\Delta V}\left[\frac{\Delta V^3}8+\frac{\Delta V^3}8\right]\\
&=\frac{\Delta V^2}{12}
\end{aligned}
$$

Como $\Delta V=V_{FS}/L$:

$$
P_q=\frac{V_{FS}^2}{12L^2}
$$

### Relação sinal-ruído de quantização

$$
SNR_q=\frac{P_s}{P_N}=\frac{P_s}{P_q}
$$

- $P_s$: potência do sinal.
- $P_q$: potência do ruído.

Sinal senoidal:

$$
P_s=\frac{A^2}2,\qquad V_{FS}=A-(-A)=2A
$$

$$
\begin{aligned}
SNR_q&=\frac{A^2/2}{4A^2/(12L^2)}\\
&=\frac{A^2/2}{A^2/(3L^2)}\\
&=\frac32L^2=\frac32(2^m)^2=\frac32\cdot2^{2m}\\
SNR_q(\mathrm{dB})&=10\log_{10}\left(\frac32\cdot2^{2m}\right)\\
&=10\log_{10}\left(\frac32\right)+10\log_{10}(2^{2m})\\
&=1{,}76+20m\log_{10}(2)
\end{aligned}
$$

$$
\boxed{SNR_q(\mathrm{dB})=6{,}02m+1{,}76}
$$

### Taxa de bits

$$
R_b=mf_s,\qquad f_s=\frac1{T_s}
$$

- $m$: número de bits por amostra.
- $f_s$: frequência de amostragem.
- $R_b$: bits por segundo (bps).

Transmissão binária ($m=1$):

$$
R_b=1f_s\quad\Rightarrow\quad R_b=f_s
$$

## BER (Bit Error Rate)

A BER é uma variável de desempenho. Nas aulas, $BER=10^{-6}$ é uma meta de projeto utilizada nos exemplos, não um valor universal.

## Eficiência espectral

$$
\eta=\frac{R_b}{BW}
$$

## Probabilidade de erro de bit

| Codificação | Probabilidade de erro de bit | Largura de banda máxima |
| :--- | :---: | :---: |
| On-Off NRZ | $\frac12\operatorname{erfc}(\sqrt{E_b/(2N_0)})$ | $R_b$ |
| Polar NRZ | $\frac12\operatorname{erfc}(\sqrt{E_b/N_0})$ | $R_b$ |
| Manchester | $\frac12\operatorname{erfc}(\sqrt{E_b/N_0})$ | $R_b$ |
| Manchester diferencial | $2[\frac12\operatorname{erfc}(\sqrt{E_b/N_0})][1-\frac12\operatorname{erfc}(\sqrt{E_b/N_0})]$ | $R_b$ |

```text
Sinal codificado → Canal de transmissão (AWGN) → Recepção
                            ↓
                    Interferência/erro
```

- SNR: relação sinal-ruído usada em sistemas analógicos e digitais; em sistemas digitais, $E_b/N_0$ é frequentemente usado para avaliar a BER.
- $E_b$: energia de bit.
- $N_0$: densidade espectral do ruído.

### Exemplo — telemetria

Um sistema de telemetria transmite dados usando uma codificação On-Off NRZ em um canal AWGN. O sistema possui uma taxa de transmissão de 100 kbps e $E_b/N_0=10\,\mathrm{dB}$, durante um intervalo de 20 s. Determine:

**a) Taxa de erro de bit do sistema.**

$$
\begin{aligned}
BER&=\frac12\operatorname{erfc}\left(\sqrt{\frac{E_b}{2N_0}}\right)\\
\left(\frac{E_b}{N_0}\right)_{\mathrm{dB}}&=10\log_{10}\left(\frac{E_b}{N_0}\right)\\
\frac{E_b}{N_0}&=10^{10/10}=10\\
BER&=\frac12\operatorname{erfc}\left(\sqrt{\frac{10}2}\right)=\frac{0{,}001565}2=0{,}0007825
\end{aligned}
$$

**b) Quantidade total de bits transmitidos.**

$$
N_{bits}=R_bT=100000\,\mathrm{bits/s}\times20\,\mathrm{s}=2000000\,\mathrm{bits}
$$

**c) Quantidade de bits errados.**

$$
N_{\mathrm{bits\ errados}}=2000000\times7{,}825\times10^{-4}=1565\,\mathrm{bits}
$$

**d) Qual largura de banda máxima para transmissão?**

$$
BW=R_b=100\,\mathrm{kHz}
$$

**e) Qual valor de $E_b/N_0$ para $BER=10^{-6}$?**

$$
\begin{aligned}
BER&=\frac12\operatorname{erfc}\left(\sqrt{\frac{E_b}{2N_0}}\right)\\
2\times10^{-6}&=\operatorname{erfc}\left(\sqrt{\frac{E_b}{2N_0}}\right)\\
\sqrt{\frac{E_b}{2N_0}}&=3{,}36\\
\frac{E_b}{2N_0}&=3{,}36^2\\
\frac{E_b}{N_0}&=22{,}56\\
\left(\frac{E_b}{N_0}\right)_{\mathrm{dB}}&=10\log_{10}(22{,}56)
\end{aligned}
$$

$$
\boxed{\left(\frac{E_b}{N_0}\right)_{\mathrm{dB}}=13{,}53\,\mathrm{dB}}
$$

## Complementos para a lista de exercícios

> Complemento bibliográfico restrito à Lista 2. Referência: Lathi e Ding, 4ª ed., seções 6.1, 6.2, 6.4, 7.2 e 7.7.

### Etapas do PCM e tipos de modulação de pulsos

~~~text
Sinal analógico → filtro anti-aliasing → amostragem
→ compressão (quando solicitada) → quantização → codificação binária
~~~

O filtro anti-aliasing limita a banda antes da amostragem. Amostrar em $f_s\geq 2f_{\max}$ evita sobreposição espectral para sinais limitados em banda; na prática, deixar margem para o filtro. A quantização aproxima a amplitude por um nível discreto; a codificação associa um código binário ao nível.

| Tipo | Parâmetro variável dos pulsos |
| --- | --- |
| PAM | Amplitude |
| PWM | Largura |
| PPM | Posição temporal |
| PCM | Palavra binária do nível quantizado |

PAM, PWM e PPM aparecem nas questões 6–7 da lista; PCM é o processo estudado nesta unidade.

### Quantização não uniforme — lei mu

A compressão permite passos efetivos menores para sinais fracos. Para áudio normalizado entre −1 e +1, a lei mu e sua inversa são:

$$
y=\operatorname{sgn}(x)\frac{\ln(1+\mu|x|)}{\ln(1+\mu)}
$$

$$
x=\operatorname{sgn}(y)\frac{(1+\mu)^{|y|}-1}{\mu}
$$

No trabalho da questão 19 foi usado $\mu=255$, 8 bits e 256 níveis. Depois da compressão, quantiza-se uniformemente; no receptor, decodifica-se e aplica-se a expansão. Ver [código MATLAB](../src/questao19_pcm_awgn.m).

### Multiplexação e largura de banda

Na multiplexação por divisão de tempo (TDM), amostras de canais diferentes ocupam intervalos distintos no enlace. Para $N$ fontes iguais e desprezando bits extras de sincronização:

$$
R_{b,total}=Nmf_s
$$

Para PAM de $M$ níveis e pulsos ideais sem ISI, $R_s=R_b/\log_2 M$ e $BW_{\min}=R_s/2$.

### Codificação de linha

| Código | Representação | Sincronização e componente DC |
| --- | --- | --- |
| On-Off NRZ | 0 e +A durante todo o bit | Longas sequências iguais dificultam sincronização; pode ter DC |
| Polar NRZ (NRZ-L) | −A e +A | Longas sequências iguais dificultam sincronização; DC depende dos dados |
| RZ | Retorna a zero dentro do intervalo do bit | Mais transições; DC depende da variante |
| Manchester | Transição no meio de cada bit | Facilita sincronização; DC idealmente nula |
| Manchester diferencial | Transição central e codificação pela presença/ausência de transição inicial | Sincronização por transições; DC idealmente nula |

A convenção de largura de banda deve seguir o enunciado. Para as questões 14, 17 e 18 da Lista 2, usa-se a aproximação dada: NRZ $B\approx R_b/2$, RZ e Manchester $B\approx R_b$. A tabela de aula anterior registra $R_b$ como referência de largura máxima para On-Off NRZ; não confundir com a largura mínima teórica $R_b/2$ de pulsos binários ideais.

### BER e energia por bit

$$
BER=\frac{N_{\mathrm{erros}}}{N_{\mathrm{bits}}},\qquad N_{\mathrm{bits}}=R_bT
$$

A quantidade esperada de erros é $P_bN_{\mathrm{bits}}$; o resultado observado depende da realização do ruído. $E_b=P_r/R_b$ é a energia recebida por bit; $N_0$ é a densidade espectral de referência do ruído (DEP bilateral $N_0/2$).

A expressão $SNR_q=6{,}02m+1{,}76$ dB deduzida na aula vale para quantização uniforme ideal de senoide em escala completa, sob a aproximação usual de erro uniforme.
