# kreynoDocs — Business plan Kreyno

Business plan (M2 Info, StartUp Creation, Université Côte d'Azur — D. Caromel).

## Compiler

```bash
make        # PDF dans build/main.pdf (pdflatex + bibtex)
make view   # compile et ouvre le PDF
make watch  # recompile à chaque sauvegarde (nécessite entr)
make clean
```

Sur Overleaf : compilateur pdfLaTeX, fichier principal `main.tex`.

## Organisation

- `main.tex` : préambule et plan (suit `STARTUP-CREATION-Report-Content-…docx`)
- `sections/` : un fichier par partie du plan imposé
- `refs.bib` : bibliographie (style APA-like, sources aussi en notes de bas de page via `\fsrc{clé}`)
- `figures/` : logos, schémas

`\todo{…}` (rouge) = à rédiger ; `\tocheck{…}` (orange) = chiffre à vérifier et sourcer.
Toutes les occurrences doivent disparaître avant le rendu.

## Échéances

- 16 déc. 2026 16h45 : état du BP pour conseils
- 31 janv. 2027 minuit : BP final (PDF + Excel + Gantt)
- 3 févr. 2027 midi : slides ; soutenance 15h45, amphi A1

Fichiers rendus : « Team X » dans chaque nom de fichier, noms de tous les membres dans chaque document.
