---
layout: article
title: Secure Software Development Process of the Swiss Post Voting System
author: © 2026 Swiss Post Ltd.
date: "2026-03-26"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Secure Software Development Process of the Swiss Post Voting System

## Introduction

Security is paramount in electronic voting systems to guarantee the integrity, confidentiality and availability of
votes. This document outlines the secure software development process for the Swiss Post Voting System, ensuring
adherence to the highest security and quality standards at every stage. It details the agile software development
approach, the tools utilized and the security and quality measures integrated into the development process.

The Swiss Post Voting System enables eligible voters to participate electronically in votes and elections. The vote is
cast via the web browser on a computer, smartphone or tablet. The various software components and the system
architecture are explained in the system specification <sup>[[1](#references)]</sup> and system
architecture <sup>[[2](#references)]</sup> documents.

## Post Agile Methodology

Our development team employs the Post Agile Methodology (PAM), which is primarily based on Scrum. This approach focuses
on developing products and solutions through an empirical, incremental, and iterative process until they reach market
maturity.

The agile practices help users to realise the promises of agile methods, such as "more flexibility", "more ownership", "
more value for the customer" and "higher motivation in the team" while meeting the needs of a larger organisation with
respect to governance and control.

There is no uniform understanding of what agile practices and methods mean. The Post Agile Methodology Swiss Post uses
the following definitions.

- **Agile values** -- form the foundation and describe the value system behind the agile way of working

- **Agile principles** -- are based on the agile values and describe principles for action

- **Agile methods** -- give agile practices an overall structure right up to project management

- **Agile practices** (techniques) -- are concrete implementations of agile principles

![Graphic Overview Methods and Practices](../.gitlab/media/software_development_process/image2.png)

In the Post Agile Methodology, principles and practices are thus combined into a coherent process. Five roles, the
sponsor, the product owner, the Scrum Master, the development team and the project controller are on the graphic. As
can be seen in the figure below, the product owner, the development team and the Scrum master form the Scrum team. The
sponsor and financial controller work closely with the Scrum team but are not included. The same applies to supporting
roles that are only called upon selectively.

![Graphic overview of roles in the Post Agile Methodology (PAM)](../.gitlab/media/software_development_process/image3.png)

The Product Owner is responsible for the product and prioritising the backlog. A sponsor is defined to manage the
financial matters and the requirements for the product. The Scrum Master facilitates communication between the Product
Owner and the development team, ensuring that priorities are clear and obstacles are swiftly addressed. Regular meetings
between the sponsor and the Scrum team ensure alignment on financial and strategic goals.

### Scrum

We conduct ceremonies using the Scrum framework. Requirements, specifications, and bug fixes are recorded as user
stories or tasks in the project management tool, forming the product backlog. The product owner prioritizes the backlog.

Development is carried out in defined Sprints. A Sprint is a defined period of time -- for example, two weeks. The Scrum
team defines the features and tasks to be completed in a Sprint. During a sprint, the Scrum team meets daily to discuss
questions or obstacles. After a Sprint, a Sprint review is conducted to check the work on the product and results in a
Sprint report. A Sprint retrospective is also conducted to address and learn from positive and negative points. The
following graphic gives an overview of Scrum.

![Graphic overview of Scrum](../.gitlab/media/software_development_process/image4.png)

## Transparent Software Development

This section provides an overview of the Transparent Software Development approach for the Swiss Post Voting System.
As detailed in the Security Whitepaper of the Swiss Post Voting System <sup>[[6](#references)]</sup>,
Swiss Post publicly discloses the source code, system documentation, and an end-to-end test as part of its E-Voting
Community Programme.
Researchers and interested parties can freely inspect the source code without the need for registration or acceptance of
specific terms.

### Source Code Publication Process

To allow public scrutiny, Swiss Post publishes the code to a dedicated publication source code
repository <sup>[[3](#references)]</sup>.

Additionally, the system undergoes extensive review by mandated experts from various fields before being deployed for
productive use.
The experts conduct their work mainly based on the publicly available information, thereby enhancing transparency and
encouraging public scrutiny.
Whenever a version of the source code or the documentation undergoes an examination, Swiss Post pushes the source code
from the internal source code
repository to the publication source code repository. The same process applies to the system documentation and the
end-2-end test.

The following diagram highlights the process:

![Overview of source code publication](../.gitlab/media/trusted_build/image3.png)

The publication source code repository plays a pivotal role in ensuring the trustworthiness of the e-voting system.
Therefore, we implement the following security measures:

- **Commit Anonymization:**  
  All commits are anonymized to prevent external organizations from easily identifying e-voting developers,
  reducing their exposure to potential coercion.

- **Strict Four-Eyes Principle:**  
  The publication of source code and documents follows a strict four-eyes principle.
  A member of the DevOps team initiates a pull request to the publication source code repository,
  but only a **publication repository maintainer** can approve the changes.
  Access permissions are controlled via an Active Directory (AD) group.

- **Robust Hosting Platform:**  
  The publication repository is hosted on a widely used source code platform that ensures high availability and
  minimizes the risk of denial-of-service attacks.

- **Independent Repository Monitoring:**  
  Independent experts maintain local copies of the publication repository, enabling them to detect any unauthorized
  modifications made after the start of the independent examination.

- **Internal Quality Process:**  
  Swiss Post’s internal quality processes ensure the reproducibility of the compilation process at various stages of the
  release process.

### Publication Source Code Repository

The source code repository is structured with multiple branches:
the develop branch reflects the current development status, while the master branch contains the latest stable versions
and releases.

The following graphic illustrates the publication source code repository.

![Graphic overview GitLab branches](../.gitlab/media/software_development_process/image6.png)

The Transparent Software Development approach supports the following points.

**Permanent publication**

- Swiss Post permanently discloses software releases

- The releases are disclosed on the *master* branch and are publicly available

- A history between releases is available to track the changes

- The granularity is "one commit per release"

- Each release is uniquely identifiable by a tag

**Software increment**

- Software increments are published between releases and are made available on a designated branch (*develop*).

- An increment is a defined feature/task designed to make it easier to understand the changes in the source code.

- The Product Owner defines the granularity of that task.

- The name of the commit is the name of the task.

- Publication of the *develop* branch occurs on a regular basis.

**Commit history**

- The commits history for the releases and software increments are published.

- For all files, the commit history can be examined either per release or per software increment.

- Per version/release, the *commit* history is available on the *master* branch (e.g.
  e-voting <sup>[[4](#references)]</sup>)

- Per software increments, the *commit* history is available on the *develop* branch (e.g.
  e-voting <sup>[[5](#references)]</sup>)

**Contribution community**

- Community integration is a cornerstone of our development and security strategy.

- Regular contributions from the community are welcomed for enhancing the Swiss Post Voting System.

- Analyzing community contributions helps us understand how it can improve our development process and tools.

## Quality and security aspects in software development

Security and quality specifications are defined by PAM (Scrum) and implemented through software tools and developer
controls, such as the four-eyes principle.

Swiss Post carries out quality management and has a quality management system. The quality aspects mentioned are
described in more detail below. Furthermore, the source code is externally audited by a third-party company to ensure
security, traceability and auditability.

### Quality management

The process quality is defined by the organisational and product requirements. All processes are documented and reviewed
on a regular basis. The process documentation follows company-wide standards.

### Definition of ready and Definition of done

Scrum maintains quality through a *Definition of Ready* and a *Definition of Done*. Every functionality, bug or
task that represents a change to be implemented, a bug fix or a new function is checked against these definitions. These
definitions are defined by the team in advance and apply to all functionalities.

The *Definition of Ready* contains criteria that must be fulfilled in order for a requirement to be implemented. These
criteria include:

- Is the functionality clearly understandable for everyone involved?

- Have the acceptance criteria been defined?

- Are the acceptance criteria understandable for everyone involved?

- Have possible external dependencies been eliminated?

As soon as a functionality passes these tests, it can be implemented.

The same procedure applies to a requirement where the implementation is complete. The implementation is checked against
the *Definition of Done*. The definitions are as follows.

#### Definition of ready

- **Mock-ups defined**. Mock-ups are defined for new screens or big changes

- **Non-functional requirements defined**. For example, metrics should be defined for verification (e.g. response
  time)

- **Functional requirements defined**. Complete functional specifications include alternative forms of the expected
  product formulated in the task or referenced in the specification

- **Functional constraints defined**. Pre- and post-constraints are identified

- **Consequences defined**. Any consequences for other projects or components are defined and communicated to the
  same (e.g. third-party control component)

- **Dependencies defined**. Any dependencies from other project parties are known and fit into our project
  timeframe (e.g. Verifier)

- **Task specificity**. Specificities are identified (e.g. cryptography)

- **Acceptance criteria defined**. Definition of what must be fulfilled to have the functionality completed and verified
  appropriately (i.e. Test Management involvement is required).

- **Task estimated**. The functionality (including subtasks) is estimated during the sprint planning at the latest

#### Definition of done

- **Algorithms aligned**. Our code follows the algorithms\' specification precisely. Comments in the code justify
  deviations -- which have to be minor and accepted by the product owner

- **Terminology aligned**. Class, variable, method, and argument names align closely with the specification and the
  naming conventions

- **Coding style aligned**. We strive for a clear, concise, and consistent coding style across the entire codebase. To
  this end, we document best practices and peer-review our code extensively

- **Architecture aligned**. We carefully evaluate the risks and benefits of using third-party libraries and frameworks.
  In cryptographically sensitive code, we limit the usage of external dependencies to a strict minimum

- **Auditable**. We acknowledge that a wide range of experts is going to scrutinise our code. Therefore, we make our
  code as understandable as possible: we structure our code systematically, keep our methods small, define clear
  interfaces, disentangle our components, and eliminate duplication and domain-specific jargon

- **Robust**. Our algorithms shall be robust by design; we validate inputs extensively and pay special attention to edge
  cases

- **Tested**. We test our code systematically and broadly. When writing tests, we keep in mind that parts of the system
  might be malicious. We verify security-sensitive operations and cryptographic code even more extensively

  Unit tests should provide the following.
    - JSON test values: Provide JSON test values for input and output values. If necessary and reasonable, we should
      also provide intermediary test values that are calculated during the algorithm's operation, such as nested lists
      before the hashing operation. JSON test values should cover representative and realistic examples of expected
      data. The JSON test values should be provided both in the specification and the source code.

    - Cyclic Tests: If applicable, perform cyclic tests. For instance when we have an algorithm that generates a proof
      and an algorithm that verifies a proof. Perform cyclic tests with varying data sizes and complexities to verify
      consistent behavior across a broad range of scenarios.

    - Edge cases: We test edge cases with boundary values (values just below or above thresholds) and potentially
      unexpected, but technically valid values (such as empty lists).

    - Invalid cases: Testing for invalid inputs and ensuring the correct exceptions/errors are thrown.

- **Tool-checked**. Our code adheres to coding best practices and successfully passes code
  quality [tools](#development-tools).

- **Peer-reviewed**. At least one architect and one developer approve each code modification. Furthermore, a
  cryptography expert must review cryptographically-sensitive code

- **Sensibly commented**. Our comments in the code are clear, correct, and facilitate the understanding of the
  underlying code. We eliminate superfluous comments or those that contain person-identifiable information.

### Retrospective

Regular retrospective ceremonies help the Scrum team continuously improve from sprint to sprint. These sessions provide
an opportunity for the team to reflect on the previous sprint, focusing on aspects such as team dynamics, interactions,
processes, tools, definition of ready and the definition of done. By identifying what went well and what could be
improved, the team plans actions to enhance both quality and effectiveness in future sprints.

### Source code auditability

E-voting regulations mandate that source code be developed and documented according to best practices to ensure
auditability. To achieve this, external firms such as Sieber & Partners <sup>[[7](#references)]</sup> audit the source
code. These firms use established models to analyze and verify the source code, test artifacts, and publicly available
documents. The results of these audits are compiled into auditability reports, which are published on
our public repository <sup>[[8](#references)]</sup>.

The source code contains complex mathematical algorithms essential to the voting system protocol. These algorithms are
detailed in the cryptographic specification <sup>[[9](#references)]</sup> and the system
specification <sup>[[1](#references)]</sup>. Given the protocol’s critical role in system security, it must be easily
auditable. Therefore, specific rules and conventions <sup>[[2](#references)]</sup><sup>[[10](#references)]</sup> govern
code writing and review to ensure a secure and transparent system.

### The four-eyes principle

We enforce quality control through the four-eyes principle in our software development. Every code change request
undergoes thorough review by other developers and architects during the pull request process. This procedure
guarantees that each change is meticulously checked and approved before being integrated.

### The segregation of duties

The segregation of duties between the development team, test management and infrastructure provides another layer of
quality and security control. By ensuring that all changes are reviewed before being incorporated into these
environments, we maintain high standards of security and prevent unauthorized modifications. Also, the development team
only has access to non-productive system environments.

### Training & Awareness

Training is a critical aspect of quality and security assurance. Developers and technical staff receive training on
internal requirements, including PAM, the Code of Conduct, safety, security and development standards.

Swiss Post ensures every employee completes a Compliance & Security course upon hiring, covering topics such as data
protection, risks, ethics and more. Additionally, the IT security department conducts regular alert tests, such as
simulated phishing emails, to test and inform the entire workforce.

### Traceability

Traceability ensures that the system fulfils all the requirements, that the requirements are consistent and that the
solution contains no unnecessary functionality. Traceability helps to analyse the impact of changes to requirements or
system components. The following procedure ensures traceability in the software development process and that the
requirements are implemented correctly.

#### Procedure

1. **Requirement formulation**: high-level requirements are formulated as features/epics. They describe the desired
   functionality in an abstract way and can be understood both by the business and the developers. Features are planned
   in advance and are agreed upon all stakeholders. They are also assigned to a specific release.
2. **Architecture design**: the architect analyses the impact of the feature on the architecture of the system. For
   instance, whether the feature requires a new component or a change to an existing component. Moreover, the architect
   assesses the impact of the feature on the security of the system and proposes mitigations if necessary.
3. **Specification definition**: the Product Owner breaks-down the epics into smaller manageable parts. Depending on the
   functionality the specification can be pseudocode, a prototype, a data model or any other suitable representation.
4. **Software design and implementation**: the software developer implements the functionality according to the
   specification. The implementation is done in a way that the code is understandable and maintainable. If the
   implementation impacts the software design, the developer consults with an architect.
5. **Code review and approval**: each code commit relates to a pull request. The review ensures that
   the [definition of done](#definition-of-done) is fulfilled. The pull request is linked to the task in the project
   management tool.

### Architecture

The architecture of the Swiss Post Voting System is derived from the Swiss Post reference architecture and is
comprehensively detailed in a dedicated document <sup>[[2](#references)]</sup>. It is meticulously designed to ensure
the security
and integrity of the voting process. This document also includes low-level decisions regarding the principles and
guidelines to be followed during system development.

### General coding guidelines

This section outlines general coding guidelines to ensure code quality, maintainability, security and compliance with
project standards. Following these principles helps streamline development, improve collaboration and ensure alignment
with the architectural decisions.

- **Code Quality & Formatting**
    - Ensure the code builds before submitting a pull request.

    - Ensure the code is formatted according to the project formatter.

    - Each code file must have a license header.

- **Branching & Pull Request Management**
    - Make sure the branch is rebased on the target branch before opening a pull request.

    - Perform an end-to-end test before submitting a pull request.

    - Add comments in the pull request to explain the content if necessary.

    - The same person should create the pull request and perform the merge.

    - Follow the "Draft-Ready" cycle pull request workflow.
        - Draft pull request creation.
            - Open every pull request initially as a Draft.
            - Do not add reviewers at this stage.
        - Mandatory self-review.
            - Perform a complete self-review before requesting any external review.
            - Fix all obvious issues, formatting inconsistencies and missing tests.
            - Ensure that the changes are correct, achieve the intended goal, are fully understood, and are consistent
              with internal conventions. 
            - Check the results of the static analysis tools and fix any issues before requesting a review.
            - Add a pull request description and any explanatory comment, if necessary to facilitate the review.
        - Mark as ready.
            - Once the self-review is complete, mark it as ready.
            - Add the required reviewers.
        - Review cycle.
            - Reviewers examine the pull request and may request changes. See below for more information about the code
              review process.
        - Return to draft when changes are required.
            - If reviewers request modifications:
                - Set the pull request back to "Draft".
                - Reviewers must be removed to prevent unnecessary notifications while work is in progress.
            - Apply all required modifications before resubmission.
        - Resubmission.
            - After completing the changes, mark the pull request as "ready" again.
            - Re-add the required reviewers.
            - Repeat the cycle until approval.

- **Code Review Process**
    - Review pull requests in two phases: first with a developer and once passed, with an architect. Ensure rotation as
      much as possible to enhance knowledge sharing.

    - Review both the code and comments.

    - For cryptographic changes, a review from a specialist must be performed.

    - Any new third-party dependency must have been validated beforehand as described in
      the [third-party components](#third-party-components) section.

- **Compliance & Documentation**
    - Ensure alignment between specifications and code (and vice versa).

    - Follow the directives defined in the architecture document.

    - No personal, professional or "non-professional" data should appear in documentation, tests or code.

    - Each commit relates to a task.

    - For comments, follow the principle of "as little as possible, but as much as necessary." and write them in
      English.

## Build and deployment overview

This section provides an overview of the automated build and deployment processes. Once artifacts are created, they are
automatically deployed. The entire process described hereafter is supported by
the [development tools](#development-tools).

1. **Implement changes**: develop the feature, change, or bug fix on a dedicated branch.
2. **Build creation**: initiate a build for this branch based on the new version of the software component.
3. **Build execution**: the build process, which can be a snapshot or a release build, is executed.
4. **Artifact deployment**: the resulting build artifacts are deployed to the artifact repository as snapshots.
5. **Quality and security checks**: the artifacts undergo static analysis and security checks to ensure code quality and
   security.
6. **Image creation**: container images are built from the artifacts.
7. **Image deployment**: the container images are also deployed to the artifact repository.
8. **Deployment readiness**: the build artifacts are now ready for deployment.

## Lifecycle Management

Lifecycle management of the Swiss Post Voting System is based on agile principles, ensuring stability, security and
continuous evolution.

![Lifecycle Management](../.gitlab/media/software_development_process/lifecycle.drawio.svg)

### Branch structure

We utilize three main branches to manage our software releases:

- **Develop branch**: This branch contains new features and enhancements intended for the next major release. It is the
  primary branch for ongoing development activities.

- **Maintenance branch**: This branch contains the code related to current production releases. Changes in this branch
  are minimal, focusing primarily on bug fixes and security patches to ensure the stability and reliability of the
  software in production.

- **Master branch**: This branch contains all the releases of the software.

### Model

Our lifecycle model encompasses the following stages:

1. **Development**:

    - New features and improvements are developed in the develop branch.

    - Regular code reviews and testing are conducted to ensure quality and adherence to security standards.

    - Automated deployment to the development environment is performed to facilitate continuous integration and testing.

    - Once enough features or significant changes are integrated into the develop branch and require testing, a release
      candidate is created.

   For more details on the aspects of the development process, please refer to
   the [quality and security aspects in software development](#quality-and-security-aspects-in-software-development)
   section.

2. **Release candidate preparation**:

    - A release candidate is created from the develop/maintenance branch and a commit is made to the master branch.

    - Each release candidate is stored in our artifact repository.

    - Comprehensive testing, including regression and security testing, is performed to validate the release candidate.

    - Release candidates are performed on a regular basis, containing the latest features and bug fixes. Once the
      release candidate is stable and contains all necessary features, it is prepared for the next productive release.

3. **Productive release preparation**:

    - Once the release candidate is finalized, the productive release is prepared.

    - The develop/maintenance branch is frozen and no new features are added until the release is completed and a
      dedicated commit merged into the master branch.

    - The release is stored in our artifact repository.

    - The new version is then provided to the testing team for final validation.

    - After validation, publication to the public source code repository is performed as described above in the
      transparent software development section.

    - A [trusted build](#trusted-software-build) is done.

4. **Release deployment**:

    - Each release is deployed in a trusted manner <sup>[[13](#references)]</sup>.

    - The deployed components are pulled from our artifact repository.

5. **Maintenance**:

    - A maintenance branch is created for each major production release and is used to manage bug fixes and security
      patches.

    - Regular updates ensure security of the production system.

### Release tasks

Before each release, a dedicated set of security tasks and controls are performed to ensure the integrity and security
of the software against emerging threats. These tasks include:

- **Third-party dependencies updates**: Ensuring all external libraries and dependencies are up-to-date.

- **Security patches**: Applying the latest security patches to address any known vulnerabilities.

- **Vulnerability assessments**: Conducting thorough assessments to identify and mitigate potential security risks.

These tasks are integrated to the release process and are supported by various [tools](#development-tools).

For each release, a document containing the release notes is created and provided with the software deliverable.

## Software Assurance Maturity Model

Security is a fundamental aspect of development at Swiss Post. To ensure robust security throughout the development
lifecycle, our team utilizes the Software Assurance Maturity Model (SAMM). It covers various stages, from requirements
and design to testing, build, and deployment, integrating best practices and guidelines at each step.

By using SAMM, Swiss Post can continuously evaluate and enhance the security of our ongoing projects. For more detailed
information on SAMM, please refer to the Security Whitepaper of the Swiss Post Voting
System <sup>[[6](#references)]</sup>.

## Threat Modeling

Swiss Post employs a structured threat modeling methodology to systematically assess risks, as detailed in
the Security Whitepaper of the Swiss Post Voting System <sup>[[6](#references)]</sup>.

In particular, the development lifecycle mitigates the following threats from the Federal Chancellery Ordinance on
Electronic Voting <sup>[[11](#references)]</sup>.

| **Number** | **Description**                                                                                                                   | **Impact**                                                                                                                                                                                                                                                                                  |
|:-----------|:----------------------------------------------------------------------------------------------------------------------------------|:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **13.16**  | An error occurs in the individual verifiability.                                                                                  | Accuracy of the result                                                                                                                                                                                                                                                                      |
| **13.17**  | An error occurs in the universal verifiability.                                                                                   | Accuracy of the result                                                                                                                                                                                                                                                                      |
| **13.18**  | An error occurs in an auditor’s technical aid.                                                                                    | Accuracy of the result                                                                                                                                                                                                                                                                      |
| **13.19**  | A backdoor is introduced into the system via a software dependency and is exploited by an external attacker to access the system. | Accuracy of the result, preservation of voting secrecy and exclusion of premature partial results, availability and operability of the voting system, protection of information intended for voters from manipulation, prevention of malicious exploitation of evidence of voting behaviour |
| **13.32**  | An internal attacker falsifies the cryptographic proofs of universal verifiability.                                               | Availability and operability of the voting system                                                                                                                                                                                                                                           |
| **13.33**  | A technical error in the system causes the system to be unavailable at the time of the tallying.                                  | Availability and operability of the voting system                                                                                                                                                                                                                                           |
| **13.34**  | One of the auditors’ technical aids does not work at the time of tallying.                                                        | Availability and operability of the voting system                                                                                                                                                                                                                                           |

### Third-party components

We adhere to strict guidelines when using third-party components or dependencies. Our goal is to minimize their use to
only what is absolutely necessary for the system to function. Third-party components are added only when essential.

The addition of any third-party component undergoes a rigorous vetting process, requiring approval from the architecture
and security groups. Developers requesting a new component must organize a session to formally present their request.
This request must justify the need for the component and include a document demonstrating analysis according to the
threat model.

For cryptographic parts of the code, we enforce even stricter guidelines. We prefer insourcing code that performs
sensitive operations rather than relying on external dependencies. This approach allows us to maintain full control over
the lifecycle of the code, strip away unwanted parts, and retain only the desired functionalities. Additionally, it
prevents unexpected changes. An example of this insourcing is the integration of hash-wasm into the crypto-primitives
TypeScript library <sup>[[15](#references)]</sup>.

We also use a tool that automatically checks for updates to third-party components and suggests these updates to the
development team, ensuring we are promptly aware of any new updates.

Additionally, third-party dependencies are regularly reviewed to ensure they are up to date and free from
vulnerabilities.

#### Reference model

| Threat | Description                                   | Mitigation                                                                                                                                                                                                                      |
|--------|-----------------------------------------------|---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **1**  | The component has known security issues       | - Check for open Common Vulnerabilities and Exposures (CVEs)<br>- Assess the component's popularity in the community<br>- Review the number of recent commits and active maintainers to ensure quick fixes for discovered CVEs  |
| **2**  | The component uses unauthorized licenses      | - Verify if the license complies with Swiss Post's Free and Open Source Software usage permission                                                                                                                               |
| **3**  | A malicious developer can alter the component | - Confirm the legitimacy of the component's editor<br>- Evaluate the component's popularity in the community                                                                                                                    |
| **4**  | The component is no longer maintained         | - Check the number of open pull requests<br>- Review the number of open issues<br>- Assess the number of recent commits (within the last year)<br>- Verify the last update date                                                 |
| **5**  | The component contains hidden malicious code  | - Manually review the code if the component size is manageable<br>- If not, ensure the component is widely used by checking its popularity in the community<br>- Use static analysis tools as an additional mitigation strategy |
| **6**  | The component has a hidden backdoor           | - Manually review the code if the component size is manageable<br>- If not, ensure the component is widely used by checking its popularity in the community<br>- Use static analysis tools as an additional mitigation strategy |

## Trusted Software Build

The Trusted Software Build is an organisational approach that describes procedural and organisational measures to prove
that the code running on the production system corresponds to the published source code. To this end, a traceable method
is applied for making the system available from the source code through to its installation in production (build and
deployment). The trusted build implementation for the Swiss Post Voting System is based on a "Reproducible
Build" <sup>[[14](#references)]</sup> approach.

The reproducible build is a process for deterministic compilation of the source code. The reproducible
build is important for cooperation with the community. The public can use it to check and be sure that the published
version is the same as the one created. For this purpose, hash values of the compiled artefacts are compared. To make a
reproducible build possible, it is ensured during development that no non-determinism elements are used (e.g. time
stamps in a manifest file).

For more information on this topic, please refer to Trusted Build of the Swiss Post Voting
System <sup>[[13](#references)]</sup>.

## Testing

Throughout development, the software undergoes rigorous testing by both the development team and a dedicated testing
team.

The development team uses several testing methods:

- **Unit tests**: Automatically executed upon compilation.

- **Integration tests**: Also automatically executed upon compilation.

- **Automated end-to-end test suite**: This suite runs automatically for each pull request, deploying the commit changes
  in a dedicated development environment and executing the end-to-end tests.

- **Manual end-to-end tests**: These tests simulate production-like scenarios using either a local or development
  environment.

To ensure quality, every pull request intended for the develop or maintenance branch must successfully pass all these
tests. This requirement is enforced by our source code management tool.

For more detailed information regarding testing, please refer to the Test Concept of the Swiss Post Voting
System <sup>[[12](#references)]</sup>.

## Development tools

We use a variety of state-of-the-art development tools throughout the software development lifecycle to ensure secure
and efficient development. These tools facilitate high levels of automation in the build and deployment processes,
adhering to the specifications and standards set by Swiss Post. The following table provides an overview of the main
tools used in the development process:

| **Technology**                         | **Details**                                                                                                                                                                                                                                  |
|----------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Source control**                     | Feature branches are created for ongoing development up to and including pull request reviews, after which they are deleted. We follow a workflow similar to Gitflow.                                                                        |
| **Static analysis**                    | Various tools are used for static code quality and security analysis, dependency vulnerability scanning, and proposing dependency updates.                                                                                                   |
| **Dynamic analysis**                   | Tool used for dynamic analysis, including scanning for vulnerabilities and performing security tests.                                                                                                                                        |
| **Continuous Integration**             | Pipelines are used to automate the building, testing, and integration of code changes. This ensures that code changes are continuously tested and integrated into the main branch, maintaining code quality and reducing integration issues. |
| **Continuous Deployment**              | Pipelines are used to automate the deployment of applications to a container orchestration platform. This allows for seamless and consistent deployment of applications across different environments.                                       |
| **Package management**                 | Tools for managing project dependencies and packages of the software stack.                                                                                                                                                                  |
| **Containerization**                   | Container technology is used to build, share and run some software components.                                                                                                                                                               |
| **Artifact repository**                | Repository for storing and managing build artifacts (executables or container images).                                                                                                                                                       |
| **Security and compliance**            | Software composition analysis and security scanning are used to provide visibility into vulnerabilities and compliance issues across the software supply chain.                                                                              |
| **Team collaboration**                 | Collaborative workspace used to create, organize and share project documentation, meeting notes and other content.                                                                                                                           |
| **Project management**                 | Project management tool is used to plan, track and manage tasks and projects.                                                                                                                                                                |
| **Integrated Development Environment** | Used for writing, debugging and testing code.                                                                                                                                                                                                |
| **Log management and analysis**        | Tool used for monitoring, searching, analyzing and visualizing logging in real time.                                                                                                                                                         |

### Regular compliance checks

Regular compliance checks are performed to ensure the ongoing effectiveness, reliability and security of our development
tools.

- **Objective evaluation**: verification that the tools and their usage adhere to the defined standards and procedures.

- **Follow-up on deviations**: deviations from the defined standards and procedures are documented and tracked until
  they are resolved.

### Access management

Access management is crucial for maintaining security in the development process. Each tool requires login credentials
and specific permissions or roles, assigned based on job functions within the development team. An Identity and Access
Management (IAM) system is used to manage access to computers, the intranet, and applications.

- **Least privilege strategy**: ensure everyone only gets the access needed to perform their job, minimizing security
  risks.

- **Admin & User groups**: each tool has distinct admin and user groups, with admins managing settings and users having
  role-specific access.

- **Rights group segregation**: keep rights groups for each tool separate, avoiding overlap to maintain clear boundaries
  and preventing cross-tool access issues.

- **Group management**: any changes to group permissions must be approved by the appointed group manager, ensuring
  careful review and control.

- **Regular revision of groups**: regular review and update of the group permissions to ensure they remain appropriate
  and secure.

## References

- [1] [System specification](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/System_Specification.pdf).

- [2] [Swiss Post Voting System architecture document](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/System/SwissPost_Voting_System_architecture_document.pdf).

- [3] [GitLab Swiss Post e-voting](https://gitlab.com/swisspost-evoting).

- [4] [GitLab e-voting master branch](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/commits/master).

- [5] [GitLab e-voting develop branch](https://gitlab.com/swisspost-evoting/e-voting/e-voting/-/commits/develop).

- [6] [Security Whitepaper of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Product/Security%20Whitepaper%20of%20the%20Swiss%20Post%20Voting%20System.md).

- [7] [sieber&partners](https://www.sieberpartners.com/).

- [8] [GitLab audit reports](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/tree/master/Reports).

- [9] [Crypto Primitives specification](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives/-/blob/master/Crypto-Primitives-Specification.pdf).

- [10] [Crypto Primitives README](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives/-/blob/master/README.md).

- [11] [Federal Chancellery Ordinance on Electronic Voting](https://www.fedlex.admin.ch/eli/cc/2022/336/en).

- [12] [Test Concept of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Testing/Test%20Concept%20of%20the%20Swiss%20Post%20Voting%20System.md).

- [13] [Trusted Build of the Swiss Post Voting System](https://gitlab.com/swisspost-evoting/e-voting/e-voting-documentation/-/blob/master/Trusted-Build/Trusted%20Build%20of%20the%20Swiss%20Post%20Voting%20System.md).

- [14] [Reproducible Builds](https://reproducible-builds.org/).

- [15] [Crypto Primitives hash-wasm](https://gitlab.com/swisspost-evoting/crypto-primitives/crypto-primitives-ts/-/blob/master/vendor/ev-argon2-wasm/README.md).
