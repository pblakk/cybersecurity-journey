# CYB 320 — Incident Response and Investigation

Completed: December 2026

## Topics covered

- Incident response planning — the incident response plan
  (IRP), roles, escalation, and why organizations fail to
  follow their own plans
- Business continuity (BCP) and disaster recovery (DRP)
  planning — business impact analysis, ranking the CIA triad
  per incident, failover, and hot / warm / cold sites
- Backup strategy — the 3-2-1 rule, offline and immutable
  backups, and testing restores
- Ransomware response — detection, containment, eradication,
  and recovery
- Digital forensics fundamentals — order of volatility,
  imaging, hashing, write blockers, and chain of custody
- Forensic law — the Fourth Amendment, the Wiretap Act, the
  Stored Communications Act, and jurisdiction problems in
  digital investigations
- Anti-forensics — timestomping, wiping, packing,
  steganography, encryption, and Tor
- Acceptable use policies and HR-driven investigations

## Tools and frameworks used

- NIST SP 800-34 (contingency planning) and NIST SP 800-86
  (forensics in incident response)
- FTK Imager, Autopsy, EnCase, and Volatility (concepts)
- Tableau hardware write blockers and Faraday bags
- SWOT analysis

## Projects completed

### Project One — Incident Response, Business Continuity, and Disaster Recovery Plan

Built an IRP, BCP, and DRP for a ransomware attack on a
Finance department, through three stepping stones and a
final 4-page plan.

### Project Two — Digital Discovery Summary

Planned an HR-approved forensic investigation of an
executive accused of misusing company computers, covering
evidence locations, chain of custody, and tools.

### Activities

- **Forensic law worksheet:** analyzed Steve Jackson Games v.
  U.S. Secret Service (1993) and the laws that apply to
  seizing digital evidence
- **Incident case study:** the 2019 FEMA data incident, where
  survivors' personal data was over-shared with a contractor
- **Personal SWOT analysis:** home technology security
- **Discussions:** AI-assisted malware (PROMPTFLUX) and
  behavioral detection, jurisdiction in the Snowden case, and
  risk management using the 2024 Change Healthcare attack

## What I understand now that I didn't before

- An incident response plan starts before anything is
  touched — report, confirm, and activate the plan, then
  identify affected assets.
- Treat everything as possibly affected until it is checked,
  but only call it infected once you know.
- Backups are only as good as where they are stored. Local
  copies give fast restores, but ransomware can reach them,
  so an offline or offsite copy is required.
- Contain first, restore second. Restoring before the
  infection is contained just gives the ransomware new files
  to encrypt.
- In forensics, how evidence is handled matters as much as
  what it shows. Without a clean chain of custody and hash
  values, strong evidence can be thrown out.
- Jurisdiction is a real obstacle — data, suspects, and
  servers can all sit in different places under different
  laws.

## Connection to malware analysis

- **Evidence handling is the same skill.** Capturing memory
  before shutdown, imaging through a write blocker, and
  hashing everything apply directly to preserving an infected
  host for analysis.
- **Anti-forensics is what malware does.** Packing, wiping,
  timestomping, and encryption are the tricks an analyst has
  to see through.
- **Behavior beats signatures.** AI-assisted malware that
  rewrites itself shows why analysts focus on what a sample
  does — persistence, command and control, exfiltration —
  rather than what it looks like.
- **Ransomware recovery depends on the analysis.** Knowing the
  strain, how it got in, and how far it spread decides how
  the organization recovers.

## What I want to go deeper on

- Memory forensics with Volatility
- Hands-on disk analysis in Autopsy
- Log-based investigations (HTB Sherlocks, TryHackMe SOC
  Level 1)

## Project details

### Project One — Incident Response, Business Continuity, and Disaster Recovery Plan

**Format:** Three stepping stones and a final plan

#### Scenario

A Finance user cannot open a critical file, and a ransom note says
it was encrypted. The company keeps monthly cumulative backups on
the local network, and departments that should be segmented are
not.

#### Approach

- **Identify:** report to the help desk, keep the computer on,
  confirm ransomware, and activate the IRP
- **Assets:** the workstation and file are confirmed; shares,
  backups, other departments, email, and the user's account are
  treated as possibly affected until checked
- **Contain:** isolate infected machines, disconnect backup
  storage, restrict access to the response team, reset
  credentials
- **Remediate:** identify the strain, check for free decryptors,
  rebuild instead of clean, restore from the newest clean backup
- **Continuity:** loaner laptops, manual workarounds, and
  unaffected cloud services keep Finance working
- **Recovery and prevention:** fix segmentation, keep a local copy
  for fast restores but add offsite and offline copies (3-2-1),
  more frequent backups, and tested failover

#### Key Lesson

Every incident calls for a different continuity plan, and the plan
has to start with what is confirmed, not what is assumed.

### Project Two — Digital Discovery Summary

**Format:** 2-3 page summary

#### Scenario

HR received a report that an executive used company computers to
run a side business and post personal ads, possibly linked to
earlier anomalous network traffic and a security incident.

#### Approach

- **AUP:** a breach if proven, but still only an accusation until
  the evidence confirms it
- **Evidence, most volatile first:** network logs (firewall, proxy,
  DNS, SIEM), the executive's laptop, the email server, incident
  records and backups, and the physical office
- **Chain of custody:** HR and legal approval, photos, evidence
  labels, custody forms, write blocker, SHA-256 hashes, sealed
  bags, locked storage, and analysis only on copies
- **Tools:** Autopsy (software) for web history, deleted files, and
  timelines; a Tableau write blocker (hardware) to protect the
  original drive

#### Key Lesson

A fair investigation protects the employee's rights and the
evidence at the same time.
