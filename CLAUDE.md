# AppForge - Spec-Driven Development Guide

## Overview

This project follows a **spec-driven development** workflow. All features must be specified before implementation begins.

## Workflow

```
1. Write Spec  →  2. Review Spec  →  3. Implement  →  4. Test  →  5. Done
```

### Step 1: Write Spec

Create a spec file in the appropriate `specs/` subdirectory:

- `specs/features/` — Feature specifications
- `specs/architecture/` — Architecture decisions (ADR)
- `specs/api/` — API interface specifications

Spec file naming: `<feature-name>.md`

Each spec must include:
- **Goal**: What this feature/change achieves
- **Background**: Why it's needed
- **Requirements**: Functional requirements (numbered list)
- **Out of Scope**: What is explicitly NOT included
- **Design**: How it will be implemented
- **Test Plan**: How it will be verified

### Step 2: Review Spec

Before writing any code, the spec must be reviewed and approved. Do not start implementation until the spec is finalized.

### Step 3: Implement

Implement according to the spec. Do not add features not described in the spec.

### Step 4: Test

Verify the implementation against the test plan in the spec.

## Spec Template

```markdown
# [Feature Name]

## Goal
[One sentence describing what this achieves]

## Background
[Why this is needed]

## Requirements
1. [Requirement 1]
2. [Requirement 2]
...

## Out of Scope
- [What is NOT included]

## Design
[How it will be implemented]

## Test Plan
- [ ] [Test case 1]
- [ ] [Test case 2]
```

## Branch Naming

- Feature: `feature/<spec-name>`
- Fix: `fix/<issue-description>`
- Spec work: `spec/<feature-name>`

## Rules

- **Never implement without a spec.** If a spec doesn't exist, create one first.
- **Specs are the source of truth.** If code diverges from spec, update one or the other explicitly.
- **Keep specs up to date.** When requirements change, update the spec before updating the code.
