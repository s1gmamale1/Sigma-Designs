---
name: tuff-designs-paper-desk
description: Use when designing or reviewing data-rich workspaces with compact navigation, searchable queues, actionable charts, readable records or multi-step approvals, especially when the brief calls for the Paper Desk look, precise red-on-paper controls, Fresh Lime, or Glacier & Ink.
---

# Paper Desk

Give the person doing the work the current scope, the evidence for a decision, and an action with a visible outcome. A dispatcher, analyst and claims reviewer can use the same components with different records and permissions.

## Build the working surface

1. **Choose the page by its job.** A directory answers “which record?” with search, filters, compact rows and pagination. A queue answers “what needs attention next?” with deadline, owner and next action. A record answers “what happened here?” with identity, status, evidence, action and history. A dashboard earns its space by answering a question across records.
2. **Keep context near the action.** Put the current workspace or role in the header. In the content area place the page title and primary action together, followed by filters and results. Return from a record to the same filters, page and scroll position. On a phone, keep identity, state and next action visible and move secondary columns into the detail view.
3. **Show the shape of the data.** Use zero-based horizontal bars to compare categories, a directly labelled stacked bar for mutually exclusive parts of a known whole, and a line with measured points for a trend. Pair the chart with exact values and a keyboard-accessible table or list. Show population, period, unit, freshness and relevant missing data. Let a chart segment open the corresponding filtered rows when the viewer can read them.
4. **Give each material a job.** Use shallow translucent chrome on the header or navigation. Keep text, tables, forms and chart labels on opaque surfaces. Start with 14/20 system body type, 13/18 supporting text and a 28/36 page title. Give a record card a 20px radius, a boxed field 10px and a compact action 12px. Reserve pills for prominent actions. Leave space between adjacent field labels and controls.
5. **Make outcomes legible.** A chip combines a word with a distinct shape or icon. If two choices share a title, include the actual role and, where needed, the workspace or assignment. Check that the resulting visible and accessible labels distinguish the choices. Distinguish an empty queue, no filter matches, missing access and an unavailable read. Keep entered values after a refusal. A timeout leaves the outcome unconfirmed until a readback or same-operation retry establishes what was saved.

## Choose the colorway

| Colorway | Primary action | Links and selection |
|---|---|---|
| Paper Red, default | White on red `#EC031D` | Red ink `#D0021A`; selected row `#FDE7EA` |
| Paper Red in dark mode | White on the same red | Coral `#FF6B7A` on velvet `#1D1322`; white focus ring |
| Fresh Lime, light | Ink `#17201B` on lime `#C0F564` | Leaf `#355A13`; selected row `#E2F1C9` |
| Glacier & Ink, light | White on deep teal `#145A51` | Teal links; selected row `#D9EBEE` |

Switch the palette without changing navigation, chart definitions or workflows. Keep primary, selected, success, attention and error as separate token roles. An ordinary “Save” may be red and a failed save still needs an error label and recovery action.

Use the [scoped CSS tokens and component recipes](assets/tokens.css) for the four treatments, solid glass fallbacks and keyboard focus. For chart choices, detail transitions and a worked non-university example, read [Patterns and checks](references/patterns-and-checks.md).
