# Unidade 1 — Sistemas de Transmissão de Dados

> Transcrição das anotações do tablet. As fórmulas e os resultados seguem as anotações de aula, com ajustes algébricos e de unidades autorizados pelo aluno. Os desenhos foram representados em texto ou tabelas.

## Sistema de transmissão de dados

```text
Transmissor (Tx) ─── Meio ─── Receptor (Rx)
                     ├─ Guiado
                     └─ Não-guiado
```

### Modos de transmissão de dados

- Simplex
- Half-duplex
- Full-duplex

## Regras de potência

### Regra exponencial

- +3 dB = dobra de potência (2x).
- −3 dB = reduz à metade (50%).
- 10 dB = multiplica por 10.

$$
P_{\mathrm{dBm}}=10\log_{10}\left(\frac{P[W]}{1\,\mathrm{mW}}\right)
$$

$$
P_{\mathrm{dBW}}=10\log_{10}\left(\frac{P[W]}{1\,\mathrm{W}}\right)
$$

$$
\mathrm{dB}=10\log_{10}\left(\frac{P_{\mathrm{saída}}}{P_{\mathrm{entrada}}}\right)
$$

$$
\mathrm{dBm}\pm\mathrm{dB}=\mathrm{dBm}
$$

$$
\mathrm{dBm}-\mathrm{dBm}=\mathrm{dB}
$$

### SNR (Signal-to-Noise Ratio)

A SNR é dada por:

$$
SNR_{\mathrm{dB}}=10\log_{10}\left(\frac{P_{\mathrm{sinal}}}{P_{\mathrm{ruído}}}\right)
$$

Quanto maior, melhor.

### Teorema de Shannon-Hartley

$$
C=B\log_2(1+SNR)
$$

- $C$: capacidade do canal (bit/s).
- $B$: largura de banda.
- $SNR$: relação sinal/ruído em escala linear, não em dB.

### Eficiência espectral

$$
\eta=\frac{\text{Taxa de transmissão}}{\text{Largura de banda}}
$$

### Exemplo 1

Em um sistema de comunicação sem fio, a potência do transmissor é de 100 mW. O sinal no canal de comunicação tem uma perda de 100 dB. O receptor possui uma sensibilidade de −90 dBm. Nesse caso, o enlace é considerado estável?

$$
\begin{aligned}
P_T&=100\,\mathrm{mW}\\
P_{\mathrm{dBm}}&=10\log_{10}\left(\frac{100\,\mathrm{mW}}{1\,\mathrm{mW}}\right)=20\,\mathrm{dBm}\\
P_R&=20\,\mathrm{dBm}-100\,\mathrm{dB}=-80\,\mathrm{dBm}\\
P_R&>\text{Sensibilidade}\\
-80&>-90
\end{aligned}
$$

Estável.

### Exemplo 2

Você foi contratado para projetar um enlace de comunicação via fibra óptica para conectar duas fábricas localizadas a 100 km de distância. A fibra utilizada possui uma atenuação de 0,3 dB/km e o sistema funciona com uma sensibilidade no receptor de −100 dBm. Qual seria o valor de potência que utilizaria no transmissor? Considere as perdas no conector de 2 dB.

```text
Tx ── conector ── fibra (100 km) ── conector ── Rx
```

$$
\begin{aligned}
\alpha_T&=0{,}3\,\mathrm{dB/km}\times100\,\mathrm{km}\\
\alpha_T&=30\,\mathrm{dB}\\
P_R&=P_T-\text{Perdas}\\
-100&=P_T-(4+30)\\
P_T&=-100+34=-66\,\mathrm{dBm}
\end{aligned}
$$

## Modulação analógica

```text
Informação em banda base → Modulação → Sinal transmitido
                            ↓
                   Sinal em banda passante
```

Portadora:

$$
e_0(t)=E_0\cos(\omega_0t+\theta)
$$

- AM — amplitude ($E_0$).
- FM — frequência ($\omega_0$).
- PM — fase ($\theta$).
- FM e PM — modulação angular.

### Modulação AM

Mensagem e portadora:

$$
\begin{aligned}
e_m(t)&=E_m\cos(\omega_mt)\\
e_0(t)&=E_0\cos(\omega_0t)
\end{aligned}
$$

Sinal modulado:

