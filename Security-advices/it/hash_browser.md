# Istruzioni per verificare nel browser i file JavaScript contenuti nel portale di voto elettronico

## Istruzioni per verificare nel browser i valori hash SHA256 dei file JavaScript

- Qualora vogliate accertarvi che i file JavaScript utilizzati dal portale ufficiale per il voto elettronico siano invariati, esiste la possibilità di verificare ogni valore hash SHA256.
- Questo procedimento è da eseguire prima di esprimere il voto elettronico al fine di escludere la possibilità che i dati JavaScript vengano manipolati o falsificati (sostituiti).
- La seguente descrizione fa riferimento al file JavaScript **main.js** ma può essere utilizzata anche per altri file JavaScript.

### Procedura

1. Cercate sul portale di voto l’**hash SHA256** all’interno del file JavaScript **main.js** sotto la voce **Trusted Build**:

2. Avviare il processo di votazione e aprire in seguito gli **Strumenti di sviluppo** del browser in uno dei seguenti modi:
   - Premete **F12** sulla tastiera o
   - Premete **Ctrl+Shift+I** sulla tastiera o
   - Cliccate sui **puntini di sospensione**, poi su **Altri strumenti** e in seguito su **Strumenti di sviluppo**

3. Cliccate sulla scheda **Sources** e selezionare il file **main.js**

4. Disattivare la funzione di stampa corretta (se l'icona è blu, allora è attiva).

![img](../img/rules/general/prettyprint.png)

5. Copiare il contenuto del file in una qualsiasi pagina di conversione dell'hash SHA256 e lasciare che calcoli l'hash **SHA256**.

6. Comparate il **valore hash** apparso con il valore hash del portale:
   **Se le sequenze di caratteri sono identiche, allora è molto probabile che il file JavaScript non sia stato modificato.**

