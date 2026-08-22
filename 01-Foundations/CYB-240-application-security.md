# CYB 240 — Application Security

Completed: August 2026

## Topics covered

- Application security fundamentals — the OWASP Top 10
  and the most critical web application security risks
  affecting modern software
- Client-side vs. server-side scripting risks — where
  logic and data should live in a web application and
  why that placement is a security decision
- Fundamental security design principles — complete
  mediation, layering, and other principles used to
  evaluate and harden application architecture
- Cookie security — session vs. persistent cookies,
  HTTP-only, Secure, and SameSite attributes, and why
  sensitive data should never live in a plain-text cookie
- Vulnerability identification — mapping real system
  specifications to specific OWASP categories and CVEs
- The software development life cycle (SDLC) — the role
  of a security analyst in advising developers rather
  than writing code directly

## Tools used

- OpenVAS — vulnerability scanning and report analysis
- Kali Linux (curl) — manual verification of remediation
  through direct HTTP method testing

## Projects completed

### Project One — Vulnerability Summary Report

Selected two vulnerabilities from an OpenVAS scan report
(a Server-tier PHP vulnerability and an Other-tier HTTP
Dangerous Methods finding), researched a real industry
incident tied to each, and documented remediation
evidence, including a genuine OS-compatibility dead end
on an unsupported Windows Server 2008 host that had to
be explained rather than fully resolved.

### Project Two — Recommendations Report

Acted as a security analyst reviewing a three-tiered
application design for a financial services client
relationship management system. Identified two design
issues (client-side authentication and unencrypted
transactions over cleartext HTTP), mapped each to its
OWASP category, and recommended a specific fundamental
security design principle to correct each one.

## What I understand now that I didn't before

- A finding is not automatically fixed just because the
  fix seems straightforward. The PHP remediation on
  Project One hit a real wall: the vulnerable version
  couldn't be replaced because the operating system
  underneath it was too old to support anything newer.
  Sometimes the correct professional answer is explaining
  the remediation path rather than completing it.
- Security design principles are not abstract theory —
  they are the justification you give a development team
  for why a specific fix matters, not just what the fix
  is. Naming the actual principle behind a recommendation
  is what makes it defensible.
- Client-side code can never be a trusted enforcement
  point. Anything that determines access, currency,
  scoring, or another consequential outcome has to be
  validated server-side, no matter how convenient it is
  to handle on the client.
- Cookies were never designed to hold sensitive data
  securely. They were built to give a stateless protocol
  memory, and the industry has been retrofitting security
  onto that lightweight format ever since.

## Connection to malware analysis

- **Vulnerability-to-CVE mapping is the same skill
  malware analysts use daily.** Tying a system
  specification to a specific OWASP category or CVE in
  Project One is the same workflow as identifying which
  known vulnerability a malware sample is actually
  exploiting.
- **Understanding legitimate application architecture
  makes malicious deviations obvious.** Knowing where
  authentication, encryption, and validation are supposed
  to live in a properly designed application makes it much
  faster to recognize when malware or an attacker has
  abused a weak point, such as unvalidated client input
  or an unencrypted channel.
- **Cookie and session analysis connects directly to
  web-based malware and credential theft.** Info-stealer
  malware frequently targets exactly the plain-text
  cookies and session data covered in this course; knowing
  what a properly secured cookie looks like makes spotting
  an exposed one immediate.
- **Fundamental security design principles give structure
  to root-cause analysis.** Explaining why an attack
  succeeded in terms of a violated design principle,
  such as a missing complete mediation check, produces a
  clearer analyst report than describing the technical
  mechanism alone.

## What I want to go deeper on

- Real-world CVE research workflows — going beyond
  mapping a vulnerability to a category and into
  reading full CVE writeups and proof-of-concept code
- PKI and certificate abuse — how malware and attackers
  forge, steal, or abuse trusted certificates, building
  on the CA work from CYB 300
- Secure coding review — reading actual application
  source code to identify the same class of
  vulnerabilities covered here, rather than working from
  a pre-written scenario