$$
\begin{aligned}
e(t)&=[E_0+e_m(t)]\cos(\omega_0t)\\
e(t)&=E_0\left[1+\frac{E_m}{E_0}\cos(\omega_mt)\right]\cos(\omega_0t)
\end{aligned}
$$

Expressão geral ($\mu$: índice de modulação):

$$
e(t)=E_0[1+\mu\cos(\omega_mt)]\cos(\omega_0t)
$$

$$
e(t)=E_0\cos(\omega_0t)+\mu E_0\cos(\omega_0t)\cos(\omega_mt)
$$

$$
\begin{aligned}
e(t)={}&\underbrace{E_0\cos(\omega_0t)}_{\text{Portadora}}\\
&+\underbrace{\frac{\mu E_0}{2}\cos[(\omega_0+\omega_m)t]}_{\text{BLS}}\\
&+\underbrace{\frac{\mu E_0}{2}\cos[(\omega_0-\omega_m)t]}_{\text{BLI}}
\end{aligned}
$$

BLS — banda lateral superior; BLI — banda lateral inferior.

### Potência

$$
P=\frac{\text{Valor eficaz}^2}{\text{Impedância}}=\frac{\left(\frac{\text{Amplitude do sinal}}{\sqrt{2}}\right)^2}{Z}
$$

$$
P_0=\frac{E_0^2}{2Z}
$$

$$
P_{BLS}=\frac{\mu^2 E_0^2}{8Z},\qquad P_{BLI}=\frac{\mu^2 E_0^2}{8Z}
$$

Potência média da onda modulada ($Z=1\,\Omega$):

$$
\begin{aligned}
P&=\frac{E_0^2}{2}+\frac{\mu^2 E_0^2}{8}+\frac{\mu^2 E_0^2}{8}\\
P&=\frac{E_0^2}{2}\left[1+\frac{\mu^2}{2}\right]\,\mathrm{W}\\
P&=\frac{E_0^2}{2}\left[1+\frac12\right]=\frac34 E_0^2\\
\eta&=\frac{P_0}{P}=\frac23
\end{aligned}
$$

No desenho do espectro: AM-DSB, AM-SSB, AM-SSB/SC; três linhas espectrais, sendo a central mais alta.

### Modulação AM — domínio do tempo

$$
\begin{aligned}
e(t)={}&E_0\cos(\omega_0t)\\
&+\frac{\mu E_0}{2}\cos[(\omega_0-\omega_m)t]\\
&+\frac{\mu E_0}{2}\cos[(\omega_0+\omega_m)t]
\end{aligned}
$$

$$
P_{AM}=P_0\left(1+\frac{\mu^2}{2}\right),\quad P_0=\frac{E_0^2}{2},\quad Z=1
$$

$$
P_{BLS}=P_{BLI}=\frac{\mu^2 E_0^2}{8}
$$

AM-DSB: rendimento baixíssimo no envio da informação.

### Modulação AM — domínio da frequência

$$
\mathcal{F}\{A\cos(\omega_0t)\}=A\pi[\delta(\omega-\omega_0)+\delta(\omega+\omega_0)]
$$

$$
\begin{aligned}
\mathcal{F}\{e(t)\}={}&E_0\mathcal{F}\{\cos(\omega_0t)\}\\
&+\frac{\mu E_0}{2}\mathcal{F}\{\cos[(\omega_0-\omega_m)t]\}\\
&+\frac{\mu E_0}{2}\mathcal{F}\{\cos[(\omega_0+\omega_m)t]\}
\end{aligned}
$$

$$
\begin{aligned}
\mathcal{F}\{e(t)\}={}&E_0\pi[\delta(\omega-\omega_0)+\delta(\omega+\omega_0)]\\
&+\frac{\mu E_0\pi}{2}\{\delta[\omega-(\omega_0-\omega_m)]\\
&\qquad+\delta[\omega+(\omega_0-\omega_m)]\}\\
&+\frac{\mu E_0\pi}{2}\{\delta[\omega-(\omega_0+\omega_m)]\\
&\qquad+\delta[\omega+(\omega_0+\omega_m)]\}
\end{aligned}
$$

Espectro (frequências e alturas dos impulsos):

| Frequência angular | Altura |
| :---: | :---: |
| $-(\omega_0+\omega_m)$ | $\mu E_0\pi/2$ |
| $-\omega_0$ | $E_0\pi$ |
| $-(\omega_0-\omega_m)$ | $\mu E_0\pi/2$ |
| $\omega_0-\omega_m$ | $\mu E_0\pi/2$ |
| $\omega_0$ | $E_0\pi$ |
| $\omega_0+\omega_m$ | $\mu E_0\pi/2$ |

