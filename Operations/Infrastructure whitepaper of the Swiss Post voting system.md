---
layout: article
title: Infrastructure Whitepaper of the Swiss Post Voting System
author: © 2025 Swiss Post Ltd.
date: "2025-06-20"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Infrastructure Whitepaper of the Swiss Post Voting System

## Introduction and Scope

This whitepaper provides an overview of the infrastructure components of the Swiss Post Voting System and describes the different layers and roles of these components within the overall system. It also details the security measures implemented at the infrastructure level to mitigate threats and ensure the integrity and availability of the system.

While infrastructure security is a fundamental element of the Swiss Post Voting System’s overall security posture, it is only one of several key pillars. Other aspects, such as cryptographic security<sup>[[1](#references)], [[2](#references)]</sup>, secure software development practices<sup>[[4](#references)]</sup>, and rigorous testing processes<sup>[[11](#references)]</sup>, are equally crucial. These topics are addressed in the Security Whitepaper<sup>[[5](#references)]</sup>.

The Swiss Post Voting System is composed of multiple components that work together across different layers, as outlined in the System Architecture Document<sup>[[3](#references)]</sup>. Some components run on the voters’ personal devices (such as the voting client), others on dedicated machines within the cantonal infrastructure (including both Swiss Post software and independent software like the verifier), and the critical control components are hosted within isolated network zones inside the Swiss Post infrastructure. This whitepaper will elaborate on these components, their interactions, and the specific security measures in place for the infrastructure layer.

Out of scope for this document are the infrastructure and platforms used for publishing the source code (e.g., source code repositories such as GitLab), the infrastructure for hosting the public bug bounty program, the information websites operated by the cantons to provide general information about e-voting, and the development environments, continuous integration pipelines, and related tooling. This whitepaper focuses exclusively on the infrastructure that handles critical data within the Swiss Post Voting System.

Additionally, the infrastructure of the print office, which handles the voter code sheets and prints the voting cards, is out of scope for this document. It is important to note that the infrastructure and operational setup of the print office may vary from canton to canton. The Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> imposes strict requirements for the physical and operational security of the print office.

## Overview of the Swiss Post Voting System Infrastructure

The System Architecture Document<sup>[3]</sup> provides an overview of the Swiss Post Voting System’s main components, describing where they are deployed and how they interact both with their own sub-components and with other parts of the system.

In a nutshell, the Swiss Post Voting System consists of the following components:

| Layer                   | Environment                        | Technologies                                                    | Communication Protocols                                         |
|-------------------------|------------------------------------|----------------------------------------------------------------|-----------------------------------------------------------------|
| Voter's Application     | Voter's personal device            | HTML, JavaScript, CSS executed on the voter's device            | One-Way SSL with Swiss Post's Access Layer                      |
| Canton's Application    | Canton’s premises                  | Java-based fat clients, offline for critical operations         | Two-Way SSL with Swiss Post's Access Layer                      |
| Swiss Post Access Layer | Swiss Post managed                 | High-availability server and load balancer                      | SSL                                                             |
| Voting Server Layer     | Swiss Post managed                 | Virtualized cluster of voting server applications, databases, and message broker cluster | Various protocols, messaging protocol                           |
| Control Component Layer | Swiss Post managed                 | Strictly separated bare-metal control components and databases for critical operations | Various protocols, messaging protocol                            |

![Graphic of the control components](../.gitlab/media/infrastructure_whitepaper/high_level_architecture.jpg)

We now elaborate on each layer of the infrastructure and what specific security elements are in place to mitigate risks.

## Voter’s Application Layer

### Overview

The voter’s application layer consists of the voter portal and the voting client running on the voter’s personal device such as a computer, tablet, or smartphone. The voter portal provides the user interface, which is delivered as static web assets (HTML, JavaScript, CSS), while the voting client executes cryptographic operations, such as the client-side encryption of the vote and the generation of zero-knowledge proofs. The architecture document<sup>[[3](#references)]</sup> explains the design decision to run the voting client directly in the browser, avoiding the need for users to install a dedicated application on their devices.

Importantly, each voter receives a printed voting card, which contains the authoritative voting instructions. The printed voting card also contains the official URL that voters are instructed to enter to start the voting process.

The voter’s application communicates with the Swiss Post Access Layer over the internet using standard Transport Layer Security (TLS) encryption.

### Threat Model

The following threats from the Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> apply to the voter's application layer:

| **Number** | **Description**                                                                                                                                                   | **Impact**                                                                |
|:-----------|:------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------------------------------------------|
| **13.3**   | Malware changes the vote on the user device.                                                                                                                      | Accuracy of the result                                                    |
| **13.4**   | An external attacker redirects the vote using domain name server spoofing (DNS spoofing).                                                                         | Accuracy of the result                                                    |
| **13.5**   | An external attacker changes the vote using the man-in-the-middle (MITM) technique.                                                                               | Accuracy of the result                                                    |
| **13.6**   | Using MITM, an external attacker sends maliciously altered data that are necessary to cast a vote and that originate in the online system (e.g., Javascript files). | Accuracy of the result                                                    |
| **13.20**  | Malware on the user device sends the vote to a hostile organisation.                                                                                               | Preservation of voting secrecy and exclusion of premature partial results |
| **13.21**  | The vote is redirected using DNS spoofing.                                                                                                                        | Preservation of voting secrecy and exclusion of premature partial results |
| **13.29**  | Malware on the user device makes voting impossible.                                                                                                                | Availability and operability of the voting system                         |

### Individual Verifiability

The cryptographic protocol<sup>[[2](#references)]</sup> defines the concept of individual verifiability, which allows voters to verify, using return codes, that their encrypted vote has been correctly registered. Both the printed voting instructions and the voter portal actively encourage voters to check these return codes carefully to detect any potential manipulation.

### Manual JavaScript and HTML verification

The Swiss Post Voting System allows voters to manually verify that the static resources executed on their device, specifically the HTML and JavaScript, match the source code published and verified through the trusted build process <sup>[[7](#references)]</sup>. This mechanism ensures that the voter's application performs only the intended operations and uses the correct public keys when encrypting the vote. Swiss Post provides detailed instructions<sup>[[14](#references)]</sup> on how to verify the correctness of the HTML and JavaScript resources.

### URL Resolution

DNS server resolve the website (xy.evoting.ch) that the voter enters when accessing the Swiss Post Voting System. These servers ensure that voters are directed to the correct and secure website for submitting their votes. Additionally, by utilizing DNSSEC (Domain Name System Security Extensions), we add a crucial layer of security that prevents man-in-the-middle attacks. In such attacks, an attacker could potentially redirect traffic to a malicious website by tampering with DNS responses. DNSSEC helps prevent this by using cryptographic signatures to verify that the responses from DNS servers are authentic and untampered. This ensures that voters are not misled into visiting fraudulent websites.
Furthermore, we prevent the e-voting websites from being indexed by search engines, ensuring that voters access the sites directly rather than through potentially compromised search results.

### Transport Layer Security

The voter's application communicates with the Swiss Post access layer using SSL. SSL (Secure Sockets Layer) and its successor TLS (Transport Layer Security) are cryptographic protocols that ensure secure communication over computer networks, particularly the internet. They achieve this by encrypting the data exchanged between a client (such as a web browser) and a server, preventing malicious actors from easily intercepting or tampering with the information. This encryption helps protect against Man-in-the-Middle (MITM) attacks, where an attacker could secretly intercept and alter communication between two parties. This transport layer security provides an additional layer of protection on top of the cryptographic protocol, which already encrypts the vote within the voting client.
In the Swiss Post Voting System, certificates used for communication with the voting client are issued by trusted certificate authorities and are limited to a one-year validity. We exchange the certificates during scheduled maintenance windows.

### HTTP Response Headers

HTTP Response Headers are key-value pairs sent by a web server in response to a client's request. These headers provide essential information about the server's response and control how the browser and client should behave.
Since the voter's application is a simple single-page web application, we can significantly restrict the browser's functionality, thereby reducing the attack surface for XSS attacks and preventing various threats to voting secrecy.

One especially important header is the HSTS header. The HTTP Strict Transport Security (HSTS) response header instructs browsers to only interact with a website over HTTPS, ensuring secure, encrypted connections and preventing protocol downgrade attacks. Preloading the HSTS header by submitting the evoting.ch to a browser's HSTS preload list ensures that even the first request to the e-voting site is made securely over HTTPS, providing an extra layer of security before any headers are exchanged.

We also enforce a strict Content Security Policy (CSP), which serves as a key defense mechanism against Cross-Site Scripting (XSS) attacks. CSP is a browser feature that restricts which resources (such as scripts, styles, or frames) can be loaded and executed by the application, thereby preventing the injection and execution of malicious code.

### Voter Instructions

Both the printed voting card and the information websites operated by the cantons and Swiss Post<sup>[[14](#references)]</sup> provide security advice to encourage voters to follow good security practices, such as using a browser’s private mode, verifying the server’s certificate, and clearing the browser history. The goal is to foster awareness among voters of the security mechanisms in place and to explain how these measures contribute to the overall security of electronic voting.

### Availability Attacks on the Voter's Device

An attacker controlling the voter's device could potentially block the voting process. This threat is mitigated in two ways: the voter can attempt to vote using another device, such as a different smartphone or computer; and, if electronic voting remains unavailable, they can fall back on alternative voting channels, such as voting by mail or at the ballot box.

---

## Canton’s Application Layer

### Overview

The canton runs multiple components that play a role in preparing the election event, the printing of the voting card and the publication of the election result. Moreover, the final decryption of the takes place on the cantonal infrastructure.
We refer the reader to the description of the cryptographic protocol<sup>[[2](#references)]</sup> and the architecture document<sup>[[3](#references)]</sup> for further details.

The canton’s application layer typically consists of dedicated, Java-based fat clients operated offline by the cantonal authorities. In cases where communication with the Swiss Post infrastructure is required, the canton’s application connects to a designated server within the Swiss Post Access Layer.

### Threat Model

The following threats from the Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> apply to the canton's application layer:

| **Number** | **Description**                                                                                                                                                    | **Impact**                                                                |
|:-----------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------------------------------------------|
| **13.13**  | An external attacker infiltrates the canton’s infrastructure electronically, physically or by means of social engineering and manipulates the set-up components or steals security-relevant data. | Accuracy of the result                                                    |
| **13.31**  | An internal attacker carries out an incorrect configuration; it does not get to the tallying.                                                                      | Availability and operability of the voting system                         |
| **13.34**  | One of the auditors’ technical aids does not work at the time of tallying.                                                                                         | Availability and operability of the voting system                         |
| **13.36**  | An internal attacker steals voters’ address data.                                                                                                                   | Protection of personal information relating to voters                     |

### Hardening

The cantonal applications operate on dedicated computers configured exclusively for their specific roles. These systems are rigorously hardened, meaning they are secured through the removal of unnecessary services, strict configuration of system settings, and application of security updates to minimize vulnerabilities. The purpose of hardening is to reduce the attack surface and protect the system against unauthorized access, malware, and misconfiguration, thereby strengthening the overall resilience of the cantonal infrastructure.
Swiss Post provides recommendations for the hardening of the cantonal computers <sup>[[12](#references)]</sup>.

By hardening the cantonal infrastructure, such as disabling unused functionalities and restricting network access,
we significantly reduce potential vulnerabilities, minimizing the risk of unauthorized access or attacks.

### Verification of Application Correctness

Upon installation, cantonal administrators verify that the installed applications match the verified and published source code by relying on the trusted build process<sup>[[7](#references)]</sup>. This ensures the integrity and authenticity of the software before it is put into operation.

### Organizational Measures

The cantons also implement various organizational measures, such as the strict application of the four-eyes principle, to protect the canton’s application layer. For more information, refer to the corresponding recommendations <sup>[[6](#references)]</sup>.

### Dedicated Access Zone and two-way SSL

The canton’s application connects to a designated server within the Swiss Post Access Layer. Access to this server is highly restricted and secured using mutual TLS (2-way SSL), which requires both the client and the server to authenticate each other using digital certificates. This ensures that only authorized canton systems can establish a secure connection with the Swiss Post infrastructure.

### Application Layer Channel Security

In addition to transport layer security, the Swiss Post Voting System also implements application-level channel security to ensure that only the intended protocol participants can communicate with each other. For further details, refer to the "Channel Security" section in the system specification<sup>[[1](#references)]</sup>.

### Application Layer File Encryption

The recommendations<sup>[[12](#references)]</sup> specify that data transferred between systems within the cantonal infrastructure is transported using hardened USB keys. As an additional layer of protection, the Swiss Post Voting System applies authenticated encryption with associated data (AEAD). AEAD is a cryptographic technique that ensures both the confidentiality and integrity of the data by encrypting it while also generating a cryptographic tag to detect any unauthorized modifications. This provides strong guarantees that the data remains both unreadable to unauthorized parties and tamper-evident during transport. For further details, refer to the "Channel Security" section in the system specification<sup>[[1](#references)]</sup>.

### Availability of Canton's Application Layer

Availability attacks have a limited impact on the cantonal application layer, as most operations are performed days in advance of the ballot box opening and can be delayed by several hours or even days if necessary. During the tallying phase, however, the schedule is typically tighter, and any availability issues should be resolved within a few hours. As a fallback in the unlikely event of a prolonged availability disruption, the cantonal administrator can physically access the data center and retrieve the necessary data without relying on the potentially unavailable network infrastructure.

---

## Swiss Post Access Layer

### Introduction

The access layer of the Swiss Post infrastructure serves as the secure entry point for external clients, including voter applications and cantonal components. It handles SSL termination, ensuring that encrypted traffic is securely decrypted at the perimeter. Importantly, communication with internal services is then re-encrypted, maintaining end-to-end confidentiality within the infrastructure. Additionally, it provides load balancing, request routing, and filters incoming requests through a strict web application firewall (WAF), offering both scalability and protection against common threats such as distributed denial-of-service (DDoS) attacks.

The technical specification of the main components<sup>[[15](#references)]</sup> outlines the access layer's configuration.

### Threat Model

The following threats from the Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> apply to the Swiss Post Access layer:

| **Number** | **Description**                                                                                                                                                    | **Impact**                                                                |
|:-----------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------------------------------------------|
| **13.6**   | Using MITM, an external attacker sends maliciously altered data that are necessary to cast a vote and that originate in the online system (e.g., JavaScript files). | Accuracy of the result                                                    |
| **13.26**  | A hostile organisation infiltrates the system with the aim of breaching voting secrecy or obtaining premature partial results.                                     | Preservation of voting secrecy and exclusion of premature partial results |
| **13.29**  | Malware on the user device makes voting impossible.                                                                                                                | Availability and operability of the voting system                         |
| **13.30**  | A hostile organisation carries out a denial-of-service (DoS) attack.                                                                                                | Availability and operability of the voting system                         |

### Availability

The Swiss Post Access Layer provides a robust, multi-layered defense against distributed denial-of-service (DDoS) attacks. This protection includes traffic filtering, rate limiting, and early detection mechanisms to identify and mitigate malicious traffic before it can impact the underlying services. Combined with load balancing and redundant infrastructure, this setup ensures high availability and resilience of the system, even under adverse network conditions.

### Web Application Firewall

The Web Application Firewall (WAF) inspects HTTP traffic in real time using a powerful rule engine to detect and prevent a wide range of web application attacks. Based on the OWASP Core Rule Set<sup>[[16](#references)]</sup>, we deploy a strict, customized rule configuration tailored to the specific needs of the Swiss Post Voting System. This setup provides robust protection against common threats such as SQL injection, cross-site scripting (XSS), protocol violations, and other malicious patterns. By enforcing these rules at the access layer, the WAF acts as a critical security component, filtering potentially harmful requests before they reach sensitive application components.

### JavaScript Hash Check

The JavaScript Hash Check is a security measure that verifies the integrity of JavaScript files by checking their hash values before allowing them to be sent to clients.
This ensures that only authorized and unmodified JavaScript files are served, protecting against modifications of the files on the voting server.

### Organizational Measures

Access to the Swiss Post Access Layer is strictly monitored and tightly controlled. Maintenance access is permitted only under carefully planned conditions and is granted with extreme caution, particularly during active voting periods. In addition, all access requires approval and execution under a strict four-eyes principle, ensuring that no individual can access the system alone. Any unauthorized access attempts are immediately detected and trigger security alerts.

---

## Voting Server Layer

### Overview

The voting server layer serves as the backend component that mediates between the Swiss Post Access Layer and the control components responsible for executing critical cryptographic operations. It manages the state of voting cards, performs the initial authentication of voters, and facilitates the secure relay of requests. Unlike the control components, which operate on dedicated physical hardware, the voting server runs within a virtualized cluster, providing scalability and operational flexibility. This layer also includes a message broker, which ensures robust and reliable communication with the control components by managing and routing messages asynchronously.

The technical specification of the main components<sup>[[15](#references)]</sup> describes the voting server's configuration.

### Threat Model

The following threats from the Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> apply to the Voting Server layer:

| **Number** | **Description**                                                                                                                                                    | **Impact**                                                                                                                                                      |
|:-----------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **13.10**  | A hostile organisation infiltrates the system with the aim of falsifying the result.                                                                               | Accuracy of the result                                                                                                                                          |
| **13.19**  | A backdoor is introduced into the system via a software dependency and is exploited by an external attacker to access the system.                                  | Accuracy of the result, preservation of voting secrecy and exclusion of premature partial results, availability and operability of the voting system, protection of information intended for voters from manipulation, prevention of malicious exploitation of evidence of voting behaviour |
| **13.26**  | A hostile organisation infiltrates the system with the aim of breaching voting secrecy or obtaining premature partial results.                                     | Preservation of voting secrecy and exclusion of premature partial results                                                                                       |
| **13.30**  | A hostile organisation carries out a denial-of-service (DoS) attack.                                                                                                | Availability and operability of the voting system                                                                                                               |
| **13.33**  | A technical error in the system causes the system to be unavailable at the time of the tallying.                                                                   | Availability and operability of the voting system                                                                                                               |

### Monitoring and Logging of System Behavior

The voting server continuously forwards logs to a Security Information and Event Management (SIEM) system, where they are used for real-time analysis, correlation, and detection of security-relevant events.
Health metrics are sent to a centralized monitoring system for visualization and operational oversight.
Anomalies, such as an unusually high number of failed login attempts, trigger alerts to enable timely investigation and response.

### Cluster Hardening

The security of the orchestrated infrastructure is strengthened by disabling unused management interfaces and APIs, thereby reducing the attack surface and limiting unnecessary exposure.
Access to node-level control interfaces is tightly restricted to prevent misuse of their elevated capabilities.
Both orchestration components and compute nodes operate with minimal privileges, following the principle of least privilege.
Workloads are logically separated using isolated execution contexts, and resource quotas are enforced to ensure fair usage and to protect against resource exhaustion.

### High Availability

The voting server infrastructure is designed for high availability by supporting the dynamic scaling of services in response to workload demand.
This ensures that services remain responsive and reliable even during periods of increased load.
All service instances are deployed redundantly to tolerate individual instance failures without affecting overall functionality.
By distributing requests across multiple instances and physical nodes, the system maintains both performance and resilience, ensuring continuous availability of critical services.

---

## Control Component Layer

The control component layer performs the security-critical cryptographic operations within the Swiss Post infrastructure. The four control components are intentionally diverse, operated by separate teams and running on different hardware and operating systems, making it as difficult as possible for an attacker to compromise all of them simultaneously. In contrast to the voting server, the control components are instantiated as bare-metal machines.

The Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> defines very strict requirements regarding the control component's infrastructure:

> **3.14**  
> Logical or physical access to trustworthy components or data carriers containing critical data must be impossible without another person becoming aware of it, for example by having to assist in granting access (strict two person principle).

> **3.15**  
> Success in gaining unauthorised access to a control component should not as far as possible give any advantage in an attempt to access another control component unnoticed. In addition to the requirements set out in Number 3, the following requirements apply in this respect:  
> – If a person has physical or logical access to a control component, that person may not have access to any other control component.  
> – The hardware, the operating systems and the monitoring systems for the control components should be as distinct as possible from each other.  
> – The control components should be connected to different local networks.  
> – A control component must take the form of a physical device. Virtualisation across multiple physical devices is not permitted.

> **3.16**  
> Control components must be designed to recognise unpermitted instances of access and to alert the persons responsible. The persons responsible should arrange external monitoring measures, such as the monitoring and the manipulation-resistant logging of network traffic or physical monitoring with cameras that are under their control. The persons responsible must be considered to be particularly trustworthy and reliable.

> **3.17**  
> Trustworthy components may perform only the intended operations.

The technical specification of the main components<sup>[[15](#references)]</sup> describes the control component's configuration.

### Threat Model

The following threats from the Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> apply to the Control Component layer:

| **Number** | **Description**                                                                                                                                                    | **Impact**                                                                                                                                                      |
|:-----------|:-------------------------------------------------------------------------------------------------------------------------------------------------------------------|:----------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **13.7**   | An internal attacker manipulates the software, causing it not to store the votes.                                                                                  | Accuracy of the result                                                                                                                                          |
| **13.8**   | An internal attacker changes, deletes or duplicates the votes.                                                                                                     | Accuracy of the result                                                                                                                                          |
| **13.9**   | An internal attacker inserts votes.                                                                                                                                 | Accuracy of the result                                                                                                                                          |
| **13.10**  | A hostile organisation infiltrates the system with the aim of falsifying the result.                                                                               | Accuracy of the result                                                                                                                                          |
| **13.23**  | An internal attacker uses the key and decrypts non-anonymous votes.                                                                                                | Preservation of voting secrecy and exclusion of premature partial results                                                                                       |
| **13.26**  | A hostile organisation infiltrates the system with the aim of breaching voting secrecy or obtaining premature partial results.                                     | Preservation of voting secrecy and exclusion of premature partial results                                                                                       |
| **13.28**  | An internal attacker manipulates the software to reveal the votes.                                                                                                 | Preservation of voting secrecy and exclusion of premature partial results                                                                                       |
| **13.31**  | An internal attacker carries out an incorrect configuration; it does not get to the tallying.                                                                      | Availability and operability of the voting system                                                                                                               |
| **13.32**  | An internal attacker falsifies the cryptographic proofs of universal verifiability.                                                                                | Availability and operability of the voting system                                                                                                               |

### Split Trust

Split trust is a core principle in the design of the control component layer. Each of the four control components is operated independently by a separate team and configured to maximize diversity in hardware, operating systems, and software environments. This setup significantly increases the difficulty for any attacker attempting to compromise the overall system.

In the context of the tally process, one control component is located within the cantonal infrastructure and is managed directly by the canton. The remaining components are operated under the responsibility of Swiss Post. The cryptographic protocol is constructed such that the compromise of a single control component does not endanger the system's security objectives. An internal attacker would need to gain control over all control components to breach voting secrecy or manipulate the tally.

By distributing control and diversifying implementation, split trust provides strong protection against insider threats and coordinated attacks. It ensures that even a successful intrusion into one control component does not provide the attacker with sufficient access or information to compromise the others.

### Bare-Metal Deployment

Each control component is deployed as a dedicated physical machine (bare metal), without virtualization. This design choice complies with paragraph 3.15 of the Federal Chancellery’s Ordinance, which prohibits virtualization across multiple physical devices and mandates separation of control components to reduce the risk of unnoticed compromise.  Deploying on bare metal eliminates the attack surface of the virtualization layer, meaning that potential vulnerabilities in hypervisors or virtual machine monitors cannot be exploited.

To further enhance isolation and prevent lateral movement in the event of a breach, each control component resides in a separate network segment. Network segregation ensures that components are isolated and can communicate only through explicitly allowed channels. A firewall, acting as a gatekeeper, filters network traffic according to predefined rules to block unauthorized access. In addition, host-level firewalls are configured on each control component to enforce strict traffic filtering at the operating system level. These firewalls define which inbound and outbound connections are allowed, ensuring that only essential communication is permitted and reducing the risk of intrusion.

### Strict Access Control

Access to control components is governed by strict security policies designed to prevent unauthorized actions and ensure accountability. Every access must comply with the four-eyes principle, requiring the presence and active participation of at least two authorized individuals. All access attempts are thoroughly logged and monitored in real time, with immediate alerts triggered in case of unauthorized activity or deviations from approved procedures.

To further reinforce security, all access is routed through an intermediary component that enforces connection controls and provides continuous monitoring of all interactions with the control components.

### Monitoring for Anomalies

During the voting period, all activity related to the control components is continuously monitored to detect signs of abnormal behavior or potential security incidents. The monitoring focuses on identifying patterns that could indicate technical issues or malicious activity, including:

- Unforeseen errors or exceptions occurring within the control components
- Excessive utilization of system resources, such as CPU, memory, or disk I/O
- Non-responsiveness or delayed responses from system components
- High volumes of failed or suspicious requests, which may indicate probing or attack attempts
- Unusually elevated activity levels that deviate from expected operational baselines

Any detected anomaly is subject to immediate analysis and, if necessary, escalated to the responsible teams for investigation and response.

### Trusted Deployment

We deploy the control component according to the trusted build and deployment process, ensuring that deployed control component faithfully represent the published and examined source code.

Further details are provided in the trusted build concept <sup>[[7](#references)]</sup> .

### Data Center Physical Security

The data centers hosting the control components are protected by multiple layers of physical security measures, including restricted access zones and access controls.
Entry to the area where the control components reside is strictly limited to authorized personnel and accessing the control components is only permitted under the four-eyes principle, ensuring that no individual can access the systems alone.

### Data Backup and Deletion

The Federal Chancellery's Ordinance<sup>[[6](#references)]</sup> defines strict requirements for data backup.

> **14.5**  
> It must be guaranteed that in the event of a malfunction, the votes and the data that prove the smooth operation of the vote tallying are stored safely in the infrastructure.

> **22.3**  
> A detailed plan for data backup must be prepared and implemented. The data backup must be regularly reviewed to check that it is functioning correctly.

In compliance with these provisions, the control components perform secure, encrypted backups of all critical data related to vote tallying. These backups are retained until the end of the dispute period, during which the election result may be challenged and further investigation might be required.

Similar to the procedure in paper-based voting, once the result is final and no longer contestable, the encrypted data is securely deleted from all components.

## References

- [1] [System specification](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/System_Specification.pdf).
- [2] [Protocol of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Protocol/Swiss_Post_Voting_Protocol_Computational_proof.pdf).
- [3] [E-Voting Architecture](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/SwissPost_Voting_System_architecture_document.pdf).
- [4] [Secure Software development process](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md).
- [5] [Security whitepaper](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Security%20Whitepaper%20of%20the%20Swiss%20Post%20Voting%20System.md?ref_type=heads).
- [6] [The Federal Chancellery’s Ordinance on Electronic Voting](https://www.fedlex.admin.ch/eli/cc/2022/336/en).
- [7] [Trusted Build of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Trusted-Build/Trusted%20Build%20of%20the%20Swiss%20Post%20Voting%20System.md?ref_type=heads).
- [8] [Explanatory report to the Federal Chancellery’s Ordinance on Electronic Voting](https://www.bk.admin.ch/dam/bk/en/dokumente/pore/E_Voting/Explanatory%20report%20PoRO%20and%20OEV%202022.pdf.download.pdf/Explanatory%20report%20PoRO%20and%20OEV%202022.pdf).
- [9] [Audit Concept](https://www.bk.admin.ch/bk/en/home/politische-rechte/e-voting/ueberpruefung_systeme.html).
- [10] [E-Voting Source Code](https://gitlab.com/swisspost-evoting/e-voting/e-voting).
- [11] [Test Concept of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Testing/Test%20Concept%20of%20the%20Swiss%20Post%20Voting%20System.md?ref_type=heads).
- [12] [Recommendation Safety Measures Cantonal Infrastructure](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Operations/Recommendation_Safety_Measures_Cantonal_Infrastructure.md?ref_type=heads).
- [13] [Swiss Post Public Bug Bounty Programme](https://yeswehack.com/programs/swiss-post-evoting).
- [14] [E-Voting Security Advices Website](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Security-advices/en).
- [15] [Technical specifications of the main components of the e-voting system ](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Operations/Technical%20specifications%20of%20the%20main%20components%20of%20the%20e-voting%20system.md?ref_type=heads).
- [16] [OWASP Core Rule Set](https://owasp.org/www-project-modsecurity-core-rule-set/).
