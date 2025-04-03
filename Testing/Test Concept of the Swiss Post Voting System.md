---
layout: article
title: Test concept of the Swiss Post Voting System
author: © 2025 Swiss Post Ltd.
date: "2025-04-03"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Test concept of the Swiss Post Voting System

## Introduction

This document describes the test concept for the Swiss Post Voting System. The test concept shows the overall test procedure and defines the policy governing this test process. It contains the requirements for the tests, the methods and the test stages to be carried out. It also defines which type of test is to be used at which stage, under which conditions and in which system environment. The test concept also ensures conformity with the Ordinance of the Federal Chancellery (FCh) on Electronic Voting (OEV).

The Swiss Post Voting System enables eligible voters to participate electronically in votes and elections (which is simplified to the term "election" in the rest of the document, regardless if it is an election or a vote). The vote is cast via the web browser on a computer, smartphone or tablet. The various software components and the system architecture are explained in the [Swiss Post E-Voting Documentation][sysspec].

### Test Concept of the Swiss E-Voting System

This test concept serves as a framework document explaining the testing approach used for the Swiss Post Voting System. It presents the overall test procedure, defines policies governing the testing process, and specifies the requirements, methods, and stages of testing. The concept ensures that testing is performed systematically and comprehensively to meet both the internal quality standards of Swiss Post and the regulatory requirements set by the Federal Chancellery.

### Area of Validity

The described content is valid for the whole E-Voting organization. The Swiss Post thereby fulfils legal duties with the Federal Chancellery's OEV and contractual duties with Cantonal authorities.

Although the Swiss Post considers the electoral model, no guarantee can be given for a complete test coverage of all customer specific cases. However, these customer-specific requirements are covered by separate cantonal test concepts.

## Requirements and boundaries

### Sources

The requirements for testing the system are derived from multiple sources:

1. **Federal Chancellery's OEV (Ordinance on Electronic Voting)**: Provides the fundamental legal and regulatory requirements that must be fulfilled

2. **ISO 25010 Standard**: Serves as the basis for Swiss Post's internal test quality specifications

The boundaries of the testing are defined as follows:

- Testing covers the complete Swiss Post Voting system and related core business processes
- Testing includes all components involved in the election cycle from configuration to tallying
- Testing includes necessary Swiss Post tools supporting the voting cycle
- Customer-specific infrastructure and processes are outside the scope of this testing concept

![Requirements from OEV](../.gitlab/media/test_concept/image9.png?passthrough)

## Test Scope and Aims

The aims of the Swiss Post test procedures are:

- Confirm the Swiss Post Voting System and all related core business processes, but not customer-specific processes. The processes cover the complete electronic voting cycle like configuration, voting and tally of an event.
- Confirm the necessary Swiss Post tools that support this voting cycle.
- Discover the most relevant bugs as early as possible (risk-based test approach).
- Maximize the test benefit in a resource-saving manner.

**In scope**
- The so called "E-Voting Service" provided by the Swiss Post for enabling the Voting System. It covers a standard E-Voting process by using components, scripts and operational guidelines.

**Limited Scope**
- Certain test objects as indicated in the Test Objects section

**Out of scope**
- Customer infrastructure, connected to the voting system (e.g. pre vote systems)
- Customer specific processes and software (additional software for setup, tally or management, individual processes)

## Test Objects

The test objects refer to the [Swiss Post Voting System Architecture Document][sysarch] published in Gitlab.

![Graphic of the test objects](../.gitlab/media/test_concept/image7.png?passthrough)

