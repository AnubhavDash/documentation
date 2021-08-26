# E-voting documentation

>**General information**
>
>As part of the [**e-voting community programme**](https://evoting-community.post.ch/en), Swiss Post is disclosing its new e-voting system.
>
>Get an overview [**about**](ABOUT.md) Swiss Post's new e-voting system disclosure and all the related projects.
>Before you contribute please read [**how to submit**](REPORTING.md) and acknowledge our [**code of conduct**](CONTRIBUTING.md).  
>
>Note: A [**Bug Bounty programme**](https://yeswehack.com), with attractive rewards, is in place.
  
This project contains all the relevant documents needed to understand how the source code works and performs certain operations.

Swiss Post's e-voting system draws on the [VEleS (Federal Chancellery Ordinance on Electronic Voting)](https://www.bk.admin.ch/bk/en/home/politische-rechte/e-voting/versuchsbedingungen.html) and is based on the following components.
The various components are published in several GitLab projects, [please read the About](ABOUT.md) to get an overview.

![Overview](.gitlab/media/Overview.png)

**Proprietary**: The source code is subject to a proprietary licence of Swiss Post Ltd.  

**Open Source**: The source code is subject to an Apache 2.0 licence.

## Folders and their content

If you are looking for a specific document, we shortly describe what you can find in the folders of this project.

|Folder         | Content       | Description           |
|:--------------|:--------------|:----------------------|
| [Operations](Operations) |<ul><li>Infrastructure whitepaper</li></ul><ul><li>ModSec & security tuning</li></ul><ul><li>SDM-hardening-guidlines process</li></ul>|In this folder, you find documents describing the e-voting infrastructure and processes, as well as manuals on how to operate the e-voting system.|
| [Product](Product)       |<ul><li>Software development process</li></ul><ul><li>Electoral model</li></ul>|In this folder, you find documents related to the product e-voting like the software development process.|
| [Protocol](Protocol)     |<ul><li>Cryptographic protocol</li></ul>|<ul><li>This scientific document describes the Swiss Post e-voting system in mathematical form. It demonstrates that the cryptographic elements protect voting secrecy and guarantee individual and universal verifiability.</li></ul><ul><li>The Cryptographic analysis (Computational Proof of Complete Verifiability and Privacy) is intended to describe the security aims and trust assumptions of the e-voting system. Based on this, compliance with these aims and assumptions is demonstrated using mathematical methods. This formal demonstration is a key element of modern cryptography. The analysis is filed under [«Part IV» of the cryptographic protocol.](Protocol/Swiss_Post_Voting_Protocol_Computational_proof.pdf)</li></ul>|
| [Reports](Reports)       |<ul><li>Evoting-Auditability-August-2021</li></ul>|The Auditability report present the result of the latest review done and the ranking obtained.|
| [Symbolic-models](Symbolic-models)       |<ul><li>Symbolic proofs</li></ul>|Disclosure of our symbolic models and proofs for the e-voting system.|
| [System](System)         |<ul><li>System specification</li></ul><ul><li>Architecture documentation</li></ul>|In this folder, you find documents related to the definition of the e-voting system: system specification and architecture documentation.|
| [Testing](Testing)       |<ul><li>Test concept</li></ul>|Disclosure of our testing policies and procedures.|

## FAQ

Answers to frequently asked questions on the community programme and definition of terms can be found in the [FAQ](https://evoting-community.post.ch/en/help-and-contact/faq) section of the community website.

## Changelog

Please consult our [changelog](CHANGELOG.md) for a summary of all notable changes made to the project.

## Support & contact

If you have any questions or require help, please do not hesitate to [contact](https://evoting-community.post.ch/en/help-and-contact/support#contact) us.
Our specialists will be pleased to answer your questions regarding cryptography, security, documentation, the Code of Conduct or any other subject relating to Swiss Post’s e-voting system.
