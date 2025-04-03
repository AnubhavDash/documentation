---
layout: article
title: Trusted Build and Trusted Deployment of the Swiss Post Voting System
author: © 2025 Swiss Post Ltd.
date: "2025-04-03"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Trusted Build and Trusted Deployment of the Swiss Post Voting System

## Introduction

This document outlines the processes of the **trusted build** and **trusted deployment**.

The **trusted build** aims to achieve a verifiable compilation of system artifacts. A voter or an auditor must be able to:

- Reproduce the compilation process.
- Confirm that the resulting artifacts match the published and audited source code.

The **trusted deployment** ensures that:

- The code running in the production environment corresponds exactly to the artifacts produced during the trusted build.
- The deployed system is correctly configured to meet operational requirements.

Together, the trusted build and trusted deployment establish a robust **chain of evidence**, enabling comprehensive verification of the software's integrity and correctness.

The system specification and system architecture documents <sup>[[1](#references)]</sup> explain the various software components and the system architecture of the Swiss Post Voting System.

## Requirements

The Federal Chancellery Ordinance on Electronic Voting (OEV) <sup>[[2](#references)]</sup> outlines the requirements for the trusted build and trusted deployment.

> **24.3 - Reliable and Verifiable Compilation and Deployment**
>
> **24.3.1 - Preparation Process**  
> The preparation process describes all the steps necessary for:
>
> - the secure acceptance of the system components in accordance with the delivery procedure;
> - the secure preparation of the operating environment in accordance with the operational security objectives;
> - the secure installation of the software in the operating environment.
>
> **24.3.2 - Secure Software Delivery**  
> The delivery of the software or parts of the system must be documented and include all processes required to maintain security in the delivery of the software.
>
> **24.3.3 - Reliable and Verifiable Compilation**  
> A reliable and verifiable compilation with appropriate security measures must be carried out to ensure that the executable code is a verifiable and faithful representation of the source code which has been subjected to public scrutiny and independent examinations. The compilation allows a chain of proofs to be created for the verification of the software and includes in particular:
>
> - evidence that the compilation environment is designed as described on the public platform (all tools with the respective version, operating system and any configurations); any derogations must be documented and justified;
> - evidence that the software has been compiled in accordance with the instructions available on the public platform; if an error in the instructions is found during compilation, this must be recorded and the documentation must subsequently be corrected;
> - evidence that the source code submitted for public scrutiny and examined is in fact the source code used for compilation;
> - evidence that no elements other than those provided for in the instructions have been introduced;
> - evidence that the cryptographic signature of all dependencies has been verified against a proven, public, and trusted reference;
> - evidence that a dependency vulnerability analysis has been performed and that, if vulnerabilities relevant to the software exist, they do not render the software vulnerable to attack;
> - evidence that the parameters introduced, if any, do not render the system vulnerable.
>
> **24.3.4 - Reliable and Verifiable Deployment**  
> A reliable and verifiable deployment with appropriate security measures must be carried out to ensure that:
>
> 1. the code used in production is a verifiable and faithful representation of the source code which has been subjected to public scrutiny and independent examinations; and
> 2. the production environment conforms to that which has been subjected to public scrutiny and independent examinations.
>
> The deployment allows a chain of proofs to be created for the verification of the software and includes in particular:
>
> - evidence that the production environment is the same as that which has been subjected to public scrutiny and independent examinations; any discrepancies (firmware version, configuration files, etc.) must be documented and justified;
> - evidence that the software deployed in the production environment is in fact that which was created using a reliable and verifiable compilation process;
> - evidence that the parameters introduced, if any, do not render the system vulnerable.
>
> **24.3.5 - Quality of Evidence**  
> The quality of the evidence of reliable and verifiable compilation and reliable and verifiable deployment must be confirmed by the presence of at least two witnesses from different institutions or by technical procedures to establish the truth of the evidence in the light of current academic knowledge and experience.
>
> **24.3.6 - Public Availability of Evidence**  
> The chain of evidence of reliable and verifiable compilation and deployment is made publicly available.

Moreover, the trusted build process allows a voter to verify the correctness of the client application, fulfilling requirement 2.7.3 of the Federal Chancellery Ordinance on Electronic Voting (OEV) <sup>[[2](#references)]</sup>

> **2.7.3**  
> It must be ensured that no attacker can take control of user devices unnoticed by manipulating the user device software on the server. The person voting must be able to verify that the server has provided his or her user device with the correct software with the correct parameters, in particular the public key for encrypting the vote.

## Threats, Risks, and Mitigations

Swiss Post employs a structured threat modeling methodology to systematically assess risks, as detailed in its Security Whitepaper of the Swiss Post Voting System <sup>[[3](#references)]</sup>.

In particular, the trusted build and trusted deployment mitigate the following threats from the Federal Chancellery Ordinance on Electronic Voting (OEV) <sup>[[2](#references)]</sup>

| **Number** | **Description**                                                                                                                                                     | **Impact**                                                                |
|:-----------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------------------------------------------|
| **13.6**   | Using MITM, an external attacker sends maliciously altered data that are necessary to cast a vote and that originate in the online system (e.g., Javascript files). | Accuracy of the result                                                    |
| **13.7**   | An internal attacker manipulates the software, causing it not to store the votes.                                                                                   | Accuracy of the result                                                    |
| **13.8**   | An internal attacker changes, deletes or duplicates the votes.                                                                                                      | Accuracy of the result                                                    |
| **13.9**   | An internal attacker inserts votes.                                                                                                                                 | Accuracy of the result                                                    |
| **13.28**  | An internal attacker manipulates the software to reveal the votes.                                                                                                  | Preservation of voting secrecy and exclusion of premature partial results |
| **13.31**  | An internal attacker carries out an incorrect configuration; it does not get to the tallying.                                                                       | Availability and operability of the voting system                         |
| **13.38**  | An internal attacker manipulates the information website or voting portal and thereby deceives voters.                                                              | Protection of information intended for voters from manipulation           |

## Security Aspects of the Source Code Publication as a Basis of the Trusted Build Process

The Swiss Post Voting System Security Whitepaper <sup>[[3](#references)]</sup> highlights Swiss Post's approach of publicly publishing the complete source code, specifications, and related documentation on an accessible platform.

The Secure Software Development Process document <sup>[[7](#references)]</sup> outlines security measures implemented by Swiss Post during the source code publication process. 
These measures enhance the confidentiality, integrity, and availability of both the trusted build and trusted deployment procedures.

## Trusted Build Process

The following diagram depicts the trusted build process
highlighting the verifiable and reproducible compilation of the artifacts based on the published and examined source code.

![Trusted Build Process](../.gitlab/media/trusted_build/trusted_build_1.jpg)

The Publication Source Code Repository provides comprehensive information to enable independent experts, voters, observers,
or any interested party to independently compile the e-voting software. This information includes:

- The complete source code
- Repositories for third-party libraries
- Detailed build guides
- Tools and scripts to facilitate the build process
- Documentation specifying the exact versions of dependencies, tools, and configurations used for building the source code

Any party conducting an independent build is free, within reasonable bounds, to use their own environment, operating system, and tools
to compile the e-voting software.
The software is designed to be **reproducible**, ensuring that identical inputs (source code, dependencies, environment)
always produce the same cryptographic hash values for the resulting artifacts.

This trusted build process is a crucial security measure, mitigating the following risks:

- **Source Code Mismatch:** Prevents Swiss Post from publishing different source code for examination than what was used to build the production binaries.
- **Supply Chain Attack:** Ensures that if a hostile organization compromises a repository for third-party libraries, any manipulated dependencies can be detected.
- **Malicious Parameter Injection:** Prevents Swiss Post from injecting malicious parameters that could modify the compiled software undetected.
- **Dependency Freshness:** Ensures that outdated or vulnerable dependencies are identified either by internal experts or through public scrutiny, minimizing the risk posed by unpatched security flaws.

The independent experts record the obtained hash values of the artifacts in a protocol and digitally sign the corresponding documents.
Swiss Post then publishes this protocol in the Publication Source Code Repository,
allowing any independent party to verify that the recorded hash values match those obtained during their own build process.

## Trusted Deployment Process

The following diagram depicts the trusted deployment process:

![Trusted Deployment Process](../.gitlab/media/trusted_build/trusted_deployment.jpg)

The trusted deployment process uses as an input the trusted build protocols <sup>[[4](#references)]</sup> digitally signed by the independent observers. These protocols confirm that the produced binaries correspond to the published and reviewed source code and were reproducibly compiled by independent experts.

The trusted deployment takes place during a formal ceremony attended physically by Swiss Post operators in presence of independent experts. Independent experts validate that the frontend and backend applications deployed on Swiss Post's infrastructure match the hashes documented in the trusted build protocol. This ensures the correctness of the e-voting applications.
The independent experts witness this process in person and subsequently sign an acceptance protocol attesting
that the observed hashes align with those specified in the trusted build protocol.
This signed acceptance protocol is then published in the Publication Source Code Repository.

The trusted deployment process also enables independent experts to verify that the infrastructure configurations
(including operating system versions) match the technical specification of the main components <sup>[[5](#references)]</sup>.

Additionally, independent experts can use the trusted build protocol to confirm that the applications on the cantonal infrastructure are correct and perform as expected.

Following the trusted deployment ceremony, Swiss Post operators lose access to the deployed systems
until the election event concludes and results are tallied.
This ensures that the approved software and configurations remain intact throughout the election event.

Voters and external observers can use the trusted build protocols to verify the correctness of the voting client application.
To facilitate this process, Swiss Post publishes instructions <sup>[[6](#references)]</sup> on how to verify the JavaScript and HTML files.

This process protects against unauthorized modifications to the voting application that could compromise voter secrecy, in line with
paragraph 2.7.3 of the Federal Chancellery's Ordinance.

<a id="references"></a>

## References
- [1] [System specification and system architecture documents](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/System)
- [2] [Federal Chancellery Ordinance on Electronic Voting (OEV)](https://www.fedlex.admin.ch/eli/cc/2022/336/en)
- [3] [Security Whitepaper of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Security%20Whitepaper%20of%20the%20Swiss%20Post%20Voting%20System.md)
- [4] [Trusted build protocols](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Trusted-Build)
- [5] [Technical specification of the main components](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Operations/Technical%20specifications%20of%20the%20main%20components%20of%20the%20e-voting%20system.md)
- [6] [Security advices](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Security-advices)
- [7] [Secure Software development process](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md).