| **Nr** | **Component**             | **Code** | **Description**                                                                                                                                                                                                                                                                                                                                                                            | **Scope**  |
|--------|---------------------------|----------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------|
| 1      | Voter Portal              | VP       | A web application to perform the full voting process from the voter's perspective.                                                                                                                                                                                                                                                                                                         | full scope |
| 2      | Voting Server             |          | The Voting Server facilitates secure and dependable communication between the voting client, online Secure Data Manager, and control components. In addition, the voting server performs authentication of the voting client during the execution of the voting phase, making certain that only eligible voters can interact with the voting server. It also plays a role in the protocol. | full scope |
| 3      | Secure Data Manager       | SDM      | A system that provides the necessary cryptographic functionalities to configure, manage and tally an election securely. Implements the role of Setup Component or Tally Component depending on its configuration.                                                                                                                                                                          | full scope |
| 4      | Data Integration Service  | DIS      | The Data Integration Service is a tool designed to process XML files describing the electoral roll and the configuration of election events. The tool produces a single, unified XML file that the Swiss Post Voting System can use. The XML files processed by the service follow the eCH-standard, an open E-Government standard used in Switzerland.                                    | full scope |
| 5      | Verifier                  |          | The auditors' technical aid that verifies that the protocol participants within the Swiss Post Voting System faithfully executed their operations.                                                                                                                                                                                                                                         | full scope |
| 6      | Voting Output Service     | VOS      | The Voting Output Service is a tool designed to create a human-readable PDF from the XML files describing the election results. The tool is able to process the results in the eCH-0110.xml file. This file follows the eCH-0110 standard for tallying election results.                                                                                                                   | full scope |
| 7      | Voting Card Print Service | VCPS     | The Voting Card Print Service or voting card preparation component, reads the files in order to create a print-ready version of the voting card.                                                                                                                                                                                                                                           | Smoketest  |
| 8      | Scripts                   |          | Scripts for the E-Voting system like published in [Scripts · master · swisspost-evoting / E-voting / E-voting documentation · GitLab][masterevscripts]                                                                                                                                                                                                                                     | full scope |
| 9      | Tools                     |          | The Direct Trust Tool (DTT) creates a keystore for specific cantons and components. Additionally it allows to import the certificates of all other components into the key store.                                                                                                                                                                                                          | full scope |

## Testing Process

### DevOps Lifecycle Management

The testing is embedded into the [Lifecycle Management][lifecycle] of the development process.

![Lifecycle Management](../.gitlab/media/software_development_process/lifecycle.drawio.svg?passthrough)

### Testing Teams Organisation

| **Team**            | **Members**                                            | **Tasks** |
|---------------------|--------------------------------------------------------|-----------|
| **Test**            | Product Owner PO / Test Manager TM / Test Engineer TE  |           |
| **Development** Dev | Software Engineers SE / Software Architects SA         |           |
| **Operations** Ops  | System Operation Engineers SOE                         |           |
| **Security**        | Security Champions SC / InfoSec                        |           |
| **Extern**          | External Penetration Testers / Bug Bounty Participants |           |
| **Service**         | Business Customer Service                              |           |
| **Canton**          | Customer                                               |           |

### Testing Integration in Product Lifecyle

![Graphic of the test objects](../.gitlab/media/test_concept/image8.png?passthrough)

### Test Planning

Test planning is coordinated with the "Master Plan E-Voting".

### Defect Management

**Testing relevant issues:**

| **Issue Type**  | **Description**                                                                                                                                                                                                                                                                                                                |
|-----------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Bug**         | Defect that prevents further processing, e.g. termination of a daily running or necessary function or defect that produces incorrect results, that cannot be circumvented or that leads to data loss, data inconsistency or data destruction.<br>Verifiability cannot be guaranteed or the protocol conversion is not correct. |
| **Improvement** | An improvement or enhancement to an existing feature or task                                                                                                                                                                                                                                                                   |
| **Change**      | A change is the addition, modification, or removal of anything that could have a direct or indirect effect on services                                                                                                                                                                                                         |

A new defect is reported using a pre-configured form for completeness and consistency. A priority level is mandatory.

## Test Infrastructure

### Test Infrastructure

The Swiss Post Voting system uses varying environments for development, testing and production. There are multiple instances for each of them.

## Test Reporting

### Test Documentation

All planned and executed tests, the acceptance steps and their results are documented.

### Test Reports

Test reporting is performed as follows for the different test levels:

