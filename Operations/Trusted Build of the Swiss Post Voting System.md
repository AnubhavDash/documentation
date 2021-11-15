---
layout: article
title: Trusted Build of the Swiss Post Voting System
author: © 2021 Swiss Post Ltd.
date: "2021-11-15"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Trusted Build of the Swiss Post Voting System

## Introduction

The Trusted Build is a reliable and verifiable software compilation to ensure that the executable release is built from reviewed components. There are implemented procedural and organizational measures to meet the requirements of the lastest draft of the Federal Chancellery Ordinance on Electronic Voting (OEV). Section 24.3 “Reliable and verifiable compilation and deployment” sets out the requirements. This document provides an overview of the e-voting service, explains the Trusted Build implementation, shows the process and contains information about the risk assessment regarding the software build.  

### Overview of the e-voting service

The e-voting service enables eligible voters to participate electronically in votes and elections. The vote is cast via the web browser on a computer, smartphone or tablet. The various parties and software components shown on the schematic diagram enable the voting to take place.

![Overview of the e-voting service](../.gitlab/media/trusted_build/image1.jpg)

The canton (through the “Electoral Administrators”) sets up the ballot by configuring the e-voting platform (“Voting Server”) with voting questions or lists of candidates via the SDM (“Secure Data Manager”) before a vote or election and assigns the authorisations for electronic voting. With the Voting Card Print Service and the printer, the voting card (“Voting Card”) will be provided.

The voting or election material, including the voting card, is sent to the voters by post. The voting or election material is provided with individual security codes. This enables the voter to identify his or her voting rights on the e-voting platform (“Voting Client” and “Voting Server”) and to cast his or her vote once.

The electronic voting channel is closed the day before the election date. On the Sunday, the Electoral Board can carry out the decoding and counting. The auditors can use the technical tool (“Verifier”) to check that the vote has been conducted properly.

## Trusted Build implementation

The chapter explains the implementation of the Trusted software build. The requirements of the lastest draft of the Federal Chancellery Ordinance on Electronic Voting (OEV) are simplified for this description. There must be a reliable and verifiable software compilation and proof that the source code in the production environments is the same as the publicly available source code. The diagram provides an overview about the key features. Details of the implementation are stated below.

![Diagram of Trusted Build implementation ](../.gitlab/media/trusted_build/image2.jpg)

**Key elements of the Trusted Build implementation**

The key elements are listed below.

**Reproducible** **build**

The proof is based on a reproducible build approach. To establish the proof, hash values are created for the different artefacts during the software build. With an overall reproducible build approach, it is possible to ensure that, when a software build is performed with different source code repositories, the software builds create the same artefacts and the same hash values.

The artefact hash values can be compared to ensure that the same source code is used for the different software builds from different source code repositories.

The artefact hash values are created per release and per different operation system.

More information on reproducible builds can be found here: <https://reproducible-builds.org/>

**Publishing the source code**

Publishing the source code of the voting system is an upstream process. There is no resync from the source code repository GitLab to Swiss Posts internal source code repositories. That is a security measure regarding manipulations.

**Third-party libraries**

The Swiss Post IT organization relies on *Artifactory* as a proxy for third-party libraries. The third-party libraries are whitelisted. Existing third-party dependencies are continuously checked for known vulnerabilities and threats using special forensic and test software.

**Comparing artefacts hash values**

For the Swiss Post voting system, two source code repository environments are operated. There is an internal source code repository environment named GitIT and a pubulic named GitLab. The internal code is not accessible for external users; GitLab is used for the source code publication and is accessible for external users.

To verify that the source code is the same, the artefact hash values from the source code repository GitIT are compared against the artefact hash values of GitLab and vice-versa.

The comparison must show that the values are identical.

**Comparing source code files - Diff**

One additional measure is a source code file diff compare. The files in the source code repository "GitIT" are compared against the source code repository "GitLab" and vice-versa.

The comparison must show that the values are identical.

**Two departments - Separation of Duty**

The separation of duties is a security measure. It means that more than one responsible person is required to complete the tasks. For the Trusted Build process, the separation of duty is implemented with two distinct departments, the software development department and the software operation department.

**Observed process**

The software build process, the comparison of artefact hash values and the source code is supervised by independent observers. During the software build and comparisons activities, independent observers from external companies supervise the process and validate the results.

**Acceptance protocol**

For each software release, an acceptance protocol is created and published. The protocol contains information about the software release and the results from the comparison of artefact hash values.

## Source code publication

