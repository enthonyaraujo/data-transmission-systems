"""Lista 1: apoio aos exercicios 8, 9, 11 e 21 (AM e FM).

Requer numpy, scipy e matplotlib. Nao substitui os calculos manuscritos.
Execute: python scr/unidade1_espectros.py
"""
import numpy as np
import matplotlib.pyplot as plt
from scipy.special import jv


def am_espectro(fc, fm, amplitude, mu):
    """Frequencias positivas e amplitudes de pico das senoides."""
    return np.array([fc-fm, fc, fc+fm]), np.array([mu*amplitude/2, amplitude, mu*amplitude/2])


def fm_espectro(fc, fm, amplitude, desvio, ordem):
    """Coeficientes algebricos de pico, inclusive ordens negativas."""
    n = np.arange(-ordem, ordem+1)
    beta = desvio/fm
    return fc+n*fm, amplitude*jv(n, beta)


def main():
    # Q8: envoltoria AM, Z=1 ohm conforme a resolucao de aula.
    E0, mu, fm = 200., 0.8, 5000.
    t = np.linspace(0, 2/fm, 800)
    envoltoria = E0*(1+mu*np.cos(2*np.pi*fm*t))
    print(f'Q8: Emax={E0*(1+mu):g} V, Emin={E0*(1-mu):g} V')
    plt.figure()
    plt.plot(t*1000, envoltoria, label='Envoltoria superior')
    plt.plot(t*1000, -envoltoria, label='Envoltoria inferior')
    plt.xlabel('Tempo (ms)'); plt.ylabel('Amplitude (V)')
    plt.title('Q8: envoltoria AM'); plt.legend(); plt.grid(True)

    # Q9: compara 5 e 10 kHz; amplitude normalizada, nao dada no enunciado.
    for fm9 in (5000., 10000.):
        f, a = am_espectro(1e6, fm9, 1., 1.)
        plt.figure(); plt.stem(f/1000, a)
        plt.xlabel('Frequencia (kHz)'); plt.ylabel('Amplitude normalizada')
        plt.title(f'Q9: AM, fm={fm9/1000:g} kHz'); plt.grid(True)
        print(f'Q9: fm={fm9:g} Hz, BW={2*fm9:g} Hz, frequencias={f}')
    f, a = am_espectro(500e3, 4000., 5., 2/5)
    plt.figure(); plt.stem(f/1000, a)
    plt.xlabel('Frequencia (kHz)'); plt.ylabel('Amplitude de pico (V)')
    plt.title('Q11: espectro AM'); plt.grid(True)

    # Q21: tabela do professor arredondada a duas casas, ordem 7 inclusiva.
    fc, fm, desvio, E0 = 100e6, 10e3, 50e3, 10.
    beta = desvio/fm
    ordens = np.arange(11)
    coef = jv(ordens, beta)
    significativas = ordens[np.abs(np.round(coef, 2)) >= .05]
    nmax = int(significativas.max())
    f, a = fm_espectro(fc, fm, E0, desvio, nmax)
    print(f'Q21: beta={beta:g}, ordem pela tabela={nmax}, BW={2*nmax*fm:g} Hz')
    print(f'Q21: Carson={2*(desvio+fm):g} Hz')
    print('n, Jn exato, Jn arredondado')
    for n, c in zip(ordens, coef):
        print(f'{n:2d}, {c: .8f}, {c: .2f}')
    plt.figure(); plt.stem(f/1e6, a)
    plt.xlabel('Frequencia (MHz)'); plt.ylabel('Amplitude algebrica de pico (V)')
    plt.title('Q21: espectro FM (criterio da tabela)'); plt.grid(True)
    plt.show()


if __name__ == '__main__':
    main()
