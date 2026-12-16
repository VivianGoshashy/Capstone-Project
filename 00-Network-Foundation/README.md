# Phase 1: Network Foundation

> **Supporting context.** This phase built the network that the identity layer sits on. The headline work of this repository is Identity & Access Management: start at the [main README](../README.md).

## Executive Summary
Phase 1 of Project Chimera established the foundational network infrastructure for Chimera Capital Partners, a global quantitative trading firm. The objective was to build a resilient, segmented, and self-healing Wide Area Network (WAN) backbone capable of connecting 9 global offices while ensuring zero downtime for mission-critical trading operations. 

This phase was designed to support the entire lifecycle of the company’s digital infrastructure, serving as the foundation for the identity layer built in the phases that follow. The VLANs defined here map directly to the identity groups in [01-Identity-Foundation](../01-Identity-Foundation/README.md).

---

## Business Context
A financial firm cannot afford downtime. If a trading link goes down, the company loses millions of dollars per second. Phase 1 establishes the “Highway System” that ensures trading data flows without interruption, even if a major link fails. The foundation is built to be scalable, secure, and highly available.

---

## Company Overview
| Attribute | Detail |
| :--- | :--- |
| **Name** | Chimera Capital Partners |
| **Founded** | 2006 |
| **Headquarters** | New York, Financial District (85 Broad Street, 20th Floor) |
| **Industry** | Quantitative Trading / Hedge Fund |
| **AUM** | $50+ Billion |
| **Employees** | 1,200+ globally (the identity lab models 50 representative employees) |
| **Core Business** | High-Frequency Trading, Algorithmic Strategies, Market Making, Statistical Arbitrage |
| **Global Offices** | NYC, Seattle, Chicago, London, Zurich, Singapore, Hong Kong, Sao Paulo, Johannesburg |

---

## Technical Deliverables

### 1. Topology Design
- **Architecture:** Hub-and-Spoke  
- **Core:** HQ Router (ISR4331) in New York  
- **Hubs:** Chicago, London, Singapore, Johannesburg  
- **Leaves:** Seattle, São Paulo, Zurich, Hong Kong  
- **Edge:** ASA 5505 Firewall, ISP Router, Internet Cloud  

### 2. Hardware & Device Deployment
| Device | Model | Role |
| :--- | :--- | :--- |
| HQ Router | ISR4331 | Core Routing, LAN Gateway, OSPF Backbone |
| Chicago Router | 1941 | Regional Hub, Connects to Seattle & São Paulo |
| London Router | 1941 | Regional Hub, Connects to Zurich |
| Singapore Router | 1941 | Regional Hub, Connects to Hong Kong |
| Johannesburg Router | 1941 | Regional Hub |
| Seattle Router | 1941 | Leaf Router |
| São Paulo Router | 1941 | Leaf Router |
| Zurich Router | 1941 | Leaf Router |
| Hong Kong Router | 1941 | Leaf Router |
| HQ-Core-Switch | Layer 3 Switch | Routing between VLANs, LAN Gateway |
| Management-Switch | Layer 2 Switch | Hosts AD-DC1, AD-DC2, File Server |
| Trading-Switch | Layer 2 Switch | Hosts Trading Desktops |
| Corporate-Switch | Layer 2 Switch | Hosts Corporate Desktops |
| Security-Switch | Layer 2 Switch | Hosts SIEM, EDR, Scanner, IR Servers |
| ASA 5505 Firewall | Firewall | Edge Security, NAT, Access Control |

### 3. Routing (OSPF Area 0)
- **Protocol:** OSPF (Open Shortest Path First)  
- **Key Features:** Dynamic route redistribution, fast convergence, automatic failover  
- **Neighbors:** All 4 regional hubs established FULL adjacency with HQ  
- **Routing Table:** Complete OSPF routes from São Paulo to Hong Kong, HQ LAN, and all remote branches

### 4. IP Addressing (Hierarchical)
- **WAN Links:** /30 subnets (e.g., 10.10.1.0/30) for point-to-point efficiency  
- **HQ LAN:** 192.168.100.0/24 (VLAN 10 – Management)

