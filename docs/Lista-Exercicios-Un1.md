# Lista de exercícios — Unidade 1

Universidade Federal Rural do Semi-Árido (UFERSA) — STD — Professor Francisco Segundo.

> Transcrição dos enunciados e das respostas manuscritas presentes no PDF. Os registros originais de itens pendentes foram preservados; os complementos elaborados por IA aparecem em seções próprias e não constituem gabarito oficial. Resultados e possíveis erros do original não foram corrigidos.

## Código de apoio

O [script Python de espectros](../scr/unidade1_espectros.py) ilustra a envoltória da questão 8, os espectros AM das questões 9 e 11 e os coeficientes de Bessel e espectro FM da questão 21. Foi criado como apoio à revisão, não como atividade computacional exigida pelo professor.

## Questão 1

Assinale “V” para Verdadeiro e “F” para Falso. Justifique as respostas falsas.

1. ( ) Mensagem é a informação que se deseja transmitir de um ponto a outro ponto ou a outros pontos simultaneamente.
2. ( ) A informação pode ser transmitida de um ponto a outro, através de ondas radioelétricas, utilizando como meios de propagação os condutores elétricos, o espaço livre ou os condutores ópticos.
3. ( ) Quando sintonizamos um receptor de rádio numa determinada estação, recebemos uma informação (música, voz, etc).
4. ( ) A portadora contém a informação que se deseja transmitir.
5. ( ) A frequência autorizada pela Agência Nacional de Telecomunicações – ANATEL é a da portadora.
6. ( ) Quando sintonizamos um receptor de rádio numa determinada estação, estamos sintonizando o equipamento na frequência diferente da portadora dessa estação.
7. ( ) A portadora não contém a informação que se deseja transmitir, ela apenas conduz informação de um ponto a outro.
8. ( ) O espectro de frequência de voz está compreendido entre 300 kHz e 3400 kHz.
9. ( ) As frequências audíveis estão na faixa de 100 kHz a 30.000 kHz.
10. ( ) As ondas ultra-curtas têm aplicações em comunicações do Governo, sistema FM, televisão, radiotelegrafia policial, radar, comunicações especiais, etc.
11. ( ) As ondas eletromagnéticas estão divididas universalmente, de acordo com suas frequências e comprimento de onda.
12. ( ) Por definição, classificam-se como “frequências altas” (HF), aquelas compreendidas entre 30 MHz e 300 MHz.
13. ( ) A modulação propicia a transmissão de uma mensagem (de baixa frequência), através de um sinal com frequência elevada.
14. ( ) Quando obtemos modulação por variação no tempo, da amplitude da portadora, temos a modulação em frequência (FM).
15. ( ) A demodulação é o processo, pelo qual retiramos a mensagem contida na portadora, eliminando esta última por filtragem.
16. ( ) O meios de transmissão são estruturas de ligação entre dois pontos, utilizadas para transmissão (transporte) de sinais elétricos.
17. ( ) As Linhas de Transmissão tipo cabo coaxial de ar são formadas por um condutor interno flexível, isolado do condutor externo por um isolante sólido.
18. ( ) As antenas YAGI são de grande aplicação, tanto em transmissores como em receptores, nos sistemas onde é exigido, principalmente, alta diretividade.
19. ( ) A antena de quarto de onda é assim chamada, porque seu comprimento físico é igual à quarta parte do comprimento de onda ($\lambda/2$).
20. ( ) Para sistemas de radiocomunicação em tropodifusão devem ser utilizadas frequências na faixa de 3 MHz a 30 MHz.
21. ( ) São consideradas ondas terrestres aquelas cuja propagação se dá por reflexão ou refração ionosférica.
22. ( ) Na faixa de frequência de 3 MHz a 30 MHz, a propagação de sinais radioelétricos se dá por refração ionosférica.
23. ( ) Para efeito de estudos sobre propagação das ondas eletromagnéticas (radioelétricas), a atmosfera terrestre está dividida em três camadas, a saber: troposfera, estratosfera e ionosfera.
24. ( ) Por definição, classificam-se como “frequências super altas” (SHF), aquelas compreendidas entre 3 GHz e 30 GHz.
25. ( ) O ganho de uma antena representa a direção ou caminho de propagação dos sinais irradiados pela antena.

### Resolução manuscrita

Marcações dos itens 1 a 25, na ordem:

| Item | Resposta | Item | Resposta |
| :---: | :---: | :---: | :---: |
| 1 | V | 14 | F |
| 2 | V | 15 | V |
| 3 | V | 16 | V |
| 4 | F | 17 | F |
| 5 | V | 18 | V |
| 6 | F | 19 | F |
| 7 | V | 20 | F |
| 8 | F | 21 | F |
| 9 | F | 22 | V |
| 10 | V | 23 | V |
| 11 | V | 24 | V |
| 12 | F | 25 | F |
| 13 | V | | |

Justificativas das falsas (página 10):

