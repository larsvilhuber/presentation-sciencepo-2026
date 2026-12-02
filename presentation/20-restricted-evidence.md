# Restricted data are the norm

<!-- Sources:
  - Nature figure: screenshot from ../../TRACE/trace-sivacor-presentation-2026/figs/ (slide "Recent Evidence", 01-problem.md)
    Tyner et al. (2026), Nature 652, doi:10.1038/s41586-025-10078-y
  - data/access_provision.csv: copied from ../../TRACE/trace-paper-2026/output/access/access_provision.csv
    (commit dab0e3e, 2026-11-28), produced by code/analysis/06_access_provision.R from the anonymized
    data in the AEA Data Editor 2025 report. Papers counted once per category; category rows overlap;
    "Any restriction" counts each paper once. -->

## Recent evidence {.smaller}

A 2026 issue of *Nature* on social science reproducibility [@tynerInvestigatingReplicabilitySocial2026]:

:::: {.panes}
::: {.pane .evidence}

- Headline: **"Half of social-science studies fail replication test"**
- But: only 30% of articles yielded data; only 24% were attempted

:::
::: {.pane .no-label}

![Fig. 2, @tynerInvestigatingReplicabilitySocial2026](images/nature-tyner2026-fig2.png)

:::
::::

```{r access-setup, include=FALSE}
library(ggplot2)
acc <- read.csv(here::here("presentation", "data", "access_provision.csv"), stringsAsFactors = FALSE)
n_papers <- acc$papers[acc$category == "No restriction"] +
            acc$papers[acc$category == "Any restriction"]
any_r <- acc[acc$category == "Any restriction", ]
lev <- rev(acc$category)
acc$category <- factor(acc$category, levels = lev)
acc$restricted <- ifelse(acc$category == "No restriction", "No", "Yes")
maxcount <- max(acc$papers)
theme_slide <- theme_minimal(base_size = 15) +
  theme(legend.position = "bottom", panel.grid.minor = element_blank(),
        panel.grid.major.y = element_blank())
```

## Most articles at the AEA use restricted data

```{r access-categories, echo=FALSE, fig.width=9, fig.height=5, dpi=200, fig.alt="Bar chart of papers by data access category"}
ggplot(acc, aes(x = category, y = papers, fill = restricted)) +
  geom_col(width = 0.7) +
  geom_text(aes(label = ifelse(category == "Any restriction",
                                sprintf("%d = %.0f%% of all papers", papers, 100 * papers / n_papers),
                                papers),
                colour = restricted),
            hjust = 1.05, fontface = "bold", size = 5) +
  scale_colour_manual(values = c(No = "black", Yes = "white"), guide = "none") +
  # same colours as the next figure: restricted = "No access" teal, which the
  # next figure partly overlays with "access obtained" blue
  scale_fill_manual(values = c(No = "#B4DE2CFF", Yes = "#1F9E89FF"), guide = "none") +
  scale_y_continuous(limits = c(0, maxcount + 80)) +
  coord_flip() +
  labs(x = "", y = sprintf("Number of papers (n = %d)", n_papers)) +
  theme_slide
```

<small>Papers assessed by the AEA Data Editor in 2025. A single paper can use several kinds of data; "Any restriction" counts each paper once.</small>

## ... and the Data Editor could access about half of them

```{r access-provision, echo=FALSE, fig.width=9, fig.height=5, dpi=200, fig.alt="Stacked bar chart of papers by access category and whether the Data Editor obtained access"}
r <- acc[acc$category != "No restriction", ]
plot_long <- rbind(
  data.frame(category = "No restriction", fill = "Not restricted",
             n = acc$papers[acc$category == "No restriction"]),
  data.frame(category = r$category, fill = "Yes", n = r$shareable),
  data.frame(category = r$category, fill = "No", n = r$not_shareable))
plot_long$category <- factor(plot_long$category, levels = lev)
plot_long$fill <- factor(plot_long$fill, levels = c("Not restricted", "Yes", "No"))
ggplot(plot_long, aes(x = category, y = n, fill = fill)) +
  geom_col(width = 0.7, position = position_stack(reverse = TRUE)) +
  geom_text(aes(label = ifelse(n > 0, n, ""), colour = fill == "Not restricted"),
            position = position_stack(vjust = 0.5, reverse = TRUE),
            fontface = "bold", size = 4.5, show.legend = FALSE) +
  geom_text(data = r, inherit.aes = FALSE, hjust = 0,
            aes(x = category, y = papers + 8, label = sprintf("%.0f%%", pct_shareable)),
            fontface = "bold", size = 5) +
  scale_colour_manual(values = c(`TRUE` = "black", `FALSE` = "white")) +
  scale_fill_manual(values = c("Not restricted" = "#B4DE2CFF", "No" = "#1F9E89FF", "Yes" = "#31688EFF"),
                    breaks = c("Yes", "No"), name = "Data Editor obtained access") +
  scale_y_continuous(limits = c(0, maxcount + 80)) +
  coord_flip() +
  labs(x = "", y = sprintf("Number of papers (n = %d)", n_papers)) +
  theme_slide
```

<small>Percentage: share of papers in each row for which the Data Editor's team obtained private access to the restricted data. Source: author's computation from anonymized data in @aeadataeditor_report2025.</small>
