# Lista de exercícios — Unidade 2

Universidade Federal Rural do Semi-Árido (UFERSA) — STD — Professor Francisco Segundo.

> Transcrição dos enunciados e das respostas manuscritas presentes no PDF. Os registros originais de itens pendentes foram preservados; os complementos elaborados por IA aparecem em seções próprias e não constituem gabarito oficial. Resultados e possíveis erros do original não foram corrigidos.

Todas as questões devem estar justificadas!

## Questão 1

A digitalização de sinais de voz é comumente realizada pelo esquema PCM (pulse code modulation), padronizado pela ITU-T na recomendação G711. Esse esquema é realizado por um conjunto de operações no sinal de entrada, cuja sequência correta é:

a) filtragem passa-alta, quantização, codificação, amostragem e compressão.

b) filtragem passa-baixa, amostragem, compressão, quantização e codificação.

c) amostragem, filtragem passa-baixa, codificação e quantização.

d) filtragem passa-alta, quantização, amostragem, compressão e codificação.

e) filtragem passa-baixa, amostragem, compressão, quantização e decompressão.

### Resolução manuscrita

Alternativa b).

Na recomendação ITU-T G711, o processamento do sinal de voz obedece rigorosamente às seguintes etapas sequenciais:

1. Filtragem passa-baixa: para eliminar os componentes de frequências superiores para evitar sobreposição de espectro.
2. Amostragem: o sinal filtrado e limitado em banda é amostrado periodicamente a uma taxa de 8 amostras [conferir unidade], gerando um sinal PAM discreto no tempo.
3. Compressão: como a voz humana apresenta maior ocorrência de baixas amplitudes, aplica-se uma curva de compressão logarítmica nas amostras.
4. Quantização: as amostras comprimidas são mapeadas em um conjunto finito de 256 níveis discretos de amplitude para sinais fracos e passos maiores para sinais fortes.
5. Codificação: cada nível quantizado é representado por uma palavra binária de 8 bits por amostra.

---

## Questão 2

Considerando que um sinal seja transmitido em uma portadora de 200 MHz e largura de banda de 10 MHz e que, para a demodulação digital, esse sinal seja amostrado a uma taxa 20% maior que a frequência de amostragem de Nyquist, então, se a amostragem ocorrer a 4 bits por amostra, a taxa de bits desse sinal, em Gbps, será igual a

a) 0,820.

b) 1,008.

c) 1,680.

d) 1,920.

e) 1,968.

### Resolução manuscrita

Alternativa e) 1,968.

$$
\begin{aligned}
f_c&=200\,\mathrm{MHz},\quad BW=10\,\mathrm{MHz}\\
f_s&=1{,}2f_N,\quad m=4\\
f_{\min}&=f_c-BW/2=200-10/2=195\,\mathrm{MHz}\\
f_{\max}&=f_c+BW/2=200+10/2=205\,\mathrm{MHz}\\
f_N&=2f_{\max}=2\times205=410\,\mathrm{MHz}\\
f_s&=1{,}2f_N=1{,}2\times410=492\,\mathrm{MHz}\\
R_b&=f_s m=492\,\mathrm{MHz}\times4\,\mathrm{bits/amostra}\\
&=1968\,\mathrm{Mbps}=1{,}968\,\mathrm{Gbps}
\end{aligned}
$$

---

## Questão 3

A informação contida num sinal analógico é transmitida através de um sistema PCM com precisão de ± 0,1%. O sinal analógico tem uma banda de 100 Hz e uma gama de amplitudes compreendida entre -10 e +10 V. Determine:

a) O valor mínimo da frequência de amostragem.

b) O número de bits de cada palavra PCM.

c) O débito binário correspondente à frequência de amostragem mínima.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }f_{s,\min}&=2BW=2\times100\,\mathrm{MHz}=200\,\mathrm{MHz}\\
\text{b) }e_{\max}&=\frac{\Delta V}{2}=\frac{m_p}{L}\\
0{,}001m_p&=\frac{m_p}{L}\\
L&=\frac{m_p}{0{,}001m_p}=1000\,\text{níveis}\\
L&=2^m\Rightarrow m=\log_2(L)=\log_2(1000)=10\,\mathrm{bits}\\
\text{c) }R_b&=f_{s,\min}m=200\times10=2000\,\mathrm{bps}
\end{aligned}
$$

$m_p$: amplitude de pico. [Conferir MHz escrito no item a, pois o enunciado informa Hz.]

### Conferência de unidades — proposta de revisão

