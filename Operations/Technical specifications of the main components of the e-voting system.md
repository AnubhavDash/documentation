---
layout: article
title: Technical specifications of the main components of the e-voting system
author: © 2023 Swiss Post Ltd.
date: "2023-06-15"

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
Unless a version update fixes a critical vulnerability, we update OS versions in regular maintenance windows between election events.

**NOTE: Components that are subject to regular version updates are referred to as dynamic software and hardware.**

## Software and Hardware components - Control Components Server

| Hardware                  | OS         | Version                                             | Dynamic | 
|---------------------------|------------|-----------------------------------------------------|---------|
| ProLiant BL460c Gen10     | Redhat     | 8.8                                                 | No      |
| ProLiant BL460c Gen10     | Debian     | 11.7                                                | No      |
| ProLiant BL460c Gen10     | Ubuntu     | 20.04                                               | No      |
| ProLiant DL385 Gen10      | Windows    | BASIS Server (Windows Server 2019 Standard Edition) | No      |

| Software                               | Version    | Dynamic |
|----------------------------------------|------------|---------|
| Adoptium OpenJDK Temurium JRE          | 17.0.9     | Yes     |

## Software and Hardware components - Database Server

| Hardware                  | OS          | Version                                                    | Dynamic |
|---------------------------|-------------|------------------------------------------------------------|---------|
| Cisco UCS C240 M6         | RedHat      | 8.8                                                        | No      |
| Cisco UCS C240 M6         | Windows     | BASIS Server (Windows Server 2019 R2 Standard x64 Edition) | No      |
| ODA X8-2S                 | Proprietary | -                                                          | No      |

| Software                  | Version    | Dynamic |
|---------------------------|------------|---------|
| Oracle Enterprise         | 19.20      | Yes     |

## Software and Hardware components - Reverse Proxy Server

| Hardware                | OS      | Version | Dynamic |
|-------------------------|---------|---------|-----------|
| ProLiant BL460c Gen10   | RedHat  | 8.8     | No        |

| Software               | Version | Dynamic |
|------------------------|---------|---------|
| SE Linux               | 2.5     | Yes     |
| Apache                 | 2.4.58  | Yes     |
| OpenSSL                | 3.0.9   | Yes     |
| ModSecurity            | 2.9.7   | Yes     |

## Software and Hardware components - K8S Kubernetes Cluster

| Hardware                                          | OS      | Version   | Dynamic    |
|---------------------------------------------------|---------|-----------|------------|
| Virtual Machine                                   | RedHat  | 8.8       | No         |

| Software                                          | Version          | Dynamic |
|---------------------------------------------------|------------------|---------|
| Kubernetes                                        | 1.26             | Yes     |
| Rancher                                           | 2.7              | Yes     |
| Docker                                            | 24.0.6           | Yes     |
| HAProxy                                           | HAProxyTech 1.10 | Yes     |

## Software components of the e-voting software

| Software components of the e-voting software            | Version | Dynamic    |
|---------------------------------------------------------|---------|------------|
| Adoptium OpenJDK Temurium JRE                           | 17.0.9  | Yes        |
| Apache HTTPD                                            | 2.4.58  | Yes        |
| RabbitMQ Message Broker                                 | 3.12.7  | Yes        |

**Note: The libraries used (from Maven Central) to create the e-voting software components are part of the publication and are not listed separately here.**
	