- Unit and integration test
  The developers log the results in a report

- Integration test
  The results of the integration test are documented in the test report, which is created by the test manager

- System tests
  The results of the system test are documented in the test report, which is created by the test manager

- Acceptance tests
  The results of the acceptance test are documented in the test report, which is created by the test manager. This test report is made available to the client

## Test Organization

### Roles and Responsibilities

#### Product Owner

- Definition of the conditions under which the different test types are required
- Categorisation of the defects that have occurred
- Ensuring communication for development

#### Test Manager

Coordinates all activities around the tests (e.g. preparation and provision of the test platform)

- Develops the test concept
- Coordinates and develops the test cases
- Ensures the availability of test data and test execution
- Valuates the benefits of test automation and ensures that it is implemented
- Management and recording of defects and deficiencies that have occurred
- Writes the test report and reports to the project manager
- Automates specific test cases

#### Test Engineer

- Carries out the tests with the appropriate test tools and logs their status
- Collects all error messages
- Test data generation

#### System Operations Engineer

- Coordinates all activities around the tests (e.g. preparation and provision of the test platform)
- Coordinates and develops the cases for the stress and performance tests
- Performs the load and performance tests with the appropriate test tools and logs their status
- Collects all error messages
- Evaluates the results of the load and performance tests carried out
- Submits the collected and evaluated results of the stress and performance tests to the test manager

#### Software Engineer

- Implements change requests and eliminates defects based on the prioritisation of product management
- Performs the component tests

### Approval and Release Process

Development is responsible for approving the release for deployment. Infrastructure is responsible for deploying a release and releasing it for testing. The Test Manager approves a release and an environment based on the acceptance criteria after the planned tests have been successfully carried out.

The current test status is presented in the weekly interlude meeting. The final test report after the testing of a release has been completed is prepared by the Test Manager and approved by Product Management. The test report can be viewed by all those involved in the e-voting project.

If test cases are adapted or newly created, they are reviewed and approved by the Test Manager.

## Test Methods

### Unit and Integration Tests

Unit test cases still inside development process, with the aim to set up an early-warning system to find functional or logic errors and to analyze the source code.

[Unit Tests in Development][unittests]

Created to test the cooperation of interdependent components (in development also called end-to-end test). The test focus is on the interfaces of the components involved and is intended to prove correct results across complete processes. A typical integration test is an interaction from Voter Portal with Voting Server.

##### Definition
Unit Testing and Integration Testing are foundational software testing methods performed during development. Unit testing validates individual software components in isolation, while integration testing verifies that these components work correctly when combined.

##### Purpose
- **Identify Defects Early**: Catch issues at the code level before they propagate to higher testing levels.
- **Validate Component Correctness**: Ensure individual units function as designed and meet requirements.
- **Facilitate Refactoring**: Provide confidence that code changes don't break existing functionality.
- **Document Expected Behavior**: Tests serve as living documentation of how components should behave.
- **Support Continuous Integration**: Enable automated verification of code quality with each commit.

##### Scope
- **Unit Testing Focus**:
  - Individual methods, functions, and classes
  - Component behavior under normal and exceptional conditions
  - Boundary cases and edge scenarios

- **Integration Testing Focus**:
  - Component interactions and interfaces
  - Service integration points
  - End-to-end workflows within bounded contexts
  - Database interactions and transaction handling

##### Test Execution Strategy
- **Developer-Driven**: Tests are written and executed by developers during implementation.
- **Continuous Execution**: Tests run automatically as part of the build process.
- **Coverage Requirements**: Critical components require high test coverage percentages.

##### Processes
1. **Test Creation**: Developers create unit and integration tests alongside production code.
2. **Local Execution**: Tests run locally before code is committed to version control.
3. **CI/CD Integration**: Automated execution during continuous integration pipelines.
4. **Coverage Analysis**: Regular review of test coverage metrics.
5. **Maintenance**: Tests are updated as code evolves to prevent technical debt.

### Smoke Tests