O enunciado fornece uma largura de banda de 100 Hz, logo a frequência mínima de amostragem é 200 Hz, e não 200 MHz. Com 10 bits por amostra, a taxa é 2.000 bit/s, como já consta no item c.

---

## Questão 4

Um sinal analógico é amostrado, quantizado e codificado em PCM binário, tendo sido usada uma frequência de amostragem de 8 kHz e 64 níveis de quantização. A forma de onda binária é transmitida através de um canal em banda-base usando modulação de amplitude de impulsos (PAM) discreta. Determine a largura de banda mínima necessária para transmitir o sinal PCM modulado se os impulsos PAM puderem ter 2, 4 ou 8 níveis de amplitude.

### Resolução manuscrita

$$
\begin{aligned}
L&=64=2^m\Rightarrow m=\log_2(64)=6\,\mathrm{bits/amostra}\\
R_b&=mf_s=6\times8000=48000\,\mathrm{bps}=48\,\mathrm{kbps}\\
BW_{\min}&=\frac{R_s}{2}=\frac{R_b}{2\log_2(M)}\\
M=2:\quad BW_{\min}&=\frac{48000}{2\log_2(2)}=24\,\mathrm{kHz}\\
M=4:\quad BW_{\min}&=\frac{48000}{2\log_2(4)}=12\,\mathrm{kHz}\\
M=8:\quad BW_{\min}&=\frac{48000}{2\log_2(8)}=8\,\mathrm{kHz}
\end{aligned}
$$

---

## Questão 5

Especifique a frequência de Nyquist e o correspondente intervalo de Nyquist para cada um dos seguintes sinais:

a) $g(t)=\operatorname{sinc}(100t)$

b) $g(t)=0{,}5\operatorname{sinc}^2(100t)+3$

c) $g(t)=\operatorname{sinc}(100t)+\operatorname{sinc}^2(100t)+12$

### Resolução manuscrita

**a)**

$$
\begin{aligned}
\operatorname{sinc}(\omega t)&=\frac{\sin(\omega t\pi)}{\omega t\pi}\\
g(t)&=\operatorname{sinc}(100t)=\frac{\sin(100\pi t)}{100\pi t}\\
f_{\max}&=\frac{100\pi}{2\pi}=50\,\mathrm{Hz}\\
f_N&=2f_{\max}=2\times50=100\,\mathrm{Hz}\\
T_N&=\frac1{f_N}=\frac1{100}=10\,\mathrm{ms}
\end{aligned}
$$

**b)**

$$
\begin{aligned}
g(t)&=\frac{\operatorname{sinc}^2(100t)}2+3\\
&=\frac12\frac{\sin^2(100\pi t)}{(100\pi t)^2}\\
\sin^2(100\pi t)&=\frac{1-\cos(2\times100\pi t)}2\\
g(t)&=\frac{1-\cos(200\pi t)}{4(100\pi t)^2}\\
f_{\max}&=\frac{200\pi}{2\pi}=100\,\mathrm{Hz}\\
f_N&=2\times100=200\,\mathrm{Hz}\\
T_N&=\frac1{200}=5\,\mathrm{ms}
\end{aligned}
$$

[O termo constante +3 deixa de aparecer nas etapas manuscritas.]

**c)**

$$
\begin{aligned}
g(t)&=\operatorname{sinc}(100t)+\operatorname{sinc}^2(100t)+12\\
&=\frac{\sin(100\pi t)}{100\pi t}+\frac{\sin^2(100\pi t)}{(100\pi t)^2}+12\\
&=\frac{\sin(100\pi t)}{100\pi t}+\frac{1-\cos(200\pi t)}{2(100\pi t)^2}+12\\
\omega_{\max}&=\max(\omega_1,\omega_2)=\max(100\pi,200\pi)=200\pi\\
f_{\max}&=\frac{200\pi}{2\pi}=100\,\mathrm{Hz}\\
f_N&=2\times100=200\,\mathrm{Hz}\\
T_N&=\frac1{200}=5\,\mathrm{ms}
\end{aligned}
$$

---

## Questão 6

As seguintes sentenças referem-se à modulação PAM. Qual delas é verdadeira?

I. O sinal modulado consiste em um conjunto de pulsos, cuja amplitude depende da amplitude do sinal modulante analógico. Para a reconstrução adequada do sinal modulante, a frequência desses pulsos deve ser pelo menos igual à frequência do sinal modulante.

II. O sinal modulado consiste no conjunto de pulsos, cuja largura depende da amplitude do sinal modulante analógico.