- 4. A portadora não modulada não carrega o sinal.
- 6. Para receber a estação desejada, o equipamento receptor deve estar sintonizado na mesma frequência da portadora.
- 8. Está entre 0,3 a 3,4 kHz.
- 9. É aproximadamente 20 a 20 kHz. [Conferir a unidade do primeiro valor.]
- 12. A faixa de frequência está compreendida entre 3 MHz e 30 MHz.
- 14. AM → variação em amplitude; FM → variação em frequência.
- 17. Cabos coaxiais a ar utilizam o ar como meio isolante, enquanto os cabos com isolante sólido contêm polietileno.
- 19. A quarta parte do comprimento de onda é $\lambda/4$.
- 20. A tropodifusão opera em frequências acima de 300 MHz. A faixa de 3 a 30 MHz propaga-se por refração ionosférica.
- 21. Ondas que se propagam por refração ionosférica são classificadas ondas celestes/espaciais. Ondas terrestres acompanham a curvatura do solo.
- 25. O ganho expressa a capacidade de concentração de potência numa direção preferencial; a forma espacial da irradiação é dada pelo diagrama de irradiação.

---

## Questão 2

A figura abaixo mostra o diagrama de blocos de um sistema de transmissão óptico, no qual C representa um conector e E uma emenda. Para o projeto desse sistema, podem ser utilizadas as fibras cujas características são apresentadas na tabela acima. Essas fibras podem ser empregadas, indistintamente, como FIBRA I e/ou FIBRA II. As perdas nos conectores e na emenda, que independem das fibras escolhidas, são também indicadas na tabela. Sabendo-se que a perda total do sistema não supera 15 dB, o menor custo com a compra de fibra óptica para a implantação desse sistema, expressa em UM, é:

a) 3

b) 10

c) 12

d) 17

e) 24

```text
Transmissor óptico — C — Fibra I (10 km) — E — Fibra II (20 km) — C — Receptor óptico
```

| Fibra | Atenuação | Custo |
| :--- | :---: | :---: |
| X | 0,1 dB/km | 1,0 UM/km |
| Y | 0,2 dB/km | 0,8 UM/km |
| Z | 0,5 dB/km | 0,1 UM/km |

Perda no conector: 1 dB. Perda na emenda: 2 dB. UM — Unidade Monetária.

### Resolução manuscrita

Alternativa marcada: e) 24.

$$
\begin{aligned}
P_F&=2P_C+1P_E=2(1)+1(2)=4\,\mathrm{dB}\\
A&\leq15\,\mathrm{dB}-4\,\mathrm{dB}\\
C&=10c_1+20c_2\\
A_F&=10A_1+20A_2\leq11\,\mathrm{dB}
\end{aligned}
$$

| Fibra | Atenuação total anotada | Custo anotado |
| :---: | :---: | :---: |
| X | $10\times0{,}1+20\times0{,}1=3$ | $10\times1+20\times1=30$ |
| Y | $10\times0{,}2+20\times0{,}2=6$ | $10\times0{,}8+10\times0{,}8=24$ |
| Z | $10\times0{,}5+20\times0{,}5=15$ | $10\times0{,}1+20\times0{,}1=3$ |

> [Conferir o segundo fator do custo da fibra Y, página 11.]

### Conferência de cálculo — proposta de revisão

As fibras I e II podem ser diferentes. Considerando a perda fixa de 4 dB nos dois conectores e na emenda, as nove combinações possíveis são:

| Fibra I (10 km) | Fibra II (20 km) | Perda total (dB) | Custo (UM) | Atende ao limite? |
| --- | --- | ---: | ---: | --- |
| X | X | 7 | 30 | Sim |
| X | Y | 9 | 26 | Sim |
| X | Z | 15 | 12 | Sim |
| Y | X | 8 | 28 | Sim |
| Y | Y | 10 | 24 | Sim |
| Y | Z | 16 | 10 | Não |
| Z | X | 11 | 21 | Sim |
| Z | Y | 13 | 17 | Sim |
| Z | Z | 19 | 3 | Não |

O menor custo admissível é 12 UM (alternativa c), empregando X e Z. Esta conclusão diverge da alternativa e marcada no manuscrito; a marcação original foi preservada para conferência.

---

## Questão 3

Dentre as opções abaixo, marque aquela que NÃO se constitui em uma característica associada à fibra óptica usada como meio de transmissão. Justifique!

a) Enorme banda passante.

b) Utilização de sistemas de Amplificação óptico de sinal.

c) Problemas com interferência eletromagnética.

d) Transmissão de vários comprimentos de onda.

e) Utilização em transmissões intercontinentais.

### Resolução manuscrita

Alternativa c). Fibras ópticas são constituídas por dielétricos e transmitem pulsos de luz, sendo imunes à interferência eletromagnética e a ruídos de radiofrequência.

---

## Questão 4

O diagrama de radiação de uma antena representa, graficamente, o comportamento radiação em função das coordenadas espaciais. Baseado no diagrama de radiação, pode-se afirmar que:

a) Antena Isotrópica é um tipo de antena que tem como característica a capacidade de irradiar, igualmente, em todas as direções e o diagrama de radiação é uma esfera com centro na fonte.

b) Antenas Omnidirecionais possuem diagrama de radiação que é menos intenso no plano horizontal.

c) Antenas Diretivas concentram a energia de irradiação numa dada direção e são utilizadas, principalmente, para transmissão de rádio difusão.

d) Antenas Omnidirecionais e Isotrópica têm a capacidade de irradiar igualmente em todas as direções e possuem o mesmo diagrama de irradiação.

### Resolução manuscrita

Alternativa a). A antena isotrópica é um tipo de antena que tem como capacidade irradiar igualmente em todas as direções.

---

## Questão 5

