# Patterns and checks

## From a question to a chart

| Question | Representation | Behavior |
|---|---|---|
| Which category has the longest queue? | Sorted horizontal bars, zero baseline, count printed at each bar | Selecting a category applies the same filter to the queue. “Clear filters” restores the full population. |
| How much of this invoice has been applied? | One bar split into applied and outstanding amounts, both labelled in the same currency | Show the original amount and any correction in ledger history. Report unapplied cash separately. |
| Is turnaround improving? | Time series over comparable periods with measured points | Leave missing intervals visibly missing. Show sample sizes and how many records lack dates. |
| Does this shipment meet the threshold? | Current value beside the target and unit | Use a text verdict and the supporting record. A single field rarely needs an entire chart. |

For a zero total, a sentence such as “No invoices in this period” carries more information than a progress ring. For restricted records, calculate counts and drill-downs from the viewer’s authorized population. A hidden group can still be exposed by an unrestricted total.

## Worked example: fleet repairs

A dispatcher opens **Repair queue** for the North depot. Put the depot selector and **Log repair** in the header. A filter strip below it holds status and assignee. With four jobs in progress and nine waiting for parts, two horizontal bars answer where work is backing up. Give each its exact count. Choosing **Waiting for parts · 9** opens those nine authorized jobs, including matches beyond the first page.

Use a shared scale. On a 0–10 axis, 9 jobs fill 90% of the track and 4 jobs fill 40%. The visible labels carry the values for screen readers and for anyone who cannot distinguish the bar colors.

```html
<figure aria-labelledby="repair-caption">
  <figcaption id="repair-caption">Open repairs · North depot · 0–10 jobs</figcaption>
  <ul class="pd-bars">
    <li>Awaiting parts <strong class="pd-number">9 jobs</strong>
      <span class="pd-track" aria-hidden="true"><span style="--pd-length:90%"></span></span>
    </li>
    <li>In progress <strong class="pd-number">4 jobs</strong>
      <span class="pd-track" aria-hidden="true"><span style="--pd-length:40%"></span></span>
    </li>
  </ul>
</figure>
```

When the queue can be filtered, turn each category label into a real button wired to the existing filter. Derive the lengths from the same counts used to populate the labels.

A weekly completion figure belongs to a different population. If six closed jobs lack dates, display “6 closed jobs have no completion date” next to the trend and explain their exclusion. Determine whether they overlap the reported completed count before adding counts or computing a percentage. If only current counts exist, omit the trend.

In the selected row, show vehicle, problem, status, owner and one next action. On mobile, keep vehicle and status in the list and offer the same details after a tap. **Mark repaired** opens the repair, shows what will change and leaves technician notes editable until confirmation. An interrupted save shows **Checking whether the repair was saved**. Restore the confirmed timestamp, actor and status once readback succeeds. Preserve the queue position on return.

## Implementation and review

- Scope the CSS to a wrapper with `data-paper-desk`. Set `data-palette="lime"` or `data-palette="glacier"` for the two light alternatives. Red follows the system setting by default. A product theme control can set `data-mode="light"` or `data-mode="dark"` on the wrapper.
- Use a solid selected background, a visible marker and `aria-current="page"` for current navigation. Use the field-outline token on interactive boundaries and the quieter divider token between rows.
- Directly label the chart or give it an accessible name and nearby equivalent values. Interactive marks need keyboard-operable controls with the same result as pointer interaction. Keep the control usable with motion disabled.
- Check sticky chrome over the busiest content in light and dark modes. Turn on reduced transparency, increased contrast and forced colors. Opaque surfaces, focus indicators and selected states should still work. At narrow width and 200% zoom, keep labels with their controls. Confine horizontal scrolling to a table that genuinely needs it.
- Exercise a distant match, a zero bucket, a restricted read, a timeout after a successful write, and a return to a filtered list. Use real or explicitly labelled sample data when reviewing the screen.