III. O sinal modulado consiste em um conjunto de pulsos, cuja amplitude depende da amplitude do sinal modulante analógico. Para a reconstrução adequada do sinal modulante, a frequência desses pulsos deve ser pelo menos duas vezes frequência do sinal modulante.

IV. O sinal modulado consiste no conjunto de pulsos, cuja largura depende da frequência do sinal modulante analógico.

V. O sinal modulado consiste no conjunto de pulsos, cuja posição depende da frequência do sinal modulante analógico.

VI. O sinal modulado consiste em uma onda senoidal, cuja fase depende da amplitude do sinal modulante analógico.

### Resolução manuscrita

I. Falsa, tem que ser pelo menos 2 vezes maior.

II. Não é característica do PAM, e sim do PWM.

III. Verdade, $f_s\geq2f_{\max}$.

IV. Não é característica do PAM.

V. Característica do PPM.

VI. Remete à modulação por fase.

Somente a III verdadeira.

---

## Questão 7

Qual das alternativas acima diz respeito ao PWM?

### Resolução manuscrita

Apenas a 2 (II). O sinal modulado consiste no conjunto de pulsos, cuja largura depende da amplitude do sinal modulante analógico.

---

## Questão 8

Quando ocorre o aliasing? Explique

### Resolução manuscrita

O aliasing ocorre quando duas frequências se sobrepõem, ou seja, quando $f_N<2f_{\max}$, quando não respeita a frequência de Nyquist.

### Conferência de notação — proposta de revisão

A condição de aliasing é que a frequência de amostragem efetivamente utilizada seja inferior ao dobro da frequência máxima do sinal. O símbolo f_N, adotado nas aulas para a frequência de Nyquist, representa justamente esse dobro; a desigualdade do manuscrito deve ser lida com f_s no lugar de f_N.

---

## Questão 9

Seja $x(t)=\Pi\left(\frac{t}{2W}\right)$. Determine o valor mínimo da frequência de amostragem, sabendo que a primeira passagem de X(f) por zero define a largura de banda mínima de x(t), sem que isso se introduza distorção apreciável nesse sinal relativamente à sua forma original. Quais precauções que se devem tomar para que possa evitar o efeito perturbador com caráter de distorção provocado pelo fenômeno aliasing?

### Resolução manuscrita

$$
\Pi\left(\frac{t}{2W}\right)=\begin{cases}0,&-W<t<W\\1,&|t|>W\end{cases}
$$

[Conferir os valores 0 e 1 escritos na definição, página 18.]

$$
\begin{aligned}
X(f)&=\int_{-\infty}^{\infty}x(t)e^{-j2\pi ft}\,dt\\
&=\int_{-W}^{W}e^{-j2\pi ft}\,dt\\
&=\left[\frac{e^{-j2\pi ft}}{-j2\pi f}\right]_{-W}^{W}\\
X(f)&=\frac{e^{-j2\pi fW}-e^{j2\pi fW}}{j2\pi fW}\\
\sin(x)&=\frac{e^{jx}-e^{-jx}}{2j}\\
X(f)&=\frac{-2j\sin(2\pi fW)}{-j2\pi f}\\
X(f)&=2W\operatorname{sinc}(2Wf)\\
X(f)=0&\Leftrightarrow\sin(2\pi fW)=0,\quad f\ne0\\
2\pi fW&=k\pi,\quad k=\pm1,\pm2,\ldots\\
f_k&=\frac{k}{2W}\Rightarrow f_1=\frac1{2W}\\
B_{ef}&=\frac1{2W}\\
f_{\min}&=2B_{ef}=2\left(\frac1{2W}\right)=\frac1W\,\mathrm{Hz}
\end{aligned}
$$

[Conferir os sinais e o W no denominador da etapa intermediária. A parte sobre precauções não foi respondida no manuscrito.]

### Complemento de resolução — elaborado por IA

**Precauções contra aliasing:** antes do amostrador, utilizar um filtro passa-baixa anti-aliasing que limite o espectro à banda efetiva adotada; escolher uma frequência de amostragem que respeite Nyquist.

$$
f_s\geq2B_{ef}=\frac{1}{W}
$$

Na prática, escolher uma taxa superior ao mínimo permite uma faixa de transição para o filtro. Como o pulso retangular não tem banda estritamente limitada, a reconstrução baseada na primeira passagem por zero é aproximada, conforme a hipótese do enunciado.

### Conferência de definição — proposta de revisão

A integral utilizada no manuscrito corresponde ao pulso retangular igual a 1 dentro do intervalo de −W a W e igual a 0 fora dele, o inverso dos valores registrados na primeira expressão. O resultado final de 1/W Hz permanece coerente com essa integral e a hipótese de largura de banda efetiva do enunciado.

