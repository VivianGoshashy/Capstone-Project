# Phase 1: Networking Foundation

## Objective  
Build a resilient, segmented, and self-healing global WAN backbone to connect 9 global offices and support enterprise services.

## Business Context
A financial firm cannot afford downtime. Phase 1 establishes the “Highway System” that ensures trading data flows without interruption, even if a major link fails. This foundation is the bedrock for all future phases (Virtualization, System Hardening, Cryptographic Engineering).

---

## Technical Deliverables

### 1. Topology Design
- **Architecture:** Hub-and-Spoke  
- **Core:** HQ Router (ISR4331) in New York  
- **Hubs:** Chicago, London, Singapore, Johannesburg  
- **Leaves:** Seattle, San Paulo, Zurich, Hong Kong  
- **Edge:** ASA 5505 Firewall, ISP Router, Internet Cloud  

### 2. Routing (OSPF Area 0)
- **Protocol:** OSPF (Open Shortest Path First)  
- **Key Features:** Dynamic route redistribution, fast convergence, automatic failover  
- **Neighbors:** All 4 regional hubs established FULL adjacency with HQ  

### 3. IP Addressing (Hierarchical)
- **WAN Links:** /30 subnets (e.g., 10.10.1.0/30) for point-to-point efficiency  
- **HQ LAN:** 192.168.100.0/24 (VLAN 10 – Management)  

### 4. VLAN Segmentation
- **VLAN 10 (Management):** 192.168.100.0/24  
- **VLAN 20 (Trading):** 192.168.20.0/24  
- **VLAN 30 (Corporate):** 192.168.30.0/24  
- **VLAN 40 (Security):** 192.168.40.0/24  
- **Native VLAN:** 99 (for trunking)  

### 5. Device Configuration
- **Hardware:** Cisco ISR4331, 1941 Series, ASA 5505, HQ-Core-Switch  
- **Switch Ports:** Trunk and Access ports configured for inter-VLAN routing  
- **Firewall:** ASA 5505 with Inside (Security Level 100) and Outside (Security Level 0)  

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
| Chicago ➔ San Paulo | 10.10.8.1 | 10.10.8.2 | 10.10.8.0/30 |

### HQ LAN (VLAN 10 – Management)
| Device | IP Address | Subnet Mask | Default Gateway |
| :--- | :--- | :--- | :--- |
| HQ Router | 192.168.100.1 | 255.255.255.0 | N/A |
| HQ-Core-Switch | 192.168.100.2 | 255.255.255.0 | 192.168.100.1 |
| AD-DC1 | 192.168.100.20 | 255.255.255.0 | 192.168.100.1 |
| AD-DC2 | 192.168.100.30 | 255.255.255.0 | 192.168.100.1 |
| File Server | 192.168.100.40 | 255.255.255.0 | 192.168.100.1 |

### VLAN Architecture
| VLAN ID | VLAN Name | Purpose | Network Address |
| :--- | :--- | :--- | :--- |
| 10 | Management | Core Infrastructure & Servers | 192.168.100.0/24 |
| 20 | Trading | Trading Applications | 192.168.20.0/24 |
| 30 | Corporate | General End-User Devices | 192.168.30.0/24 |
| 40 | Security | Security Tools & Monitoring | 192.168.40.0/24 |

---

## Challenges Encountered & Solutions

| Challenge | Issue Description | Solution Implemented |
| :--- | :--- | :--- |
| **Physical Wiring Mismatch** | Serial cables were plugged into wrong ports, causing OSPF failure. | Mapped physical connections to logical IPs. |
| **OSPF Convergence Issues** | Duplicate IPs and stale Router IDs blocked neighbor formation. | Manually reset Router IDs and flushed OSPF processes. |
| **"Internet Protocol Processing Disabled"** | Broken sub-interface blocked IP processing. | Deleted via GUI and placed IP on physical port. |
| **Native VLAN Mismatch** | Switch misalignment caused STP to block ports. | Reconfigured both switches as Access Ports on VLAN 10. |
| **Configuration Loss** | Router reloaded and lost configurations. | Restored all configs and implemented `write memory` protocol. |

---

## Success Metrics
- **100% OSPF Adjacency:** All 4 regional hubs in FULL state.  
- **End-to-End Ping:** San Paulo ➔ Hong Kong & San Paulo ➔ HQ LAN.  
- **Zero Critical Downtime** during final validation.  

---

## Tools Used
- Cisco Packet Tracer  
- Serial DCE/DTE  
- OSPF  
- VLANs  
- ASA Firewall  

---