$$
BW=(\omega_0+\omega_m)-(\omega_0-\omega_m)=2\omega_m\,\mathrm{rad/s}
$$

Portadora: sinal que carrega informação.

### Exemplo — AM-DSB

Dado um sinal mensagem e portadora, assumindo uma modulação AM-DSB:

$$
\begin{aligned}
m(t)&=10\cos(1000\pi t)\,\mathrm{V}\\
p(t)&=12\cos(20\pi\times10^3t)\,\mathrm{V}
\end{aligned}
$$

**a) Obtenha o índice de modulação.**

$$
\mu=\frac{E_m}{E_0}=\frac{10}{12}=0{,}833
$$

**b) Defina a largura de banda.**

$$
\begin{aligned}
\omega&=2\pi f\\
f_m&=\frac{1000\pi}{2\pi}=500\,\mathrm{Hz}\\
BW&=2f_m=2\times500=1\,\mathrm{kHz}\\
BW&=2\times1000\pi=2000\pi\,\mathrm{rad/s}
\end{aligned}
$$

**c) Calcule o rendimento das bandas laterais.**

$$
\begin{aligned}
\eta_{BL}&=1-\eta_P=1-\frac{P_P}{P_m}\\
&=1-\frac{E_0^2/2}{E_0^2/2+\mu^2 E_0^2/4}\\
&=1-\frac{1}{1+\mu^2/2}\\
&=\frac{2+\mu^2-2}{2+\mu^2}\\
&=\frac{\mu^2}{2+\mu^2}\\
&=\frac{0{,}83^2}{2+0{,}83^2}=0{,}25\times100=25\%
\end{aligned}
$$

**d) Desenhe o espectro do sinal modulado.**

| Frequência | Altura | Frequência angular |
| :---: | :---: | :---: |
| 9,5 kHz | $12\pi\times0{,}83/2$ | $20\pi\times10^3-1000\pi$ |
| 10 kHz | $12\pi$ | $20\pi\times10^3$ |
| 10,5 kHz | $12\pi\times0{,}83/2$ | $20\pi\times10^3+1000\pi$ |

### Modulação e demodulação

```text
em(t) ─→ Somador ─→ Elemento não linear (diodo) ─→ Filtro passa-faixa ─→ e modulada
            ↑
            e0

e modulada ─→ Elemento não linear c(t) ─→ e1(t) ─→ Filtro passa-baixa (ωm) ─→ e recuperada(t)
```

O filtro só deixa passar as frequências da mensagem. Após o filtro passa-baixa:

$$
e_{\mathrm{recuperado}}(t)=\frac{C_1E_0}{2}+\frac{C_1\mu E_0\cos(-\omega_mt)}{4}+\frac{C_1\mu E_0\cos(\omega_mt)}4
$$

$$
\cos(-\omega_mt)=\cos(\omega_mt)
$$

Função par.

$$
\begin{aligned}
e_{\mathrm{recuperado}}(t)={}&\underbrace{\frac{C_1E_0}{2}}_{\text{Componente DC}}\\
&+\underbrace{\frac{C_1\mu E_0\cos(\omega_mt)}4+\frac{C_1\mu E_0\cos(\omega_mt)}4}_{\text{Informação}}
\end{aligned}
$$

Na representação em que a portadora e as duas bandas laterais são convertidas para banda-base pelo mesmo fator $C_1/2$, as duas contribuições da mensagem são iguais. Somando-as, obtém-se:

$
e_{\mathrm{recuperado}}(t)=\frac{C_1E_0}{2}+\frac{C_1\mu E_0}{2}\cos(\omega_mt)
$

> Ajuste algébrico autorizado na revisão: o denominador 2 de uma das parcelas laterais foi substituído por 4, sob essa hipótese de demodulação. A expansão extensa do quadro foi omitida conforme solicitado.

Circuito de modulação (representação textual):

```text
em(t) ── R1 ──┐
              ├── diodo ──┬── R5 ──┬──┬── e modulado(t)
        R2 ──┘            R4       C1 L1
              │           │        │  │
              R3         GND      GND GND
              │
             GND
```

