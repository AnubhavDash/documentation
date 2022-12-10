# Roadmap Swiss Post's e-voting system

The roadmap sets out the dates for the availability of releases and documents that are planned to be made available. 

In addition, the information on GitLab is always up to date:

- [Overall Changelog](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/CHANGELOG.md)
- [Readme E-voting](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/blob/master/README.md)
- [Readme Crypto-Primitives](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives/-/blob/master/README.md)
- [Readme Crypto-Primitives Typescript](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives-ts/-/blob/master/README.md)
- [Readme Crypto-Primitives Domain](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives-domain/-/blob/master/README.md)
- [Readme Verifier](https://gitlab.com/swisspost-evoting/verifier/verifier/-/blob/master/README.md)


----------

## Upcoming Releases
The main features of the upcoming releases are listed below:

### E-voting System, Q2 2023, Release 1.3
- Implement a voter authentication protocol between the voting client and the voting server based on a detailed pseudo-code specification ([link](https://gitlab.com/swisspost-evoting/e-voting/e-voting#future-work))
- Publication of the source code of the component *Data Integration Service* (part of the Pre Vote System)

### E-voting System, Q1 2024, Release 1.4
- Extension / Adaptation of the protocol ([measure A.5 from the Federal Chancellery](https://www.bk.admin.ch/dam/bk/en/dokumente/pore/Final%20report%20SC%20VE_November%202020.pdf.download.pdf/Final%20report%20SC%20VE_November%202020.pdf)): "Weaken trust assumptions in the printing process and in the software that generates cryptographic parameters": proposal for an adapted protocol
- The Secure Data Manager frontend is built using AngularJS. We will migrate this component from AngularJS to Angular ([link](https://gitlab.com/swisspost-evoting/e-voting/e-voting#known-issues))
- Improvements from the independent examination [mandated by the Federal Chancellery](https://www.bk.admin.ch/bk/en/home/dokumentation/medienmitteilungen.msg-id-84337.html)

### E-voting System, Q1 2025, Release 2.0
- Extension / Adaptation of the protocol ([measure A.5 from the Federal Chancellery](https://www.bk.admin.ch/dam/bk/en/dokumente/pore/Final%20report%20SC%20VE_November%202020.pdf.download.pdf/Final%20report%20SC%20VE_November%202020.pdf)): "Weaken trust assumptions in the printing process and in the software that generates cryptographic parameters": implementation of the new protocol
- The voting server is untrusted: we distributed many functionalities to the mutually independent control components in the current protocol. However, for historical reasons, the voting server still performs additional validations not strictly necessary from the protocol point of view. Moreover, the voting server uses the JavaEE framework, while the other parts of the solution use SpringBoot. To improve maintainability, we want to reduce the voting server's responsibility to the strict minimum and align it to SpringBoot ([link](https://gitlab.com/swisspost-evoting/e-voting/e-voting#future-work))
- Improvements from the independent examination [mandated by the Federal Chancellery](https://www.bk.admin.ch/bk/en/home/dokumentation/medienmitteilungen.msg-id-84337.html).