---

## Questão 10

No diagrama de blocos abaixo, é apresentado um sistema responsável por realizar a digitalização de um sinal x(t), cujo espectro de frequência é dado:

Dados: fa = 80 kHz e fb = 100 kHz e o conversor AD utiliza uma frequência de amostragem cinquenta por cento maior do que a teoricamente mínima necessária para a reconstrução do sinal a partir de suas amostras. Diante do exposto:

a) sabendo que o “Filtro Desconhecido” e de 1ª ordem e que sua função seja impedir que ocorra o mascaramento (aliasing), determine se o “Filtro Desconhecido” e passa-baixa, passa-faixa, rejeita-faixa ou passa-alta e defina os limites máximo e mínimo para sua(s) frequência(s) de corte em função de fa e/ou fb;

b) Determine a frequência de amostragem do amostrador.

```text
x(t) → Filtro desconhecido → Conversor A/D → Multiplicador → Filtro passa-baixa digital → Decimador → y[n]
```

O espectro desenhado é nulo antes de $f_a$, cresce linearmente a partir de $f_a$, mantém um patamar e cai a zero em $f_b$. O multiplicador recebe uma exponencial complexa [expoente a confirmar na página 3].

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }80\,\mathrm{kHz}&\leq f\leq100\,\mathrm{kHz}\\
f_c&\geq f_b=100\,\mathrm{kHz}\\
\frac{f_s}2&=150\,\mathrm{kHz}\\
f_b\leq f_c&\leq\frac{f_s}2\Rightarrow100\,\mathrm{kHz}\leq f_c\leq150\,\mathrm{kHz}\\
\text{b) }f_{\max}&=100\,\mathrm{kHz}\\
f_N&=2\times100=200\,\mathrm{kHz}\\
f_s&=(1+0{,}5)f_N=1{,}5\times200=300\,\mathrm{kHz}
\end{aligned}
$$

[O tipo de filtro não está escrito expressamente na resolução.]

### Complemento de resolução — elaborado por IA

**a)** O filtro desconhecido deve ser passa-baixa (anti-aliasing), seguindo o método de amostragem da Unidade 2. A frequência de corte precisa preservar a maior frequência útil e limitar as componentes que possam gerar aliasing:

$$
f_b\leq f_c\leq\frac{f_s}{2}=\frac{3f_b}{2}
$$

$$
100\,\mathrm{kHz}\leq f_c\leq150\,\mathrm{kHz}
$$

Um filtro de primeira ordem real não elimina completamente as componentes acima do corte; o intervalo é a condição teórica adotada no exercício.

---

## Questão 11

Considerando que um sinal seja transmitido em uma portadora de 200 MHz e largura de banda de 10 MHz e que, para a demodulação digital, esse sinal seja amostrado a uma taxa 20% maior que a frequência de amostragem de Nyquist, então, se a amostragem ocorrer a 4 bits por amostra, qual deve ser a taxa de bits desse sinal?

### Resolução manuscrita

$$
\begin{aligned}
f_c&=200\,\mathrm{MHz},\quad BW=10\,\mathrm{MHz}\\
f_{\min}&=f_c-BW/2=200-10/2=195\,\mathrm{MHz}\\
f_{\max}&=f_c+BW/2=200+10/2=205\,\mathrm{MHz}\\
f_N&=2f_{\max}=2\times205=410\,\mathrm{MHz}\\
f_s&=1{,}2f_N=1{,}2\times410=492\,\mathrm{MHz}\\
R_b&=4f_s=4\times492\times10^6=1{,}968\,\mathrm{Gbps}
\end{aligned}
$$

---

## Questão 12

Um reservatório de água possui um transdutor de nível com saída analógica de 0 a 10 V. Se a saída do transdutor indicar 6 V, qual o número binário fornecido após a conversão A/D com resolução de 8 bits conectado à saída do transdutor?

### Resolução manuscrita

Transdutor de nível → 6 V → conversor A/D de 8 bits.

$$
\begin{aligned}
V_{\max}&=10\,\mathrm{V},\quad V_{\min}=0\,\mathrm{V},\quad V_{in}=6\,\mathrm{V}\\
L&=2^m=2^8=256\Rightarrow0\text{ a }255\\
D&=\left(\frac{6-0}{10-0}\right)\times255=153=10011001_2
\end{aligned}
$$

---

## Questão 13

