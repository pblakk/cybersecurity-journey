# CYB 410 — Security Risk Management

Completed: October 2026

## Topics covered

- Risk registers as a decision aid — rating each risk by
  probability and impact, assigning triggers, owners, and
  response types (avoid, mitigate, transfer, accept)
- Business impact analysis (BIA) — maximum tolerable
  downtime (MTD), recovery time objective (RTO), and
  recovery point objective (RPO) for each business process
- Responding to risk — BYOD gaps, data retention, and
  physical security scenarios, with 30/60/90-day
  implementation plans (contain first, then policy, then
  full rollout and measurement)
- Data life cycle management — data discovery, inventory,
  and classification (Public, Sensitive, Confidential/Private)
  using an ISO 27001-based classification matrix
- Data storage, security, and destruction policies built
  around the CIA triad and fundamental security design
  principles
- Cognitive bias in security decisions — availability,
  confirmation, anchoring, framing, and optimism bias, and
  techniques like premortems and devil's advocates to
  counter them
- Decision quality — judging a decision by its process and
  evidence, not only by its outcome
- Enterprise risk management — how risk grows and changes
  as an organization expands to multiple sites

## Tools and frameworks used

- Risk register and Estimated Downtime (BIA) templates
- ISO 27001-based data classification matrix
- CIS Controls v8, NIST guidance, and PMI-RMP risk
  management concepts
- Real breach case studies (Target, OPM) as lessons learned

## Projects completed

### Project One — Risk Management Planning Debrief

Completed a risk register for Green Thumb Nursery, a small
business, across six risk areas (ordering supplies,
technology, physical security, asset management, insurance,
and safety), then a BIA setting MTD, RTO, and RPO values for
six business processes. The final debrief explained why both
tools work as decision aids, how the risk register reflects
an organization's threat landscape, how the BIA ties to
survivability, and the value of combining systems thinking,
an adversarial mindset, and the CIA triad.

### Project Two — Data Life Cycle Management

Built a data inventory and classification for every system
at the nursery, then wrote data storage, security, and
destruction policies. For the final project, updated the
plan for a new Windows Server 2022 / SQL Server 2022 R&D
server holding custom fertilizer formulas (classified
Confidential/Private as trade secrets), and wrote a debrief
on the importance and ongoing value of a data life cycle
plan.

### Project Three — Crafting and Evaluating Risk-Based Recommendations

Explained how tools (risk register, BIA), resources (NIST,
CIS Controls, past breaches), bias awareness, and systems
thinking combine into a sound risk-informed recommendation,
and what evidence shows whether a decision was a good one.

## What I understand now that I didn't before

- A risk register only works if it is about *this*
  organization. Generic threats from the news (availability
  bias) can pull attention away from the everyday gaps that
  are far more likely to cause harm, like no retention
  policy or no tested backups.
- MTD, RTO, and RPO are not just numbers — they decide which
  systems get restored first and how often each one must be
  backed up.
- Data classification has to justify confidentiality,
  integrity, and availability together, not just the harm
  of disclosure.
- Instructor feedback on my security policy showed the gap
  between "good habits" (passwords, locked server rooms) and
  real technical safeguards: encryption, MFA, patching,
  endpoint protection, and specific access control rules.
- A good decision and a good outcome are different things.
  A sound decision can still end badly, and a poor one can
  get lucky, so the process and evidence both have to be
  judged.

## Connection to malware analysis

- **Prioritization is the same skill in triage.** Ranking
  risks by likelihood and impact is the same thinking used
  to decide which alerts or samples get analyzed first.
- **Bias awareness matters in analysis.** Confirmation and
  anchoring bias are real risks when an analyst locks onto
  a first theory about what a sample does. Actively looking
  for evidence that disproves a hypothesis is a habit worth
  building now.
- **RPO and backups decide ransomware recovery.** Knowing
  how much data a business can afford to lose explains why
  ransomware is so damaging when backups are missing or
  untested.
- **Explaining risk to non-technical leaders.** A malware
  analyst's findings only matter if leadership understands
  the business impact, which this course practiced
  repeatedly.

## What I want to go deeper on

- Quantitative risk analysis (annualized loss expectancy,
  FAIR) instead of only qualitative scoring