The source code of the voting system is publicly available as part of a community programme. The disclosure facilitates an in-depth examination and dialogue amongst specialists and our experts. It will enable us to gradually improve the system, by considering findings. Further information on the community programme can be found here <https://evoting-community.post.ch/>. This section explains how the source code is synchronized across the different source code repositories for the publication.
The software development is only done on the Dev Branch on GitIT. The source code merges to the Master Branch are performed after 2 approvals. The four-eyes principle is applied as a security measure.  The current productive software versions and releases are on the Master Branch. Before the source code is published, the source code is synchronized to the Pre-Publication Branch. The repository serves to anonymize the source code and personal data is removed as a security measure. The graphic illustrates the high-level procedure for the source code publication.

![Overview of source code publication](../.gitlab/media/trusted_build/image3.jpg)

Once the source code is anonymized on the "Pre-Publication Branch", it will be synchronized to the public source code repository on GitLab. The repository contains the published source code for external access (Community).

## Trusted Build process

This chapter describes the Trusted Build process. The process is executed by the two different departments "Software Development" and "Software Operation". The graphic below illustrates these steps.

![Trusted Build process](../.gitlab/media/trusted_build/image4.jpg)

The steps are described below.

**Steps unattended build operated by Software Development Department**

Step 1 - Performing the build

- Performing the software build on GitIT using dedicated scripts on the Jenkins platform
- The artefacts are created for the different operating systems (Linux/Mac and Windows).
- The step is part of the Continuous Integration and Continuous Delivery, CI/CD. More information on CI/CD is availabe in the document "Software development process of the Swiss Post Voting System".

Step 2 - Building artefacts hash values

- During the software build, the artefact hash values are created.
- The hash values are used for the comparison during the observed software build.
- The hash values are compared in step 10 "Compare artefacts hash values"

Step 3 - Anonymize

- The step is part of the preparation for the source code publication.
- Personal information in the source is removed.

Step 4 - Deploy

- Deployment to the different integration environments (Swiss Post and cantons).

Step 5 - Testing and Release

- Test management tests the build according to the test concept of the Swiss Post voting system.
- The build is validated by test management department and by the cantons

*Decision*

- Depending on tests and validation of the build.

If an error occurs

- Build is not released. An investigation and correction is required before the process can be started again.

If the process step is passed

- The build is released for the production system environments and publication.

Steps 6 - Synchronize

- The source code is synchronized across the source code repositories from GitIT to GitLab.

**Steps observed build operated by Software Operation department**

The process steps are supervised by independent observers (observed reproducible build). Independent observers are from external companies and supervise the process of validating the results.

Step 7 - Compare Source Code

- To ensure that source code is the same for the observed software build, the source code files between GitIT and GitLab are compared by this command:
  `diff -x .git -W200 -y -q -r --no-dereference <<PATH TO SOURCE (GitLab)>> <<PATH TO CHECK (GitIT)>>`
- The internal repository GitIT is compared against the publication repository GitLab.
- The results are documented in the acceptance protocol.

*Decision*

If an error occurs or the comparison fails

- Build is not released. An investigation and correction is required before the process can be started again.

If there is no error and the comparison is successful

- The process continues

Step 8 - Performing the build

- Performing the software build for each operating system (Linux/Mac and Windows).
- The build is performed on GitLab.
- The results are documented in the acceptance protocol.

Step 9 - Building artefacts hash values

- Building the artefact hash values for the comparison.

Step 10 - Compare artefacts hash values

- The artefact hash values are compared to ensure the source code is the same. The list of the controlled artefacts is set out in chapter 6 “Artefact list”.
- The internal repository GitIT is compared against the publication repository GitLab.
- The hash values must be identical.
- The results are documented in the acceptance protocol.

*Decision*

If an error occurs or the comparison fails

- Build is not released. An investigation and correction is required before the process can be started again.

If there is no error and the comparison is successful

- The build is released for production.

Step 11- Publication artefacts hash values

- Publish the artifact hash values on GitLab and other channels (cantons) as a security measure.

Step 12- Publication acceptance protocol

- Publish the acceptance protocol on GitLab.

**Additional** **information**

Only the build manager has access to the Jenkins Master Service during the build process in step 1 “Performing the build”. Access permissions are controlled via an Active Directory (AD) group. The build manager is added to the AD group by a third person on the day of the Trusted Build execution and is automatically removed from the AD group after the Trusted Build expires.

The build process is carried out on a shielded Jenkins environment within the Kubernetes cluster (see Infrastructure white paper) of the Swiss Post IT organization. Through strict Splunk monitoring, at all build stages, every single step is monitored. These Splunk logs are stored in a read-only area and can be viewed at any time, but can no longer be changed.

## Deployment

This chapter explains the deployment of the voting system. Each software release follows a defined delivery chain based on the test procedure. The delivery chain is defined in stages. There is a software build performed by the software development department of the Swiss Post Internal Source Code Repository (GitIT) to initiate stage 0. The software build is deployed on the development (Dev) environments. After testing according to the test procedure, it will be deployed on the test and integration environments for stages 1-3. The graphic below illustrates the deployment on different system environments. The executed tests are also shown in the graphic.