Um sistema PCM utiliza uma taxa de amostragem de 32 kHz e 12 bits por amostra para codificar um sinal de voz com uma largura de banda de 10 kHz. Sabendo que o sinal é uniformemente quantizado, responda às seguintes perguntas:

a) Calcule a relação sinal-ruído (SNR) teórica, em dB, devido ao ruído de quantização.

b) Suponha que a potência do sinal de entrada seja de 0,5 W e que o ruído adicionado pelo sistema (além do ruído de quantização) seja de 0,001 W. Qual seria a relação sinal-ruído total do sistema, em dB, levando em consideração tanto o ruído de quantização quanto o ruído adicional?

### Resolução manuscrita

Dados: $f_s=32\,\mathrm{kHz}$, $m=12$ bits, $BW=10\,\mathrm{kHz}$.

Primeiro verificar se a amostragem satisfaz:

$$
\begin{aligned}
f_N&=2B=20\,\mathrm{kHz}<32\,\mathrm{kHz}\\
R_b&=mf_s=12(32000)=384\,\mathrm{kbps}\\
\text{a) }SNR_q(\mathrm{dB})&=6{,}02m+1{,}76=6{,}02\times12+1{,}76=74\,\mathrm{dB}\\
\text{b) }SNR_q&=\frac{P_s}{P_N}=\frac32\cdot2^{2m}=\frac32\cdot2^{2\times12}=25165824\\
P_N&=\frac{P_s}{SNR_q}=\frac{0{,}5}{25165824}=1{,}9868\times10^{-8}\,\mathrm{W}
\end{aligned}
$$

[O cálculo do SNR total ainda não foi concluído.]

### Complemento de resolução — elaborado por IA

**b) Continuação:** somando o ruído de quantização calculado no manuscrito ao ruído adicional, assumindo contribuições de potência aditivas:

$$
\begin{aligned}
P_{N,total}&=1{,}9868\times10^{-8}+0{,}001\\
&=0{,}001000019868\,\mathrm{W}\\
SNR_{total}&=\frac{0{,}5}{0{,}001000019868}\\
&\approx499{,}99\\
SNR_{total,dB}&=10\log_{10}(499{,}99)\\
&\approx26{,}99\,\mathrm{dB}
\end{aligned}
$$

O ruído adicional domina o ruído de quantização neste caso.

---

## Questão 14

Considere um sistema de comunicação digital que utiliza codificação de linha NRZ-L (Non-Return-to-Zero-Level) e está operando a uma taxa de 1 Mbps. Agora, deseja-se mudar o sistema para utilizar a codificação Manchester.

a) Qual é a principal diferença entre a codificação NRZ-L e a codificação Manchester em termos de forma de onda e sincronização?

b) Qual será a nova largura de banda necessária para o sistema após a mudança para a codificação Manchester? Considere que a codificação NRZ-L ocupa uma largura de banda igual à metade da taxa de bits.

### Resolução manuscrita

$R_b=1\,\mathrm{Mbps}$.

**a)** NRZ-L: representa os bits 0 e 1 por níveis de tensão diferentes mantendo o nível durante todo o intervalo de bit.

Manchester: representa os bits por transições de tensão no meio de cada intervalo de bit.

**b)**

$$
\begin{aligned}
B_{NRZ}&=\frac{R_b}2=\frac{1\times10^6}2=500\,\mathrm{kHz}\\
B_{Manchester}&\approx R_b=1\,\mathrm{MHz}\\
\frac{B_{Manchester}}{B_{NRZ}}&=\frac{1\,\mathrm{MHz}}{0{,}5\,\mathrm{MHz}}=2
\end{aligned}
$$

---

## Questão 15

Um sinal de televisão (vídeo e áudio) tem largura de banda de 4,5 MHz. Esse sinal é amostrado e codificado em binário para produzir um sinal PCM.

a) Determine a taxa de amostragem quando o sinal for amostrado a uma taxa 20% acima da taxa de Nyquist;

b) Se as amostras forem quantizadas em 1024 níveis, determine o número de bits necessários a codificação de cada amostras.

c) Determine a taxa de transmissão do sinal codificado em binário e a mínima largura de banda necessária para transmissão do sinal.

### Resolução manuscrita

