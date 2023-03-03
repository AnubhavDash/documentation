# Anleitung zur Prüfung der JavaScript-Dateien des E-Voting Portals im Browser

## Prüfung des SHA256-Hash-Wertes der JavaScript-Dateien im Browser

- Wenn Sie überprüfen möchten, ob sich die vom offiziellen E-Voting-Portal verwendeten JavaScript-Dateien in unverändertem Zustand befinden, können Sie die jeweiligen SHA256-Hash-Werte überprüfen.
- Tun Sie dies vor der elektronischen Stimmabgabe, können Sie ausschliessen, dass die JavaScript-Dateien manipuliert oder gefälscht (ersetzt) worden sind.
- Die folgende Beschreibung erfolgt anhand der JavaScript-Datei **main.js**, kann aber auch für andere JavaScript-Dateien verwendet werden.

### Vorgehen

1. Suchen Sie auf dem Abstimmungsportal den **SHA256-Hash** der JavaScript-Dateien **main.js** unter der Überschrift **Trusted Build**

2. Starten Sie den Abstimmungsprozess und öffnen Sie dann die **Entwicklungsools** des Browsers auf eine der folgenden Arten:
- Drücken Sie **F12** auf der Tastatur oder
- Drücken Sie **Ctrl+Shift+I** auf der Tastatur oder
- Klicken Sie auf die **Auslassungspunkte**, dann auf **Weitere Tools** gefolgt von **Entwicklungsools**

3. Klicken Sie auf das Register **Quellen** und wählen Sie die Datei **main.js**

4. Deaktivieren Sie die Schöndruck-Funktion (wenn das Symbol blau ist, dann ist es aktiv)

![img](../img/rules/general/prettyprint.png)

5. Kopieren Sie den Inhalt der Datei auf eine beliebige SHA256-Hash-Konvertierungsseite und lassen Sie den **SHA256-Hash** berechnen

6. Vergleichen Sie den angezeigten **Hash-Wert** mit den Hash-Wert des Portals:

**Sind die beide Zeichenfolgen identisch, ist die JavaScript-Datei mit grosser Wahrscheinlichkeit nicht verändert worden.**
