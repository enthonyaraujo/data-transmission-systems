# Unidade 3 — Sistemas de Transmissão de Dados

> Transcrição das anotações do tablet. Inclui ajustes de notação, cálculos e mapeamento autorizados pelo aluno, seguindo as anotações.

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
\text{Bit 1}&\rightarrow A\cos(2\pi f_1t)\\
\text{Bit 0}&\rightarrow A\cos(2\pi f_2t)
\end{aligned}
$$

$f$ muda. O desenho mostra trechos de frequência maior e menor.

### Constelações

**BPSK:** no desenho original, bit 1 no eixo horizontal negativo e bit 0 no positivo. Trata-se da convenção de rotulagem inversa à usada no exemplo PSK anterior e nos exemplos de ISI. Ambas são possíveis; transmissor e receptor devem usar a mesma convenção.

```text
          │
  1 ●─────┼─────● 0
          │
```

**8-PSK:** ordem de modulação.

$$
M=2^n,\qquad n=\log_2(M),\qquad n=3
$$

| Posição angular | Rótulo binário |
| :---: | :---: |
| 0° | `000` |
| 45° | `001` |
| 90° | `010` |
| 135° | `011` |
| 180° | `100` |
| 225° | `101` |
| 270° | `110` |
| 315° | `111` |

Mapeamento binário natural, completado em ordem crescente conforme os seis primeiros rótulos das anotações. Não se trata de mapeamento Gray.

À medida que aumenta a ordem de modulação, mantendo a energia média, os pontos tendem a ficar mais próximos e mais difíceis de distinguir sob o mesmo nível de ruído. A distância entre pontos é indicada por $d$.

**ASK:** dois pontos no eixo positivo, o bit 1 mais próximo da origem e o bit 0 mais afastado.

**AWGN:** aditivo, branco, gaussiano, ruído.

No quadro: ASK + PSK = QAM. 16-QAM, $n=4$ bits. O desenho apresenta agrupamentos em uma grade de quatro por quatro, com espalhamento ao redor dos pontos.

### Taxa de bit e taxa de símbolo

$$
R_B=\text{Taxa de bit}=\frac1{T_B}
$$

$$
R_S=\text{Taxa de símbolo}=\frac1{T_S}
$$

$$
R_B=nR_S
$$

$$
R_S=\frac{R_B}{n}=\frac{\text{Símbolo}}{\text{Segundo}}=\text{baud}
$$

- $R_S$: baud rate.
- $R_B$: bit/segundo.
- $n$: número de bits/símbolo.

### Exemplo — 64-QAM

Em uma modulação 64-QAM, o período do símbolo transmitido é de 1 ms. Qual a taxa de comunicação dessa transmissão binária dessa comunicação?

$$
R_B=\frac{n}{T_S}=\frac6{0{,}001}=6000\,\mathrm{bps}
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
00&:\quad100-45=55^\circ\\
01&:\quad135-100=35^\circ
\end{aligned}
$$

No desenho, o símbolo recebido está a 100°. O menor afastamento angular é 35°, em relação ao símbolo de 135°. Portanto, os bits estimados são `01`.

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
y(t)=\sum_{k=0}^{n}a_kg(t-kT_S)+n_0(t)
$$

O receptor toma a decisão no instante $t=mT_S$. Nesta seção, $m$ é o índice de decisão e $n$ é o último índice da soma; esses índices não representam a quantidade de bits por símbolo.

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
g_{RC}(t)=\frac{\operatorname{sinc}(\pi t/T_S)\cos(\alpha\pi t/T_S)}{1-(\alpha2t/T_S)^2}
$$

Nesta expressão, $\operatorname{sinc}(x)=\sin(x)/x$, conforme a Unidade 2, com valor limite 1 em $x=0$.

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
n&=\log_2(8)=3\\
R_b&=nR_S\\
R_S&=\frac{R_b}n=\frac{10\times10^6}3=3{,}33\,\mathrm{Mbaud}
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
h_{MF}(t)=Kp^*(T_S-t)
$$

Para sinais reais:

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