$$
\begin{aligned}
BW&=4{,}5\,\mathrm{MHz},\quad f_s=1{,}2f_N,\quad L=1024\\
\text{a) }f_N&=2BW=2\times4{,}5\,\mathrm{MHz}=9\,\mathrm{MHz}\\
f_s&=1{,}2\times9\,\mathrm{MHz}=10{,}8\,\mathrm{MHz}\\
\text{b) }L&=2^m\Rightarrow m=\log_2(L)=\log_2(1024)=10\\
\text{c) }R_b&=mf_s=10\times10{,}8\,\mathrm{MHz}=108\,\mathrm{Mbps}\\
BW_{\min}&=\frac{R_b}2=\frac{108M}2=54\,\mathrm{MHz}
\end{aligned}
$$

---

## Questão 16

Sabendo que a multiplexação é a junção de todos os sinais de um sistema a ser enviado em um meio de transmissão, por exemplo, um cabo. Um hospital contratou um especialista para transmitir o eletrocardiograma de 10 pacientes para uma central. Esses sinais devem ser multiplexados e enviados por um cabo. A largura de banda do sinal do eletrocardiograma é de 100 Hz e este deve ser amostrado em três vezes a frequência de Nyquist e o erro de quantização deve ser no máximo de 0,25% do valor de pico. Determine a largura de banda mínima necessária para transmitir esses sinais.

### Resolução manuscrita

$$
\begin{aligned}
BW&=100\,\mathrm{Hz}\\
f_N&=2BW=2\times100=200\,\mathrm{Hz}\\
f_s&=3f_N\\
e&=0{,}25\%m_p=0{,}0025m_p\\
e_{\max}&=\frac{m_p}L\Rightarrow0{,}0025m_p=\frac{m_p}L\\
L&=\frac1{0{,}0025}=400\\
L&=2^m\Rightarrow m=\log_2(400)\approx8{,}64\\
m=8&\Rightarrow L=256\\
m=9&\Rightarrow L=512\\
R_b&=mf_s=9\times3f_N=9\times3\times200=5{,}4\,\mathrm{kbps}\\
R_{b,total}&=10\times5400=54\,\mathrm{kbps}\\
B_{\min}&=\frac{54K}2=27\,\mathrm{kHz}
\end{aligned}
$$

$m_p$: valor de pico. Selecionado $m=9$.

---

## Questão 17

Uma empresa deseja transmitir voz digitalizada utilizando PCM em um enlace cabeado que possui largura de banda física limitada a 300 kHz. O sistema PCM deverá operar com:

- Faixa de áudio da voz até 4 kHz

- Quantização uniforme de 8 bits por amostra

- O engenheiro pode escolher entre três códigos de linha: NRZ, RZ e Manchester. O canal possui ainda uma relação sinal-ruído (SNR) mínima de 18 dB, suficiente para transmissão digital desde que a taxa de bits não exceda a capacidade efetiva do canal. Considere:

- Para NRZ: $B\approx R_b/2$

- Para RZ: $B\approx R_b$

- Para Manchester: $B\approx R_b$

- Capacidade aproximada do canal (sem modulação): $C=B\log_2(1+SNR)$ $SNR=18\,\mathrm{dB}\Rightarrow63:1$

Perguntas:

a) Determine a taxa de amostragem máxima $f_s$ permitida para cada codificação de linha.

b) Determine para qual(is) código(s) o enlace consegue suportar um sistema PCM de 8 bits por amostra.

c) Escolha o código mais adequado e justifique tecnicamente (considerando sincronismo, DC, largura de banda e eficiência).

### Resolução manuscrita

Dados: $BW=300\,\mathrm{kHz}$, $m=8$, $f_{\max}=4\,\mathrm{kHz}$.

**a) NRZ**

$$
\begin{aligned}
B&\approx R_b/2\Rightarrow R_b=2B=2\times300\,\mathrm{kHz}=600\,\mathrm{kHz}\\
R_b&=mf_s\Rightarrow f_s=R_b/8=600/8=75\,\mathrm{kHz}
\end{aligned}
$$

**RZ**

$$
\begin{aligned}
B&\approx R_b=300\,\mathrm{kHz}\\
f_s&=300\,\mathrm{kHz}/8=37{,}5\,\mathrm{kHz}
\end{aligned}
$$

**Manchester**

$$
\begin{aligned}
B&\approx R_b=300\,\mathrm{kHz}\\
f_s&=300\,\mathrm{kHz}/8=37{,}5\,\mathrm{kHz}
\end{aligned}
$$

**b)**

$$
\begin{aligned}
f_{s,\min}&=2f_{\max}=2\times4\,\mathrm{kHz}=8\,\mathrm{kHz}\\
R_{b,\min}&=mf_{s,\min}=8\times8K=64\,\mathrm{kbps}\\
B_{NRZ}&=64K/2=32\,\mathrm{kHz}<300\,\mathrm{kHz}\\
B_{RZ}&=64\,\mathrm{kHz}<300\,\mathrm{kHz}\\
B_{Manchester}&\approx64\,\mathrm{kHz}<C=300\log_2(1+63{,}1)=1{,}8\,\mathrm{Mbps}
\end{aligned}
$$

