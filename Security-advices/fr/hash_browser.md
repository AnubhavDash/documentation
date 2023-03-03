# Instructions relatives au contrôle des fichiers JavaScript du portail de VE dans le navigateur

## Contrôle de la valeur hash SHA256 des fichiers JavaScript dans le navigateur

- Pour savoir si les fichiers JavaScript utilisés par le portail de vote électronique officiel n’ont pas été altérés, vous pouvez contrôler les valeurs hash SHA256 correspondantes.
- Si vous procédez à cette vérification avant le vote électronique, vous pouvez exclure toute manipulation ou une falsification (remplacement) des fichiers JavaScript.
- La description suivante se base sur le fichier JavaScript **main.js**, mais elle peut être aussi utilisée pour d’autres fichiers JavaScript.

### Processus

1. Cherchez sur le portail de vote la **valeur hash SHA256** des fichiers JavaScript **main.js** en dessous du titre **Trusted Build**:

2. Démarrez le processus de vote et ouvrez ensuite les **outils de développement** du navigateur comme suit:
   - Appuyez sur la touche **F12** ou
   - Appuyez sur les touches **Ctrl+Shift+I** ou
   - Cliquez sur les **points de suspension**, puis sur **Outils supplémentaires et Outils de développement**

3. Cliquez sur l’onglet **Sources** et sélectionnez le fichier **main.js**:

4. Désactivez la fonction d'impression (si l'icône est bleue, cela signifie qu'elle est active)

![img](../img/rules/general/prettyprint.png)

5. Copiez le contenu du fichier sur n'importe quel site de conversion de hachage SHA256 et faites calculer le hachage **SHA256**.

6. Comparez la **valeur hash** affichée avec celle du portail:
   **Si les deux chaînes sont identiques, il est fort probable que le fichier JavaScript n’a pas été modifié.**

