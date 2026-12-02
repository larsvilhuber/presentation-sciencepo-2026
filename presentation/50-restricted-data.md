# Data that cannot be redistributed

## Example 1: US FOIA data {.smaller}

:::: {.panes}
::: {.pane .example}

- Researcher has obtained data through a "Freedom of Information Act" (FOIA) request [@goncalvesFewBadApples2021]
- Data are delivered into the "public domain"
- But: data contain names of arresting officer, and name of (uncharged!) individuals arrested, and their address.

:::
::: {.pane .no-label}

[![@goncalvesFewBadApples2021](images/goncalves2021-aer.png)](https://doi.org/10.1257/aer.20181607)

:::
::::

## Solution 1: Voluntary restricted access {.smaller}

:::: {.panes}
::: {.pane .remedy}

- No US law or ethics boards prohibits the posting of such data - because already in the public domain!
- Ethical concerns vs. accessibility
- **Solution**: Deposit at ICPSR with restricted access controls [@goncalvesSupplementaryDataFew2021]

:::
::: {.pane .no-label}

[![Restricted data](images/goncalves2021-aer-supplemental.png)](https://doi.org/10.3886/E123921V1)

:::
::::

## Example 2: Data collection becomes subject to GDPR {.smaller}

:::: {.panes}
::: {.pane .example}

- @ahrsjoIdentityCourtDecisionMaking2024
- Identified data collected from public sources (Stockholm court archive)
- Combined, they fall under **GDPR**: not suitable for an open repository (openICPSR, Zenodo)

:::
::: {.pane .no-label}

[![@ahrsjoIdentityCourtDecisionMaking2024](images/ahrsjo2024-aejpol.png)](https://doi.org/10.1257/pol.20220802)

:::
::::

## Solution 2: Self-deposit with a national archive (SND) {.smaller}

<!-- Source: reproducibility-ethics talk (2026-10-20; transcript ~01:12:43; book/04-publishing-with-controls.md)
     and AEA Data Editor blog post 2026-11-11-zenodo-restricted-deposit.md
     Screenshots taken 2026-12-01 (aeaweb.org article page; SND landing page via doi.org/10.58141/27j7-8606) -->

:::: {.panes}
::: {.pane .remedy}

- Data subject to **GDPR**: somebody needs to verify that *each use* complies
- [Swedish National Data Service (SND)](https://snd.gu.se/en/describe-and-deposit-data): authors self-deposit, the archive manages access
- Main package on openICPSR [@ahrsjoCodeIdentityCourt2024], restricted data on SND [@ahrsjoDataIdentityCourt2023]
- Similar archives in France and Germany

:::
::: {.pane .no-label}

[![SND deposit](images/ahrsjo2024-snd.png)](https://doi.org/10.58141/27j7-8606)

:::
::::
