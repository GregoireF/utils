# Write a security assessment

OSPS SA-03.01 asks each repository for a security assessment, and SA-03.02,
at level 3, for a threat model. One page covers both. Put it in the
repository's docs, link it from `SECURITY.md`, and follow the structure of
[utils' own](../explanation/security-assessment.md).

1. **What the project is worth to an attacker.** Name the assets: the data
   it handles, the credentials it holds, the systems it can change, and
   the people who run it. Say which property matters for each:
   confidentiality, integrity, or availability.
2. **Attack surface.** List every entry point: command-line arguments,
   files it reads, network calls, dependencies, CI workflows, release
   channels. For each, say who controls it and what it can change.
3. **Threats and mitigations.** Go through
   [STRIDE](https://learn.microsoft.com/en-us/azure/security/develop/threat-modeling-tool-threats)
   for each entry point: spoofing, tampering, repudiation, information
   disclosure, denial of service, and elevation of privilege. For each
   threat, write an example, what stops it, and what is left.
4. **Residual risks.** State the risks you accept and why.
5. **Review date.** Write the date, and when the page is reviewed again:
   at least with each new entry point or new kind of release.

Keep it short and concrete. A threat without an example is not useful,
and a mitigation is something that exists today, never a plan; a plan
goes under residual risks.
