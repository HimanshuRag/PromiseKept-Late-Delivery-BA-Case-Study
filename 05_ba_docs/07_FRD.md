# 7. Functional Requirements Document (FRD)

| ID | Type | Requirement |
| --- | --- | --- |
| FR-1 | Functional | Flag an order as at risk when it is with the courier and the promised date is 3 days away or less |
| FR-2 | Functional | Show Late % and courier days by route, state, month and category |
| FR-3 | Functional | Remind the seller 24 hours before the handover deadline if the parcel is not handed over |
| FR-4 | Functional | Warn the operations head when weekly Late % goes above 8% |
| FR-5 | Functional | Show the customer a revised date when the order is at risk |
| NFR-1 | Non-functional | Send an alert within 15 minutes of the rule becoming true |
| NFR-2 | Non-functional | Open a dashboard page within 5 seconds |
| NFR-3 | Non-functional | Let a seller see only their own orders |

## At-risk rule (FR-1)

| Field | Rule |
| --- | --- |
| Input | Courier handover date, delivery date, promised date |
| Condition | Handover date is filled, delivery date is empty, promised date minus today is 3 days or less |
| Output | Order ID, route, promised date, days left |
| Order | Fewest days left first |
| Refresh | Every 15 minutes |

## Seller reminder rule (FR-3)

| Field | Rule |
| --- | --- |
| Input | Handover deadline (`shipping_limit_date`), courier handover date |
| Condition | Handover date is empty and 24 hours or less remain |
| Output | One message per order |

These rules describe the proposed system. It has not been built.