## Complementos para a lista de exercícios da Unidade 3

> Complementos bibliográficos, não transcrições adicionais de aula. Referência: Lathi e Ding, 4ª ed., seções 7.3, 7.6–7.9, 10.1–10.3 e 10.6. Seleção baseada na [Lista 3](Lista-Exercicios-Un3.md).

### Constelação, energia e largura de banda

Um símbolo complexo $z=I+jQ$ tem amplitude e fase dadas por:

$$
|z|=\sqrt{I^2+Q^2},\qquad \theta=\operatorname{atan2}(Q,I)
$$

Em M-PSK, com raio $A$, $\theta_k=\theta_0+2\pi k/M$. A decisão escolhe o ponto mais próximo do sinal recebido. No código Gray, pontos vizinhos diferem por um bit; um mapeamento circular possível para PSK é o Gray refletido, $g=k\oplus\lfloor k/2\rfloor$ (com XOR bit a bit). A fase inicial e o sentido precisam ser definidos.

Para M-PAM (banda-base) usam-se $M$ amplitudes reais; para M-QAM quadrada, $\sqrt M$ níveis em cada eixo. As energias e taxas estão relacionadas por:

$$
n=\log_2 M,\quad R_b=nR_S,\quad E_s=nE_b
$$

$$
P_r=R_bE_b=R_SE_s,\quad \eta=\frac{R_b}{BW}
$$

Em banda-base, $B=(1+\alpha)R_S/2$; em banda passante, $B=(1+\alpha)R_S$. Aumentar $M$ permite mais bits por símbolo, mas tende a reduzir a distância entre pontos para a mesma energia média e exigir maior SNR para preservar a taxa de erros.

Para FSK binária, usando a estimativa de Carson do livro (banda de mensagem aproximada por $R_b$):

$$
\Delta f=\frac{|f_1-f_0|}{2},\quad BW\approx2(\Delta f+R_b)
$$

A largura real depende do formato dos pulsos e da definição de banda.

### Probabilidade de erro em AWGN

Use as fórmulas fornecidas no enunciado quando houver. Para os exercícios que não fornecem expressão, as relações abaixo são para símbolos equiprováveis, detecção coerente ideal, sem ISI, e Gray nas aproximações de BER M-árias.

$$
\gamma_b=\frac{E_b}{N_0},\qquad \gamma_s=\frac{E_s}{N_0}=n\gamma_b
$$

$$
Q(x)=\frac12\operatorname{erfc}\left(\frac{x}{\sqrt2}\right)
$$

BPSK e QPSK Gray:

$$
P_b=\frac12\operatorname{erfc}(\sqrt{\gamma_b})
$$

M-PAM ou M-ASK coerente com níveis simétricos igualmente espaçados (aproximação Gray):

$$
P_b\approx\frac{M-1}{Mn}\operatorname{erfc}
\left(\sqrt{\frac{3n}{M^2-1}\gamma_b}\right)
$$

M-PSK para $M\geq4$, aproximação de vizinhos mais próximos:

$$
P_b\approx\frac1n\operatorname{erfc}
\left(\sqrt{n\gamma_b}\sin\frac{\pi}{M}\right)
$$

M-QAM quadrada (por exemplo, 16, 64, 256), com Gray:

$$
P_b\approx\frac{2}{n}\left(1-\frac1{\sqrt M}\right)
\operatorname{erfc}\left(\sqrt{\frac{3n\gamma_b}{2(M-1)}}\right)
$$

Para a probabilidade de erro de **símbolo**, não confundir com BER:

$$
u=Q\left(\sqrt{\frac{3\gamma_s}{M-1}}\right)
$$

$$
P_e=1-\left[1-2\left(1-\frac1{\sqrt M}\right)u\right]^2
$$

A última expressão é para QAM quadrada. Aumentar em 1 bit/símbolo pode produzir ordem não quadrada. Na questão 2, se for adotada uma constelação retangular com $M_I$ níveis em I e $M_Q$ em Q, ambos igualmente espaçados e com a mesma distância mínima, uma extensão do raciocínio de decisão independente dos dois eixos da seção 10.6.6 é:

