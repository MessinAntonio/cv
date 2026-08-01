# Curriculum Vitae — LaTeX

Sorgenti LaTeX per il mio CV, disponibile in italiano e inglese a partire dalla stessa struttura di contenuti. Basato sulla classe `resume` di [LaTeXTemplates.com](http://www.LaTeXTemplates.com).

## Struttura del progetto

```
.
├── cv_it.tex              # Entry point versione italiana
├── cv_en.tex              # Entry point versione inglese
├── main.tex               # Corpo del documento, comune alle due lingue
├── resume.cls             # Classe LaTeX che definisce lo stile del CV
├── lang/
│   ├── it.tex              # Nome, indirizzo e stringhe specifiche IT
│   └── en.tex              # Nome, indirizzo e stringhe specifiche EN
├── sections/
│   ├── it/                 # Contenuto delle sezioni in italiano
│   └── en/                 # Contenuto delle sezioni in inglese
└── Makefile                # Compilazione automatica dei due CV
```

Ogni sezione del CV (formazione, borse di studio, lavori, scuole, hard skills, ruoli associativi, speaking, outreach) è un file `.tex` separato dentro `sections/<lang>/`, incluso da `main.tex` tramite `\input{sections/\lang/...}`.

## Requisiti

- Una distribuzione LaTeX (es. TeX Live) con `latexmk`
- Pacchetti: `geometry`, `babel` (italian), `xcolor`, `datetime2`, `ifthen`, `tikz`, `booktabs`, `fontawesome5`, `hyperref`

## Compilazione

Per generare entrambi i PDF (`cv_it.pdf` e `cv_en.pdf`):

```bash
make
```

Per pulire i file temporanei generati da LaTeX:

```bash
make clean      # rimuove i file ausiliari
make cleanall   # pulizia completa (latexmk -C)
```

In alternativa, per compilare una singola versione:

```bash
latexmk -pdf cv_it.tex
# oppure
latexmk -pdf cv_en.tex
```

## Modificare i contenuti

- Per aggiornare una sezione, modifica il file corrispondente in `sections/it/` **e** `sections/en/` per mantenere le due versioni allineate.
- Dati anagrafici, indirizzo e città vanno modificati in `lang/it.tex` e `lang/en.tex`.
- Il tema di colore (chiaro/scuro) si imposta in `main.tex` tramite la variabile `\tint`.