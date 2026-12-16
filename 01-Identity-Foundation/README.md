# 01 · Identity Foundation

**Who are you, and when should your access stop?**

The directory, groups, sign-in methods, Conditional Access policies, emergency accounts and employee lifecycle for Chimera Capital Partners, built in Microsoft Entra ID (P2 trial, November–December 2026).

[← Back to main README](../README.md) · Next: [02 · Privileged Access and Governance →](../02-Privileged-Access-and-Governance/README.md)

---

## Contents

1. [Tenant and authentication methods](#1-tenant-and-authentication-methods)
2. [Users](#2-users)
3. [Licensing](#3-licensing)
4. [Groups](#4-groups)
5. [Break-glass accounts](#5-break-glass-accounts)
6. [Conditional Access](#6-conditional-access)
7. [Joiner, mover, leaver](#7-joiner-mover-leaver)
8. [Folder contents](#folder-contents)

---

## 1. Tenant and authentication methods

Created the Chimera Capital Partners tenant and reviewed the authentication methods policy before adding any users.

| Method | Setting | Reason |
| --- | --- | --- |
| Passkey (FIDO2) | On | Phishing-resistant |
| Microsoft Authenticator | On | Primary MFA method |
| Temporary Access Pass | On | Lets new hires register MFA without a password |
| SMS, voice call | Off | Vulnerable to SIM-swapping |
| Software OATH, Email OTP | On, flagged for review | Weaker; candidates to restrict |

![Authentication methods](screenshots/02_auth_methods_policy.png)

## 2. Users

- Built a 50-user CSV covering 9 offices and 8 departments and loaded it with **Bulk create**.
- **Problem:** the upload silently dropped office, city and country for every user. Dynamic office groups depend on those fields.
- **Fix:** [`scripts/fix_offices.ps1`](scripts/fix_offices.ps1) updates each user through Microsoft Graph from [`config/chimera_office_fix.csv`](config/chimera_office_fix.csv). Tested on one user first, then run for all 50.

![Users per office after the fix](screenshots/03_office_counts_after_graph_script.png)

Result: New York 18, London 6, Chicago 5, Seattle 5, Singapore 4, Hong Kong 3, Johannesburg 3, São Paulo 3, Zurich 3.

### Running the script

Requires PowerShell 7 and the Microsoft Graph PowerShell SDK.

```powershell
Install-Module Microsoft.Graph.Users -Scope CurrentUser
./scripts/fix_offices.ps1
```

The script signs in with a device code and requests `User.ReadWrite.All`. For each row in the CSV it updates office, city, country and usage location; a failed row is reported without stopping the rest. It finishes by printing the number of users per office. Revoke the app's consent afterwards (see [finding 4](../findings.md)).

## 3. Licensing

The P2 trial includes 25 licenses. They went to admins, reviewers, approvers and lifecycle test users. Licensing shaped the design: an unlicensed user can't hold an eligible PIM role, so the London helpdesk role had to be active rather than eligible.

## 4. Groups

18 security groups (Security type, not Microsoft 365; role-assignable off). Twelve are dynamic, with rules such as:

```
user.department -eq "Trading"
user.physicalDeliveryOfficeName -eq "London"
```

| Membership | Groups | Count |
| --- | --- | --- |
| Dynamic (department) | SG-Trading, SG-Research, SG-Contractors | 3 |
| Dynamic (office) | SG-Office-NewYork, -Chicago, -Seattle, -SaoPaulo, -London, -Zurich, -Johannesburg, -Singapore, -HongKong | 9 |
| Assigned | SG-Executive, SG-Finance, SG-HR, SG-Corporate, SG-IT-Security | 5 |
| Assigned (emergency) | SG-Admins-Breakglass | 1 |

Small, sensitive groups such as SG-IT-Security are assigned on purpose, so membership changes are deliberate and reviewable.

![Dynamic rule](screenshots/04_dynamic_group_rule.png)

![All groups](screenshots/05_all_groups.png)

## 5. Break-glass accounts

Two emergency Global Administrators, **Break Glass 01** and **Break Glass 02**, permanently assigned and placed in **SG-Admins-Breakglass**. Every Conditional Access policy excludes that group, so a misconfigured policy can never lock the firm out.

Testing and monitoring of these accounts is in [02 · Privileged Access and Governance](../02-Privileged-Access-and-Governance/README.md#break-glass-monitoring), and a weakness found later is [finding 1](../findings.md).

## 6. Conditional Access

All policies were created in **Report-only** mode, tested, and then enforced. All exclude SG-Admins-Breakglass.

| Policy | Users | Condition | Control |
| --- | --- | --- | --- |
| CA01-AllUsers-RequireMFA | All users | Any sign-in | Require MFA |
| CA02-Admins-PhishingResistantMFA | Admin roles | Any sign-in | Authentication strength |
| CA03-Block-LegacyAuth | All users | Legacy clients | Block |
| CA04-Block-OutsideAllowedCountries | All users | Outside US, BR, GB, CH, ZA, SG, HK | Block |
| CA05-Contractors-StrictSession | SG-Contractors | Any sign-in | MFA; sign-in every hour; no persistent browser |
| CA06-SignInRisk-MedHigh-MFA | Pilot user | Medium/high sign-in risk | Require MFA |
| CA07-UserRisk-High-PasswordChange | Pilot user | High user risk | MFA and password change |

CA06 and CA07 are covered in [Identity Protection](../02-Privileged-Access-and-Governance/README.md#identity-protection).

### Testing

| Test | Expected | Result |
| --- | --- | --- |
| Grace (trader) signing in from France | Blocked by CA04 | CA01 + CA04 apply ✅ |
| Grace with a legacy client | Blocked by CA03 | CA01 + CA03 apply ✅ |
| Break Glass 01 from the United States | No policies | 0 policies ✅ |
| Break Glass 01 from France | No policies | 0 policies ✅ |
| Ahmed (contractor), real sign-in | MFA and 1-hour session | CA01 and CA05 Success ✅ |
| Isabel (admin), real sign-in | MFA and admin strength | CA01 and CA02 Success ✅ |
| Break-glass real sign-ins | Not applied | All policies Not applied ✅ |

| Grace from France: blocked | Break Glass 01 from France: no policies |
| --- | --- |
| ![Grace from France](screenshots/07_grace_whatif_france_blocked.png) | ![Break glass from France](screenshots/06_breakglass_whatif_france_no_policies.png) |

![Legacy authentication blocked](screenshots/08_grace_legacy_auth_blocked.png)

![Contractor sign-in](screenshots/10_contractor_ca_mfa_session.png)

## 7. Joiner, mover, leaver

### Joiner: Maya Singh

1. Licensed Maya and set her department (Research) and office (New York).
2. Issued a one-hour **Temporary Access Pass** so she could register her own Authenticator, with no password sent by email.
3. Dynamic rules placed her in SG-Research and SG-Office-NewYork automatically.

| Before | Temporary Access Pass (code blurred) | After |
| --- | --- | --- |
| ![Before](screenshots/18_joiner_before.png) | ![TAP](screenshots/19_joiner_tap_issued.png) | ![After](screenshots/20_joiner_after_groups.png) |

### Mover: Ethan Brooks

Changed one field, department from Trading to Research, at 9:54:56 PM. At 9:55:19 PM the audit log shows him removed from SG-Trading and added to SG-Research. **23 seconds, no tickets, nothing left behind.**

| Before | After |
| --- | --- |
| ![Before](screenshots/21_mover_before.png) | ![After](screenshots/22_mover_after.png) |

![Mover audit trail](screenshots/23_mover_audit_23_seconds.png)

### Leaver: Leo Grant (contractor)

1. Blocked sign-in.
2. Removed his P2 license, returning it to the pool.
3. Confirmed his group memberships were gone.
4. Tested a sign-in as Leo: it failed and was logged.

| Before | Blocked and license removed | After |
| --- | --- | --- |
| ![Before](screenshots/24_leaver_before.png) | ![Blocked](screenshots/25_leaver_blocked_license_removed.png) | ![After](screenshots/26_leaver_after_no_groups.png) |

| Failed sign-in (IP blurred) | What Leo sees |
| --- | --- |
| ![Failed](screenshots/27_leaver_signin_failed.png) | ![Locked](screenshots/28_leaver_locked_message.png) |

### MFA registration gap

The registration report showed most lab users with no MFA method registered. In production, this list would drive a registration campaign before MFA is enforced ([finding 6](../findings.md)).

![MFA registration](screenshots/46_mfa_registration_gap.png)

---

## Folder contents

```
01-Identity-Foundation/
├── README.md                       this file
├── scripts/fix_offices.ps1         bulk attribute update via Microsoft Graph
├── config/chimera_office_fix.csv   office, city, country and usage location for 50 users
└── screenshots/                    evidence referenced above
```

[← Back to main README](../README.md) · Next: [02 · Privileged Access and Governance →](../02-Privileged-Access-and-Governance/README.md)
