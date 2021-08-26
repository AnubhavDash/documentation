# Ways to submit

> Before you contribute, we ask you to read and comply with our [Code of Conduct](CONTRIBUTING.md).

You can hand in your contribution on two distinct channels.  
Ultimately all contributions will be published as GitLab issues.

1. Directly on our [GitLab projects](https://gitlab.com/swisspost-evoting)

- For findings that are not subject to potential rewards, according to the Bug Bounty programme
- Or if you wish to contribute without monetary reward
- Any other type of submissions like improvements or questions.

2. [E-voting Bug Bounty programm](https://yeswehack.com)

- For findings that are potentially rewarded according to the Bug Bounty programme.

---
  
## Submit **findings** on GitLab

If your contribution does not qualify for rewards or decide to contribute without a reward, leverage GitLab to contribute.

Create a new issue under any of our projects and select the **`Security and Bug`** template from the dropdown.  
As an alternative to GitLab, you can also leverage this [online form](https://evoting-community.post.ch/en/findings/reporting-a-finding) to submit a finding.

_Reminder: If you wish to report a potentially rewarded finding, please report under [Bug Bounty Swiss Post – E-voting]._

## Scope of findings

You can analyse our artefacts by completing

- a static test of documentation and source code.
- dynamically testing a self-deployed and running instance of our system

_**Note:** Internet tests will be made available under the bug bounty programme solely._

### Content of findings

We expect a finding to include:

- a basic description of the issue
- a classification of the criticality of the issues (see below)
- a list of affected code, document and their precise location in the GitLab repository
- a reproduction guide for the issue
- accompanying evidence (e.g. screenshots, videos, proof of concept code, dumps, etc.) if possible
- contact information for clarifications (recommended).

### Severity of findings

Please use this scheme to assess the severity of your findings, when you report via GitLab and the online form.

**Critical**  
The exploitation of the finding compromises the application, the system or the voting process severely.  
The exploitation is straightforward to set up. [Important note](#Important-note)

**High**  
The exploitation of the finding could potentially compromise the application, the system or the voting process.  
The exploitation is hard to set up. [Important note](#Important-note)
  
**Medium**
The exploitation of the finding provides limited non-critical access.  
The exploitation of the finding requires the attacker to have privileges, to social engineer or reside in a local network.  
The exploitation is very difficult to set up.  

**Low**  
The exploitation of the finding has very little impact on the application, the system or the voting process.  
The exploitation of the finding requires the attacker to have physical access to the system, or voting materials.  
Findings that have no direct impact on the application, system or voting process also fall into this category. (e.g. typos in the GitLab Markdowns or in documents.  

### Important note

If your finding is of critical or high severity, we ask you to give us up to 90 days to verify and fix the finding, before publication.  
Therefore we ask you to fill them in as **confidential**, by ticking the checkbox "confidential".  
So that we can coordinate its publication according to the coordinated vulnerability disclosure.  

## Submit **improvements** on GitLab

Submit an improvement on GitLab by creating a [new issue](https://gitlab.com/groups/swisspost-evoting/-/issues), and selecting the **`Improvements`** template from the dropdown.  
  
## Submit **questions** on GitLab

Submit a question on GitLab by creating a [new issue](https://gitlab.com/groups/swisspost-evoting/-/issues), and selecting the **`Questions`** template from the dropdown.  
  
## Anonymity and confidentiality of your contributions

**Anonymity**
On GitLab, you have the choice to work under a nickname and not disclose your personal information.  

**Confidentiality**
With regards to the confidentiality of your contribution, you are free to set a report as confidential with a checkbox below each report-option, so that your findings is only shared with the Swiss Post initially. Yet remember our aim is to ultimately disclose all findings to the public, so we will get in touch with you to see how we could make your contribution public.

## Additional information & support

If you have any other unanswered questions or just want to find out more about how to contribute on Gitlab, please visit
[GitLab Docs](https://docs.gitlab.com/ee/user/project/issues/)

Find answers to frequently asked questions about the community programme, definition of terms and more on our
[community website](https://evoting-community.post.ch/en/).

If you have additional questions or require help, please do not hesitate to [contact us](https://evoting-community.post.ch/en/help-and-contact/support#contact). Our specialists will be pleased to answer your questions regarding cryptography, security, documentation, the Code of Conduct or any other subject relating to Swiss Post’s e-voting system.