Considere um link de comunicação por fibra óptica conforme ilustrado na figura abaixo. Cada seção impõe uma perda de potência no sinal conforme indicada na figura. A potência do sinal na saída do transmissor (Tx) é de –4 dBm. Considerando que a potência mínima do sinal na entrada do receptor (Rx) deve ser de –25 dBm, determine a máxima perda que a Seção 2 do link de transmissão pode impor ao sinal transmitido.

a) 6 dB

b) 8 dB

c) 14 dB

d) 21 dB

e) 36 dB

```text
Tx — Seção 1 (7 dB) — Seção 2 (x dB) — Seção 3 (8 dB) — Rx
```

### Resolução manuscrita

$$
\begin{aligned}
P_{Tx}&=-4\,\mathrm{dBm},\quad P_{Rx}=-25\,\mathrm{dBm}\\
P_{\max}&=P_{Tx}-P_{Rx}=-4-(-25)=21\,\mathrm{dBm}\\
P_{\max}&=P_{S1}+P_{S2}+P_{S3}\\
P_{S1}+P_{S2}+P_{S3}&\leq21\,\mathrm{dBm}\\
7\,\mathrm{dB}+x\,\mathrm{dB}+8\,\mathrm{dB}&=21\,\mathrm{dBm}\\
x\,\mathrm{dB}&=21\,\mathrm{dBm}-15\,\mathrm{dB}\\
x&=\boxed{6\,\mathrm{dB}}
\end{aligned}
$$

[Unidades dBm mantidas conforme o manuscrito.]

---

## Questão 6

Um meio de transmissão possui uma atenuação de 3dB/km à passagem de um determinado sinal. Um transmissor envia um sinal por 3 km desse meio até a entrada do receptor. A potência medida na entrada do receptor é igual a 11 dBm. A potência na entrada do meio de transmissão em W será igual a:

a) 1 W

b) 10 mW

c) 10 W

d) 100 mW

### Resolução manuscrita

Alternativa d) 100 mW.

$$
\begin{aligned}
A&=3\,\mathrm{dB/km}\times3\,\mathrm{km}=9\,\mathrm{dB}\\
P_{Tx}-P_{Rx}&=A\\
P_{Tx}&=A+P_{Rx}=9\,\mathrm{dB}+11\,\mathrm{dBm}=20\,\mathrm{dBm}\\
P_{\mathrm{dBm}}&=10\log_{10}(P[W]/1\,\mathrm{mW})\\
10^{P_{\mathrm{dBm}}/10}&=P[W]/1\,\mathrm{mW}\\
P[W]&=10^{20/10}\times10^{-3}=0{,}1\,\mathrm{W}\\
P&=\boxed{100\,\mathrm{mW}}
\end{aligned}
$$

Identidade anotada: $\log_a(b)=x\leftrightarrow a^x=b$.

---

## Questão 7

Analise a afirmação seguinte e julgue verdadeira ou falsa. A radiodifusão é um sistema de comunicação simplex, do tipo ponto-área, que usa um meio de transmissão em que a propagação é não-guiada.

### Resolução manuscrita

Verdadeiro, a radiodifusão transmite informação em um único sentido (simplex), ela cobre uma área geográfica a partir da fonte central, propagando em um meio não guiado.

---

## Questão 8

Um transmissor de rádio AM/DSB opera na freqüência de 1 MHz. A tensão de pico da onda portadora é de 200 V. A maior freqüência do sinal modulante de áudio é 5 KHz e o índice de modulação é de 80%. Calcular:

a) A potência da onda portadora;

b) A potência de cada uma das bandas laterais.

c) Calcule graficamente o índice de modulação do seguinte sinal modulado em amplitude.

> [Não há gráfico separado no enunciado original; o desenho manuscrito aparece na resolução.]

### Resolução manuscrita

Dados: $e_0=E_0\cos(\omega_0t+\theta)$, $\omega=2\pi f$, $f_0=1\,\mathrm{MHz}$, $E_0=200\,\mathrm{V}$, $f_m=5\,\mathrm{kHz}$ e $\mu=E_m/E_0=80\%$. Considerando $Z=1\,\Omega$.

**a) e b)**

$$
\begin{aligned}
P_0&=\frac{E_0^2}{2}=\frac{200^2}{2}=20\,\mathrm{kHz}\\
P_{BLS}=P_{BLI}&=\frac{\mu^2E_0^2}{8}=\frac{(80\%)^2(200)^2}{8}=3{,}2\,\mathrm{kHz}
\end{aligned}
$$

[Conferir a unidade kHz escrita nos resultados de potência.]

**c)**

$$
\begin{aligned}
\mu&=E_m/E_0\quad\Rightarrow\quad E_m=0{,}8\times200=160\,\mathrm{V}\\
E_{\max}&=E_0+E_m=200+160=360\,\mathrm{V}\\
E_{\min}&=E_0-E_m=200-160=40\,\mathrm{V}\\
\mu&=\frac{E_{\max}-E_{\min}}{E_{\max}+E_{\min}}=\frac{360-40}{360+40}=0{,}8
\end{aligned}
$$

Desenho: envoltória com máximos em 360 V e mínimos em 40 V.

### Conferência de unidades — proposta de revisão

Sob a hipótese de impedância de 1 Ω adotada no manuscrito, as potências calculadas são 20 kW para a portadora e 3,2 kW para cada banda lateral, não kHz. O enunciado não explicita a impedância; para outra impedância, os valores de potência devem ser recalculados. O índice de modulação permanece 0,8.

