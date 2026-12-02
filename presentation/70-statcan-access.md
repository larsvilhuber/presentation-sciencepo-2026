# Tiered access: Statistics Canada

<!-- Sources checked 2026-12-01:
     https://www.statcan.gc.ca/en/microdata (modified 2026-11-16)
     https://www.statcan.gc.ca/rdc-cdr/eng (modified 2026-11-17)
     https://www.statcan.gc.ca/en/microdata/data-centres/faq (modified 2026-07-27)
     NOTE: statcan.gc.ca describes a "continuum of data access"; the CRDCN vRDC page has the CCT score x Level 1/2 matrix.
     NOTE: No source found for automatic approval based on *previous projects*;
           "pre-approved" status is based on rank/role (see slide). -->

## A continuum of access {.smaller}

> "Self-serve access solutions, available with minimal restrictions, evolve into secure access solutions"
> -- [Statistics Canada](https://www.statcan.gc.ca/en/microdata)

| Category | Access | Who / where |
|---|---|---|
| Automated data ingestion | API, Web Data Service | anyone |
| Data products | tables, visualizations | anyone |
| Public use microdata files (PUMF) | download / subscription | anyone / subscribing institutions |
| Self-serve tabulation | Real Time Remote Access (RTRA) | submit code, get non-confidential tables |
| **Confidential microdata** | Virtual Data Lab, virtual RDC, physical RDCs | *deemed employees*, approved projects |

## Confidential microdata: safe people, safe settings

- Users must "become deemed employees of Statistics Canada"
- Where: "Statistics Canada premises (e.g., Research Data Centres), secure rooms, authorized workspaces (e.g., personal residence)"
- Virtual Data Lab: access "depending on the sensitivity of the data"
- Outputs: "vetted for confidentiality by Statistics Canada employees before being released"

[Source: statcan.gc.ca/en/microdata](https://www.statcan.gc.ca/en/microdata)

## Where access happens: data sensitivity × researcher level {.smaller}

<!-- Source: https://crdcn.ca/virtual-research-data-centre-vrdc-2/ (fetched 2026-12-01; no page date shown).
     CRDCN calls these "Level 1"/"Level 2" accreditation, not "Tier". -->

Each file gets a **Confidentiality Classification Tool (CCT)** score, 0 (low risk/sensitivity) to 9 (high).

| Researcher | Data (CCT) | Authorized workspace (remote, e.g. home) | Secure room (RDC, no staff) | StatCan premises (RDC, staff present) |
|---|---|:-:|:-:|:-:|
| Level 1 | 0--9 | | | ✓ |
| Level 2 | ≤ 7 | ✓ | ✓ | ✓ |
| Level 2 | 8 | | ✓ | ✓ |
| Level 2 | 9 | | | ✓ |

- **Level 1**: "All researchers will be eligible"
- **Level 2**: researchers "affiliated with a partner that is a Collaborating Institution of the CRDCN"
- "Nearly 80% of microdata files meet the criteria for remote access"

[Source: CRDCN, Virtual Research Data Centre](https://crdcn.ca/virtual-research-data-centre-vrdc-2/)

::: {.notes}
Trust in the *institution* (and its accountability for its researchers) unlocks access locations. A violation can cost the researcher's accreditation "or even a loss of accreditation for the institution".
:::

## Project approval: who is "pre-approved"? {.smaller}

- Each project still needs Statistics Canada approval, but **peer review** is waived for some PIs:

> "A peer review process or equivalent is required for non pre-approved applicants."

- **Pre-approved**: tenured Associate or Full Professor at an accredited Canadian university, *or* a current or past Academic Director of an RDC
- Others: funded through an adjudicated process (approval letter), peer-review form, or (students) supervisor letter
- Replication studies: "must apply ... following regular application procedures"

[Source: RDC application process](https://www.statcan.gc.ca/rdc-cdr/eng); [RDC FAQ](https://www.statcan.gc.ca/en/microdata/data-centres/faq)

::: {.notes}
Trust is attached to the *person* (rank, track record as RDC director), not re-litigated per project.
:::
