# utils documentation

utils holds the norms of the GregoireF repositories: commit types, labels,
tool settings, security policies, and the community files. Each norm is
written once, in CUE, and turned into the files the tools read. The docs
follow [Diátaxis](https://diataxis.fr): one part per need.

## Learn

- [Your first norm change](tutorials/first-norm-change.md): add a label,
  see every file it reaches, and take it back.

## Do a task

- [Change a norm](how-to/change-a-norm.md)
- [Add a tool schema](how-to/add-a-tool-schema.md)
- [Read the norms from a tool](how-to/read-the-norms.md)
- [Update a pinned tool](how-to/update-a-pinned-tool.md)
- [Write a security assessment](how-to/write-a-security-assessment.md)

## Look something up

These pages are generated from `norms/`, so they always match it.

- [Commit types](reference/commit-types.md): types, gitmoji, branch
  prefixes, releases, limits, and the header pattern
- [Labels](reference/labels.md)
- [Security policies](reference/security.md): SCA, SAST, licenses, secrets
- [OSPS Baseline coverage](reference/osps.md)
- [Project kinds](reference/project-kinds.md): what each kind of project
  takes and must prove
- [Distribution](reference/distribution.md): how each configuration and
  package reaches a repository
- [Pinned tools](reference/tools.md)
- [Tasks](reference/tasks.md)

## Understand

- [Architecture](explanation/architecture.md): how a norm becomes a file,
  and how each check proves it
- [Who owns what](explanation/ownership.md): utils, iac, actionshelf,
  ship-it, the templates, and the repositories
- [Security assessment](explanation/security-assessment.md): what utils is
  worth to an attacker, and what stops them
- [Decisions](adr/): one ADR per choice, with the measurements behind it