- Somador: R1, R2 e R3.
- Elemento não linear: diodo.
- Filtro passa-faixa: R4, R5, C1 e L1.

$$
f_N=\frac{1}{2\pi\sqrt{LC}}
$$

Circuito de demodulação:

```text
e modulado(t) ── diodo ──┬──┬── saída
                         R  C
                         │  │
                        GND GND
```

Filtro passa-baixa:

$$
f_c=\frac{1}{2\pi RC}
$$

## Modulação FM

### Expansão do sinal FM (quadro, página 10)

$$
\begin{aligned}
e(t)={}&E_0J_0(\beta)\cos(\omega_0t)\\
&-J_1(\beta)E_0\{\cos[(\omega_0-\omega_m)t]-\cos[(\omega_0+\omega_m)t]\}\\
&+J_2(\beta)E_0\{\cos[(\omega_0+2\omega_m)t]+\cos[(\omega_0-2\omega_m)t]\}\\
&-J_3(\beta)E_0\{\cos[(\omega_0-3\omega_m)t]-\cos[(\omega_0+3\omega_m)t]\}\\
&+J_4(\beta)E_0\{\cos[(\omega_0+4\omega_m)t]+\cos[(\omega_0-4\omega_m)t]\}\\
&-J_5(\beta)E_0\{\cos[(\omega_0-5\omega_m)t]-\cos[(\omega_0+5\omega_m)t]\}+\cdots
\end{aligned}
$$

### Potência média do sinal FM

Para $Z=1\,\Omega$:

$$
\begin{aligned}
P_m={}&\frac{E_0^2J_0^2(\beta)}2+\frac{2E_0^2J_1^2(\beta)}2+\frac{2E_0^2J_2^2(\beta)}2\\
&+\frac{2E_0^2J_3^2(\beta)}2+\frac{2E_0^2J_4^2(\beta)}2+\frac{2E_0^2J_5^2(\beta)}2+\cdots\\
P_m={}&\frac{E_0^2}2[J_0^2(\beta)+2J_1^2(\beta)+2J_2^2(\beta)\\
&\qquad+2J_3^2(\beta)+2J_4^2(\beta)+2J_5^2(\beta)+\cdots]\\
n={}&\beta+1\\
P_m={}&\frac{E_0^2}2\cdot0{,}98=0{,}49E_0^2\,\mathrm{W}
\end{aligned}
$$

### Espectro FM

$$
\mathcal{F}\{A\cos(\omega_0t)\}=A\pi[\delta(\omega-\omega_0)+\delta(\omega+\omega_0)]
$$

| Posição | Altura no desenho |
| :---: | :---: |
| $\omega_0-3\omega_m$ | $-\pi J_3(\beta)E_0$ |
| $\omega_0-2\omega_m$ | $\pi J_2(\beta)E_0$ |
| $\omega_0-\omega_m$ | $-\pi J_1(\beta)E_0$ |
| $\omega_0$ | $\pi J_0(\beta)E_0$ |
| $\omega_0+\omega_m$ | $\pi J_1(\beta)E_0$ |
| $\omega_0+2\omega_m$ | $\pi J_2(\beta)E_0$ |
| $\omega_0+3\omega_m$ | $\pi J_3(\beta)E_0$ |
| $\omega_0+4\omega_m$ | $\pi J_4(\beta)E_0$ |

### Largura de banda do sinal FM — Regra de Carson

$$
\begin{aligned}
BW&=(\omega_0+m\omega_m)-(\omega_0-m\omega_m)\\
BW&=2m\omega_m,\quad m=\beta+1\\
\beta&=\frac{\Delta\omega}{\omega_m}=\frac{\Delta f}{f_m}\\
\Delta\omega&=K_fE_m,\quad \Delta f=K_fE_m
\end{aligned}
$$

$K_f$ em rad/s/V ou Hz/V, conforme a representação.

$$
BW=2(\beta+1)\omega_m
$$

ou

$$
BW=2(\beta+1)f_m
$$

### Exemplo — FM

Uma portadora cossenoidal de 100 MHz e 200 Vpp é modulada em frequência com desvio máximo de 75 kHz por um sinal tonal cossenoidal de 15 kHz e 20 Vpp. Determine:

**a) O índice de modulação.**

$$
\beta=\frac{\Delta f}{f_m}=\frac{75\,\mathrm{kHz}}{15\,\mathrm{kHz}}=5
$$