---

## Questão 9

Um sistema embarcado utiliza uma portadora de 1 MHz para transmitir, por AM, um sinal senoidal proveniente de um sensor com frequência de 5 kHz.

a) Determine as frequências das componentes espectrais presentes no sinal AM.

b) Determine a largura de banda mínima necessária para a transmissão.

c) Explique o que ocorre com as bandas laterais se a frequência do sensor aumentar para 10 kHz.

### Resolução manuscrita

$$
\begin{aligned}
f_0&=1\,\mathrm{MHz},\quad f_m=5\,\mathrm{kHz}\\
\text{a) }f_0-f_m&=1\,\mathrm{MHz}-5\,\mathrm{kHz}=995\,\mathrm{kHz}\\
f_0+f_m&=1\,\mathrm{MHz}+5\,\mathrm{kHz}=1{,}005\,\mathrm{MHz}\\
\text{b) }BW&=2f_m=2\times5\,\mathrm{kHz}=10\,\mathrm{kHz}\\
\text{c) }f_0-f_m&=990\,\mathrm{kHz}\\
f_0+f_m&=1{,}010\,\mathrm{MHz}\\
BW&=20\,\mathrm{kHz}
\end{aligned}
$$

Os dois espectros desenhados possuem três linhas: BLI, portadora (mais alta) e BLS.

---

## Questão 10

Em um transmissor AM utilizado em um sistema de telemetria, a amplitude da portadora é de 4 V e a amplitude equivalente do sinal modulante é de 5 V.

a) Determine o índice de modulação.

b) O sistema apresenta sobremodulação?

c) Explique o efeito da sobremodulação sobre um receptor que utiliza detector de envoltória.

### Resolução manuscrita

$$
\begin{aligned}
E_0&=4\,\mathrm{V},\quad E_m=5\,\mathrm{V}\\
\text{a) }\mu&=\frac{E_m}{E_0}=\frac54=1{,}25=125\%
\end{aligned}
$$

**b)** Sim, pois μ > 1 ou μ > 100%, isso ocorre quando $E_m>E_0$.

**c)** Como μ > 1, a envoltória cruza o eixo zero e sofre inversão de fase nos picos negativos do sinal modulante.

---

## Questão 11

Considere:

$$
m(t)=2\cos(2\pi4\times10^3t)
$$

e uma portadora:

$$
c(t)=5\cos(2\pi500\times10^3t)
$$

O sinal é aplicado a um modulador AM convencional.

a) Determine o índice de modulação.

b) Escreva a expressão matemática do sinal AM.

c) Determine as frequências das bandas laterais superior e inferior.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }\mu&=\frac{E_m}{E_0}=\frac25=0{,}4=40\%\\
\text{b) }e(t)&=E_0\cos(\omega_0t)+\frac{\mu E_0}{2}\cos[(\omega_0+\omega_m)t]\\
&\quad+\frac{\mu E_0}{2}\cos[(\omega_0-\omega_m)t]\\
&=5\cos(10^6\pi t)+\cos(1{,}008\times10^6\pi t)+\cos(992\times10^3\pi t)\\
\text{c) }\omega_{BLS}&=\pi\,1{,}008M\,\mathrm{rad/s}\\
\omega_{BLI}&=\pi\,992K\,\mathrm{rad/s}\\
\omega&=2\pi f\Rightarrow f=\omega/(2\pi)\\
f_{BLS}&=504\,\mathrm{kHz},\quad f_{BLI}=496\,\mathrm{kHz}
\end{aligned}
$$

Espectro: 496 kHz, 500 kHz (portadora) e 504 kHz.

---

## Questão 12

Um transmissor AM possui potência da portadora de 100 W e índice de modulação:

$\mu=0{,}8$

Determine:

a) a potência total das bandas laterais;

b) a potência de cada banda lateral;

c) a potência total transmitida.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }P_0&=E_0^2/2\Rightarrow E_0=\sqrt{200}\\
P_{BLS}=P_{BLI}&=\frac{0{,}8^2(\sqrt{200})^2}{8}=16\,\mathrm{W}\\
P_{TBL}&=16+16=32\,\mathrm{W}\\
\text{b) }P_{BLS}=P_{BLI}&=16\,\mathrm{W}\\
\text{c) }P_T&=100+32=132\,\mathrm{W}
\end{aligned}
$$

---

## Questão 13

Um projetista deseja utilizar AM para transmitir informações de baixa velocidade entre dois microcontroladores. Discuta pelo menos três limitações da modulação AM para esse tipo de aplicação, considerando ruído, eficiência de potência, largura de banda e complexidade do receptor. Indique também uma possível técnica de modulação digital que poderia substituir a AM.

### Resolução manuscrita

**Baixa eficiência de potência:** a maior parte da potência transmitida fica concentrada na portadora, que não transporta dados da mensagem.

**Sensibilidade a ruído:** interferências em amplitude do meio ambiente degradam o sinal modulado.

A técnica de modulação digital por chaveamento de frequência/amplitude (FSK ou ASK) em comunicação serial direta.

> [A terceira limitação solicitada não foi identificada na resposta manuscrita.]

### Complemento de resolução — elaborado por IA

**Terceira limitação — largura de banda:** na AM-DSB, as duas bandas laterais transportam versões da mesma mensagem. A largura de banda é