- Enterprise risk management across multiple sites and
  third-party vendors
- Incident response and disaster recovery testing tied to
  RTO/RPO targets

## Project details

### Project One — Risk Management Planning Debrief

**Format:** Risk register (Excel), BIA estimated downtime template, 2-3 page debrief

#### Scenario

Worked as part of a consulting firm helping Green Thumb Nursery,
a small first-year nursery with two owners and three employees,
build its risk management plan from on-site interview notes.

#### Risk Register

Completed six risk rows (ordering supplies, technology, physical
security, asset management, insurance, safety) with probability,
impact, trigger, response type, and response.

Example: **Physical Security** scored probability 2 × impact 3 = 6
(moderate). The nursery already had cameras, a video doorbell, and
a safe, but an internet outage cut off cloud footage and live phone
alerts — blinding monitoring during the exact kind of disruption
that could accompany a break-in. Response: mitigate, with
generator-backed cameras and a clear trigger for owner action.

#### Business Impact Analysis

| Process                      | MTD   | RTO   | RPO   |
| ---------------------------- | ----- | ----- | ----- |
| Logging/Tracking Product     | 24 h  | 12 h  | 4 h   |
| Tracking Grow Technique Data | 24 h  | 16 h  | 24 h  |
| Creating Security Reports    | 48 h  | 24 h  | 24 h  |
| Creating Safety Reports      | 48 h  | 24 h  | 24 h  |

Logging/tracking product was rated severe, so it received the
tightest recovery targets and backup frequency. Ordering supplies,
handled three months ahead, could tolerate 72 hours of downtime.

#### Key Lesson

The risk register answers *what could go wrong*; the BIA answers
*how long can we survive it*. Used together with systems thinking,
an adversarial mindset, and the CIA triad, they turn a long list of
worries into a ranked, defensible plan.

### Project Two — Data Life Cycle Management

**Format:** Data classification matrix (Excel), data storage/security
and destruction policies, 1-2 page debrief

#### Scenario

Built Green Thumb Nursery's data life cycle plan: inventory of every
system's data, classification, and policies for secure storage and
destruction. The final project added a new business development —
an R&D effort to create a custom fertilizer for market in two years.

#### Data Classification

Classified each system (wireless access point, workstation, router,
switch, cell phones, cameras, environmental sensors, backup server)
as Public, Sensitive, or Confidential/Private, justifying each with
confidentiality, integrity, and availability.

**New R&D server (Windows Server 2022 + SQL Server 2022):**
fertilizer formulas, trial results, supplier costs, and launch plans
→ **Confidential/Private**, because the formulas are trade secrets
and months of trial data cannot easily be recreated.

#### Policies

- **Storage and security:** retention by data type, scalable storage,
  role-based access, MFA, encryption at rest and in transit,
  patching, and endpoint protection (strengthened after instructor
  feedback that the first draft needed more technical safeguards)
- **Destruction:** retention and legal-hold check before deletion,
  documented destruction, secure overwriting or physical destruction
  by classification, and shredding for paper

#### Key Lesson

A data life cycle plan only protects the business if it is
maintained. The fertilizer project showed how quickly the most
valuable data in a company can change.

### Project Three — Crafting and Evaluating Risk-Based Recommendations

**Format:** 2-3 page paper

#### Prompt

Explain how to make and evaluate a risk-informed recommendation.

#### Main Points

- **Tools:** the risk register and BIA rank risks with numbers, so
  budget goes to the systems that matter most first.
- **Resources:** standards (NIST, CIS Controls) and past breaches.
  In the Target breach, stolen HVAC vendor credentials and poor
  network segmentation let attackers reach point-of-sale systems —
  a lesson applied to Green Thumb as vendor MFA and a separate
  guest network.
- **Bias:** counter availability bias and the framing effect with
  register data, outside reviewers, and a premortem.
- **Systems thinking:** one MFA decision traced through people
  (training, backup login), processes (account changes, sales
  workaround), and technology (compatibility).
- **Evidence:** judge both the decision process and measurable
  results (incidents, reporting speed, MFA adoption, recovery tests
  meeting RTO/RPO).

#### Key Lesson

A good decision and a good outcome are not the same thing — so plan
in advance how the decision will be measured.