**b) A constante do circuito modulador.**

$$
K_f=\frac{\Delta f}{E_m}=\frac{75K}{10V}=7{,}5\,\mathrm{kHz/V}
$$

**c) A largura de banda do sinal modulado.**

$$
BW=2(5+1)15\,\mathrm{kHz}=180\,\mathrm{kHz}
$$

**d) A potência entregue pelo modulador à antena com impedância de 1 Ω.**

$$
P_m=\frac{(V_{ef})^2}{Z}=\frac{0{,}49E_0^2}{Z}=\frac{0{,}49\times100^2}{1}=4{,}9\,\mathrm{kW}
$$

O índice $\beta$ é adimensional; a constante $K_f$ é expressa em kHz/V. A potência de 4,9 kW utiliza a aproximação $P_m=0{,}49E_0^2/Z$ registrada em aula.

### Demodulação FM

Na FM, a informação está na frequência instantânea.

$$
\omega_i=\omega_0+K_fe_m(t)
$$

Como fazer para recuperar informação:

$$
|H(\omega)|=a\omega+b
$$

Diferenciador ideal é um desses filtros:

$$
|H(\omega)|=\omega
$$

Se o sinal:

$$
e(t)=A_c\cos\left[\omega_0t+\int_0^t K_fe_m(t)\,dt\right]
$$

$$
\begin{aligned}
\frac{de(t)}{dt}&=\frac{d}{dt}\left\{A_c\cos\left[\omega_0t+\int_0^t K_fe_m(t)\,dt\right]\right\}\\
&=A_c\frac{d}{dt}\left[\cos\left(\omega_0t+\int_0^tK_fe_m(t)\,dt\right)\right]
\end{aligned}
$$

$$
\frac{de(t)}{dt}=A_c[\omega_0+K_fe_m(t)]\sin\left(\omega_0t+\int_0^tK_fe_m(t)\,dt\right)
$$

```text
Sinal FM → Filtro diferenciador → Detector de envoltória → Sinal da mensagem
```

O desenho mostra a resposta crescente do filtro entre $\omega_0-K_fe_m(t)$ e $\omega_0+K_fe_m(t)$ e o sinal de saída com envoltória variável.

### Exemplo — constante do modulador

Um circuito modulador FM, com entrada do sinal modulante aterrada, oscila em 90 MHz. Se adicionarmos um sinal modulante contínuo de 10 V em sua entrada, ele irá oscilar em 90,05 MHz.

$$
\begin{aligned}
f_i&=f_0+K_fe_m(t)\\
f_0&=90\,\mathrm{MHz}\\
f_i&=90{,}05\,\mathrm{MHz}\\
e_m&=10\,\mathrm{V}\\
90{,}05M&=90M+K_f\cdot10\\
K_f&=\frac{90{,}05M-90M}{10}=5\,\mathrm{kHz/V}
\end{aligned}
$$

$$
\begin{aligned}
\omega&=2\pi f\\
K_f(\mathrm{rad/s/V})&=2\pi K_f(\mathrm{Hz/V})\\
K_f&=2\pi\cdot5K=10\pi K\,\mathrm{rad/s/V}
\end{aligned}
$$

### Exemplo — espectro FM

Desenhe o espectro de um sinal FM a partir dos dados: $f_m=1{,}5\,\mathrm{kHz}$, $\Delta f=3\,\mathrm{kHz}$ e amplitude da portadora de 5 V.

$$
\begin{aligned}
\beta&=\frac{\Delta f}{f_m}=\frac{3\,\mathrm{kHz}}{1{,}5\,\mathrm{kHz}}=2\\
m&=\beta+1=3
\end{aligned}
$$

| Coeficiente | Valor | Altura indicada |
| :---: | :---: | :---: |
| $J_0(2)$ | 0,22 | $0{,}22\pi\times5$ |
| $J_1(2)$ | 0,58 | $0{,}58\pi\times5$ |
| $J_2(2)$ | 0,35 | $0{,}35\pi\times5$ |
| $J_3(2)$ | 0,13 | $0{,}13\pi\times5$ |

Para a aproximação de Carson adotada neste exemplo ($m=3$), representam-se os impulsos em $\omega_0$, $\omega_0\pm\omega_m$, $\omega_0\pm2\omega_m$ e $\omega_0\pm3\omega_m$. Os impulsos inferiores de ordem 1 e 3 têm coeficientes negativos.