$$
BW=2f_{m,\max}
$$

Isso ocupa o dobro da banda da mensagem original. Para dados de baixa velocidade, o uso de uma portadora e de duas bandas laterais pode ser desnecessário quando o enlace permite uma transmissão direta em banda-base.

---

## Questão 14

Um transmissor FM possui frequência da portadora de 100 MHz. O sinal modulante provoca um desvio máximo de frequência de:

$\Delta f=50\,\mathrm{kHz}$ Determine os valores máximo e mínimo da frequência instantânea da portadora.

### Resolução manuscrita

$$
\begin{aligned}
f_0&=100\,\mathrm{MHz},\quad\Delta f=50\,\mathrm{kHz}\\
f_{\max}&=f_c+\Delta f=100\times10^6+50\times10^3=100{,}05\,\mathrm{MHz}\\
f_{\min}&=f_c-\Delta f=100\times10^6-50\times10^3=99{,}05\,\mathrm{MHz}
\end{aligned}
$$

[Conferir o resultado mínimo, mantido como escrito.]

### Conferência de cálculo — proposta de revisão

50 kHz correspondem a 0,05 MHz. Portanto, 100 − 0,05 = 99,95 MHz, e a frequência máxima é 100,05 MHz. O resultado de 99,05 MHz registrado no manuscrito foi preservado acima para confirmação.

---

## Questão 15

Um sistema de comunicação utiliza:

$f_m=5\,\mathrm{kHz}$ e desvio de frequência de 40 kHz. Determine o índice de modulação e classifique o sistema como faixa estreita ou faixa larga.

### Resolução manuscrita

$$
\begin{aligned}
\Delta f&=40\,\mathrm{kHz}\\
\beta&=\frac{\Delta f}{f_m}=\frac{40\,\mathrm{kHz}}{5\,\mathrm{kHz}}=8
\end{aligned}
$$

Como $\beta\gg1$, trata-se de um sistema de faixa larga.

---

## Questão 16

Um transmissor FM utilizado em uma aplicação de telemetria apresenta:

$\Delta f=25\,\mathrm{kHz}$ e frequência máxima do sinal modulante de

$f_m=10\,\mathrm{kHz}$ Utilizando a regra de Carson, determine a largura de banda aproximada necessária para a transmissão.

### Resolução manuscrita

Regra de Carson:

$$
\begin{aligned}
BW&=2(\beta+1)\omega_m\quad\text{ou}\quad BW=2(\beta+1)f_m\\
\beta&=\frac{25\,\mathrm{kHz}}{10\,\mathrm{kHz}}=2{,}5\\
BW&=2(2{,}5+1)10\times10^3\\
BW&=\boxed{70\,\mathrm{kHz}}
\end{aligned}
$$

---

## Questão 17

Um sistema de comunicação para controle remoto de uma plataforma robótica pode utilizar AM ou FM. Compare AM e FM em relação a:

a) imunidade a ruído;

b) largura de banda;

c) variação da amplitude do sinal transmitido;

d) possibilidade de utilização de amplificadores de potência não lineares;

e) complexidade do receptor.

f) Com base nessas características, indique qual sistema seria mais adequado para uma aplicação sujeita a elevado ruído de amplitude.

### Resolução manuscrita

a) FM é amplamente superior, pois a informação está na frequência e variações de amplitude causadas por ruído podem ser limpas por amplitude. [Conferir a expressão final.]

b) AM ocupa menor largura de banda ($2f_m$), já o FM exige maior largura de banda ($2(\Delta f+f_m)$).

c) Em FM a amplitude transmitida é constante, em AM a envoltória varia com a mensagem.

d) FM permite utilizar amplificadores de alta frequência classe C. AM exige amplificadores lineares, classe A/AB para evitar distorção da envoltória.

e) O receptor AM é mais simples que o receptor FM.

f) Para ambientes com elevado ruído de amplitude, o FM é mais adequado devido à sua imunidade e capacidade de limitação de ruído.

---

## Questão 18

Um sinal FM é descrito por:

$$
s(t)=10\cos[2\pi(100\times10^6)t+5\sin(2\pi10^3t)]
$$

Determine:

a) a amplitude da portadora;

b) a frequência da portadora;

c) a frequência do sinal modulante;

d) o índice de modulação;

e) o desvio máximo de frequência.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }E_0&=10\,\mathrm{V}\\
\text{b) }\omega_0&=2\pi(100\times10^6)=\pi\,200\times10^6\\
f&=\frac{\omega}{2\pi}=100\,\mathrm{MHz}\\
\text{c) }f_m&=10^3\,\mathrm{Hz}=1\,\mathrm{kHz}\\
\text{d) }\beta&=5\\
\text{e) }\beta&=\frac{\Delta f}{f_m}\Rightarrow\Delta f=\beta f_m=5\times1000=5\,\mathrm{kHz}
\end{aligned}
$$

---

## Questão 19

Um transmissor FM inicialmente opera com:

$f_m=10\,\mathrm{kHz}$ e

$\Delta f=40\,\mathrm{kHz}$ Posteriormente, a frequência do sinal modulante é reduzida para 5 kHz, mantendo-se o mesmo desvio de frequência.

a) Determine o índice de modulação nas duas situações.

b) Calcule a largura de banda utilizando a regra de Carson para cada caso.

