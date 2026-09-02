# Project Chimera: A 20-Year Security Evolution for a Global Quant Firm

## Project Overview
Project Chimera is a comprehensive, multi-phase Capstone Project demonstrating the full lifecycle of enterprise security architecture. The project is built from absolute scratch and simulates a real-world financial trading environment.

From deploying the physical network backbone to implementing post-quantum cryptography, this project bridges the gap between **IT Infrastructure**, **Virtualization**, **System Hardening**, and **Advanced Cryptographic Engineering**. 

**Project Duration:** 6 Months  
**Project Type:** Capstone / Portfolio  
**Focus Areas:** Networking, Virtualization, Security Hardening, Classical & Post-Quantum Cryptography, TLS, Threat Modeling

---

## The Company: Chimera Capital Partners

| Attribute | Detail |
| :--- | :--- |
| **Name** | Chimera Capital Partners |
| **Founded** | 2006 |
| **Headquarters** | New York, Financial District (85 Broad Street, 20th Floor) |
| **Industry** | Quantitative Trading / Hedge Fund |
| **AUM** | $50+ Billion |
| **Employees** | 1,200+ Globally |
| **Core Business** | High-Frequency Trading, Algorithmic Strategies, Market Making, Statistical Arbitrage |
| **Global Footprint** | 9 offices: NYC, Seattle, Chicago, London, Zurich, Singapore, Hong Kong, Sao Paulo, Johannesburg |

---

## The 20-Year Security Evolution
- **2006 (Startup):** 15 employees, $50M seed capital. Focus exclusively on trading performance.
- **2009 (The Breach):** A significant security incident reshapes the organization's security posture. This event catalyzes a complete overhaul of the firm's technology and security strategies.
- **2010-2015 (Hardening):** Investment in traditional IT infrastructure, perimeter defense, and regulatory compliance.
- **2016-2020 (Global Expansion):** Scale to 9 offices globally, implementing standardized security controls across all regions.
- **2020-2026 (Quantum Era):** Preparing for Y2Q (Years to Quantum) with crypto-agility, post-quantum cryptography, and a proactive migration roadmap.

---

## Project Phases

### ✅ Phase 1: Networking Foundation (Completed)
**Objective:** Build the resilient, segmented, and self-healing global WAN backbone required to host enterprise services.

**Key Deliverables:**
- **Topology:** Hub-and-Spoke architecture connecting 9 global offices.
- **Routing:** OSPF (Open Shortest Path First) Area 0 deployed for dynamic, self-healing routing.
- **VLAN Segmentation:** VLANs 10 (Management), 20 (Trading), 30 (Corporate), and 40 (Security).
- **IP Addressing:** Hierarchical IPv4 scheme using /30 subnets for WAN links and /24 subnets for LAN.
- **Hardware:** Cisco ISR4331, 1941 Series, ASA 5505 Firewall, HQ-Core-Switch.
- **Security:** ASA Firewall configured with Inside/Outside VLANs and security levels (100/0).

**Status:** ✅ **Complete**

---

### 🚧 Phase 2: Virtualization (In Progress)
**Objective:** Build an isolated, controlled digital environment to host the firm's critical infrastructure and trading algorithms.

**Key Deliverables:**
- **Hypervisor:** Oracle VirtualBox running on Ubuntu 24.04 LTS.
- **Networking:** NAT Network (10.0.2.0/24) and Internal Network for isolated VM communication.
- **Primary Domain Controller:** Windows Server 2022, IP 192.168.100.20/24, Domain: chimera.local, Roles: AD DS, DNS, DHCP, FSMO.
- **Secondary Domain Controller:** Windows Server 2022, IP 192.168.100.30/24, Roles: AD DS, DNS, Replication, Backup Authentication.
- **File Server:** Windows Server 2022, IP 192.168.100.40/24, Shares: TradingData, Algorithms, ClientData, HR, Finance, Public.
- **Windows 11 Client:** IP 192.168.100.50/24, Domain Joined, 15 Departmental Accounts.

**Status:** 🚧 **In Progress**

---

### 🔒 Phase 3: System Hardening (Planned)
**Objective:** Harden the virtualized infrastructure and apply security baselines to protect against real-world attacks.