Test set of a few broad test cases that can be used to quickly check whether the most important functions of a software works, but without taking individual details into account.

##### Definition
Smoke testing is a preliminary testing technique conducted after software build to verify that the critical functionalities and core features of an application are working as expected. It serves as a shallow and wide approach to ensure that the most important functions work properly without delving into the details.

##### Purpose
The primary purpose of smoke testing is to act as a quick validation check after new builds, deployments, minor or major updates, release candidates, or changes in the infrastructure. By identifying major defects early in the development cycle, smoke testing helps prevent wasted time on a broken application and ensures that further testing efforts are meaningful and efficient. It serves as a "gate" that determines whether a build is stable enough to proceed with more extensive testing.

##### Scope
Smoke testing ensures that critical system functionalities are working as expected before proceeding with deeper testing. It focuses on:

- **Essential Functions**: Validating key workflow elements, including:
  - Reading and interpreting new or existing configuration data.
  - Setting up an election or voting event.
  - Voting through the voter portal, covering various scenarios:
    - Correct vote submission.
    - Empty vote submission.
    - Blocked vote attempt.
    - Incorrect initialization code.
    - Incorrect confirmation code.
  - Mixing, downloading, and tallying votes.
  - Verifying and analyzing tally results.

- **System Stability**: Confirming that all core applications start and respond to basic user actions:
  - **Data Integration Service**
  - **Secure Data Manager**
  - **Verifier**

- **Deployment Sanity Check**: Detecting major issues caused by build or configuration errors, ensuring:
  - The infrastructure is responsive and performant, including:
    - **Message Broker**
    - **Control Components**
    - **Voting Server**
    - **Databases**

##### Test Execution Strategy
- **Test Execution Assignment**: QA defines which Test Sets and which Test Suites are used.
- **Manual Smoke Tests**: Performed by Customer Service Teams and Testing Teams after Operations has deployed the system.
- **Automated Smoke Tests**: Quickly validate core functionalities before running deeper tests.
- **Pass/Fail Criteria**: If a critical functionality fails, testing stops, and the issue is escalated.

##### Processes
1. **Triggering Tests**: Smoke tests begin **immediately** after deployment or after resolving issues in an existing installation.
2. **Issue Escalation**: In the event of a failure, the issue is promptly reported and analyzed by the Testing Team, Operations, and Development teams to determine the root cause and impact..
3. **Blocker Decision**: If smoke tests fail, a decision is made to either **roll back** the deployment to the previous stable version or to **address the issue immediately**, depending on the severity and urgency of the failure.
4. **Handover to QA**: Once the smoke tests pass successfully, the build is handed over to the QA team, who will then proceed with functional, regression, and security testing to ensure overall system stability and quality.

### Regression Tests

"Collection" of basic test cases which are regularly checked and revised on the basis of the release adjustments, e.g. supplemented by selected release tests.

Regression tests also contain
- End-to-end tests
- Interoperability tests (Crossbrowser Test)
- Installation tests
- Load- and performance tests
- and more

##### 1.1 Definition
Regression Testing is a type of software testing that ensures new code changes do not negatively impact existing functionality. It involves re-running previously executed test cases to verify that the software continues to work as expected after updates, bug fixes, or enhancements.

##### Purpose
- Detect **unintended side effects** of new changes.
- Maintain **stability and reliability** of the software.
- Ensure that previously **fixed bugs do not reappear.**
- Verify performance **consistency** after optimizations or refactoring.

##### Scope
Regression tests cover:
- **Functional Regression**: Ensuring that core functionalities (e.g., vote casting, result tallying) remain intact.
- **Security Regression**: Confirming that fixes for previous vulnerabilities (e.g., replay attacks, unauthorized access) remain effective.
- **Performance Regression**: Ensuring that system performance is not degraded after updates.

Regression testing ensures that previously developed and tested functionalities continue to work correctly after code changes, updates, or enhancements. It focuses on:

