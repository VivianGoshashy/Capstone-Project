# Findings

Six findings from building and testing the identity layer, ranked by risk. Each one came from a test that didn't go to plan or from reviewing the exported logs afterwards.

[← Back to main README](README.md)

| # | Finding | Risk | Remediation | Evidence |
| --- | --- | --- | --- | --- |
| 1 | Break-glass accounts registered Authenticator push, not passkeys; their sign-ins show single-factor; nothing alerts when they are used | Emergency accounts are not phishing-resistant, and their use is unmonitored | One FIDO2 security key per account, stored in separate locations; alert rule on any break-glass sign-in | [Break-glass monitoring](02-Privileged-Access-and-Governance/README.md#break-glass-monitoring) |
| 2 | The group owner re-added all members that an access review had just removed, without approval | Reviews can be silently undone | Remove owner self-service on privileged groups, or manage them through PIM for Groups | [Access review](02-Privileged-Access-and-Governance/README.md#access-review) |
| 3 | PIM role settings are not retroactive: an eligible assignment created 10 minutes before the settings were tightened stayed Permanent | Older assignments keep weaker terms | Review and re-create existing assignments after any role-setting change | [PIM](02-Privileged-Access-and-Governance/README.md#privileged-identity-management) |
| 4 | Graph Explorer and Microsoft Graph Command Line Tools kept delegated write permissions after use; one consent was granted by mistake | Standing permissions accumulate unnoticed | Revoke consents or delete the service principals when the task is done; review enterprise app permissions regularly | [Identity Protection](02-Privileged-Access-and-Governance/README.md#identity-protection) |
| 5 | Access package approval routed to the fallback approver because the requester had no manager set | Approvals land on whoever is the fallback, not the person who knows the requester | Populate the manager attribute from HR during onboarding | [Access package](02-Privileged-Access-and-Governance/README.md#access-package) |
| 6 | Most users have no MFA method registered, and self-service password reset is not enabled | Enforcing MFA would lock users out; password resets fall on the helpdesk | Run a registration campaign before enforcement; enable SSPR | [MFA registration gap](01-Identity-Foundation/README.md#mfa-registration-gap) |

## What these taught me

1. **Test the data before the control.** The first access review failed because the group was empty, not because the review was wrong.
2. **Automatic removal is powerful and unforgiving.** "Remove access on no response" removed the entire security team when nobody responded in time.
3. **Governance can be undone by anyone with owner rights.**
4. **Settings apply going forward, not backward.**
5. **Clean up your own permissions.** Tools used once keep their access until it is taken back.
