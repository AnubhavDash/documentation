# Instrucziun per controllar las datotecas da Javascript dal portal per la votaziun electronica en il navigatur

## Controllar la valur hash SHA256 da las datotecas da Javascript en il navigatur

- Sche Vus vulais controllar che las datotecas da Javascript utilisadas dal portal per la votaziun electronica uffizial na sajan betg vegnidas modifitgadas, pudais Vus verifitgar las valurs hash SHA256 respectivas.
- Sche Vus faschais questa controlla avant che vuschar electronicamain, pudais Vus excluder che las datotecas da Javascript èn vegnidas manipuladas u falsifitgadas (remplazzadas).
- La descripziun sutvart vala per la datoteca da Javascript **main.js**. Ins po però era duvrar ella per autras datotecas da Javascript.

### Proceder

1. Tschertgai sin il portal da votaziun il hash **SHA256** da las datotecas da Javascript **main.js** sut la scrittira **Trusted Build**:

2. Cumenzar il process da votaziun e suenter avrais ils **tools da svilup** dal navigatur. Quai pudais Vus far en ina da las suandantas modas:

    - smatgar **F12** sin la tastatura ubain
    - smatgar **Ctrl+Shift+I** sin la tastatura ubain
    - cliccar sin ils **trais puncts**, suenter sin Weitere Tools e la finala sin **Entwicklungstools**

3. Cliccai sin il register **Quellas** e tscherna la datoteca **main.js**

4. Deactivar la funcziun da stampa originala (sch’il simbol è blau, è el activ) 
![img](../img/rules/general/prettyprint.png)

5. Copiar il cuntegn da la datoteca sin ina pagina da convertiziun da HA256 Hash e lascha calcular **SHA256-Hash**

6. Cumparegliai la valur hash visualisada cun la valur hash dal portal:

**Sche las duas successiuns da segns èn identicas, n'è la datoteca da Javascript cun gronda probabilitad betg vegnida modifitgada.**