- **Core Functionality Validation:** Re-executing test cases for essential features to confirm that recent modifications have not caused unexpected issues.
  - **End-to-End (E2E) testing:** is a software testing method that validates the entire application flow from start to finish, ensuring that all integrated components work together as expected. It simulates real-world user scenarios by testing the system across multiple layers, including UI, backend, databases, and third-party integrations.

- **Security Validation:** Re-executing security test cases to verify that recent modifications have not introduced vulnerabilities or reintroduced previously fixed security issues.
  - **OWASP Top 10 Testing**: A systematic assessment against the most critical web application security risks identified by the Open Web Application Security Project, ensuring protection against common attack vectors such as injection flaws, broken authentication, and sensitive data exposure.

- **Impact Assessment:** Identifying and verifying areas of the application that could be affected by changes, including dependent modules and integrations.
  - **Risk-based testing (RBT):**  Is a software testing strategy where testing efforts are prioritized based on potential risks that could impact the application. The goal is to focus on areas that have the highest probability of failure and the most severe consequences, ensuring efficient use of resources and time.

- **Performance Consistency:** Ensuring that software optimizations or infrastructure updates do not degrade response times, scalability, or resource utilization.
  - **Performance Testing:** Performance Testing is a type of non-functional testing that evaluates how a system behaves under expected workloads. It measures speed, responsiveness, stability, and scalability to ensure the application meets performance requirements.

  - **Load Testing:** Load Testing is a subset of Performance Testing that specifically checks how the system performs under normal and peak load conditions. It involves simulating multiple users or transactions to assess response times, resource utilization, and system capacity before failure.

- **Manual Testing:** Utilizing both automated regression suites for efficiency and manual testing for exploratory validation of critical workflows.
  - **Exploratory Testing:** is a hands-on, unscripted testing approach where testers actively explore the application, designing and executing tests in real time based on their knowledge, intuition, and experience. Unlike scripted testing, which follows predefined test cases, exploratory testing focuses on discovering unexpected issues, usability concerns, and edge cases through creative and critical thinking.

- **Cross-Environment Stability:** Verifying that the application remains functional across different environments, platforms, and configurations.
  - **Cross Browser Testing:** is a type of compatibility testing that ensures a website or web application functions correctly across different browsers, devices, and operating systems. It verifies that the UI, functionality, and performance remain consistent, regardless of the browser being used.

##### Test Execution Strategy
- **Test Execution Assignment**: QA defines which Test Sets and which Test Suites are to be used.
- **Manual Regression Tests**: Performed by QA / Testing Teams
  - **End-to-End testing:** Comprehensive validation of the system’s functionality, ensuring all workflows perform as expected from start to finish, based on predefined test cases.
  - **Risk-based testing:** Prioritizes testing efforts on high-impact areas, focusing in-depth validation on newly implemented features and areas with the highest probability of failure.
  - **Performance- Load testing:** Multiple executions with identical data sets are conducted to assess system stability, responsiveness, and scalability. Performance metrics, such as processing time, resource utilization, and response delays, are analyzed for optimization.
  - **Exploratory testing:** Allocates dedicated time for creative and unscripted testing to uncover potential edge cases, unexpected system behaviors, and vulnerabilities that scripted tests may overlook
  - **Cross browser and cross device testing:** Ensures the Voter Portal functions consistently across a predefined set of devices, operating systems, and browsers. This testing verifies UI integrity, functionality, and performance across different environments to detect compatibility issues.
  - Testing is conducted on a defined combination of devices, OS versions, and browsers.
  - Focus on rendering accuracy, responsiveness, and interactive elements across platforms.
  - Identifies browser-specific bugs, inconsistencies in behavior, and performance variations.
  - Ensures a seamless user experience for all voters, regardless of their chosen platform.

