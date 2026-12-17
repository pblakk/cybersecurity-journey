# CYB 400 — Security Assessment and Auditing

Completed: December 2026

## Topics covered

- IT audit fundamentals — audit scope, scope creep, the seven
  domains of a typical IT infrastructure, and the difference
  between regulatory compliance and policy compliance
- Compliance laws and standards — FISMA, SOX, GLBA, HIPAA,
  PCI DSS, CIPA, COPPA, CCPA, and the Red Flags Rule
- Audit planning and evidence — baselines, gap analysis,
  compensating controls, change management, CAATTs, and
  NIST SP 800-53A depth and coverage
- Audit reporting — finding elements (criteria, condition,
  cause, consequence, corrective action), ratings
  (Satisfactory / Needs Improvement / Ineffective), and
  qualified vs. unqualified opinions
- Risk prioritization — likelihood × impact (NIST SP 800-30)
  to decide what gets fixed first
- Domain-level audits — User, Workstation, LAN, LAN-to-WAN,
  Remote Access, and System/Application domains (separation
  of duties, least privilege, SDLC, service accounts, DLP)
- Communicating with leadership — BLUF, plain language,
  analogies, and visuals for a non-technical board
- Audit ethics and certifications — IIA principles, the
  (ISC)² Code of Ethics, CISA, CIA, CISSP

## Tools and frameworks used

- Nmap (host discovery, OS and service detection, Zenmap
  scan comparison)
- OpenVAS / Greenbone vulnerability scanning
- Wireshark and NetworkMiner for traffic review
- CIS Controls 5 (Account Management) and 6 (Access Control
  Management)
- NIST SP 800-30 and SP 800-53A, PCI DSS

## Projects completed

### Project One — Security Assessment Recommendations

Reviewed an OpenVAS scan of a server belonging to BrainMeld,
a newly acquired competitor, and turned 13 vulnerabilities
(32 high-severity results) into a prioritized remediation
plan for leadership.

### Project Two — Security Assessment Presentation

Built a 10-slide board briefing with speaker notes that
explained the findings, the business risk, and the first
step to take, written for directors with no technical
background.

### Project Three — Access Control Compliance Assessment

Assessed 18 BrainMeld access control findings across five
areas against Grey Matter's access control requirements,
which are based on CIS Controls 5 and 6.

## What I understand now that I didn't before

- An audit is only as useful as its scope. Writing down what
  is in and out of scope up front is what keeps an
  assessment from turning into an endless project.
- A scanner gives you a list, not a plan. The real work is
  grouping findings by how they get fixed, ranking them by
  likelihood and impact, and assigning an owner and a
  deadline to each.
- Being honest about limits matters. One scan of one server
  is not the whole network, and saying so makes the rest of
  the report more credible.
- Leadership decides; security informs. If the business
  accepts a risk against the recommendation, that decision
  should be documented in a formal risk acceptance.
- Many access control failures are cultural, not technical —
  shared accounts and "everyone gets admin" often come from
  an informal company culture.

## Connection to malware analysis

- **Knowing the entry points.** MS17-010 (EternalBlue), the
  flaw behind WannaCry, showed up in this scan. Understanding
  how unpatched services get exploited explains how worms and
  ransomware spread.
- **Privilege drives damage.** Local admin rights, shared admin
  passwords, and directors in Domain Admins are exactly what
  malware uses to move laterally and take over a domain.
- **Reading scanner and network output.** Nmap, OpenVAS, and
  Wireshark output are part of the evidence an analyst uses to
  understand what an infected system was exposed to.
- **Explaining findings.** A malware analysis report has to
  reach decision makers in plain language, which this course
  practiced directly.

## What I want to go deeper on

- Authenticated (credentialed) vulnerability scanning
- Active Directory security — tiered admin models, LAPS,
  and detecting privilege abuse
- Mapping findings to MITRE ATT&CK techniques

## Project details

### Project One — Security Assessment Recommendations

**Format:** Milestone (categorized vulnerability list) and a
3-page recommendation report

#### Scenario

Grey Matter acquired BrainMeld and asked its cybersecurity team
to review an OpenVAS scan of BrainMeld's main server before the
two networks were connected.

#### Approach

Grouped all 13 vulnerabilities into three remediation groups:

| Group | Findings | Risk | Time to fix | Owner |
| --- | --- | --- | --- | --- |
| Missing security updates (includes MS17-010) | 6 | Urgent | 1 week | IT operations |
| Weak passwords and encryption (default "guest" logins, cleartext login, weak SSH ciphers) | 4 | High | 1 month | Security team |
| Outdated database and exposed services (SQL Server 2008 R2 end of life, DCE/RPC enumeration, TCP timestamps) | 3 | Planned | 2 months | IT and security |

Rated the server **Ineffective**, applied likelihood × impact to
justify putting MS17-010 first, and recommended baselines,
compensating controls, and change management for every fix.

#### Key Lesson

Fix BrainMeld's weaknesses before connecting the networks, so they
do not become Grey Matter's weaknesses.

### Project Two — Security Assessment Presentation

**Format:** 10-slide deck with full speaker notes

#### Approach

- **Bottom line up front:** rating, good news, and the decision
  needed on the second slide
- **Analogy:** connecting the networks early is like joining two
  airports when one terminal has no security checkpoint
- **Visual aid:** a traffic-light remediation table with a timeline
  ending at a "Safe to connect networks" milestone
- **First step:** install the MS17-010 updates, and on day one
  disable default accounts and block SMB (port 445) from outside

#### Key Lesson

A board does not need every technical detail. It needs the risk,
the plan, who owns it, and the decision being asked of them.

### Project Three — Access Control Compliance Assessment

**Format:** Compliance assessment worksheet

#### Approach

Compared each finding to Grey Matter's ten access control
requirements (AC-1 to AC-10). Result: 15 non-compliant, 3
compliant. Main gaps:

- VPN with password-only login and the same network access for
  every user, including outside vendors (AC-3, AC-6, AC-9)
- Admins using everyday accounts and laptops for admin work, and
  department directors in Domain Admins (AC-4, AC-5, AC-9)
- One shared local admin password on every device (AC-2)
- Apps with their own separate accounts outside Active Directory
  (AC-10)
- File shares open to all employees by default (AC-9)

The finance application, which uses Active Directory plus a
one-time password, was the model the rest should follow.

#### Key Lesson

Least privilege and centralized accounts solve most of these
problems at once.
