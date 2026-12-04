# Unidade 3 — Sistemas de Transmissão de Dados

> Transcrição das anotações do tablet. Pontos a conferir estão sinalizados; não foram adicionadas resoluções ou correções externas.

| | Analógica | Digital |
| :--- | :---: | :---: |
| Informação (mensagem) | Analógica | Digital |
| Portadora | Analógica | Analógica |

## Modulação digital

- ASK — variação de amplitude.
- FSK — variação de frequência.
- PSK — variação de fase.
- QAM — variação de amplitude e fase.

$$
P(t)=\underbrace{A}_{\mathrm{ASK}}\cos(\underbrace{\omega_0}_{\mathrm{FSK}}t+\underbrace{\theta}_{\mathrm{PSK}})
$$

### ASK

No desenho, um sinal digital retangular comanda um transistor alimentado por $A\cos(\omega t)$, com resistor para o terra. A saída apresenta trechos senoidais intercalados com trechos sem oscilação.

### PSK

$$
\begin{aligned}
\text{Bit 1}&\rightarrow A\cos(\omega_0t+0)\\
\text{Bit 0}&\rightarrow A\cos(\omega_0t+\pi)
\end{aligned}
$$

Inverte a fase.

### FSK

$$
\begin{aligned}
\text{Bit 1}&\rightarrow A\cos(2\pi f_1)\\
\text{Bit 0}&\rightarrow A\cos(2\pi f_2)
\end{aligned}
$$

$f$ muda. O desenho mostra trechos de frequência maior e menor.

> [Conferir a ausência de $t$ nas duas expressões manuscritas de FSK, página 2.]

### Constelações

**BPSK:** no desenho, bit 1 no eixo horizontal negativo e bit 0 no positivo.

```text
          │
  1 ●─────┼─────● 0
          │
```

**8-PSK:** ordem de modulação.

$$
M=2^m,\qquad m=\log_2(M),\qquad m=3
$$

| Posição angular no desenho | Rótulo manuscrito |
| :---: | :---: |
| 0° | `000` |
| 45° | `001` |
| 90° | `010` |
| 135° | `011` |
| 180° | `100` |
| 225° | `101` |
| 270° | `100` |
| 315° | [Sem rótulo visível] |

> [Rótulo repetido e ponto sem rótulo em 315° confirmados na revisão; mapeamento definitivo ainda não informado.]

À medida que aumenta o nível, mais próximo fica e mais difícil fica de distinguir, ou seja, mais ruído. A distância entre pontos é indicada por $d$.

**ASK:** dois pontos no eixo positivo, o bit 1 mais próximo da origem e o bit 0 mais afastado.

**AWGN:** aditivo, branco, gaussiano, ruído.

No quadro: ASK + PSK = QAM. 16-QAM, $m=4$ bits. O desenho apresenta agrupamentos em uma grade de quatro por quatro, com espalhamento ao redor dos pontos.

### Taxa de bit e taxa de símbolo

$$
R_B=\text{Taxa de bit}=\frac1{T_B}
$$

$$
R_S=\text{Taxa de símbolo}=\frac1{T_S}
$$

$$
R_B=mR_S
$$

$$
R_S=\frac{R_B}{m}=\frac{\text{Símbolo}}{\text{Segundo}}=\text{baud}
$$

- $R_S$: baud rate.
- $R_B$: bit/segundo.
- $m$: número de bits/símbolo.

### Exemplo — 64-QAM

Em uma modulação 64-QAM, o período do símbolo transmitido é de 1 ms. Qual a taxa de comunicação dessa transmissão binária dessa comunicação?

$$
R_B=\frac{m}{T_S}=\frac6{0{,}001}=6000\,\mathrm{bps}
$$

### Exemplo — 4-PSK

Na modulação 4-PSK, utiliza-se o mapeamento Gray e a fase inicial do símbolo 00 é 45°. Um símbolo recebido possui módulo 1 e fase 100°. Quais bits foram transmitidos?

| Símbolo | Fase |
| :---: | :---: |
| `00` | 45° |
| `01` | 135° |
| `11` | 225° |
| `10` | 315° |

$$
\begin{aligned}
00&:\quad135-45=55^\circ\\
01&:\quad135-100=35^\circ
\end{aligned}
$$

No desenho, o símbolo recebido está a 100°. O resultado de 35° está circulado.

> [Divergência na primeira subtração da página 3 identificada e confirmada na revisão; expressão manuscrita preservada.]

## Interferência intersimbólica (18/11/26)

```text
Bits → Mapeador → Filtro de transmissão gT(t) → Canal de transmissão hc(t)
                                                     ↑ Ruído
                                                     ↓
Filtro de recepção gR(t) → Amostrador → Decisor → Bits estimados
```

### Exemplo — transmissão binária

$$
a_k\in\{-A,A\}
$$

O sinal transmitido pode ser escrito como:

$$
s(t)=\sum_{k=0}^{n}\underbrace{a_k}_{\text{Amplitude}}\underbrace{g_T(t-kT_S)}_{\text{Forma de onda}}
$$

- $a_k$: símbolo transmitido.
- $T_S$: período do símbolo.
- $g_T(t)$: pulso produzido pelo filtro de transmissão.

O que atravessa o canal é uma sequência de pulsos analógicos.

Na prática: filtros e canais possuem memória.