$
BW=2mf_m=2\times3\times1{,}5\,\mathrm{kHz}=9\,\mathrm{kHz}
$

O desenho original mostra também uma linha de quarta ordem. Ela não é incluída na aproximação de Carson; isso não significa que o espectro FM exato termine na terceira ordem.

## Complementos para a lista de exercícios

> Complemento bibliográfico, não transcrição de aula. Referência: Lathi e Ding, 4ª ed., seções 4.2–4.3 e 5.1–5.4. Os tópicos abaixo foram selecionados pelas questões 8, 10, 15 e 18–21 da Lista 1.

### Fundamentos cobrados na Lista 1 (questões 1–7)

> Resumo de revisão das questões e justificativas da própria lista, não conteúdo novo atribuído ao livro.

- Simplex: fluxo em um único sentido; half-duplex: dois sentidos alternadamente; full-duplex: dois sentidos simultaneamente.
- Meio guiado: cabo elétrico, coaxial ou fibra óptica; não guiado: propagação pelo espaço livre.
- A faixa telefônica de voz usada na lista é de 300 Hz a 3.400 Hz; a faixa audível humana de referência é aproximadamente 20 Hz a 20 kHz.
- HF: 3–30 MHz; VHF: 30–300 MHz; UHF: 300 MHz–3 GHz; SHF: 3–30 GHz. Ondas de HF podem propagar-se por refração ionosférica.
- Antena isotrópica: referência ideal que irradia igualmente em todas as direções; omnidirecional: aproximadamente uniforme no azimute; diretiva (por exemplo, Yagi): concentra a radiação em certas direções.
- Comprimento de uma antena de quarto de onda ideal: $\lambda/4$. Ganho não é o mesmo que direção; o diagrama de radiação representa a distribuição espacial.
- Fibra óptica: transmite por luz e não sofre diretamente interferência eletromagnética como um condutor elétrico. Perdas de fibra, conectores e emendas somam-se em dB.

$
L_{\mathrm{total}}=\sum_i a_i d_i+\sum_j L_{C,j}+\sum_k L_{E,k}
$

onde $a_i$ é a atenuação em dB/km, $d_i$ a distância em km, e $L_C$ e $L_E$ as perdas de conectores e emendas.

### Índice de modulação pela envoltória

Para AM convencional com mensagem senoidal e sem sobremodulação:

$$
E_{\max}=E_0(1+\mu),\qquad E_{\min}=E_0(1-\mu)
$$

$$
\boxed{\mu=\frac{E_m}{E_0}=\frac{E_{\max}-E_{\min}}{E_{\max}+E_{\min}}}
$$

- $0\leq\mu<1$: modulação abaixo de 100%.
- $\mu=1$: modulação de 100%; a envoltória toca zero.
- $\mu>1$: sobremodulação; o detector de envoltória deixa de recuperar a mensagem sem distorção.

### FM senoidal e classificação

$$
e(t)=E_0\cos[2\pi f_ct+\beta\sin(2\pi f_mt)]
$$

$$
\beta=\frac{\Delta f}{f_m},\qquad f_{\min}=f_c-\Delta f,\qquad f_{\max}=f_c+\Delta f
$$

Se $\beta\ll1$, FM de faixa estreita; se $\beta\gg1$, FM de faixa larga. Carson estima $BW\approx2(\Delta f+f_m)$. A classificação intermediária não tem um limite universal rígido.

Para um espectro determinado pela tabela de Bessel, a amplitude algébrica da componente de ordem $n$ é $E_0J_n(\beta)$; as frequências são $f_c\pm nf_m$. A ordem negativa obedece a $J_{-n}=(-1)^nJ_n$. Se o exercício fornece um limiar de módulo do coeficiente, usar a última ordem que atende ao limiar, não necessariamente a ordem de Carson.

### Comparação AM e FM

AM convencional varia a envoltória, tem $BW=2f_m$ para um tom e é sensível a ruído de amplitude. FM mantém a amplitude idealmente constante, permite limitação de amplitude no receptor e costuma exigir maior largura de banda em faixa larga. A escolha depende dos requisitos de ruído e banda do enlace.

Para a potência média do FM ideal de amplitude constante, $P=E_0^2/(2Z)$. O fator 0,49 do exemplo de aula é uma aproximação por truncamento de componentes espectrais, não uma alteração da potência exata.