##### Processes
1. **Triggering Tests**:  Start after Operations has deployed the build and both their Integrationtests and Smoketests have been accomplished.
2. **Issue Tracking**: Failures are logged into issue tracking systems for resolution.
3. **Issue Escalation**: In the event of a failure, the issue is promptly reported and analyzed by the Testing Team, Operations, and Development teams to determine the root cause and impact.
4. **Blocker Decision**: If any fail/bug is found, a decision is made to either **roll back** the deployment to the previous stable version or to **address the issue immediately**, depending on the severity and urgency of the failure.
5. **Regression Test Closing**: The QA / Testing team documents the test execution and informs the QA manager and the PO

### Security Tests

Security Tests are executed in various places of the release lifecycle.

<a id="security-testing-concept"></a>

##### Definition
Security testing is a specialized type of software testing that identifies vulnerabilities, threats, and risks in applications and systems. It evaluates whether the software protects data and maintains functionality as intended, while withstanding hostile conditions and preventing unauthorized access to data and systems. In the context of e-voting systems, security testing represents a critical component of the verification process due to the sensitive nature of electoral data and the potential impact of security breaches on democratic processes.

##### Purpose
The primary purpose of security testing for e-voting systems is to validate that the system effectively protects data confidentiality, maintains integrity, and ensures availability while preventing unauthorized access. It aims to identify potential security weaknesses before they can be exploited by malicious actors. For e-voting systems, security testing is critical to maintain voter trust, prevent electoral fraud, and safeguard the democratic process by ensuring that votes are cast, recorded, and tallied as intended without interference or manipulation.

##### Scope
Security testing ensures that the e-voting system remains resilient against various attack vectors and vulnerabilities. It focuses on:

- **Security Validation:** Re-executing security test cases to verify that recent modifications have not introduced vulnerabilities or reintroduced previously fixed security issues.
  - **OWASP Top 10 Testing**: A systematic assessment against the most critical web application security risks identified by the Open Web Application Security Project, ensuring protection against common attack vectors such as injection flaws, broken authentication, and sensitive data exposure.

- **Security Regression Scanning**: Automated scanning combined with targeted manual testing to verify that security fixes remain effective and no new vulnerabilities have been introduced during development, ensuring the application maintains its security posture throughout the development lifecycle.

- **Protocol Security Testing**: Verification of the cryptographic voting protocol implementation to ensure vote secrecy, integrity, and verifiability.

- **Authentication and Authorization Testing**: Ensuring robust access control mechanisms throughout the system.
  - **Identity Verification**: Testing the strength and reliability of voter authentication methods, including initialization and confirmation codes.
  - **Role-Based Access Control**: Verification that different system users (voters, administrators, auditors) can only access functions appropriate to their roles.

- **Data Protection Testing**: Confirming the confidentiality and integrity of sensitive voting data.
  - **Encryption Validation**: Testing the implementation of encryption algorithms for data at rest and in transit.
  - **Vote Secrecy**: Verifying that the system maintains the anonymity of individual votes while allowing for universal verification.

- **Infrastructure Security Assessment**: Evaluating the security of the underlying technical infrastructure. All parts are covered by regressoin tests

##### Test Execution Strategy
- **Test Execution Assignment**: Security testing is performed by internal security specialists ("security champions") and external security testing firms with expertise in e-voting systems.
- **Manual Security Testing**: In-depth testing focusing on complex attack vectors and business logic vulnerabilities.
- **Business Logic Security Test**: Are performed in irregular, large intervals, typically on significant code additions or modifications.
- **Security Scanning**: Regular semi-automated scans to detect common vulnerabilities and ensure consistent security baselines.
- **Penetration Testing**: Simulated attacks by security professionals to identify exploitable vulnerabilities.

##### Processes
1. **Triggering Tests**: Security tests are conducted at regular intervals and specifically before major releases or significant system changes.
2. **Vulnerability Management**: Identified vulnerabilities are documented, classified, and tracked to resolution.
   [Open Findings][openfindings]
3. **Risk Assessment**: Security findings are evaluated based on their potential impact and likelihood of exploitation.
4. **Remediation Verification**: Follow-up testing confirms that security issues have been properly resolved without introducing new vulnerabilities.
5. **Compliance Validation**: Security testing ensures adherence to regulatory requirements, particularly those specified in the Federal Chancellery's OEV.

