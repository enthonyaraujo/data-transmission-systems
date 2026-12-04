# Sistemas de Transmissão de Dados (STD)

Material acadêmico da disciplina de Sistemas de Transmissão de Dados da Universidade Federal Rural do Semi-Árido (UFERSA), ministrada pelo professor Francisco Segundo.

O repositório reúne anotações de aula transcritas do tablet, expressões matemáticas, exemplos e listas de exercícios. Seu objetivo é facilitar a revisão da disciplina e servir como fonte de consulta para ferramentas de inteligência artificial.

## Conteúdo

| Material | Assuntos |
| --- | --- |
| [Unidade 1](docs/Unidade%201.md) | Sistemas de transmissão, potência, relação sinal-ruído, modulação AM e FM |
| [Unidade 2](docs/Unidade%202.md) | PCM, amostragem, quantização, codificação de linha e BER |
| [Unidade 3](docs/Unidade%203.md) | Modulação digital, taxa de símbolos, interferência intersimbólica e filtros |
| [Lista de exercícios — Unidade 1](docs/Lista-Exercicios-Un1.md) | 21 questões |
| [Lista de exercícios — Unidade 2](docs/Lista-Exercicios-Un2.md) | 19 questões, incluindo trabalho de simulação |
| [Lista de exercícios — Unidade 3](docs/Lista-Exercicios-Un3.md) | 20 enunciados (numeração original repete a questão 10) |
| [Códigos](scr/) | Scripts MATLAB e Python vinculados aos exercícios |

## Organização e leitura

Todos os materiais são escritos em Markdown, com fórmulas em LaTeX delimitadas por `$` (expressões em linha) e `$$` (equações em bloco). Não é necessário instalar extensões para ler o material no GitHub. No Obsidian, abra a pasta clonada como um cofre e utilize a visualização de leitura.

```bash
git clone https://github.com/enthonyaraujo/data_transmission_systems.git
```

## Códigos dos exercícios

| Unidade / questão | Arquivo | Finalidade |
| --- | --- | --- |
| 1 — 8, 9, 11 e 21 | [unidade1_espectros.py](scr/unidade1_espectros.py) | Apoio à visualização AM/FM; criado para estudo |
| 2 — 19 | [questao19_pcm_awgn.m](scr/questao19_pcm_awgn.m) | Código original fornecido pelo grupo: PCM, lei mu e AWGN |
| 3 — 9 | [unidade3_questao09_modulacoes.m](scr/unidade3_questao09_modulacoes.m) | Formas de onda ASK, FSK, BPSK e 16-QAM |

Para executar o Python (em um ambiente virtual, se desejar):

~~~bash
python -m pip install numpy scipy matplotlib
python scr/unidade1_espectros.py
~~~

Para MATLAB, abra a pasta scr, coloque audio.wav nessa pasta e execute questao19_pcm_awgn. Para as formas de onda, execute unidade3_questao09_modulacoes. Os arquivos MATLAB não requerem Communications Toolbox. O arquivo de áudio não está incluído.

## Critérios de consulta

- Priorizar as anotações e os métodos registrados em aula.
- Preservar os enunciados, a notação e as resoluções manuscritas originais.
- Distinguir complementos de resolução elaborados posteriormente das transcrições originais.
- Não tratar observações de conferência ou resultados não confirmados como gabarito oficial do professor.
- Consultar somente o livro-base para complementos ligados aos conteúdos efetivamente abordados nas aulas ou nas listas; identificar os complementos bibliográficos separadamente.
- Em caso de divergência, sinalizar a dúvida antes de alterar o conteúdo original.

## Referência bibliográfica

LATHI, B. P.; DING, Zhi. Sistemas de Comunicações Analógicos e Digitais Modernos. 4ª ed. LTC, 2012 (reimpressão de 2019). Seções utilizadas: capítulos 1, 4, 5 e 6; seções 7.2, 7.3 e 7.6–7.9; seções 10.1–10.3 e 10.6. A obra é referência complementar, não um substituto do conteúdo ministrado. O PDF não é distribuído neste repositório.

## Pendências

A lista da Unidade 3 foi transcrita e suas resoluções teóricas serão desenvolvidas em etapa posterior. As divergências ainda sinalizadas nas listas anteriores permanecem sujeitas à conferência. A questão 19 da Unidade 2 tem código fornecido pelo grupo, mas a validação experimental depende da execução com áudio real.

## Contexto acadêmico

- Instituição: UFERSA
- Disciplina: Sistemas de Transmissão de Dados (STD)
- Professor: Francisco Segundo
- Período: 2026.2