c) Explique por que o índice de modulação aumenta.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }\beta_1&=\frac{40K}{10K}=4\\
\beta_2&=\frac{40K}{5K}=8\\
\text{b) }BW&=2(\beta+1)f_m\\
BW_1&=2(4+1)10K=100\,\mathrm{kHz}\\
BW_2&=2(8+1)5K=90\,\mathrm{kHz}
\end{aligned}
$$

**c)** $\beta=\Delta f/f_m$, o índice de modulação é inversamente proporcional ao sinal modulante.

---

## Questão 20

Uma equipe de Engenharia de Computação está desenvolvendo um sistema de comunicação sem fio para transmitir sinais provenientes de sensores instalados em uma máquina industrial. O ambiente possui motores, inversores de frequência e contatores, produzindo elevado nível de interferência eletromagnética. As duas propostas são:

Sistema A – AM

$f_c=100\,\mathrm{MHz}$;

$f_{m,\max}=10\,\mathrm{kHz}$;

$\mu=0{,}8$.

Sistema B – FM

$f_c=100\,\mathrm{MHz}$;

$f_{m,\max}=10\,\mathrm{kHz}$;

$\Delta f=50\,\mathrm{kHz}$. Para cada sistema:

a) determine a largura de banda necessária;

b) para FM, determine o índice de modulação;

c) compare a sensibilidade dos dois sistemas a ruídos que provocam variações de amplitude;

d) compare a eficiência espectral;

e) indique qual sistema você escolheria para o ambiente industrial e justifique tecnicamente sua decisão.

### Resolução manuscrita

Fórmulas utilizadas:

$$
\begin{aligned}
BW_{AM}&=2f_{m,\max}\\
BW_{FM}&=2(\Delta f+f_{m,\max})\\
\text{a) }BW_{AM}&=2\times10\,\mathrm{kHz}=20\,\mathrm{kHz}\\
BW_{FM}&=2(50\,\mathrm{kHz}+10\,\mathrm{kHz})=120\,\mathrm{kHz}\\
\text{b) }\beta&=\frac{50K}{10K}=5
\end{aligned}
$$

**c)** O sistema A por ser AM é muito mais sensível a ruídos de amplitude. Já o sistema B por ser FM pode ter ruídos na amplitude que não altera a mensagem.

**d)** Pendente — item sem resolução no manuscrito.

**e)** Sistema B. Em um ambiente industrial que tem muita interferência, por motores, contatores e inversores, a imunidade a ruídos são prioridades em relação à economia de banda.

### Complemento de resolução — elaborado por IA

**d)** Para a mesma informação, a AM utiliza 20 kHz e a FM utiliza 120 kHz.

$$
\frac{BW_{FM}}{BW_{AM}}=\frac{120}{20}=6
$$

Pela definição de eficiência espectral das anotações, $\eta=R_b/BW$, se ambos transmitirem a mesma taxa de informação equivalente, teremos:

$$
\frac{\eta_{AM}}{\eta_{FM}}=\frac{BW_{FM}}{BW_{AM}}=6
$$

A AM é mais econômica em largura de banda; a FM sacrifica essa economia para obter maior resistência ao ruído de amplitude. Não é possível obter a eficiência absoluta em bit/s/Hz sem uma taxa de bits informada.

---

## Questão 21

Um transmissor FM utilizado em um sistema de telemetria industrial é modulado por um sinal senoidal de frequência

$f_m=10\,\mathrm{kHz}$ A frequência da portadora é

$f_c=100\,\mathrm{MHz}$ e o desvio máximo de frequência é

$\Delta f=50\,\mathrm{kHz}$.

A amplitude da portadora não modulada é $A_c=10\,\mathrm{V}$. O sinal FM pode ser representado por:

$$
s(t)=A_c\cos[2\pi f_ct+\beta\sin(2\pi f_mt)]
$$

Utilizando a Tabela de coeficientes de Bessel de primeira espécie $J_n(\beta)$, responda:

a) Determine o índice de modulação $\beta$.

b) Utilizando a tabela de Bessel, determine os valores de:

$J_0(\beta), J_1(\beta), J_2(\beta), J_3(\beta), J_4(\beta), J_5(\beta)$

c) Determine a amplitude da componente da portadora e das cinco primeiras bandas laterais, sabendo que:

$A_n=A_cJ_n(\beta)$

d) Determine as frequências correspondentes à portadora e às cinco primeiras bandas laterais superiores e inferiores, utilizando:

$f=f_c\pm nf_m$

e) Considerando significativas apenas as componentes cujo coeficiente de Bessel tenha módulo maior ou igual a 0,05, determine quantos pares de bandas laterais devem ser considerados.

f) A partir das componentes significativas encontradas pela tabela de Bessel, estime a largura de banda do sinal FM por:

$B\approx2nf_m$

em que $n$ é a ordem da última componente significativa.

g) Calcule também a largura de banda pela Regra de Carson. Compare os dois resultados.

### Resolução manuscrita