Logo todos os 3 são viáveis para essa configuração.

**c)** Pendente — sem resolução manuscrita.

### Complemento de resolução — elaborado por IA

**c)** Escolher Manchester se a prioridade for o sincronismo e a ausência de componente DC ideal. A transição no meio de cada bit auxilia a recuperação do relógio. Para a taxa mínima calculada, os três códigos são viáveis:

| Código | Banda aproximada para 64 kbps | Eficiência aproximada |
| --- | ---: | ---: |
| NRZ | 32 kHz | 2 bit/s/Hz |
| RZ | 64 kHz | 1 bit/s/Hz |
| Manchester | 64 kHz | 1 bit/s/Hz |

$$
C=300\times10^3\log_2(1+63{,}1)\approx1{,}8\,\mathrm{Mbps}
$$

A taxa de 64 kbps é inferior a essa capacidade. Manchester ocupa apenas 64 dos 300 kHz disponíveis, portanto a perda de eficiência em relação ao NRZ é aceitável. Se a economia de banda fosse o requisito principal, NRZ seria preferível.

### Conferência de unidades — proposta de revisão

A largura de banda de 64 kHz deve ser comparada à largura de banda disponível de 300 kHz. Já a taxa de 64 kbps deve ser comparada à capacidade de Shannon de aproximadamente 1,8 Mbps. Ambos os limites são satisfeitos; não se comparam diretamente kHz e Mbps.

---

## Questão 18

Uma rede industrial utiliza cabos metálicos com forte interferência eletromagnética. Para garantir robustez e sincronismo, optou-se pela codificação Manchester. Os requisitos do projeto são:

- Capacidade mínima desejada: 1,2 Mbps

- O enlace possui largura de banda elétrico-física de 2 MHz

- O SNR mínimo garantido no ambiente é de 12 dB

- Para Manchester:

$B\approx R_b$

- A equação da capacidade de Shannon é: $C=B\log_2(1+SNR)$

Perguntas:

a) Verifique, usando Shannon, se o canal pode suportar a capacidade mínima requerida.

b) Determine a taxa de bits máxima permitida pelo canal usando codificação Manchester.

c) Com base no resultado anterior, determine se a rede atende ao requisito de 1,2 Mbps. Se não atender, proponha duas alternativas de engenharia para tornar o sistema viável (ex.: mudança de código de linha, blindagem, repetidores, etc.).

d) Explique por que a codificação Manchester é preferida em ambientes industriais com alto ruído, mesmo ocupando mais largura de banda que NRZ.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }SNR&=10^{12/10}=15{,}85\\
C&=B\log_2(1+SNR)\\
&=2\times10^6\log_2(1+15{,}85)=8{,}15\,\mathrm{Mbits}
\end{aligned}
$$

Como 1,2 MHz < 8,15 MHz não viola o limite de Shannon. [Unidades conforme o manuscrito.]

$$
\begin{aligned}
\text{b) }B&\approx R_b=2\,\mathrm{MHz}\Rightarrow R_{b,\max}\\
\text{c) }1{,}2\,\mathrm{Mbps}&<2\,\mathrm{Mbps}<8{,}15\,\mathrm{Mbps}
\end{aligned}
$$

O enlace satisfaz.

**d)** Manchester melhora o sincronismo e elimina o DC ideal, pagando por isso com maior largura de banda.

### Conferência de unidades — proposta de revisão

A capacidade de Shannon calculada é aproximadamente 8,15 Mbps, e a taxa máxima com Manchester é aproximadamente 2 Mbps. A conclusão de viabilidade permanece, pois 1,2 Mbps é inferior aos dois limites.

---

## Questão 19