$
M=M_IM_Q,\quad
u=Q\left(\sqrt{\frac{6\gamma_s}{M_I^2+M_Q^2-2}}\right)
$

$
P_e=1-\left[1-2\left(1-\frac1{M_I}\right)u\right]
\left[1-2\left(1-\frac1{M_Q}\right)u\right]
$

Para $M_I=M_Q=\sqrt M$, recupera-se a expressão quadrada. Esta extensão algébrica serve apenas para a questão 2, caso se adote QAM retangular. O enunciado não especifica a geometria para ordem não quadrada; registrar a hipótese usada, pois uma constelação cruzada tem desempenho diferente.

Para obter a energia mínima a partir da BER, isolar $\gamma_b$ com $\operatorname{erfc}^{-1}$. Exemplo para QPSK:

$$
\gamma_b=[\operatorname{erfc}^{-1}(2P_b)]^2
$$

Converter para dB: $10\log_{10}(\gamma_b)$. Em Python, pode-se usar scipy.special.erfc e erfcinv; em MATLAB, erfc e erfcinv.

### Balanço de enlace

A BER determina a energia necessária na entrada do receptor:

$$
P_{r,\min}=\gamma_{b,\min}R_bN_0
$$

$$
P_{r,\mathrm{dBm}}=10\log_{10}\frac{P_r}{10^{-3}}
$$

$$
P_{t,\mathrm{dBm}}=P_{r,\mathrm{dBm}}+L_p+L_{ad}+M_p-G_t-G_r
$$

$L_p$: perda de propagação; $L_{ad}$: perdas adicionais; $M_p$: margem de projeto (dB); $G_t,G_r$: ganhos das antenas (dBi). Para cabo com atenuação $a$ em dB/km e sem outras perdas, $d_{\max}=(P_{t,\mathrm{dBm}}-P_{r,\min,\mathrm{dBm}})/a$.

### Critério de Nyquist para ISI nula

Para a resposta equivalente normalizada $g(t)$:

$$
g(kT_S)=
\begin{cases}
1,&k=0\\
0,&k\ne0
\end{cases}
$$

Assim, mesmo se pulsos vizinhos se sobrepõem no tempo, sua contribuição é nula no instante correto de decisão. Na expressão de $y(mT_S)$ estudada em aula, a soma de ISI desaparece.

### Roll-off, RC e RRC

O fator $\alpha$ varia de 0 a 1. Um valor menor economiza banda; um maior permite transições espectrais mais suaves e, para cosseno levantado ideal, pulsos com caudas temporais que decaem mais rapidamente que o sinc ideal de $\alpha=0$. A escolha depende da banda e da tolerância a erros de sincronização.

Em um canal ideal, dois filtros raiz de cosseno levantado (RRC) iguais, um no transmissor e outro casado no receptor, produzem a resposta cosseno levantado (RC):

$$
H_{RRC}(f)H_{RRC}(f)=H_{RC}(f)
$$

Isso combina conformação de pulso e filtragem casada, satisfazendo Nyquist no instante correto. Um canal dispersivo altera a resposta equivalente, podendo introduzir ISI; o filtro casado sozinho não garante a sua eliminação.

### Diagrama de olho

O diagrama de olho é obtido sobrepondo segmentos do sinal recebido sincronizados ao período do símbolo. A abertura vertical indica margem contra perturbações de amplitude, e a horizontal indica tolerância a erro de temporização. Maior fechamento indica menor margem de decisão; a amostragem deve ocorrer perto do centro da abertura máxima. A BER não é determinada somente pela abertura sem conhecer o ruído.

### Filtro casado e SNR

Para pulso $p(t)$ de duração $T_S$, em AWGN com DEP bilateral $N_0/2$:

$$
h_{MF}(t)=Kp^*(T_S-t)
$$

A energia do pulso é acumulada por correlação no instante ótimo $T_S$. Para BPSK ideal, a SNR na saída da amostra é $2E_b/N_0$. A filtragem casada maximiza essa relação, mas não substitui a condição de Nyquist para ausência de ISI.
