---
layout: article
title: Security Whitepaper of the Swiss Post Voting System
author: © 2025 Swiss Post Ltd.
date: "2025-06-20"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Security Whitepaper of the Swiss Post Voting System

## Introduction

The Security Whitepaper outlines the core high-level mechanisms that collectively ensure the security of the Swiss Post Voting System.
Recognizing the critical importance of trust in democratic processes, the document highlights several fundamental security pillars:

- the cryptographic protocol,
- threat modelling,
- compliance with the ordinance,
- data protection,
- organization measures,
- public scrutiny,
- development security,
- deployment security,
- infrastructure security

Together, these integrated layers of protection ensure the system operates securely, transparently, and resiliently, thereby guaranteeing verifiability, vote secrecy, and system availability, while maintaining voter confidence.

## Cryptographic Protocol

The cryptographic protocol details essential building blocks such as encryption, which collectively ensure the fulfillment of critical security properties, including voter privacy and verifiability.
Ensuring the correctness of both the cryptographic protocol and its implementation is paramount to maintaining the overall security of the Swiss Post Voting System

We publish multiple documents explaining the Swiss Post Voting system's cryptographic protocol,
demonstrating that we fulfil the legal requirements for electronic voting in Switzerland (Federal Chancellery Ordinance on Electronic Voting - OEV <sup>[[6](#references)]</sup>):

- Computational proof <sup>[[2](#references)]</sup>
- Symbolic proof <sup>[[11](#references)]</sup>
- System specification <sup>[[1](#references)]</sup>
- Verifier specification <sup>[[12](#references)]</sup>
- Crypto primitives specification <sup>[[13](#references)]</sup>

## Threat Modelling

Threat modeling is a structured process used to identify, analyze, and mitigate potential security threats within a system.
It involves understanding the system's architecture, identifying potential attack vectors, and assessing the impact of various threats.
By anticipating potential risks, Swiss Post can implement effective security controls to reduce vulnerabilities and enhance overall security of the Swiss Post Voting System.

The Federal Chancellery's explanatory report <sup>[[14](#references)]</sup> to Ordinance mandates a comprehensive methodology for identifying threats and risks:

> The risk assessments must be carried out according to a methodology that ensures all risks are identified, analysed and evaluated.

STRIDE is a widely used threat modeling framework developed by Microsoft that categorizes potential security threats into six distinct types.
Each category highlights a specific class of attack that could compromise the system's security.

### **S - Spoofing**

- **Definition:** Spoofing occurs when an attacker impersonates another user, system, or device to gain unauthorized access.
- **Example:** An attacker creates a phishing website that mimics the official voter portal, tricking voters into entering their credentials and casting their votes on the fake platform.

---

### **T - Tampering**

- **Definition:** Tampering refers to the unauthorized modification of data, either in transit or at rest, to manipulate information.
- **Example:** A voter claims they never submitted their vote, despite evidence to the contrary. Weak audit trails or insufficient logging could prevent the system from proving the true origin of the vote.

---

### **R - Repudiation**

- **Definition:** Repudiation occurs when a user or attacker performs an action and denies having done so, making it difficult to trace or prove their involvement.
- **Example:** A malicious control component fails to store confirmed votes claiming that it never received such a vote.

---

### **I - Information Disclosure**

- **Definition:** Information disclosure refers to the unauthorized access or exposure of sensitive information.
- **Example:** An attacker exploits a misconfiguration to infiltrate the Swiss Post Voting System's access layer, revealing IP addresses of voters.

---

### **D - Denial of Service (DoS)**

- **Definition:** A Denial of Service attack aims to overload system resources, making the service unavailable to legitimate users.
- **Example:** An attacker floods the voter portal with a massive number of requests, overwhelming the system and causing it to crash.

---

### **E - Elevation of Privilege**

- **Definition:** Elevation of privilege occurs when an attacker gains higher access rights than they are entitled to, often by exploiting vulnerabilities.
- **Example:** An internal attacker exploits a weakness in the access management of the Swiss Post internal infrastructure, granting him access to multiple control components.

---

STRIDE allows Swiss Post to analyze the system for potential vulnerabilities.
This structured approach allows for proactive identification of threats and the implementation of appropriate countermeasures at every stage of development, deployment, and operation.

To account for e-voting specific threats, the Federal Chancellery's Ordinance requires the careful analysis of risks regarding the following categories:

### **a. Accuracy of the Result**

- **Example:** An attacker exploits a flaw in a cryptographic primitive to falsify proofs of correct decryption.

---

### **b. Preserving Voting Secrecy and Excluding Premature Partial Results**

- **Example:** A flaw in the implementation of the cryptographic protocol leaks information about cryptographic keys.

---

### **c. Availability and Operability of the Voting System**

- **Example:** A misconfiguration of the system prevents the system from tallying the votes.

---

### **d. Protecting Personal Information Relating to Voters**

- **Example:** A flaw in the authentication protocol reveals the voter's date of birth in the Swiss Post infrastructure.

---

### **e. Protecting Information Intended for Voters from Manipulation**

- **Example:** An internal attacker manipulates the voter portal, attempting to persuade the voter that checking the return codes is unnecessary.

---

### **f. Ensuring That Evidence of Voting Behaviour Is Not Maliciously Exploited**

- **Example:** A hostile organization starts a vote-buying scheme that exploits the fact that a voter can prove that she voted for a particular candidate.

---

Moreover, the Federal Chancellery's Ordinance <sup>[[6](#references)]</sup> defines a non-exhaustive list of threats that must be considered when doing threat analysis.

>     13.1 The threats listed in Numbers 13.3-13.40 are of a general nature and form a basis; this must be added to. 
>     They relate to the security objectives and must be taken into account when identifying risks. 

Swiss Post extends this list if necessary as a basis for their risk assessment.

Therefore, we follow a threat modelling methodology that combines STRIDE with e-voting specific risk categories as outlined above.

## OWASP SAMM (Quality Assurance)

The Federal Chancellery's Ordinance <sup>[[6](#references)]</sup> mandates to perform a rigorous quality assurance.

>     24.5 Quality Assurance: Regular and objective checks are carried out to ensure that the processes carried out 
>     and the associated work products comply with the description of the processes, standards and procedures to be implemented. 
>     Deviations are followed up until they are corrected.

For quality assurance, we employ the OWASP Software Assurance Maturity Model version 2.0.
The OWASP Software Assurance Maturity Model (SAMM) is a structured framework designed to help organizations formulate and implement a strategy for software security improvement.
Developed by the Open Web Application Security Project (OWASP), SAMM provides practical, measurable guidance that assists in evaluating an organization’s existing security posture, identifying gaps, and prioritizing improvements.
It breaks down software security into distinct practices grouped into five key business functions: Governance, Design, Implementation, Verification, and Operations. Concretely, the model looks like this:

| Governance                 | Design                  | Implementation         | Verification                 | Operations                 |
|----------------------------|-------------------------|------------------------|------------------------------|----------------------------|
| Strategy and Metrics       | Threat Assessment       | Secure Build           | Architecture Assessment      | Incident Management        |
| Policy and Compliance      | Security Requirements   | Secure Deployment      | Requirements-driven Testing  | Environment Management     |
| Education and Guidance     | Secure Architecture     | Defect Management      | Security Testing             | Operational Management     |

We conduct an OWASP SAMM assessment as part of our internal audit activities.
Security architects perform structured interviews and review supporting evidence to evaluate our software security maturity.
The results of this assessment help us to analyze our current software security practices, show progressive improvements in secure practices, and define and measure our security-related activities.

## Compliance with Ordinance

The Federal Chancellery's Ordinance <sup>[[6](#references)]</sup> outlines comprehensive technical and administrative requirements for a remote electronic voting system.
The Ordinance specifies the technical and organizational security measures that a system must meet
and defines a precise threat model for the cryptographic protocol.
This model details the required security objectives and identifies untrustworthy protocol participants, such as the voter's device and untrustworthy communication channels.

The Federal Chancellery mandates comprehensive audits across four key scopes to ensure the compliance of e-voting system.

**Art. 10 – Requirements for Examination:**

> 1. Independent entities commissioned by the Federal Chancellery shall examine:
>
> - a. the cryptographic protocol (Annex No 26.1);
> - b. the system software (Annex No 26.2);
> - c. security of infrastructure and operations (Annex No 26.3);
> - d. protection against infiltration attempts (Annex No 26.4).
>
> 2. The canton must ensure that the system operator maintains an Information Security Management System (ISMS), audited by independent entities (Annex No 26.5). The ISMS must cover processes and infrastructure relevant to achieving security objectives.
>
> 3. The canton must provide the Federal Chancellery and its commissioned independent examiners access to the system and necessary documentation.
>
> 4. Authorities responsible for examinations must publish evidence and certificates. Additional documents that aid understanding must also be published, excluding those exempted by laws related to freedom of information or data protection.

All reports from the mandated audits are made public <sup>[[22](#references)]</sup>.
Below is a detailed explanation of each scope according to the audit concept <sup>[[15](#references)]</sup>.

### **Scope 1: Cryptographic Protocol**

This scope focuses on evaluating the cryptographic protocol to ensure it meets the ordinance’s stringent security requirements. Key aspects include:

- **Protocol Participants and Communication Channels:** The protocol must define the abstract protocol participants (e.g., voter's device, control components) and their communication channels.
- **Security Goals:** The protocol must fulfill security objectives such as verifiability, voting secrecy, and effective authentication.
- **Trust Assumptions:** Each security goal must outline the strongest permissible assumptions about the trustworthiness of system participants and communication channels.
- **Proof of Security:** The protocol must include both cryptographic and symbolic proofs demonstrating compliance with security goals. These cryptographic proof should rely on well-established assumptions and models such as:
  - **Random Oracle Model**
  - **Decisional Diffie-Hellman assumption**
  - **Fiat-Shamir heuristic**

The audit involves reviewing the protocol specification, assessing the correctness of the cryptographic and symbolic proofs,
and identifying potential weaknesses or areas for improvement.

**Key documents:**

- System Specification <sup>[[1](#references)]</sup>
- Protocol of the Swiss Post Voting System <sup>[[2](#references)]</sup>
- Symbolic models <sup>[[11](#references)]</sup>
- Verifier specification <sup>[[12](#references)]</sup>
- Crypto primitives specification <sup>[[13](#references)]</sup>

---

### **Scope 2: Software**

This scope examines the software that implements the electronic voting system to ensure it meets technical requirements and effectively supports the cryptographic protocol. Key aspects include:

- **Development Process:** The audit evaluates the development methodology, code management, and adherence to secure development practices.
- **Code Quality and Security:** Examiners inspect the source code for security flaws, code quality, and adherence to secure coding standards.
- **Documentation Quality:** The audit verifies the clarity, accuracy, and completeness of system documentation.
- **Software-Protocol Alignment:** Examiners assess how the cryptographic protocol is implemented within the software to ensure correctness and completeness.
- **Functionality Testing:** Examiners re-execute a sample of the documented functional tests to validate system behavior, with a focus on security functions and risk mitigation.

**Key Documents:**

- System Specification <sup>[[1](#references)]</sup>
- E-Voting Architecture <sup>[[3](#references)]</sup>
- Secure Software development process <sup>[[4](#references)]</sup>
- Verifier specification <sup>[[12](#references)]</sup>
- Crypto primitives specification <sup>[[13](#references)]</sup>
- Source code <sup>[[16](#references)]</sup>
- Test Concept of the Swiss Post Voting System <sup>[[17](#references)]</sup>

---

### **Scope 3: Infrastructure and Operation**

This scope assesses the physical, organizational, and operational security measures of the system’s infrastructure. Key areas include:

- **ISO 27001 Compliance:** The system infrastructure must be certified under ISO 27001, ensuring it follows recognized security best practices.
- **System Provider's Security Measures:** The system provider must demonstrate secure operational practices, including network architecture, data flow controls, and incident response.
- **Cantonal Security Controls:** Cantonal authorities must implement proper safeguards for managing voter data and setting up election events.
- **Printing Office Security:** The printing office responsible for printing and sending the printed voting cards must adhere to stringent security measures.

**Key Documents:**

- Infrastructure whitepaper <sup>[[5](#references)]</sup>
- Trusted Build of the Swiss Post Voting System <sup>[[10](#references)]</sup>
- ISO 27001 certification <sup>[[18](#references)]</sup>

---

### **Scope 4: Penetration Test**

This scope involves actively testing the system’s security by simulating real-world attacks. The objective is to assess the effectiveness of security controls and identify exploitable vulnerabilities. Key steps include:

- **Information Gathering:** Testers analyze publicly available system information to identify potential entry points.
- **Vulnerability Analysis:** The system’s architecture, design documentation, and source code are examined to identify security weaknesses.
- **Penetration Testing:** Examiners attempt to exploit identified vulnerabilities to evaluate the system’s resilience against attackers with moderate attack potential.

**Key Documents:**

- System Specification <sup>[[1](#references)]</sup>
- E-Voting Architecture <sup>[[3](#references)]</sup>
- E-Voting Swiss Post Community Website <sup>[[8](#references)]</sup>

## Data Protection

Data protection encompasses the principles for securing digital information against unauthorized access or theft.
While the cryptographic protocol ensures data integrity by preventing unauthorized modifications
(thereby guaranteeing the verifiability of the election event result),
organizational and infrastructure-level measures are implemented to prevent data loss.

By design, the architecture of the Swiss Post E-Voting solution ensures data protection, with the following core principles in mind.
Please note that these core principles are complementary — even if one element fails, the others continue to support data protection.

- **No personal data in the Swiss Post environment** \
  All personal information (mainly found in the electoral register) remains in the cantons. It can be handled by Swiss Post software components, but only within the infrastructure of the cantons.

- **End-2-End Encryption** \
  The voter's device encrypts the vote before transmitting it to Swiss Post's servers.
  The final decryption occurs offline at the canton's premises during the tallying of the election results.
  Consequently, the component within Swiss Post's infrastructure only processes encrypted votes and cannot compromise vote secrecy or obtain premature results at any stage.

- **Split Trust** \
  Split trust ensures data protection by implementing control components that are managed by separate teams and
  designed to maximize diversity in hardware, operating systems, and software.
  For the tally process, one control component is within the cantonal infrastructure and is managed by the canton.
  The cryptographic protocol requires an internal attacker to gain control over **all** control components to compromise the system's security objectives.
  Consequently, split trust makes it significantly more challenging for an attacker to compromise the system.

- **Deletion of  data** \
  As with voting on paper, once the result of the vote is beyond dispute, the encrypted data is deleted from the cantonal and Swiss Post infrastructure.

## Organizational Measures

Additionally, Swiss Post implements organizational measures to enhance security, compliance, and risk management of the e-voting system.
These measures include clearly defining roles and responsibilities for personnel involved in developing and maintaining the system, and providing comprehensive,
role-specific training focused on security aspects.

Swiss Post conducts thorough vetting of personnel to ensure adherence to high standards of human-resource security,
and similarly applies rigorous assessments to third-party suppliers.
By establishing stringent security requirements, we mitigate risks associated with ethics, culture, data protection, corruption, and coercion.

Furthermore, third-party suppliers undergo careful evaluation to ensure compliance with Swiss Post's stringent security standards.
These organizational practices collectively ensure adherence to legal obligations and significantly reduce the likelihood of security incidents or non-compliance.

## Public Scrutiny

The Federal Chancellery's Ordinance <sup>[[6](#references)]</sup> sets specific requirements regarding transparency, bug bounty programs and public intrusion tesets. Relevant excerpts include:

**Art. 11 – Disclosure of the source code and documentation:**

> 1. The canton shall ensure publication of:
>
> - a. the source code of the system software including relevant parameter files;
> - b. evidence of machine-readable programs derived from published source code;
> - c. software documentation;
> - d. development process documentation;
> - e. instructions and other documents enabling experts to compile, execute, and analyze the system;
> - f. technical specifications of key system components;
> - g. documentation for operating, maintaining, and securing the system;
> - h. information and descriptions of known flaws.
>
> 2. Exempt from publication are:
>
> - a. source code for widely-used, regularly updated third-party components (e.g., operating systems, databases, web servers);
> - b. source code for governmental portals connected to the system;
> - c. documents protected by freedom of information or data protection regulations.

**Art. 12 – Disclosure modalities:**

> 1. Documents must be clear and analyzable.
>
> 2. To facilitate public examination, documents must be:
>
> - a. freely available online without registration;
> - b. published well in advance of system deployment.
>
> 3. Anyone may analyze, modify, compile, and execute the source code for ideational purposes, publish findings on flaws, and discuss findings publicly.
>
> 4. The proprietor may:
>
> - a. authorize use of source code for other purposes;
> - b. establish conditions for flaw-reporting, specifying timelines for disclosure.
>
> 5. Legal action for violations of usage conditions may only occur if there is commercial or productive misuse of source code or documentation.

**Art. 13 – Public involvement:**

> 1. The canton shall establish a body to receive suggestions, including:
>
> - a. recommendations on flaws identified in published documents;
> - b. insights from public security testing.
>
> 2. This body evaluates suggestions, informs contributors of assessments and measures, and publishes the information.
>
> 3. The canton ensures financial rewards for security-related suggestions that improve the system.

To comply with these regulations, Swiss Post maintains an **E-Voting Community Programme** that actively engages in public scrutiny measures and facilitates transparency and continuous improvement through structured disclosure, public involvement, and incentivized feedback mechanisms.

The E-Voting Community Programme comprises three main elements:

- Source Code Disclosure
- Bug Bounty Programme
- Public Intrusion Test

We accompany the E-Voting Community Programme with tailored communications to foster an active and engaged community. For experts, we regularly publish detailed blogs for each milestone and distribute informational emails. Additionally, we conduct expert webinars to explain our system in-depth. To further raise awareness of the programme, we actively participate in conferences. For broader accessibility, we maintain a dedicated community website <sup>[[8](#references)]</sup>, providing step-by-step updates in clear, understandable language for non-experts.

### Source Code Disclosure

Swiss Post permanently and openly discloses the source code and key documentation of its e-voting system through a structured community programme.
This disclosure follows an iterative, transparent process: artefacts are regularly updated, incorporating feedback from the e-voting community to ensure continuous improvement.

The source code disclosure encompasses the following elements:

- Source Code
- System Documentation
- End-2-End Test

The Secure Software Development Process document <sup>[[4](#references)]</sup> outlines processes that reinforce security mechanisms, including commit anonymization and the four-eyes principle, as applied to the disclosure of the source code, documentation, and end-2-end tests.

**Source Code Publication**

The e-voting system's source code is publicly accessible on GitLab <sup>[[7](#references)]</sup>, with no requirement for registration or acceptance of specific terms and conditions. Access to the e-voting materials is governed by a collaboratively developed code of conduct, defined with input from security researchers within the Swiss Post e-voting community programme.

The published source code, together with its complete configuration, is fully disclosed to facilitate auditing and ensure clarity.
The code is structured to be easily understandable and auditable, with straightforward, reproducible compilation processes.
Transparent software development practices are maintained throughout; further details are provided in document <sup>[[4](#references)]</sup>.

Important components of the source code, including core cryptographic algorithms (crypto-primitives) and the Swiss Post verifier, are published under the permissive Apache 2 open-source license.
This encourages reuse, collaboration, and further development by third parties.

**System Documentation Publication**

Alongside the source code, comprehensive documentation for the system—including security proofs, specifications, architecture, test concept, operational guidelines, infrastructure details, and the software development process—are fully available on the publication source code repository.

**End-2-End Test**

Researchers and interested parties are provided with resources to independently deploy and operate the complete e-voting system on their own infrastructure. This allows for simulation of realistic  scenarios, including running election events with authentic data and conducting security tests, as well as making modifications to the source code for research purposes. The possibility of running end-to-end tests provides researchers with a better understanding of the cryptographic protocol and facilitates public scrutiny. Swiss Post publishes tools for performing end-2-end tests as well as instructions in a dedicated repository <sup>[[20](#references)]</sup>.

### Bug Bounty Programme

Swiss Post conducts an ongoing bug bounty programme for the Swiss Post Voting System <sup>[[21](#references)]</sup>. The programme evaluates submissions using a structured grid that integrates the industry-standard Common Vulnerability Scoring System (CVSS) with specific scenarios relevant to e-voting systems.

Swiss Post aims to maximize the programme’s scope, accepting reports not only related to source code issues but also conceptual errors in the cryptographic protocol and documentation inaccuracies. However, in alignment with standard practices, specific categories such as distributed denial of service (DDoS) and social engineering attacks are excluded from consideration.

The bug bounty programme is operated by YesWeHack, an industry-leading platform specializing in bug bounty management. YesWeHack assists with the initial triage and fair evaluation of submissions. Participation in the programme requires registration through YesWeHack, and participants are expected to adhere to the Code of Conduct. Participants are free to publish their findings, but Swiss Post requests a maximum period of 90 days to respond as part of the coordinated vulnerability disclosure policy.

Accepted findings from the bug bounty programme are published quarterly in the public source code repository <sup>[[7](#references)]</sup>.

### Public Intrusion Test

Swiss Post periodically conducts public intrusion tests, where ethical hackers assess an exact replica of the e-voting system’s production environment, attempting to identify potential security vulnerabilities. This ensures that testing occurs under realistic conditions, mirroring actual scenarios encountered during votes and elections.

Swiss Post actively promotes the public intrusion test to encourage broad participation and offers special incentives for valuable findings. This initiative enables Swiss Post to rigorously evaluate the system under real-world conditions, enhancing overall security and resilience.

## Development Security

The guidelines and tools for the Secure Software Development lifecycle are described here <sup>[[4](#references)]</sup>.

### Business Context

The  architecture document <sup>[[3](#references)]</sup> outlines the Swiss Post Voting System's business context in chapter 3.

### Solution Strategy

The  architecture document <sup>[[3](#references)]</sup> outlines the Swiss Post Voting System's solution strategy in chapter 4.

## Deployment Security

Swiss Post implements multiple practices and measures to ensure the integrity and security of applications upon deployment to production environments.

First, Swiss Post employs a trusted build and deployment process, ensuring that deployed artifacts faithfully represent the published and examined source code.
Further details are provided in the trusted build concept <sup>[[10](#references)]</sup> .

Moreover, Swiss Post implements operational and procedural safeguards during election events.
For example, after deploying the productive infrastructure, Swiss Post initiates a so-called "red phase,"
during which system modifications are prohibited and infrastructure access is strictly controlled.
his red phase continues until the election event concludes.

Additionally, special attention is dedicated to components deployed on cantonal premises.
Although these systems remain under cantonal control, Swiss Post defines recommendations <sup>[[19](#references)]</sup>  to harden the cantonal infrastructure.
By hardening the cantonal infrastructure, such as disabling unused functionalities and restricting network access,
we significantly reduce potential vulnerabilities, minimizing the risk of unauthorized access or attacks.

Lastly, Swiss Post's test concept <sup>[[17](#references)]</sup> ensures that security functions are thoroughly verified, providing clear evidence of testing coverage and depth.

## Infrastructure Security

The Infrastructure Whitepaper <sup>[[5](#references)]</sup> describes the measures to secure the e-voting infrastructure.

<a id="references"></a>

## References

- [1] [System specification](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/System_Specification.pdf).
- [2] [Protocol of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Protocol/Swiss_Post_Voting_Protocol_Computational_proof.pdf).
- [3] [E-Voting Architecture](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/SwissPost_Voting_System_architecture_document.pdf).
- [4] [Secure Software development process](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md).
- [5] [Infrastructure whitepaper](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Operations/Infrastructure%20whitepaper%20of%20the%20Swiss%20Post%20voting%20system.md).
- [6] [The Federal Chancellery’s Ordinance on Electronic Voting](https://www.fedlex.admin.ch/eli/cc/2022/336/en).
- [7] [E-Voting Documentation Landing Page](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/ABOUT.md).
- [8] [E-Voting Swiss Post Community Website](https://swisspost-digital.ch/en/evoting-community).
- [9] [E-Voting Security Advices Website](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Security-advices/en).
- [10] [Trusted Build of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Trusted-Build/Trusted%20Build%20of%20the%20Swiss%20Post%20Voting%20System.md?ref_type=heads).
- [11] [Symbolic models](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Symbolic-models).
- [12] [Verifier specification](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/Verifier_Specification.pdf).
- [13] [Crypto primitives specification](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives/-/blob/master/Crypto-Primitives-Specification.pdf).
- [14] [Explanatory report to the Federal Chancellery’s Ordinance on Electronic Voting](https://www.bk.admin.ch/dam/bk/en/dokumente/pore/E_Voting/Explanatory%20report%20PoRO%20and%20OEV%202022.pdf.download.pdf/Explanatory%20report%20PoRO%20and%20OEV%202022.pdf).
- [15] [Audit Concept](https://www.bk.admin.ch/bk/en/home/politische-rechte/e-voting/ueberpruefung_systeme.html).
- [16] [E-Voting Source Code](https://gitlab.com/swisspost-evoting/e-voting/e-voting).
- [17] [Test Concept of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Testing/Test%20Concept%20of%20the%20Swiss%20Post%20Voting%20System.md?ref_type=heads).
- [18] [ISO certification](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Product/ISO?ref_type=heads).
- [19] [Recommendation Safety Measures Cantonal Infrastructure](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Operations/Recommendation_Safety_Measures_Cantonal_Infrastructure.md?ref_type=heads).
- [20] [E-Voting End-2-End Repository](https://gitlab.com/swisspost-evoting/e-voting/evoting-e2e-dev).
- [21] [Swiss Post Public Bug Bounty Programme](https://yeswehack.com/programs/swiss-post-evoting).
- [22] [Audit reports](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Reports).
