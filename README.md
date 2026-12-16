# Project Chimera — IAM Portfolio

**Current focus: Identity & Access Management in Microsoft Entra ID.**

This repository documents a security engineering capstone for **Chimera Capital Partners**, a simulated quantitative trading firm with 50 employees in nine offices: New York (HQ), Chicago, Seattle, São Paulo, London, Zurich, Johannesburg, Singapore and Hong Kong.

The headline work is the **identity layer**: who can sign in, what each person can reach, and when that access ends. It covers dynamic groups, Conditional Access, break-glass accounts, joiner/mover/leaver workflows, Privileged Identity Management, access reviews, access packages, Identity Protection and Microsoft Graph automation.

The **network foundation** (Phase 1) is included as supporting context: the identity groups map directly to its offices and network segments.

### → [Start here: Identity Foundation](01-Identity-Foundation/README.md)

![Project Chimera](docs/cover_graphic.png)

---

## Repository map

| Folder | What it covers | Status |
| --- | --- | --- |
| [**01-Identity-Foundation**](01-Identity-Foundation/README.md) | Directory, groups, authentication methods, Conditional Access, break-glass accounts, joiner/mover/leaver | ✅ Complete |
| [**02-Privileged-Access-and-Governance**](02-Privileged-Access-and-Governance/README.md) | PIM, administrative units, access reviews, access packages, Identity Protection, trial close-out | ✅ Complete |
| [**findings.md**](findings.md) | Six findings from testing, with risk and remediation | ✅ |
| [**docs/**](docs/) | Full IAM report (PDF) | ✅ |
| [00-Network-Foundation](00-Network-Foundation/README.md) | *Supporting context:* 9-office WAN, OSPF, VLANs, edge firewall (Cisco Packet Tracer) | ✅ Complete |

---

## At a glance

| Area | Result |
| --- | --- |
| Directory | 50 users, 9 offices, 8 departments; bulk-loaded, then corrected with a Microsoft Graph PowerShell script |
| Groups | 18 security groups, 12 dynamic (rule-based) |
| Authentication | Passkeys, Authenticator and Temporary Access Pass on; SMS and voice off |
| Conditional Access | 7 policies, tested with What If and real sign-ins |
| Emergency access | 2 break-glass accounts excluded from every policy |
| Privileged access | 3 admin roles eligible through PIM, not permanent; Global Admin needs MFA, ticket, justification and approval, max 2 hours |
| Delegation | London helpdesk can reset London passwords only (administrative units) |
| Lifecycle | Joiner with Temporary Access Pass · mover's access changed in 23 seconds · leaver blocked and license reclaimed |
| Governance | Access review (5 kept, 1 removed) and self-service access package with 30-day expiry |
| Identity Protection | Compromised user forced to change password at next sign-in, then cleared |

---

## How the layers connect

Phase 1 built the network: VLANs that separate management, trading, corporate and security traffic. The identity layer decides who is allowed onto each of them.

| Network segment (Phase 1) | Identity groups |
| --- | --- |
| VLAN 10 Management | SG-IT-Security, admin roles through PIM |
| VLAN 20 Trading | SG-Trading, SG-Research |
| VLAN 30 Corporate | SG-Executive, SG-Finance, SG-HR, SG-Corporate, SG-Contractors |
| VLAN 40 Security | SG-IT-Security |

Every office also has its own dynamic group (SG-Office-NewYork, SG-Office-London and so on).

---

## Read the story

- **Phase 1, the network:** [The Great Postal Service of Wall Street](https://medium.com/@viviangoshashy/the-great-postal-service-of-wall-street-building-project-chimera-phase-1-09a7b23387a4)
- **Phase 2, the identity layer:** [The Keys to Wall Street](https://medium.com/@viviangoshashy/the-keys-to-wall-street-building-the-identity-layer-for-project-chimera-phase-2-4e0dd0f7dc61)

---

## Roadmap

| Next | Focus |
| --- | --- |
| Automation | Python and Microsoft Graph with certificate authentication: stale-account finder, lifecycle scripts |
| Hybrid identity | On-premises Active Directory connected with Entra Cloud Sync |
| Single sign-on | Enterprise apps with SAML |

> The P2 trial has ended. The tenant is dormant on Entra ID Free with Security Defaults turned on. All screenshots and the report were captured before the trial expired.
> 
A cryptography track (classical and post-quantum algorithms, crypto-agility) is a possible future extension and is not part of the current work.

---

## Skills demonstrated

Microsoft Entra ID · Conditional Access · Privileged Identity Management · Identity Governance · Identity Protection · Administrative units · Microsoft Graph API · PowerShell · Audit and sign-in log analysis · Least privilege · Zero trust · Networking fundamentals (OSPF, VLANs, firewalls)

Aligned with **SC-300: Microsoft Identity and Access Administrator**.

## Note on data

All people and the company are fictional. No passwords, log exports or tenant identifiers are published. Screenshots that showed temporary credentials or IP addresses are blurred.

---

**Vivian Goshashy** · CompTIA Security+ · Cybersecurity, Bellevue College
[viviangoshashy.com](https://viviangoshashy.com) · [Medium](https://medium.com/@viviangoshashy) · [GitHub](https://github.com/VivianGoshashy)
