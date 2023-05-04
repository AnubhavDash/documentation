---
layout: article
title: Technical specifications of the main components of the e-voting system
author: © 2023 Swiss Post Ltd.
date: "2023-04-19"

toc-own-page: true
titlepage: true
titlepage-rule-color: "ffcc00"
titlepage-text-color: "ffffff"
footer-left: "Swiss Post"
titlepage-background: ".gitlab/media/swisspostbackground.png"
...

# Technical specifications of the main components of the e-voting system

This detailed list specifies all software and hardware components for the e-voting system. 
This list does not include security software components that are subject to constant updating and are part of the operating system used. 
Only components of the e-voting production environment are listed. 

**NOTE: Components that are subject to regular version updates are reffered to as dynamic software and hardware.**

## Software and Hardware components - Control Components Server

| Hardware                  | OS         | Version                                             | Dynamic | 
|---------------------------|------------|-----------------------------------------------------|---------|
| ProLiant BL460c Gen10     | Redhat     | 8.7                                                 | No      |
| ProLiant BL460c Gen10     | Debian     | 11.6                                                | No      |
| ProLiant BL460c Gen10     | Ubuntu     | 20.04                                              | No      |
| ProLiant DL385 Gen10      | Windows    | BASIS Server (Windows Server 2019 Standard Edition) | No      |

| Software                               | Version    | Dynamic |
|----------------------------------------|------------|---------|
| Windows jdk                            | 17.0.5+8   | Yes     |
| Windows NSSM                           | 2.24       | Yes     |
| Windows Splunk UniversalForwarder      | 7.3        | Yes     |
| Windows Flyway                         | 8.0        | Yes     |

## Software and Hardware components - Database Server

| Hardware                  | OS        | Version                                                    | Dynamic |
|---------------------------|-----------|------------------------------------------------------------|---------|
| cisco UCS C240 M6         | RedHat    | 8.7                                                        | No      |
| cisco UCS C240 M6         | Windows   | BASIS Server (Windows Server 2019 R2 Standard x64 Edition) | No      |

| Software                  | Version    | Dynamic |
|---------------------------|------------|---------|
| Oracle Enterprise         | 19.18      | Yes     |

## Software and Hardware components - Reverse Proxy Server

| Hardware                | OS      | Version | Dynamic |
|-------------------------|---------|---------|-----------|
| ProLiant BL460c Gen9    | RedHat  | 7.9     | No        |

| Software               | Version | Dynamic |
|------------------------|---------|---------|
| SE Linux               | 2.5     | Yes     |
| SE Linux Policy        | 3.13    | Yes     |
| SE Linux Util          | 2.5     | Yes     |
| Google Auth            | 1.01    | Yes     |
| Apache                 | 2.4     | Yes     |
| OpenSSL                | 1.1     | Yes     |
| ModSecurity            | 2.9     | Yes     |

## Software and Hardware components - K8S Kubernetes Cluster

| Hardware                                          | OS      | Version   | Dynamic    |
|---------------------------------------------------|---------|-----------|------------|
| Virtual Machine                                   | RedHat  | 8.7       | No         |

| Software                                          | Version         | Dynamic |
|---------------------------------------------------|-----------------|---------|
| Kubernetes                                        | 1.20            | Yes     |
| Rancher                                           | 2.6             | Yes     |
| Google Auth                                       | latest          | Yes     |
| Collector for Kubernetes                          | 5.16            | Yes     |
| Helm                                              | 3.7             | Yes     |
| Docker                                            | 20.10           | Yes     |
| HAProxy                                           | HAProxyTech 1.7 | Yes     |
| Grafana                                           | 7.1             | Yes     |
| Prometheus                                        | 2.18            | Yes     |

## Software components of the e-voting software

| Software components of the e-voting software            | Version | Dynamic    |
|---------------------------------------------------------|---------|------------|
| Apache Tomcat                                           | 8.5.85  | Yes        |
| TomEE                                                   | 8.0.14  | Yes        |
| jdk                                                     | 17.0.5+8| Yes        |
| Apache HTTPD                                            | 2.4.55  | Yes        |
| RabbitMQ Message Broker                                 | 3.8     | Yes        |

**Note: The libraries used (from Maven Central) to create the e-voting software components are part of the publication and are not listed separately here.**

## Software & Scripts - Trusted Build and Deployment

| Software                     | Version    | Dynamic    |
|------------------------------|------------|------------|
| Jenkins                      | 2.338      | Yes        |
| Jenkins Plugins              | diverse    | Yes        |
| docker:dind                  | latest     | Yes        |
| jdk                          | 17.0.5+8   | Yes        |

**Note: The Jenkins plugin list is part of the publication and is not listed separately here.**

| Scripte                                 | Version    | Dynamic    |
|-----------------------------------------|------------|------------|
| dis-tb.groovy                           | latest     | Yes        |
| dis-tb-build-linux-base.Dockerfile      | latest     | Yes        |
| dis-tb-build.sh                         | latest     | Yes        |
| dis-tb-copy-artefacts.sh                | latest     | Yes        |
| evoting-tb.groovy                       | latest     | Yes        |
| evoting-tb-build-linux-base.Dockerfile  | latest     | Yes        |
| evoting-tb-build.sh                     | latest     | Yes        |
| evoting-tb-copy-artefacts.sh            | latest     | Yes        |
| verifier-tb.groovy                      | latest     | Yes        | 
| verifier-tb-build-linux-base.Dockerfile | latest     | Yes        |
| verifier-tb-build.sh                    | latest     | Yes        |
| verifier-tb-copy-artefacts.sh           | latest     | Yes        |
	