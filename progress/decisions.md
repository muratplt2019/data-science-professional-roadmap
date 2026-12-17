# Technical Decision Log

This document records technical decisions,
their rationale, and their consequences throughout
the learning roadmap.

## Decision Index

| ID | Decision | Status |
|----|----------|--------|
| ADR-001 | Python as the primary programming language | Accepted |
| ADR-002 | PostgreSQL as the relational database | Accepted |
| ADR-003 | Docker for containerization | Accepted |
| ADR-004 | Git and GitHub for version control | Accepted |
| ADR-005 | Markdown for project documentation | Accepted |
| ADR-006 | Separation of public and local documentation | Accepted |

---

## ADR-001 — Python as the Primary Programming Language

**Status:** Accepted

### Context

The roadmap covers data analysis, machine learning,
artificial intelligence, and backend development.

### Decision

Use Python as the primary programming language.

### Rationale

- Extensive data science ecosystem
- Strong machine learning ecosystem
- Readable syntax
- Broad community support
- Integration with databases and APIs

### Consequences

- Access to mature scientific libraries.
- Consistent language across multiple projects.
- Performance optimization may be required for
  computationally intensive workloads.

---

## ADR-002 — PostgreSQL as the Relational Database

**Status:** Accepted

### Context

The projects require structured data storage,
analytical queries, and relational data modeling.

### Decision

Use PostgreSQL as the primary relational database.

### Rationale

- Open-source relational database
- Advanced SQL capabilities
- Transaction support
- Window functions and CTEs
- Python integration
- Vector search support through pgvector

### Consequences

- Reusable database knowledge across projects.
- Support for analytical and transactional workloads.
- Requires database administration and query optimization.

---

## ADR-003 — Docker for Containerization

**Status:** Accepted

### Context

Development environments should be reproducible
and isolated from the host system.

### Decision

Use Docker for containerized development services.

### Rationale

- Environment isolation
- Reproducibility
- Dependency management
- Deployment preparation

### Consequences

- Consistent development environments.
- Simplified service configuration.
- Additional resource usage and configuration complexity.

---

## ADR-004 — Git and GitHub for Version Control

**Status:** Accepted

### Context

Projects require version history, collaboration,
and professional portfolio management.

### Decision

Use Git for version control and GitHub for
remote repository hosting.

### Rationale

- Change tracking
- Branching and merging
- Collaboration
- Code review
- CI/CD integration

### Consequences

- Traceable development history.
- Support for collaborative workflows.
- Requires consistent commit discipline.

---

## ADR-005 — Markdown for Documentation

**Status:** Accepted

### Context

Learning progress and technical decisions require
maintainable and accessible documentation.

### Decision

Use Markdown as the primary documentation format.

### Rationale

- Native GitHub rendering
- Version control compatibility
- Simple syntax
- Portability

### Consequences

- Documentation remains close to the source code.
- Changes can be reviewed through Git.
- Documentation requires regular maintenance.

---

## ADR-006 — Separation of Public and Local Documentation

**Status:** Accepted

### Context

The repository contains professional documentation
and personal learning notes.

### Decision

Maintain public project documentation in GitHub
and keep personal learning context locally.

### Public Documentation

- README.md
- ROADMAP.md
- AGENTS.md
- progress/completed.md
- progress/decisions.md
- resources/github-repositories.md

### Local Documentation

- progress/current.md
- progress/weaknesses.md

### Rationale

- Protect personal learning notes.
- Maintain a focused professional portfolio.
- Support efficient AI-assisted learning.
- Reduce unnecessary context loading.

### Consequences

- Clear separation of documentation responsibilities.
- Local learning context requires a separate backup.
- Ignored files are unavailable in fresh repository clones.