[TRABALHO em trio (no máximo)] Utilizando o Matlab ou scilab, queremos transmitir digitalmente um sinal de áudio mediante um sistema em banda base, utilizando modulação PCM e codificação de linha. Os primeiros blocos representam um conversor analógico-digital. O bloco quantizador mapeia as amostras em tempo discreto do sinal de voz para um alfabeto infinito (níveis de quantização). O codificador associa a cada símbolo discreto do quantizador uma palavra binária. Cabe ao bloco mapeador associar a cada bit um valor de tensão transformando-o no sinal em banda básica. Este valor depende da codificação de linha que será utilizada. Neste experimento, será usado codificação polar em que o bit 1 será mapeado no valor de +1 V e o bit 0 no valor de -1 V. Considere na saída uma amostra por bit. O bloco que representa o Canal AWGN (Additive White Gaussian Noise) introduz degradação pelo ruído branco, sendo que a degradação varia de acordo com a relação sinal-ruído. O bloco Detector deve, a partir do sinal recebido, estimar quais foram os bits transmitidos. Para este experimento, o critério de decisão é o seguinte: se o símbolo recebido for maior ou igual a zero, decide-se pelo bit 1, caso contrário, decide-se pelo bit 0. Finalmente, o Decodificador mapeia cada palavra binária de volta ao valor correspondente utilizado pelo quantizador. Tenha em consideração as seguintes informações:

- Utilize a função “audioread()” para obter o sinal amostrado. Use 8 bits/amostra na conversão analógico-digital.

- Aplique quantização não-uniforme dada pela lei µ.

- Calcule a BER para a razão entre a potência do sinal e a potência do ruído (SNR- Signal-to-Noise Ratio ) variando de 0 a 15dB, em passos de 1 dB. Plote o gráfico da BER em função da SNR.

```text
Sinal analógico amostrado → Quantizador → Codificador → Mapeador
                                                            ↓
Sinal recebido ← Decodificador ← Detector ← Canal AWGN
```

### Resolução manuscrita

> Pendente — sem resolução manuscrita identificada.

### Complemento de resolução — elaborado por IA

**Proposta de implementação em MATLAB (não executada):** o enunciado não informa o parâmetro da lei $\mu$; adota-se $\mu=255$ como hipótese de implementação, a confirmar com o professor. O áudio é normalizado e convertido em mono. O quantizador tem $L=2^8=256$ níveis uniformes no domínio comprimido.

$$
x_c=\operatorname{sgn}(x)\frac{\ln(1+\mu|x|)}{\ln(1+\mu)}
$$

Mapeamento polar: bit 1 em +1 V e bit 0 em -1 V. Para cada SNR, adiciona-se ruído gaussiano de média zero e variância $P_s/10^{SNR_{dB}/10}$. A BER é a quantidade de bits incorretos dividida pela quantidade transmitida. Na recepção, a decisão segue o limiar zero indicado no enunciado.

~~~matlab
clear; clc; close all;
rng(42);

% arquivo de audio fornecido pelo aluno
[x, fs] = audioread('audio.wav');
x = mean(x, 2);
pico = max(abs(x));
if pico > 0
    x = x / pico;
end

m = 8;
L = 2^m;
mu = 255;
xc = sign(x).*log(1 + mu*abs(x))/log(1 + mu);

% quantizacao no dominio comprimido
q = min(L-1, max(0, floor((xc+1)*L/2)));
palavras = dec2bin(q, m) - '0';
bits = reshape(palavras.', [], 1);
tx = 2*bits - 1;
Ps = mean(tx.^2);

snr_db = 0:15;
ber = zeros(size(snr_db));

for i = 1:numel(snr_db)
    Pn = Ps / 10^(snr_db(i)/10);
    rx = tx + sqrt(Pn)*randn(size(tx));
    bits_rx = double(rx >= 0);
    ber(i) = mean(bits_rx ~= bits);

    % decodificacao da palavra de 8 bits
    palavras_rx = reshape(bits_rx, m, []).';
    q_rx = palavras_rx * (2.^(m-1:-1:0)).';
    xc_rx = 2*(q_rx+0.5)/L - 1;

    % expansao inversa da lei mu
    x_rx = sign(xc_rx).*((1+mu).^abs(xc_rx)-1)/mu;
end

figure;
semilogy(snr_db(ber>0), ber(ber>0), 'o-');
grid on;
xlabel('SNR (dB)');
ylabel('BER');
title('PCM polar em canal AWGN');
disp(table(snr_db.', ber.', ...
    'VariableNames', {'SNR_dB','BER'}));
audiowrite('audio_recuperado_15dB.wav', x_rx*pico, fs);
~~~

A saída da tabela contém também as BER iguais a zero; elas não aparecem na escala logarítmica do gráfico. Isso significa que nenhum erro foi observado naquela simulação finita, não que a probabilidade de erro seja exatamente zero. O áudio salvo corresponde à última SNR (15 dB).

**Validação ainda necessária:** fornecer um arquivo de áudio real, executar em MATLAB e conferir o gráfico, os 16 valores de BER e o áudio recuperado. Não foram produzidos resultados experimentais fictícios.

---