$$
\begin{aligned}
\text{a) }\beta&=\frac{50K}{10K}=5\\
\text{b) }J_0(5)&=-0{,}18,\quad J_1(5)=-0{,}33\\
J_2(5)&=0{,}05,\quad J_3(5)=0{,}36\\
J_4(5)&=0{,}39,\quad J_5(5)=0{,}26\\
\text{c) }A_n&=A_cJ_n(\beta)\\
A_0&=10(-0{,}18)=-1{,}8\,\mathrm{V}\\
A_1&=10(-0{,}33)=-3{,}3\,\mathrm{V}\\
A_2&=10(0{,}05)=0{,}5\,\mathrm{V}\\
A_3&=10(0{,}36)=3{,}6\,\mathrm{V}\\
A_4&=10(0{,}39)=3{,}9\,\mathrm{V}\\
A_5&=10(0{,}26)=2{,}6\,\mathrm{V}
\end{aligned}
$$

**d)** $f_n=f_c\pm nf_m$.

| Ordem | Superior (MHz) | Inferior (MHz) |
| :---: | :---: | :---: |
| 0 | 100 | 100 |
| 1 | 100,01 | 99,99 |
| 2 | 100,02 | 99,98 |
| 3 | 100,03 | 99,97 |
| 4 | 100,04 | 99,96 |
| 5 | 100,05 | 99,95 |

**e)** $J_0,J_1,J_2,J_3,J_4,J_5,J_6$ e $J_7$; 7 pares [conferir o algarismo manuscrito].

$$
\begin{aligned}
\text{f) }B&=2nf_m\\
B_7&=2\times7\times10K=140\,\mathrm{kHz}\\
\text{g) }BW&=2(\beta+1)f_m\\
&=2(6)10K=12\times10K\\
&=120\,\mathrm{kHz}
\end{aligned}
$$

### Complemento de resolução — elaborado por IA

**g) Comparação:** utilizando a ordem 7 registrada no cálculo manuscrito, a estimativa pela tabela é 140 kHz, enquanto Carson fornece 120 kHz.

$$
140-120=20\,\mathrm{kHz}
$$

A diferença decorre dos critérios distintos: o primeiro considera o limiar de amplitude dos coeficientes e o segundo emprega a aproximação de Carson. A linha de índice 5 da tabela fornecida na própria lista mostra J6 = 0,13, J7 = 0,05 e J8 = 0,02. Com o critério inclusivo e os valores arredondados da tabela, a última ordem significativa é 7, confirmando os 7 pares anotados.

---

## Tabela de coeficientes de Bessel (página 27)

Coeficientes de las Funciones de Bessel de 1er. Orden (título original). Células vazias mantidas conforme a tabela impressa.

