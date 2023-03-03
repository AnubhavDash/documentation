# Instructions on how to verify the JavaScript files of the e-voting portal in the browser

## Verifying the SHA256 hash value of the JavaScript files in the browser

- If you would like to check that the JavaScript files used by the official e-voting portal have not been altered, you can verify the relevant SHA256 hash values.
- If you do this before you cast your e-vote, you can rule out the possibility of the JavaScript files being manipulated or falsified (replaced).
- The following description is based on the JavaScript file **main.js**, though it may alo- be used for other JavaScript files.

### Approach

1. In the voting portal, look for the **SHA256** hash value of the **main.js** JavaScript files below the title **Trusted Build**:

2. Start the voting process and then open the browser’s **Developer tools** in one of the following ways:

- Press **F12** on the keyboard or
- Press **Ctrl+Shift+I** on the keyboard
- Click on the ... icon, and then on **More tools** , followed by **Developer tools**

3. Click the tab **Sources** and then select the source **main.js**:

4. Deactivate the pretty print function (if the icon is blue, then it is active).

![img](../img/rules/general/prettyprint.png)

5. Copy the contents of the file to any SHA256 hash conversion page and let it calculate the **SHA256 hash**.

6. Compare the **hash value** displayed with the hash value of the portal:

**if both the strings are identical, it is highly likely the JavaScript file has not been altered.**

