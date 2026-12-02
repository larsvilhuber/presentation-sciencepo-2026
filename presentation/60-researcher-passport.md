# Emerging solutions

<!-- Adapted from nasem-ai-public-data/presentation/n30-emerging-solutions.md ("Building blocks", Nov 2026). -->

## Building blocks: researcher identity {.smaller}

::: {.pane .current}

- Federated university authentication systems
  - `eduroam`!
- Medicine: GA4GH Passports (NIH, ELIXIR) [@voisinGA4GHPassportStandard2021]
  - researcher identity + "visas" granting access to specific datasets
- Social sciences: ICPSR [Researcher Passport](https://researcherpassport.icpsr.umich.edu/help) [@levenstein2018a]
  - a durable credential, with "visas" per dataset and project

:::

## Building blocks: authenticated APIs

::: {.pane .action}

- APIs are ... a thing
- Medicine (GA4GH): data services check the passport's visas before granting access
- Tie APIs to **access rights** and **researcher identity**

:::
