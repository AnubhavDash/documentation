# Instrucziun per controllar las datotecas da HTML e Javascript dal portal per la votaziun electronica en il navigatur

## Controllar la valur hash da las datotecas da HTML e Javascript en il navigatur

- Sche Vus vulais controllar che las datotecas da HTML e Javascript utilisadas dal portal per la votaziun electronica uffizial na sajan betg vegnidas modifitgadas, pudais Vus verifitgar las valurs hash respectivas.
- Sche Vus faschais questa controlla avant che vuschar electronicamain, pudais Vus excluder che las datotecas da HTML e Javascript èn vegnidas manipuladas u falsifitgadas (remplazzadas).
- La descripziun suandanta è basada sin la datoteca JavaScript main.js, ma po era vegnir applitgada ad autras datotecas JavaScript. Per controllar la datoteca HTML, pudais Vus mussar il code-funtauna da la pagina cun in clic a dretg en il browser e cuntinuar directamain tar il pass 5.
- Assegirai per plaschair che, ultra da las datotecas JavaScript menziunadas en il protocol (**5 datotecas JavaScript**) e da la datoteca index.html, naginas autras datotecas JavaScript u HTML na vegnian chargiadas.

### Proceder cun la calculaziun manuala da las valurs hash (SHA256-Hash)

1. Tschertgai en ils protocols publitgads dals chantuns e dals experts la valur **SHA256-Hash** e la datoteca da javascript **main.js**. Vus chattais las colliaziuns als protocols sin il portal da votaziun sut il titel **Trusted Build**.

2. Cumenzai il process da votaziun e suenter avri ils **tools da svilup** dal navigatur. Quai pudais Vus far en ina da las suandantas modas:

    - smatgar **F12** sin la tastatura ubain
    - smatgar **Ctrl+Shift+I** sin la tastatura ubain
    - cliccar sin ils **trais puncts**, suenter sin **ulteriurs tools** e la finala sin **tools da svilup**

3. Cliccai sin il register **Sources** e tschernai la datoteca **main.js**.

4. Deactivai la funcziun da **pretty print** (sch’il simbol è blau, è el activ).

![img](../img/rules/general/prettyprint.png)

5. Copiai il cuntegn da la datoteca en ina pagina per calcular il hash SHA256 e laschai calcular il **SHA256-Hash**.

6. Cumparegliai la **valur hash** cun la valur hash che vegn mussada en ils protocols publitgads. Resguardai per plaschair che la SHA-256 calculada a maun vegn inditgada usitadamain en il format [Base16](https://www.rfc-editor.org/rfc/rfc4648#section-8), entant ch’il tag `integrity` inditgescha tenor la [recumandaziun da W3C](https://www.w3.org/TR/SRI/) la valur hash SHA-384 en il format [Base64](https://www.rfc-editor.org/rfc/rfc4648#section-4). En pli pudais Vus era verifitgar las valurs hash che vegnan inditgadas en il portal d'elecziun e da votaziun.

**Sche las duas successiuns da segns èn identicas, n'è la datoteca JavaScript betg vegnida midada.**