| $\beta$ | $J_0$ | $J_1$ | $J_2$ | $J_3$ | $J_4$ | $J_5$ | $J_6$ | $J_7$ | $J_8$ | $J_9$ | $J_{10}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 0 | 1 |  |  |  |  |  |  |  |  |  |  |
| 0.2 | 0.99 | 0.1 |  |  |  |  |  |  |  |  |  |
| 0.4 | 0.96 | 0.2 | 0.02 |  |  |  |  |  |  |  |  |
| 0.6 | 0.91 | 0.29 | 0.04 |  |  |  |  |  |  |  |  |
| 0.8 | 0.85 | 0.37 | 0.08 | 0.01 |  |  |  |  |  |  |  |
| 1 | 0.77 | 0.44 | 0.11 | 0.02 |  |  |  |  |  |  |  |
| 1.2 | 0.67 | 0.5 | 0.16 | 0.03 | &lt; 0.01 |  |  |  |  |  |  |
| 1.4 | 0.57 | 0.54 | 0.21 | 0.05 | &lt; 0.01 |  |  |  |  |  |  |
| 1.6 | 0.46 | 0.57 | 0.26 | 0.07 | 0.01 |  |  |  |  |  |  |
| 1.8 | 0.34 | 0.58 | 0.31 | 0.1 | 0.02 |  |  |  |  |  |  |
| 2 | 0.22 | 0.58 | 0.35 | 0.13 | 0.03 | &lt; 0.01 |  |  |  |  |  |
| 2.2 | 0.11 | 0.56 | 0.4 | 0.16 | 0.05 | 0.01 |  |  |  |  |  |
| 2.4 | 0 | 0.52 | 0.43 | 0.2 | 0.06 | 0.02 |  |  |  |  |  |
| 2.6 | -0.1 | 0.47 | 0.46 | 0.24 | 0.08 | 0.02 | &lt; 0.01 |  |  |  |  |
| 2.8 | -0.19 | 0.41 | 0.48 | 0.27 | 0.11 | 0.03 | &lt; 0.01 |  |  |  |  |
| 3 | -0.26 | 0.34 | 0.49 | 0.31 | 0.13 | 0.04 | 0.01 |  |  |  |  |
| 3.2 | -0.32 | 0.26 | 0.48 | 0.34 | 0.16 | 0.06 | 0.02 |  |  |  |  |
| 3.4 | -0.36 | 0.18 | 0.47 | 0.37 | 0.19 | 0.07 | 0.02 | &lt; 0.01 |  |  |  |
| 3.6 | -0.39 | 0.1 | 0.44 | 0.4 | 0.22 | 0.09 | 0.03 | &lt; 0.01 |  |  |  |
| 3.8 | -0.4 | 0.01 | 0.41 | 0.42 | 0.25 | 0.11 | 0.04 | 0.01 |  |  |  |
| 4 | -0.4 | -0.07 | 0.36 | 0.43 | 0.28 | 0.13 | 0.05 | 0.02 |  |  |  |
| 4.2 | -0.38 | -0.14 | 0.31 | 0.43 | 0.31 | 0.16 | 0.06 | 0.02 | &lt; 0.01 |  |  |
| 4.4 | -0.34 | -0.2 | 0.25 | 0.43 | 0.34 | 0.18 | 0.08 | 0.03 | &lt; 0.01 |  |  |
| 4.6 | -0.3 | -0.26 | 0.18 | 0.42 | 0.36 | 0.21 | 0.09 | 0.03 | 0.01 |  |  |
| 4.8 | -0.24 | -0.3 | 0.12 | 0.4 | 0.38 | 0.23 | 0.11 | 0.04 | 0.01 |  |  |
| 5 | -0.18 | -0.33 | 0.05 | 0.36 | 0.39 | 0.26 | 0.13 | 0.05 | 0.02 | &lt; 0.01 |  |
| 5.2 | -0.11 | -0.34 | -0.02 | 0.33 | 0.4 | 0.29 | 0.15 | 0.07 | 0.02 | &lt; 0.01 |  |
| 5.4 | -0.04 | -0.35 | -0.09 | 0.28 | 0.4 | 0.31 | 0.18 | 0.08 | 0.03 | &lt; 0.01 |  |
| 5.6 | 0.03 | -0.33 | -0.15 | 0.23 | 0.39 | 0.33 | 0.2 | 0.09 | 0.04 | 0.01 |  |
| 5.8 | 0.09 | -0.31 | -0.2 | 0.17 | 0.38 | 0.35 | 0.22 | 0.11 | 0.05 | 0.02 | &lt; 0.01 |
| 6 | 0.15 | -0.28 | -0.24 | 0.11 | 0.36 | 0.36 | 0.25 | 0.13 | 0.06 | 0.02 | &lt; 0.01 |
| 6.2 | 0.2 | -0.23 | -0.28 | 0.05 | 0.33 | 0.37 | 0.27 | 0.15 | 0.07 | 0.03 | &lt; 0.01 |
| 6.4 | 0.24 | -0.18 | -0.3 | -0.01 | 0.29 | 0.37 | 0.29 | 0.17 | 0.08 | 0.03 | 0.01 |
| 6.6 | 0.27 | -0.12 | -0.31 | -0.06 | 0.25 | 0.37 | 0.31 | 0.19 | 0.1 | 0.04 | 0.01 |
| 6.8 | 0.29 | -0.07 | -0.31 | -0.12 | 0.21 | 0.36 | 0.33 | 0.21 | 0.11 | 0.05 | 0.02 |
| 7 | 0.3 | 0 | -0.3 | -0.17 | 0.16 | 0.35 | 0.34 | 0.23 | 0.13 | 0.06 | 0.02 |
| 7.2 | 0.3 | 0.05 | -0.28 | -0.21 | 0.11 | 0.33 | 0.35 | 0.25 | 0.15 | 0.07 | 0.03 |
| 7.4 | 0.28 | 0.11 | -0.25 | -0.24 | 0.05 | 0.3 | 0.35 | 0.27 | 0.16 | 0.08 | 0.04 |
| 7.6 | 0.25 | 0.16 | -0.21 | -0.27 | 0 | 0.27 | 0.35 | 0.29 | 0.18 | 0.1 | 0.04 |
| 7.8 | 0.22 | 0.2 | -0.16 | -0.29 | -0.06 | 0.23 | 0.35 | 0.31 | 0.2 | 0.11 | 0.05 |
| 8 | 0.17 | 0.23 | -0.11 | -0.29 | -0.11 | 0.19 | 0.34 | 0.32 | 0.22 | 0.13 | 0.06 |
| 8.2 | 0.12 | 0.26 | -0.06 | -0.29 | -0.15 | 0.14 | 0.32 | 0.33 | 0.24 | 0.14 | 0.07 |
| 8.4 | 0.07 | 0.27 | 0 | -0.27 | -0.19 | 0.09 | 0.3 | 0.34 | 0.26 | 0.16 | 0.08 |
| 8.6 | 0.01 | 0.27 | 0.05 | -0.25 | -0.22 | 0.04 | 0.27 | 0.34 | 0.28 | 0.18 | 0.1 |
| 8.8 | -0.04 | 0.26 | 0.1 | -0.22 | -0.25 | -0.01 | 0.24 | 0.34 | 0.29 | 0.2 | 0.11 |
| 9 | -0.09 | 0.25 | 0.14 | -0.18 | -0.27 | -0.06 | 0.2 | 0.33 | 0.31 | 0.21 | 0.12 |
| 9.2 | -0.14 | 0.22 | 0.18 | -0.14 | -0.27 | -0.1 | 0.16 | 0.31 | 0.31 | 0.23 | 0.14 |
| 9.4 | -0.18 | 0.18 | 0.22 | -0.09 | -0.27 | -0.14 | 0.12 | 0.3 | 0.32 | 0.25 | 0.16 |
| 9.6 | -0.21 | 0.14 | 0.24 | -0.04 | -0.26 | -0.18 | 0.08 | 0.27 | 0.32 | 0.27 | 0.17 |
| 9.8 | -0.23 | 0.09 | 0.25 | 0.01 | -0.25 | -0.21 | 0.03 | 0.25 | 0.32 | 0.28 | 0.19 |
| 10 | -0.25 | 0.04 | 0.25 | 0.06 | -0.22 | -0.23 | -0.01 | 0.22 | 0.32 | 0.29 | 0.21 |
