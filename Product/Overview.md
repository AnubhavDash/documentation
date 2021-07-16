# Overview

## Legal framework for e-voting in Switzerland

The legal framework for e-voting in Switzerland is set out in the [Federal Chancellery Ordinance on Electronic Voting](https://www.bk.admin.ch/bk/en/home/politische-rechte/e-voting/versuchsbedingungen.html) (VEleS for short).

## Swiss Post e-voting system

The Swiss Post e-voting system draws on the VEleS and is based on the following components:

![Overview](../.gitlab/media/Overview.png)

**Proprietary**: The source code is subject to a proprietary licence of Swiss Post Ltd.  
**Open Source**: The source code is subject to an Apache 2.0 licence.  

## Cryptographic foundation

Description of the security features of the e-voting system in mathematical form and in programming language.

## [Protocol](./Protocol)

This scientific document describes the Swiss Post e-voting system in mathematical form. It demonstrates that the cryptographic elements protect voting secrecy and guarantee individual and universal verifiability.

### Cryptographic evidences

- The Cryptographic analysis (*Computational Proof of Complete Verifiability and Privacy*) is intended to describe the security aims and trust assumptions of the e-voting system. Based on this, compliance with these aims and assumptions is demonstrated using mathematical methods. This formal demonstration is a key element of modern cryptography. The analysis is filed under [«Part IV» of the cryptographic protocol.](./Protocol)

- *The symbolic analysis of the cryptographic protocol will follow at a later point in time.*

## E-voting

Facilitates online electronic voting. Votes are cast via computer, smartphone or tablet.

## [System specification](./System)

- This document provides a detailed specification of the cryptographic protocol - from the configuration phase to the voting phase to the counting phase - and includes pseudo-code representations of most algorithms. The document specifies the protocol’s higher-level algorithms as well as some of the underlying building blocks.

*The components and source code will follow at a later point in time.*

## Crypto-primitives

The cryptographic primitives library contains key cryptographic algorithms. These are used in both the e-voting system and the separate verification software.

[Crypto-primitives specification & source code](https://gitlab.com/swisspost-evoting/crypto-primitives)

## Verifier

Independent verification software, which checks whether contests held by means of e-voting have been conducted free of fraud.
*The specification, components and source code will follow at a later point in time.*

## Additional information, documents

Documents relating to architecture, operational documentation, product documentation and test results.

### [Electoral Model](./Product/ElectoralModel.md)

A brief description of the electoral model which enables the system to be configurable efficiently for each situation (type of vote/election, federal/cantonal level, etc.) and to make sure that a ballot is valid at all times.

### [Software development process of the Swiss Post voting system](/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md)

This document describes the software development process. Among other things, it provides information on the agile approach and the tools used, shows the quality aspects of software development and gives an overview of software specification for mathematical algorithms.

### [Infrastructure whitepaper of the Swiss Post voting system](/Operations/Infrastructure%20whitepaper%20of%20the%20Swiss%20Post%20voting%20system.md)

The infrastructure whitepaper describes the e-voting infrastructure with all implemented security aspects. This includes information on the data centers, the structure and use of the infrastructure and databases. The various security measures are also described.

### [E-voting Architecture documentation of the Swiss Post Voting System](/System/SwissPost_Voting_System_architecture_document.pdf)

Architecture documentation of the e-voting system based on the arc42 architecture documentation style. In case this is unfamiliar the arc42 site provides a concise overview and examples which are worth taking a moment to review.

### [Test Concept of the Swiss Post Voting System](/Testing/Test%20Concept%20of%20the%20Swiss%20Post%20Voting%20System.md)

This document describes the test concept for the e-voting service. The test concept shows the test procedure, defines the cooperation and the responsibilities of all persons involved in the test process.

*Further documents will follow at a later point in time.*