### 5. VLAN Segmentation
| VLAN ID | VLAN Name | Purpose | Network Address |
| :--- | :--- | :--- | :--- |
| 10 | Management | Core Infrastructure & Servers | 192.168.100.0/24 |
| 20 | Trading | Trading Applications | 192.168.20.0/24 |
| 30 | Corporate | General End-User Devices | 192.168.30.0/24 |
| 40 | Security | Security Tools & Monitoring | 192.168.40.0/24 |
| 99 | Native | Infrastructure Trunking | N/A |

### 6. Edge Security
- **ASA 5505 Firewall:** Configured with Inside (Security Level 100) and Outside (Security Level 0).  
- **ISP Router:** Simulated Internet Service Provider edge, enabling NAT and internet access.  
- **Internet Cloud:** Simulates the public internet and ensures return traffic routing.

---

## IP Addressing Scheme

### WAN Serial Links (/30)
| Link | Hub Router (`.1`) | Leaf Router (`.2`) | Subnet |
| :--- | :--- | :--- | :--- |
| HQ ➔ Chicago | 10.10.3.1 | 10.10.3.2 | 10.10.3.0/30 |
| HQ ➔ London | 10.10.1.1 | 10.10.1.2 | 10.10.1.0/30 |
| HQ ➔ Singapore | 10.10.2.1 | 10.10.2.2 | 10.10.2.0/30 |
| HQ ➔ Johannesburg | 10.10.4.1 | 10.10.4.2 | 10.10.4.0/30 |
| London ➔ Zurich | 10.10.5.1 | 10.10.5.2 | 10.10.5.0/30 |
| Singapore ➔ Hong Kong | 10.10.6.1 | 10.10.6.2 | 10.10.6.0/30 |
| Chicago ➔ Seattle | 10.10.7.1 | 10.10.7.2 | 10.10.7.0/30 |
| Chicago ➔ São Paulo | 10.10.8.1 | 10.10.8.2 | 10.10.8.0/30 |

### HQ LAN (VLAN 10 – Management)
| Device | IP Address | Subnet Mask | Default Gateway |
| :--- | :--- | :--- | :--- |
| HQ Router | 192.168.100.1 | 255.255.255.0 | N/A |
| HQ-Core-Switch | 192.168.100.2 | 255.255.255.0 | 192.168.100.1 |
| AD-DC1 | 192.168.100.20 | 255.255.255.0 | 192.168.100.1 |
| AD-DC2 | 192.168.100.30 | 255.255.255.0 | 192.168.100.1 |
| File Server | 192.168.100.40 | 255.255.255.0 | 192.168.100.1 |

### End-Device IPs (Static)
| Device | IP Address | Subnet Mask | Default Gateway | VLAN |
| :--- | :--- | :--- | :--- | :--- |
| Legal-Desktop | 192.168.100.190 | 255.255.255.0 | 192.168.100.1 | Corporate |
| Trading-Desktop-1 | 192.168.100.100 | 255.255.255.0 | 192.168.100.1 | Trading |
| Trading-Desktop-2 | 192.168.100.110 | 255.255.255.0 | 192.168.100.1 | Trading |
| Trading-Desktop-3 | 192.168.100.120 | 255.255.255.0 | 192.168.100.1 | Trading |
| SIEM-Server | 192.168.100.200 | 255.255.255.0 | 192.168.100.1 | Security |
| EDR-Server | 192.168.100.201 | 255.255.255.0 | 192.168.100.1 | Security |

---

## Architecture & Design Decisions

### Layer 2 vs. Layer 3
- **Departmental Switches (Management, Trading, Corporate, Security):** Configured as **Layer 2 Access Switches**. They forward frames based on MAC addresses and do not have IP addresses assigned to their VLAN interfaces. Their VLAN 1 is administratively down to prevent unauthorized access.
- **HQ-Core-Switch:** Configured as a **Layer 3 Switch** with an SVI (Switch Virtual Interface) on VLAN 10 (192.168.100.2). It routes traffic between VLANs and acts as the gateway for the LAN.

### VLAN 1 Disabled
VLAN 1 is the default VLAN on all Cisco switches. Leaving it active is a massive security vulnerability. All VLAN 1 interfaces were intentionally shut down and left unassigned to prevent unauthorized lateral movement and bypassing of segmentation.