![Overview delivery chain - Deployment](../.gitlab/media/trusted_build/image5.jpg)

If all tests are completed, the software build is deployed on the cantons’ system environments and tested by the cantons in stage 4. If these tests are also completed successfully, the trusted build is performed by the Software Operation department. The software build is validated and deployed in the production environments. Afterwards, another test is carried out by the participating cantons in stage 5.

The deployment of the new e-voting version is triggered by a customer order by the cantons and delegated to the persons to be executed via the existing change management of the Swiss Post IT department. The change process is a standard process according to IT Service Management, ITSM ISO2000 and is applicable across the entire Swiss Post IT organization.

Further information about the test procedure and change management is available in the documents “Test Concept of the Swiss Post Voting System” and “Operation Whitepaper of the Swiss Post Voting System”.

## Artfact list

The published artefacts of the Swiss Post voting system are listed below

### Voting Portal

The role of the Voter Portal is described [here](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/tree/master/voter-portal).

Artefcats:

- swisspost-voting-portal-frontend-[VERSION].zip

### Voting Server

The role of the Voting Server is described [here](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/tree/master/voting-server).

Artefcats:

- ag-ws-rest.war
- au-ws-rest.war
- cr-ws-rest-.war
- ei-ws-rest-.war
- ea-ws-rest.war
- or-ws-rest.war
- vw-ws-rest.war
- vv-ws-rest.war
- vm-ws-rest.war

### Control Components

The role of the Conrol Components is described [here](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/tree/master/control-components).

Artefcats:

- return-codes-service.jar
- distributed-mixing-service.jar

### Secure Data Manager (SDM)

The role of the Secure Data Manger is described [here](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/tree/master/secure-data-manager).

Artefcats:

- ov-secure-data-manager-package-[VERSION].zip

More information on the artefacts is available here: [Swiss Post Voting System Architecture Document](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/SwissPost_Voting_System_architecture_document.pdf)

## Acceptance protocol

The acceptance protocol contains the evidence on the Trusted Build per software release. All hash values of the artefacts and the acceptance protocol are always published on the publication repository GitLab as well as on other channels of Swiss Post and the cantons. Publication on multiple channels is one of the security measures in place under the segregation of duties. The storage location of the artefacts, the hash values and the acceptance protocol will be disclosed once released.

### Exceptions reproducible build

The chapter states the exceptions for the artefacts, where a comparison of hash values is not possible.

| ID   | Artefacts               | Reason                                                       | Mitigation                                                   |
| :--- | :---------------------- | :----------------------------------------------------------- | :----------------------------------------------------------- |
|      | SDM Secure Data Manager | The SDM Secure Data Manager is using currently a third party library. This third party library does not a allow a reproducible build | The exceptions are addressed. The third party library will be replaced. The release date for the changes will be in accordance with the document “Product & Publication Roadmap of the Swiss Post Voting System”. It is possible to compare the zip files. The only file that is different is the "securedata manager.exe" |

Table of exceptions for reproducible build

## Risks and mitigations

This chapter shows the risk assessment. The table below states the risks and the mitigations.

| **No.** | **Risk**                                                     | **Mitigation / Controls**                                    |
| ------- | ------------------------------------------------------------ | ------------------------------------------------------------ |
| 1       | Compromised source code is used. The source code may have been manipulated in the internal source code repository GitIT and publicationsource code repository GitLab | 1. From GitIT, only after a review of the pull request by a group of people from different organizational units (development & product) is the approval given to publish this code on Gitlab and accept it as the basis for the Trusted Build. The publication on Gitlab takes place after acceptance of this pull request through an automated Jenkins job. Only this job has the right to perform commits on the external Gitlab. |
|         |                                                              | 2. Before the Trusted Build, the source code files between the code published on Gitlab and the code available on the internal Git are compared. If not all files between Gitlab and internal GitIT match, the build is aborted. A successful attack should therefore be able to manipulate both the sources in Gitlab and on the internal Git. |
| 2       | The Trusted Build is created in a non-secure environment. This can lead to the Trusted Build being manipulated. | 1. The Trusted Build takes place on the production Kubernetes environment that is used for the cantonal ballots. The security measures to protect this environment are described in the [white paper Infrastructure](Infrastructure whitepaper of the Swiss Post voting system.md). |
|         |                                                              | 2. Due to the possibility that the Trusted Build can be carried out on different environments, the result of the checksums of the artefacts must always be the same. If this is not the case, it can be assumed that the environment used has been changed by manipulation. |
| 3       | Use of manipulated or compressed libraries in the Trusted Build process. | Swiss Post relies on *Artifactory* as a proxy for third party dependencies and implements a whitelisting that restricts which dependencies can be used. The use of a new dependency requires an architectural decision. Existing third-party dependencies are checked for vulnerabilities and threats by special forensic and test software. Further information on the tools and processes used can be found in the document [Software Development Process](/Product/Software development process of the Swiss Post voting system.md) |
| 4       | The generated artefacts / container images are compromised. This can lead to compromised artefacts / container images being used by the cantons. | Hash over the artefacts / container images are generated and published (SHA sums), so the cantons can check the integrity of the artefacts / containers.  Swiss Post, for its part, also checks the SHA sums as part of the build/deployment process.  The voting participants are also offered the option of also checking the SHA sums. |
| 5       | Artifactory in which the created artefacts / container images are stored is not secure. This can lead to the generated artefacts / container images being compromised. | Before the artefacts are stored in Artifactory, the hashes of these artefacts are logged as evidence of the Trusted Build. These hashes correspond to the hashes that an independent researcher receives when he or she performs a build him or herself (reproducible build). This makes it possible to verify that these hashes are correct for the published code. Before deployment, the artefacts that originate from Artifactory are checked against these hashes. Manipulation during storage in Artifactory can thus be detected. |
| 6       | Risk that the validated infrastructure environment in which the Trusted Build is carried out does not match that which has been subject to prior public inspection and independent verification. | The environments are checked internally by the Swiss Post and by the independent observers before the Trusted Build is executed |