**Key Deliverables:**
- **Active Directory Hardening:** Disable NTLMv1, enforce Kerberos, implement GPOs for password complexity, account lockout, and audit policies.
- **Windows Server Hardening:** CIS Benchmarks, disable unnecessary services, enable BitLocker, configure Windows Defender Firewall.
- **Linux Host Hardening:** Harden Ubuntu 24.04 host, disable root SSH, enforce key-based authentication, configure UFW and fail2ban.
- **Crypto Key Management:** Implement TPM/HSM simulation, establish key rotation policies.
- **Monitoring & Logging:** Configure Windows Event Forwarding (WEF), Sysmon, SNMP v3.

**Status:** ⏳ **Planned**

---

### 🔐 Phase 4: Classical Crypto (Planned)
**Objective:** Implement, benchmark, and compare classical cryptographic primitives from scratch.

**Key Deliverables:**
- **RSA:** Implement keygen, encryption, decryption from scratch (no libraries except `pow`). Benchmark 1024/2048/4096-bit keys.
- **ECDH:** Implement Elliptic Curve Diffie-Hellman using secp256k1. Measure handshake time.
- **SHA-256:** Implement from scratch. Demonstrate collision resistance.
- **Performance Report:** Document CPU cycles, memory usage, and latency for each primitive.
- **Benchmark Graphs:** Compare RSA vs. ECDH vs. SHA-256 across latency and memory.

**Status:** ⏳ **Planned**

---

### 🔐 Phase 5: Post-Quantum Crypto (Planned)
**Objective:** Implement, benchmark, and compare NIST-standardized PQC algorithms.

**Key Deliverables:**
- **Kyber (ML-KEM):** Implement key generation, encapsulation, and decapsulation. Benchmark against RSA/ECDH.
- **Dilithium (ML-DSA):** Implement signature generation and verification. Benchmark against ECDSA/RSA.
- **Mathematical Whitepaper:** Write a 3-page document explaining Ring-LWE, NTT, and why Kyber is quantum-resistant.
- **Benchmark Graphs:** Compare Kyber/Dilithium vs. RSA/ECDH across latency, memory, and bandwidth overhead.

**Status:** ⏳ **Planned**

---

### 🔐 Phase 6: Hybrid TLS Handshake (Planned)
**Objective:** Simulate a TLS 1.3 handshake combining classical and post-quantum algorithms.

**Key Deliverables:**
- **Hybrid Key Exchange:** Simulate TLS 1.3 handshake using ECDH + Kyber hybrid mode (per NIST guidance).
- **Performance Benchmark:** Measure handshake time for ECDH-only vs. ECDH+Kyber. Document latency increase.
- **Bandwidth Overhead:** Measure additional bytes transmitted during hybrid handshake.
- **Graph:** Compare hybrid vs. classical handshake latency.

**Status:** ⏳ **Planned**

---

### 🔐 Phase 7: Crypto Agility (Planned)
**Objective:** Build a config-driven framework that allows runtime switching between cryptographic algorithms.

**Key Deliverables:**
- **Crypto-Agility Framework:** Build a configuration-driven script that switches between RSA, ECDH, Kyber, and hybrid modes at runtime.
- **Runtime Switching Demo:** Demonstrate switching algorithms without restarting or rewriting core applications.
- **Quantum Readiness Report:** Write a technical document explaining best practices for "Drop-In" crypto, Y2Q preparedness, and PQC migration.

**Status:** ⏳ **Planned**

---

### 📊 Phase 8: Threat Modeling & Strategy (Planned)
**Objective:** Model quantum-era threats and create a C-suite-ready strategy for migrating to a post-quantum security posture.

**Key Deliverables:**
- **STRIDE Threat Model:** Model threats to crypto infrastructure (Quantum Harvest-Now-Decrypt-Later, Key Theft, Algorithm Compromise).
- **MITRE ATT&CK Mapping:** Map crypto-specific threats to MITRE techniques (e.g., T1552, T1600).
- **PQC Migration Roadmap:** 10-page phased plan for replacing RSA/ECC with Kyber/Dilithium, including risk assessment and cost/benefit analysis.
- **C-Suite Presentation:** 15-slide PPT titled "Quantum Readiness: Protecting Chimera from Y2Q."

**Status:** ⏳ **Planned**
│
├── Phase-7-Crypto-Agility/
│   ├── 7A-Agility-Framework/
│   ├── 7B-Runtime-Switching-Demo/
