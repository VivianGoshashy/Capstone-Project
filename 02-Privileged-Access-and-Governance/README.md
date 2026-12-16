# 02 · Privileged Access and Governance

**What can you reach, who approved it, and is it still needed?**

Just-in-time admin roles, delegated helpdesk rights, access reviews, self-service access packages and automated response to a compromised account, built on top of [01 · Identity Foundation](../01-Identity-Foundation/README.md).

[← Back to main README](../README.md) · Previous: [← 01 · Identity Foundation](../01-Identity-Foundation/README.md)

---

## Contents

1. [Privileged Identity Management](#privileged-identity-management)
2. [Administrative units](#administrative-units)
3. [Access review](#access-review)
4. [Break-glass monitoring](#break-glass-monitoring)
5. [Access package](#access-package)
6. [Identity Protection](#identity-protection)
7. [Trial close-out](#trial-close-out)
8. [Folder contents](#folder-contents)

---

## Privileged Identity Management

No one holds an admin role permanently except the two break-glass accounts and the lab owner. Three people are **eligible** and must activate when needed.

| Person | Role | Activation rules |
| --- | --- | --- |
| Isabel Torres, IT Director | Global Administrator | MFA, justification, ticket number, approval by Victor Novak; max 2 hours |
| Victor Novak, Head of Security | Security Administrator | MFA, justification; max 4 hours |
| Hannah Price, IT support | Helpdesk Administrator | MFA, justification; max 8 hours |

![Eligible assignments](screenshots/11_pim_eligible_roles.png)

![Global Administrator settings](screenshots/12_pim_global_admin_settings.png)

### Activation test

1. Isabel requested Global Administrator with ticket **CHG-1001**, "rotate application secret".
2. Victor reviewed the ticket and reason and approved with a justification.
3. The role became active with an end time two hours later, then expired on its own.

| Victor approves | Active, with an expiry |
| --- | --- |
| ![Approval](screenshots/13_pim_approval_with_ticket.png) | ![Expiry](screenshots/14_pim_role_expires.png) |

**Finding:** Global Administrator settings were later tightened to forbid permanent eligibility, but Isabel's assignment, created 10 minutes earlier, stayed Permanent. Settings are not retroactive ([finding 3](../findings.md)).

![PIM audit](screenshots/34_pim_audit_settings_not_retroactive.png)

## Administrative units

Created **AU-London**, **AU-Singapore** and **AU-NewYork**. Kwame Asante, the London HR coordinator, holds Helpdesk Administrator scoped to AU-London only. His role is active rather than eligible because he was not one of the 25 P2-licensed users.

![AU-London](screenshots/15_admin_unit_london.png)

| Test | Result |
| --- | --- |
| Kwame resets Aisha Bello (London) | ✅ Allowed |
| Kwame resets Rachel Adams (outside London) | ⛔ Refused |

| Inside the unit (password blurred) | Outside the unit |
| --- | --- |
| ![Allowed](screenshots/16_helpdesk_reset_allowed_in_unit.png) | ![Refused](screenshots/17_helpdesk_reset_refused_outside_unit.png) |

## Access review

Reviewed membership of **SG-IT-Security**, with Isabel Torres (group owner) as reviewer. It took three attempts.

| Attempt | What happened | Lesson |
| --- | --- | --- |
| 1 | Completed with "No access to review": the group had 0 members | Test the data before the control |
| 2 | Nobody responded; "Remove access" on no response removed all 6 members on 12/13 | Automatic removal needs reviewers who act |
| — | The group owner re-added all 6 without approval | Owners can undo governance ([finding 2](../findings.md)) |
| 3 | One-time review: Isabel approved 5 and denied Ivan Kowalski; applied at 3:02 PM | Works once data and reviewers are in place |

| Attempt 1 | Attempt 2 | Attempt 3 |
| --- | --- | --- |
| ![1](screenshots/29_review_attempt1_no_access.png) | ![2](screenshots/30_review_attempt2_all_denied.png) | ![3](screenshots/31_review_attempt3_5_approved_1_denied.png) |

Three approvals went against the system's "inactive user, deny" recommendation. Each has a recorded justification, which is what an auditor checks.

| Decisions | Result: 5 members |
| --- | --- |
| ![Decisions](screenshots/32_review_decisions.png) | ![Members](screenshots/33_review_result_5_members.png) |

## Break-glass monitoring

1. Reset both break-glass passwords and registered MFA.
2. Signed in as each account and checked the sign-in log: Conditional Access **Not applied** for both, confirming the exclusion.
3. Log review found both registered Authenticator push, not passkeys, and nothing alerts on their use ([finding 1](../findings.md)).

![Break-glass sign-in](../01-Identity-Foundation/screenshots/09_breakglass_signin_ca_not_applied.png)

## Access package

| Setting | Value |
| --- | --- |
| Catalog | Chimera Trading (internal users only) |
| Package | Trading Analytics Access |
| Resource | Membership of SG-Trading-Analytics |
| Who can request | Members of SG-Trading |
| Requirements | Requestor justification; one approval stage with approver justification |
| Expiry | 30 days |

**Test:**

| Time | Event |
| --- | --- |
| 3:36:17 PM | Lucas Moreno requests access: "analytics dashboards for Q1 strategy backtesting" |
| 3:40:16 PM | Victor Novak approves: "Trader on strategy team, approved for 30 days" |
| 3:40:22 PM | Access delivered; Lucas added to SG-Trading-Analytics |
| 1/13/2027 | Assignment expires |

| What Lucas sees | Victor approves |
| --- | --- |
| ![Request](screenshots/35_access_package_requested.png) | ![Approve](screenshots/36_access_package_approved.png) |

| Timeline | Delivered, 30 days |
| --- | --- |
| ![Timeline](screenshots/37_access_package_timeline.png) | ![Delivered](screenshots/38_access_package_delivered_30_days.png) |

The request routed to "manager as approver, fallback Victor Novak". Lucas has no manager set, so the fallback approved ([finding 5](../findings.md)).

## Identity Protection

1. Created **CA06** (medium/high sign-in risk → MFA) and **CA07** (high user risk → MFA and password change), scoped to Lucas as a pilot.
2. Confirmed Lucas compromised through Microsoft Graph:
   `POST https://graph.microsoft.com/v1.0/identityProtection/riskyUsers/confirmCompromised` → **204 No Content**.
3. Lucas appeared as **High risk, Confirmed compromised**, with the admin who flagged him recorded.
4. At his next sign-in, CA07 required MFA and then a new password: "Since someone else may have access to your account…"
5. He changed it at 4:26 PM and dropped off the risky users list.

| Graph call | Flagged high risk |
| --- | --- |
| ![204](screenshots/39_graph_confirm_compromised_204.png) | ![High](screenshots/40_risky_user_high.png) |

| Forced password change | Risk cleared |
| --- | --- |
| ![Forced](screenshots/41_forced_password_change.png) | ![Cleared](screenshots/42_risk_cleared.png) |

![Audit sequence](screenshots/43_audit_sequence_b8.png)

Sending the Graph request through Graph Explorer exposed a permissions lesson: one consent was granted by mistake, and testing tools kept write access afterwards ([finding 4](../findings.md)).

## Trial close-out

Before the P2 trial ended:

- Exported sign-in, audit and access review logs (kept private: they contain names and IP addresses)
- Set CA01–CA07 to **Off**, keeping them for re-use with an Entra ID P1 licence
- Enabled **Security defaults** to keep baseline MFA and legacy-auth blocking on the free tier
- Cancelled the P2 trial; Entra ID Free remains

| Policies off | Security defaults on |
| --- | --- |
| ![Off](screenshots/44_ca_policies_off.png) | ![Defaults](screenshots/45_security_defaults_on.png) |

---

## Folder contents

```
02-Privileged-Access-and-Governance/
├── README.md       this file
└── screenshots/    evidence referenced above
```

[← Back to main README](../README.md) · Previous: [← 01 · Identity Foundation](../01-Identity-Foundation/README.md)
