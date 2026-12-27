# 8. User stories

**Epics:** E1 Data and analysis, E2 Alerts, E3 Dashboard

| ID | Epic | User story | Priority | Points |
| --- | --- | --- | --- | --- |
| US-1 | E2 | As an operations executive, I want a list of at-risk orders, so that I can chase the courier before the promise breaks. | Must | 5 |
| US-2 | E3 | As an operations head, I want Late % by route, so that I know which route to fix first. | Must | 3 |
| US-3 | E2 | As a seller, I want a reminder before my handover deadline, so that I hand over on time. | Should | 3 |
| US-4 | E2 | As an operations head, I want a warning in busy weeks, so that I can arrange extra capacity. | Should | 3 |
| US-5 | E2 | As a customer, I want a revised date when my order is at risk, so that I can plan. | Should | 5 |
| US-6 | E3 | As an analyst, I want to filter by category, so that I can compare products. | Could | 2 |

## Acceptance criteria

**US-1**
- Given an order is with the courier and the promised date is 3 days away or less, when the list refreshes, then the order is shown.
- Given an order is delivered, when the list refreshes, then it is not shown.

**US-2**
- Given I open the Root cause page, when I look at SP to RJ, then I see 14.25%, the same as SQL.

**US-3**
- Given a parcel is not handed over, when 24 hours remain, then I get one reminder.
- Given I have handed over, when 24 hours remain, then I get no reminder.

**US-4**
- Given weekly Late % is above 8%, when the week closes, then I get a warning.
- Given it is 8% or less, then I get none.

**US-5**
- Given my order is at risk, when I open it, then I see the revised date.

**US-6**
- Given I pick a category, when the page updates, then every visual changes.
