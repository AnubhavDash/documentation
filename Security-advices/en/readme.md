# Security advice

Voters can ensure the e-voting process is successful by voting according to the instructions. In particular, this includes comparing the choice return codes generated before casting the vote with the codes on the physical voting documents. To cast the vote, the ballot casting key from the physical voting documents is typed onto the device being used to vote. The vote cast code, which is displayed after the vote has been cast, must also be compared with the vote cast code on the physical voting documents. This process is known as individual verifiability. This allows voters to check their vote has been cast unaltered, and that it has been registered correctly in the electronic ballot box.

Additionally, voters can carry out various checks on the device used for voting to ensure their vote has not been manipulated.

The various measures are laid out below.

## Verification of the voter portal certificate

To ensure that you are on the official voter portal, you may check the certificate fingerprint. This guarantees that the page is authentic and has not been tampered with. 

| [![google-chrome](../icons/google-chrome.png)](zert_chrome.md) | [![Microsoft-Edge](../icons/microsoft-edge.png)](zert_edge.md) | [![firefox](../icons/firefox.png)](zert_firefox.md) | [![apple-safari](../icons/apple-safari.png)](zert_safari.md) |
| ----------------------------------------- | ------------------------------------------------------------ | ---------------------------------------- |--------------------------------------------------------------|
| [Google Chrome](zert_chrome.md)           | [Edge](zert_edge.md)                                         | [Firefox](zert_firefox.md)               | [Safari](zert_safari.md)    <br/> [Safari IOS](zert_safari_ios.md)            |       |


### What do I do if my browser displays an incorrect fingerprint?

You should stop the voting process and inform the canton (support team).

An incorrect fingerprint of the website certificate means that there is no direct connection between your browser and the voter portal. In most cases, this does not indicate an attempt at misuse but rather a security measure. For example, some companies interrupt direct connections to Internet platforms within their networks to inspect traffic for harmful content. Antivirus software may also operate in this way and be configured accordingly.

## Deleting browsing history

If you want to make sure that no conclusions can be drawn about your vote on your device (computer, tablet, smartphone), we recommend clearing the browser cache after every vote. For instructions on how to delete browsing history, click on the browser that you use below.

| [![google-chrome](../icons/google-chrome.png)](del_chrome.md) | [![Microsoft-Edge](../icons/microsoft-edge.png)](del_edge.md) | [![firefox](../icons/firefox.png)](del_firefox.md) | [![apple-safari](../icons/apple-safari.png)](del_safari.md) |
| ----------------------------------------- | ------------------------------------------------------------ | ---------------------------------------- |-------------------------------------------------------------|
| [Google Chrome](del_chrome.md)           | [Edge](del_edge.md)                                         | [Firefox](del_firefox.md)               | [Safari](del_safari.md)                                     |       |
| [Chrome Mobile](del_chromemobile.md)              |           [Edge Mobile](del_edgemobile.md)                                                           |                    |   [Safari Mobile](del_safarimobile.md)                                     |            |

## Verify hash values (extended check)

To ensure the HTML and JavaScript code on the voter’s device carries out the intended operations and encodes the vote correctly, the voter can verify the integrity of the HTML and JavaScript code used. To do this, voters can compare the hash values of the JavaScript files in question with the values published in the protocols of the cantons and the external experts as well as on the e-voting portal.
Please note that the integrity of the HTML code can only be manually verified.

| [![Microsoft-Edge](../icons/microsoft-edge.png)](hash_browser_automatic.md) |
| ------------------------------------------------------------ |
| [automatic verification (SHA384-Hash)](hash_browser_automatic.md)
| [manual verification (SHA256-Hash)](hash_browser_manual.md)   

## Use browser mode without add-ons (Incognito or Private Mode)

As an additional security measure, we recommend using a browser mode that automatically blocks add-ons. In Chrome and Microsoft Edge, this is the Incognito mode; in Firefox, the Private Window; and in Safari, the Private Browsing mode. You may also manually check whether add-ons or extensions are active and disable them if necessary. Corresponding instructions can be found below.

**Please disable the automatic translation function of your browser to ensure that the contents of the e-voting portal are displayed correctly.**


| [![google-chrome](../icons/google-chrome.png)](incognito_chrome.md) | [![Microsoft-Edge](../icons/microsoft-edge.png)](incognito_edge.md) | [![firefox](../icons/firefox.png)](incognito_firefox.md) | [![apple-safari](../icons/apple-safari.png)](incognito_safari.md) |
| ----------------------------------------- | ------------------------------------------------------------ | ------------------------------------------------------------ | ------------------------------------------------------------ |
| [Google Chrome](incognito_chrome.md)           | [Edge](incognito_edge.md)                                         | [Firefox](incognito_firefox.md)                                   | [Safari](incognito_safari.md)                                    |

## Guide to Displaying and Synchronizing System Time

To enable voting, we recommend activating time synchronization on your device.

| [![Microsoft-Edge](../icons/time.png)](timecheck.md) |
| ------------------------------------------------------------ |
| [Guide to Displaying and Synchronizing System Time](timecheck.md)