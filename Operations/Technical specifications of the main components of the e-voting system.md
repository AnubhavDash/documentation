---
layout: article  
title: Technical specifications of the main components of the e-voting system  
author: © 2026 Swiss Post Ltd.  
date: "2026-02-10"  

toc-own-page: true  
titlepage: true  
titlepage-rule-color: "ffcc00"  
titlepage-text-color: "ffffff"  
footer-left: "Swiss Post"  
titlepage-background: ".gitlab/media/swisspostbackground.png"  
...

# Technical Specifications of the Main Components of the E-Voting System

This detailed list specifies all software and hardware components for the e-voting system.  
This list does not include security software components that are subject to constant updating and are part of the operating system used.  
Only components of the e-voting production environment are listed.  
Unless a version update fixes a critical vulnerability, we update OS versions in regular maintenance windows between election events.

**NOTE: Components that are subject to regular version updates are referred to as dynamic software and hardware.**

## Software and Hardware Components – Control Components Server

| Hardware (Processor)      | OS      | Version              | Dynamic |
| ------------------------- | ------- | -------------------- | ------- |
| Cisco UCS C240 M7 (Intel) | Redhat  | RHEL 9.7             | No      |
| Cisco UCS C245 M8 (AMD)   | Debian  | 13.3                 | No      |
| Cisco UCS C245 M8 (AMD)   | Ubuntu  | 24.04                | No      |
| Cisco UCS C240 M7 (Intel) | Windows | Server 2022 Standard | No      |

## Software and Hardware Components – Reverse Proxy Server

| Hardware (Processor)      | OS          | Version                      | Dynamic |
|---------------------------|-------------|------------------------------|---------|
| Cisco UCS B200 M6 (Intel) | RedHat      | RHEL 9.7                     | No      |

| Software                           | Version | Dynamic |
|------------------------------------|---------|---------|
| SE Linux                           | 2.9     | Yes     |
| Apache                             | 2.4.66  | Yes     |
| └ OpenSSL                          | 3.5.5   | Yes     |
| └ mod_qos                          | 11.76   | Yes     |
| ModSecurity                        | 2.9.12  | Yes     |

## Software and Hardware Components – Kubernetes Cluster

| Hardware                  | OS          | Version                      | Dynamic |
|---------------------------|-------------|------------------------------|---------|
| Virtual Machine           | RedHat      | RHEL 9.7                     | No      |

| Software                           | Version                      | Dynamic |
|------------------------------------|------------------------------|---------|
| Kubernetes                         | 1.32                         | Yes     |
| Rancher                            | 2.11                         | Yes     |
| Docker Engine                      | 28.5                         | Yes     |
| HAProxy-Ingress-Controller         | 1.44 (HAProxy 3.1)           | Yes     |

## Software Components of the E-Voting Software

| Software                           | Version | Dynamic |
|------------------------------------|---------|---------|
| Adoptium Temurin OpenJDK JRE       | 21.0.9  | Yes     |
| Apache HTTPD                       | 2.4.66  | Yes     |
| Apache ActiveMQ Artemis            | 2.44.0  | Yes     |
| PostgreSQL                         | 17.6    | Yes     |

**Note: The libraries used (from Maven Central) to create the e-voting software components are part of the publication and are not listed separately here.**
 
