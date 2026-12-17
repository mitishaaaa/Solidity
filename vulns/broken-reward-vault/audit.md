
# Security Audit: Reward Vault

## 1. Overview
A simple ETH reward vault that allows users to deposit ETH
and claim a 10% reward.

## 2. Vulnerability
Title: Double Claim of Rewards

Severity: High (in this toy example)

Category: Business Logic / Improper State Management

## 3. Root Cause
The original claim() function transferred rewards
without resetting the user's reward balance.

## 4. Impact
A user could claim the same reward repeatedly,
draining the available reward pool.

## 5. Proof of Concept
A Foundry test demonstrated that Alice could claim
0.1 ETH twice.

## 6. Remediation
Set rewards[msg.sender] = 0 before the external ETH transfer.

## 7. Regression Testing
- User can claim once.
- User cannot claim twice.
- User receives the correct reward.
- Reward balance becomes zero after claiming.

## 8. Limitations
This is a simplified educational contract.
It has not been audited for production deployment.