Table risk and mitigations

## Glossary

The glossary is listed in the table below.

| **Designation**                                              | **Description**                                              |
| ------------------------------------------------------------ | ------------------------------------------------------------ |
| GitIT                                                        | the source code management of the Swiss Post IT Organization |
| [GitLab](https://gitlab.com/swisspost-evoting)               | is a web application for version management. It is used for the public repository of Swiss Post for software projects based on Git, with additional software development functions added later. |
| [Jenkins](https://www.jenkins.io/)                           | is a leading open source automation server, offering hundreds of plugins that support the creation, deployment and automation of any project. |
| [Kubernetes](https://en.wikipedia.org/wiki/Kubernetes)       | Software for managing resources in computer networks         |
| [Artifactory](https://jfrog.com/artifactory/)                | Software for managing software [artefacts](<https://en.wikipedia.org/wiki/Artifact_(software_development>). |
| [Cluster](https://en.wikipedia.org/wiki/Data_cluster)        | Technology for combining several individual computers into a network |
| [Splunk](https://en.wikipedia.org/wiki/Splunk)               | is a [logging](https://en.wikipedia.org/wiki/Log_file), [monitoring](https://en.wikipedia.org/wiki/Monitoring) and [reporting platform](https://en.wikipedia.org/wiki/Reporting) |
| [Container images](https://en.wikipedia.org/wiki/OS-level_virtualization) | is [free software](https://en.wikipedia.org/wiki/Free_software) for isolating applications using container virtualization. |
| [Version management](https://en.wikipedia.org/wiki/Version_control) | is a system used to record changes to documents or files.    |
| [Source code / Source codes](https://en.wikipedia.org/wiki/Source_code) | in [computer science](https://en.wikipedia.org/wiki/Computer_science) the text of a [computer program](https://en.wikipedia.org/wiki/Computer_programm) written in a [programming language that](https://en.wikipedia.org/wiki/Programming_language)can be read by humans. |
| [Cloning](https://git-scm.com/docs/git-clone/en)             | import a repository into a new directory of a whole source code branch. |
| [Pull request](https://de.wikipedia.org/wiki/Pull_Request)[/ merge request](https://en.wikipedia.org/wiki/Distributed_version_control) | in version management, a pull request or merge request is a (web-based) workflow for making [source code changes in](https://en.wikipedia.org/wiki/Source_code)software projects. |
| [Branch / Branching](https://git-scm.com/book/en/v2/Git-Branching-Branches-in-a-Nutshell) | means that you branch off from the main line of development and continue your work without tinkering with the main line. |
| [Artefacts](https://en.wikipedia.org/wiki/Artifact_(software_development)) | is one of the many types of tangible by-products that arise during the development of software. |
| Trusted Build                                                | is a reliable and verifiable software compilation to ensure that the executable release is built from reviewed components. |
| Reproducible Build                                           | A build is reproducible if given the same source code, build environment and build instructions, any party can recreate bit-by-bit identical copies of all specified artifacts. The relevant attributes of the build environment, the build instructions and the source code as well as the expected reproducible artifacts are defined by the authors or distributors. The artifacts of a build are the parts of the build results that are the desired primary output. Source <https://reproducible-builds.org/docs/definition/> |
| Hash (SHA-256, SHA-512)                                      | SHA stands for secure hash algorithm.                        |