# <Project name> Requirements

<!-- Write this yourself, in plain words. Claude turns it into ARCHITECTURE.md, the roadmap and milestones.
     Typos are fine. Be specific about rules, limits, money, time zones and anything security-related.
     Keep it current: plain present-tense requirements, no "changed to" or changelog wording.
     Each row has an ID that milestones cite, and a release (R1 = first release, R2 = next, Later). -->

One paragraph: what the app is and who uses it.

## Open decisions

Decide before the milestone that needs them.

| #    | Question | Recommendation |
| ---- | -------- | -------------- |
| OD-1 |          |                |

## General

| ID     | Requirement                                                                                      | Rel |
| ------ | ------------------------------------------------------------------------------------------------ | --- |
| GEN-01 | Language / runtime:                                                                              | R1  |
| GEN-02 | Separate dev and prod environments; nothing that costs money is created automatically            | R1  |
| GEN-03 | Tests for all code (Jest): 100% coverage on the pure core, 90% elsewhere                         | R1  |
| GEN-04 | Production-ready, efficient design: backend reads, writes and calls kept to what each page needs | R1  |
| GEN-05 | Public pages are indexable and accessible: metadata, sitemap, `llms.txt`, JSON-LD, semantic HTML | R1  |
| GEN-06 | Concise, well-commented code; token-efficient tooling (quiet scripts, short logs, fixtures)      | R1  |

## Front end

| ID     | Requirement | Rel |
| ------ | ----------- | --- |
| APP-01 |             | R1  |

## Backend

| ID     | Requirement | Rel |
| ------ | ----------- | --- |
| API-01 |             | R1  |

## External services / APIs

-

## Domain rules

-

## Out of scope (for now)

-