## Appendix

### General References

- [OEV Ordinance of the Federal Chancellary on Electronic Voting (VEleS)][veles]
- [Common Criteria Protection Profile for Basic Set of Security Requirements for Online Elective Products, Version 1.0][ccppev]
- [Open Web Application Security Project OWASP Top 10, 2025][owasp25]
- [ISO/IEC 27002:2022 Standard][iso27002]
- [System specification and system architecture documents][sysspecdoc]

### Public Links

| **Name**                                                                                                            | **Link**                                                                                                                                                                                                     |
|---------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Swiss Post E-Voting Documentation                                                                                   | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/][sysspec]                                                                                                                             |
| Swiss Post Voting System Architecture Document                                                                      | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/raw/master/System/SwissPost_Voting_System_architecture_document.pdf][sysarch]                                                        |
| Scripts · master · swisspost-evoting / E-voting / E-voting documentation · GitLab                                   | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Scripts?ref_type=heads][masterevscripts]                                                                                 |
| Unit Tests in Development                                                                                           | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md#testing][unittests]              |
| OEV Ordinance of the Federal Chancellary on Electronic Voting (VEleS)                                               | [https://www.fedlex.admin.ch/eli/cc/2022/336/en][veles]                                                                                                                                                      |
| Common Criteria Protection Profile for Basic Set of Security Requirements for Online Elective Products, Version 1.0 | [https://www.bsi.bund.de/SharedDocs/Zertifikate_CC/PP/Archiv/PP_0037.html][ccppev]                                                                                                                           |
| Open Web Application Security Project OWASP Top 10, 2025                                                            | [https://owasp.org/www-project-top-ten/][owasp25]                                                                                                                                                            |
| ISO/IEC 27002:2022 Standard                                                                                         | [https://www.iso.org/standard/75652.html][iso27002]                                                                                                                                                          |
| System specification and system architecture documents                                                              | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/System][sysspecdoc]                                                                                                      |
| Lifecycle Management                                                                                                | [https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md#lifecycle-management][lifecycle] |
| Open Findings                                                                                                       | [https://gitlab.com/groups/swisspost-evoting/e-voting/-/issues][openfindings]                                                                                                                                |


[sysspec]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/ "Swiss Post E-Voting Documentation: System Specification and System Architecture Documents"
[sysarch]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/raw/master/System/SwissPost_Voting_System_architecture_document.pdf "Swiss Post Voting System Architecture Document"
[masterevscripts]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Scripts?ref_type=heads "Swiss Post E-Voting documentation scripts repository"
[unittests]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md#testing "Unit Testing practices in the Swiss Post Voting System development process"
[veles]: https://www.fedlex.admin.ch/eli/cc/2022/336/en "Swiss Federal Chancellary's Ordinance on Electronic Voting (VEleS/OEV)"
[ccppev]: https://www.bsi.bund.de/SharedDocs/Zertifikate_CC/PP/Archiv/PP_0037.html "Common Criteria Protection Profile for Online Election Products (BSI PP-0037)"
[owasp25]: https://owasp.org/www-project-top-ten/ "OWASP Top 10 Web Application Security Risks (2025 Edition)"
[iso27002]: https://www.iso.org/standard/75652.html "ISO/IEC 27002:2022 Information security, cybersecurity and privacy protection — Information security controls"
[sysspecdoc]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/System "Swiss Post Voting System specification and architecture documentation"
[lifecycle]: https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Software%20development%20process%20of%20the%20Swiss%20Post%20voting%20system.md#lifecycle-management "Lifecycle Management in the Swiss Post Voting System development process"
[jirave]: https://jira.post.ch/projects/VE/summary "Swiss Post E-Voting Jira Project management dashboard"
[openfindings]: https://gitlab.com/groups/swisspost-evoting/e-voting/-/issues "Swiss Post E-Voting open issues and findings on GitLab"