### Trunking
Trunk ports are configured between the HQ-Core-Switch and Departmental Switches using **802.1Q encapsulation** and **VLAN tagging** to allow multiple VLANs to traverse a single physical link.

### OSPF Wildcard Masks
OSPF uses wildcard masks instead of subnet masks. For a /30 point-to-point link, the wildcard mask is `0.0.0.3`. This allows OSPF to advertise the entire subnet with a single command, ensuring both ends of the serial link are included.

---

## Challenges Encountered & Solutions

| Challenge | Issue Description | Solution Implemented |
| :--- | :--- | :--- |
| **Physical Wiring Mismatch** | Serial cables were plugged into wrong ports, causing OSPF failure. | Mapped physical connections to logical IPs. |
| **OSPF Convergence Issues** | Duplicate IPs and stale Router IDs blocked neighbor formation. | Manually reset Router IDs and flushed OSPF processes. |
| **"Internet Protocol Processing Disabled"** | Broken sub-interface blocked IP processing on HQ Router. | Deleted the invalid interface via GUI and placed IP directly on physical port. |
| **Native VLAN Mismatch** | Switch misalignment caused STP to block ports. | Reconfigured both switches as Access Ports on VLAN 10. |
| **Configuration Loss** | Router reloaded and lost configurations. | Restored all configs and implemented `write memory` protocol. |
| **Duplicate IP Conflict** | São Paulo was configured with Seattle's IP. | Corrected IP and manually set new OSPF Router ID. |
| **Sub-Interface Naming Error** | IP address embedded in interface name during configuration. | Deleted the corrupted interface via GUI and reconfigured clean sub-interfaces. |
| **Subnet Overlap Error** | VLAN 20 assigned same IP network as VLAN 10, causing router rejection. | Migrated VLAN 20 to separate subnet (192.168.20.0/24) with its own gateway (192.168.20.1). |
| **Flat Network Design Issue** | All VLANs sharing same subnet prevented proper routing from São Paulo. | Separated VLANs into unique subnets, preventing router rejection and enabling proper inter-VLAN routing. |

---

## Final Validation & Testing

### OSPF Neighbor Table (HQ Router)
| Neighbor ID | State | Interface | Description |
| :--- | :--- | :--- | :--- |
| 10.10.3.2 | FULL/ - | Serial0/1/0 | Chicago (Regional Hub) |
| 10.10.1.2 | FULL/ - | Serial0/1/1 | London (Regional Hub) |
| 10.10.2.2 | FULL/ - | Serial0/2/0 | Singapore (Regional Hub) |
| 10.10.4.2 | FULL/ - | Serial0/2/1 | Johannesburg (Regional Hub) |

### End-to-End Connectivity Tests
- **São Paulo ➔ Hong Kong:** 100% Success (5/5 pings). Path: São Paulo ➔ Chicago ➔ HQ ➔ Singapore ➔ Hong Kong
- **São Paulo ➔ HQ LAN (192.168.100.1):** 100% Success (5/5 pings)
- **São Paulo ➔ Zurich:** 100% Success (5/5 pings)
- **São Paulo ➔ Seattle:** 100% Success (5/5 pings)
- **AD-DC1 ➔ HQ Router (192.168.100.1):** 100% Success (5/5 pings)
- **AD-DC1 ➔ Hong Kong (10.10.6.2):** 100% Success (5/5 pings)
- **AD-DC1 ➔ Johannesburg (10.10.4.2):** 100% Success (5/5 pings)

---

## Tools Used
- Cisco Packet Tracer  
- Serial DCE/DTE  
- OSPF  
- VLANs  
- ASA Firewall  
- Subnetting & IP Addressing  
- Command Line Interface (CLI)  
- Troubleshooting & Root Cause Analysis  

---

## How to Use This Phase (For Recruiters & Reviewers)
1. Open the **`Project-Chimera-Phase-1.pkt`** file in Cisco Packet Tracer.
2. Review the **configuration files** for each router and switch.
3. Check the **IP Addressing Tables** to understand the hierarchical architecture.
4. Review the **Challenges & Solutions** table to see how real-world problems were resolved.
5. Perform **end-to-end validation** by running `show ip route` and `ping` commands.

---

