## CYB 300 — System and Communication Security

Completed: August 2026

## Topics covered

- Automation and orchestration for security operations —
  using scripts to perform repeatable administrative and
  security tasks instead of manual configuration
- Bash scripting fundamentals — variables, compound
  conditionals, repetition structures (for/while/until),
  and proper commenting practices
- PowerShell scripting — automating Active Directory user
  and organizational unit creation
- Public key infrastructure (PKI) — building a certificate
  authority with OpenSSL, generating keys and certificates
  to organizational specifications, and issuing signed
  certificates
- System hardening — translating broad industry guidelines
  (CIS Benchmarks, NIST SP 800-53, DISA STIGs) into a
  specific, testable organizational baseline
- Fundamental security design principles — complete
  mediation, separation of domains, and layering, applied
  to real infrastructure decisions rather than theory

## Tools used

- Bash (Linux/Ubuntu) — group and user provisioning
  script, network ping sweep script, baseline hardening
  script
- OpenSSL — certificate authority creation, key
  generation, and certificate signing
- PowerShell / Active Directory Users and Computers —
  scripted user provisioning on Windows Server
- Linux command line (hostnamectl, timedatectl, xset,
  tail, syslog) — verifying and evidencing every
  hardening requirement

## Projects completed

### 6-3 Activity — Scripting Administrative Tasks

Wrote two original bash scripts, each incorporating a
repetition structure, a compound conditional statement,
and variable declaration and usage. One script created
three security groups and provisioned twelve user
accounts with correct group assignment based on a
numeric range check. The other performed a ping sweep
across a full /24 network, using a compound conditional
to identify and log every reachable host with an
odd-numbered IP address.

### Final Project — System and Communication Security Paper

Built a single executable hardening script covering five
baseline requirements for a relocated asset (hostname,
time zone, running processes, screensaver idle lock, and
security log retention), evidenced each requirement with
command output from the live system, then created a
Certificate Authority with OpenSSL that met exact
organizational specifications for hash algorithm, key
type, key length, subject fields, and validity period.
Closed with a written analysis connecting the CA's design
to two fundamental security design principles and the CIA
triad, and an operating system security-configuration
checklist tying the baseline back to industry guidelines.

## What I understand now that I didn't before

- A script that runs without errors is not the same as a
  script that is correct. Several early runs of the
  hardening and CA scripts completed cleanly but were
  quietly wrong (a stale root-owned file, a single missing
  letter in a filename) — reading the actual output, not
  just checking for a clean exit, is what catches that.
- Fundamental security design principles have to match a
  specific, named source list, not just sound reasonable.
  I initially cited a principle that wasn't part of the
  course's official framework at all, and separately
  claimed something about my own PKI setup that wasn't
  actually true of what I had built. Being precise about
  what a script or system actually does, versus what would
  be true in an idealized version of it, matters.
- Isolating a certificate authority is a real, standard
  industry practice, not something specific to this
  assignment. NIST's own zero trust guidance confirms
  that root CAs are typically kept offline and separate
  from the systems that consume their certificates.
- Bash's quoting and spacing rules are unforgiving but
  learnable. Once I understood why `[ 5 -gt 3 ]` needs
  exact spacing around every bracket, debugging became
  systematic instead of guesswork.

## Connection to malware analysis

- **Scripting is the same core skill in either direction.**
  The loops, conditionals, and variables used here to
  provision users or sweep a network are the same
  constructs used to automate malware triage, batch
  IOC extraction, or parse large log files during
  analysis.
- **PKI and CA knowledge is directly relevant to
  detecting spoofed or abused trust.** Understanding how
  a legitimate certificate authority is supposed to be
  built and isolated makes it much easier to recognize
  when malware is using a forged, self-signed, or
  improperly trusted certificate to appear legitimate.
- **Hardening baselines define the normal a malware
  analyst measures against.** Knowing what a properly
  hardened system's configuration should look like, screen
  lock timing, log retention, patch state, makes
  deviations caused by malware or an attacker's
  persistence mechanism stand out immediately.
- **Debugging scripts under pressure is training for
  live incident work.** Working through repeated,
  unexpected script failures during this project, reading
  error output, forming a hypothesis, testing it, mirrors
  the same iterative process used when a malware sample
  behaves unexpectedly in a sandbox.

## What I want to go deeper on

- Automating malware analysis workflows specifically,
  rather than general system administration tasks, using
  the same scripting foundation built here
- Certificate and code-signing abuse techniques used by
  real malware families, building directly on the CA work
  from this course
- Writing hardening and detection scripts in Python
  rather than Bash/PowerShell, since Python is more
  common in analysis tooling
