# CYB 260 — Legal and Human Factors of Cybersecurity

Completed: October 2026

## Topics covered

- Defining privacy — control and consent over personal
  information, and the convenience vs. privacy tradeoff of
  IoT devices
- U.S. privacy and security laws — HIPAA (Privacy and
  Security Rules), COPPA, CIPA, FERPA, FISMA, GLBA, the Red
  Flags Rule, PCI DSS, SOX, state breach notification laws,
  and constitutional privacy
- Fair information practice principles (notice, choice and
  consent, use limitation) and the FTC's role in unfair and
  deceptive practices
- Case studies — the OPM breach and the "surveillance gap"
- Social engineering — physical, psychological, and
  technological methods, and training as a control
- Security awareness and training programs using
  NIST SP 800-50 Rev. 1
- Contract law, online contracts, UETA/E-SIGN, digital
  signatures and nonrepudiation, and security terms in
  vendor contracts
- Criminal law in cyberspace — CFAA, ECPA, Wiretap Act,
  identity theft and anti-spam laws
- Computer forensics — chain of custody, forensic imaging
  with write blockers, hash verification, admissibility,
  and the Daubert test
- Global privacy models — U.S., EU (GDPR), China (PIPL),
  India (DPDP Act), U.K., and Canada (PIPEDA), and data
  localization

## Frameworks and sources used

- *Legal and Privacy Issues in Information Security*
  (Grama, 3rd ed.)
- HHS summaries of the HIPAA Privacy and Security Rules
- NIST SP 800-50 Rev. 1 (Building a Cybersecurity and
  Privacy Learning Program)
- CIS Controls v8

## Projects completed

### Project One — Privacy Perspective

Acted as an executive security consultant advising
Fit-vantage Technologies (a fitness tracker company) on a
proposed data-sharing partnership with Helios Health
Insurance. Argued that legal compliance alone was not
enough, analyzed HIPAA covered entity and business associate
status, and recommended minimum safeguards including opt-in
consent and de-identified data only.

### Project Two — Legal and Ethical Recommendations Brief

After the partnership was provisionally approved, recommended
how to protect privacy (HIPAA authorization model,
de-identification) and security (HIPAA Security Rule
safeguards, starting with a risk analysis), and explained how
a rights-based ethical stance pushed the safeguards beyond
legal minimums.

### Project Three — Service Level Agreement Requirement Recommendations

Recommended how Fit-vantage would meet the CIS Controls in
Helios's SLA: Control 5 (Account Management) as a procedure,
Control 6 (Access Control Management) as a standard, and
Control 14 phishing awareness training, with each control
producing evidence for the SLA's annual audit.

## What I understand now that I didn't before

- Fitness trackers and other consumer devices collect
  health data that HIPAA usually does not cover until it
  reaches a covered entity like an insurer. Legal gaps like
  this are why ethics and contracts matter.
- "Legal" and "right" are different questions. Fair
  information practice principles are voluntary, so a
  company can be compliant and still break customer trust.
- Evidence handling decides whether a case holds up. A
  broken chain of custody or an altered original can make
  evidence inadmissible, and privacy laws like ECPA and the
  Wiretap Act limit how communications can be collected even
  during an investigation.
- A digital signature shifts the burden of proof to the
  party claiming it is invalid — a concrete example of
  security technology changing a legal outcome.
- Verifying facts against the actual source matters. Several
  times this term a detail that "sounded right" was not in
  the assigned reading or official source, and checking it
  changed the answer.

## Connection to malware analysis

- **Forensic process is the foundation of analysis.**
  Working only on verified copies, hashing evidence, and
  documenting every step are the same habits used when
  handling malware samples.
- **Legal boundaries shape what an analyst can do.** The
  CFAA, ECPA, and Wiretap Act define what counts as
  unauthorized access and lawful collection — important for
  any investigation or research.
- **Most malware arrives through people.** Phishing and
  social engineering are the delivery method for much of
  the malware an analyst will see, so understanding the
  human side explains how infections start.

## What I want to go deeper on

- Digital forensics hands-on (disk imaging, memory capture,
  timeline analysis)
- Email forensics and phishing infrastructure analysis
- International data transfer rules (GDPR, DPDP Act) as they
  affect incident response across borders

## Project details

### Project One — Privacy Perspective

**Format:** Milestone analysis + 1-3 page memo to an internal stakeholder board

#### Scenario

As an executive security consultant, advised Fit-vantage
Technologies, a fitness tracker company, on a proposed partnership
to share customer data with Helios Health Insurance.

#### Analysis

- **Fair information practice principles:** evaluated notice and
  openness, choice and consent, and use limitation against
  Fit-vantage's draft privacy statement, which said nothing about
  sharing data with an insurer.
- **HIPAA:** Helios is a covered entity; whether Fit-vantage becomes
  a business associate depends on how the deal is structured.
- **Ethics:** a rights-based stance, supported by customer survey
  results showing most customers were uncomfortable sharing data
  with partners even when anonymized.

#### Recommendation

Legal compliance alone is not enough. Minimum safeguards: separate
opt-in consent, no loss of device features for declining,
de-identified summary data only (backed by contract and audits),
and a plain-language disclosure.

#### Key Lesson

Consumer health data often falls outside HIPAA, so company values
and contracts have to fill the gap the law leaves.

### Project Two — Legal and Ethical Recommendations Brief

**Format:** 1-3 page memo to an internal stakeholder board

#### Scenario

The board provisionally approved the Fit-vantage and Helios
partnership and asked for a legal and ethical brief before final
approval.

#### Recommendations

- **Privacy:** follow the HIPAA Privacy Rule authorization model —
  plain-language opt-in that can be revoked and never conditions
  device use — and share only de-identified data. Flagged that the
  draft privacy statement called IP addresses non-personal, while
  HIPAA lists them as identifiers.
- **Security:** apply HIPAA Security Rule safeguards even if
  Fit-vantage is not legally a business associate — risk analysis
  first, then a security official, role-based access,
  authentication, audit logs, encryption in transit, training,
  incident response, and contingency planning.
- **Ethics:** require opt-in even for de-identified data and bar
  Helios from using the data to raise rates or deny coverage.

#### Key Lesson

The HIPAA Security Rule is a practical, scalable checklist for
protecting health data — useful even where it is not legally
required.

### Project Three — Service Level Agreement Requirement Recommendations

**Format:** 1-3 page memo to an internal stakeholder board

#### Scenario

Helios Health Insurance's SLA required Fit-vantage to show evidence
of how it meets several CIS Controls, verified by an annual audit.

#### Recommendations

##### Control 5 — Account Management (as a procedure)
Quarterly account inventory, disable dormant accounts after 45 days,
dedicated administrator accounts, and unique passwords (14+
characters, or 8+ with MFA).

##### Control 6 — Access Control Management (as a standard)
MFA for external apps, remote access, and all admin accounts
(authenticator app, not SMS, for admins), role-based access reviewed
annually, and immediate access revocation at termination.

##### Control 14 — Phishing Awareness Training
Training at hire and annually, plus frequent short reminders,
phishing simulations, and extra training for high-risk roles.
Expected outcomes: fewer simulation clicks, more and faster
reporting — measurable evidence for the audit.

#### Key Lesson

Choosing the right control *type* matters: repeatable steps belong
in a procedure, required measurable rules belong in a standard, and
both should produce evidence an auditor can check.