Um pulso corresponde ao símbolo $a_0$ pode se prolongar e atingir intervalos destinados a $a_0,a_1,a_2,\ldots,a_n$.

ISI = contribuição de outros símbolos no instante de decisão do símbolo atual.

### Desenhos de pulsos e espectros (página 5)

- Dois pulsos retangulares de amplitude 1, identificados como símbolo 1 e símbolo 2, separados pelo intervalo $T$; o espectro tem lóbulos e dois máximos (pontos de interesse).
- Dois pulsos com lóbulos temporais; no espectro, duas regiões retangulares.
- O desenho final indica os máximos dos símbolos 1 e 2 e os demais instantes marcados nos cruzamentos com o eixo.

### Modelo do canal

O sinal atravessa um canal de resposta impulsiva $h_c(t)$ e depois o filtro do receptor $g_R(t)$. A resposta equivalente do sistema é:

$$
g(t)=g_T(t)*h_c(t)*g_R(t)
$$

$$
y(t)=\sum_{k=0}^{n}a_kg(t-T_S)+n_0(t)
$$

> [Conferir se há um $k$ omitido no argumento de $g(t-T_S)$ na página 5.]

O receptor toma a decisão no instante $t=mT_S$.

$$
y(mT_S)=\sum_{k=0}^{n}a_kg[(m-k)T_S]+n_0(mT_S)
$$

Separando o símbolo desejado:

$$
\begin{aligned}
y(mT_S)={}&\underbrace{a_mg(0)}_{\text{Símbolo desejado}}\\
&+\underbrace{\sum_{k\ne m}^{n}a_kg[(m-k)T_S]}_{\mathrm{ISI}}\\
&+\underbrace{n_0(mT_S)}_{\text{Ruído}}
\end{aligned}
$$

### Exemplo — canal equivalente discreto

$$
y_k=a_k+0{,}4a_{k-1}+n_k
$$

Para BPSK, $a_k=\pm1$. Sem considerar ruído, suponha $a_k=1$.

Se $a_{k-1}=+1$:

$$
y=1+0{,}4(1)=1{,}4
$$

Se $a_{k-1}=-1$:

$$
y=1+0{,}4(-1)=0{,}6
$$

Considerando o limiar de decisão BPSK sendo zero. Idealmente +1 representa bit 1 e −1 representa bit 0. Sem ISI, os símbolos ficam centrados em +1 e −1. Com ISI de 0,4, os possíveis níveis ficam ±0,6 e ±1,4. A menor distância do limiar cai de 1 para 0,6. Assim, menos ruído é necessário para provocar erro.

## Filtro de transmissão

O filtro de transmissão tem funções principais:

- Controlar a largura de banda.
- Definir forma temporal dos pulsos.

Sem conformação, transições abruptas geram altas frequências.

### Cosseno levantado

$$
g_{RC}(t)=\frac{\operatorname{sinc}(t/T_S)\cos(\alpha\pi t/T_S)}{1-(\alpha2t/T_S)^2}
$$

### Roll-off e largura de banda

Banda base:

$$
B=(1+\alpha)\frac{R_S}2
$$

Banda passante:

$$
B=(1+\alpha)R_S
$$

### Exemplo — 8-PSK

Considere 8-PSK em modulação banda passante com taxa de bits de 10 Mbps. Considere $\alpha=0{,}25$ e $\alpha=1$. Explique as diferenças.

$$
\begin{aligned}
m&=\log_2(8)=3\\
R_b&=mR_S\\
R_S&=\frac{R_b}m=\frac{10\times10^6}3=3{,}33\,\mathrm{Mbaud}
\end{aligned}
$$

Para $\alpha=0{,}25$:

$$
\begin{aligned}
B&=(1+0{,}25)\times3{,}33\times10^6\\
B&=4{,}1625\,\mathrm{MHz}
\end{aligned}
$$

Para $\alpha=1$:

$$
\begin{aligned}
B&=(1+1)\times3{,}33\times10^6\\
B&=6{,}66\,\mathrm{MHz}
\end{aligned}
$$

## Filtro de recepção

Considere um pulso $p(t)$ recebido em AWGN. O filtro que maximiza a relação sinal-ruído no instante de amostragem é o filtro casado:

$$
h_{MF}(t)=Kp^*(t-T_S)
$$

Para os sinais:

$$
p^*(t)=p(t)
$$

O filtro casado maximiza a SNR no instante de decisão.

### Exemplo — amostra de decisão BPSK

Considere um sistema BPSK cuja amostra de decisão é:

$$
y_k=a_k+0{,}3a_{k-1}-0{,}2a_{k-2}+n_k
$$

Considere $n_k=0$, $a_{k-2}=1$, $a_{k-1}=-1$ e $a_k=1$. Agora com $n_k=-0{,}6$.

Para $n_k=0$:

$$
y_k=1+0{,}3(-1)-0{,}2\times1+0=0{,}5\rightarrow+1
$$

Para $n_k=-0{,}6$:

$$
y_k=1+0{,}3(-1)-0{,}2\times1+(-0{,}6)=-0{,}1\rightarrow-1
$$

### Lembrete!

- Filtro de transmissão: controla largura de banda e formação do pulso.
- Filtro de recepção: maximiza SNR e prepara decisão.
- Tx + canal + Rx: minimiza ISI.
