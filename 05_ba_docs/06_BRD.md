# 6. Business Requirements Document (BRD)

> Case study document. The findings use real Olist data. The stakeholders and requirements are an assumed scenario.

## 1. Background

The marketplace gives every customer a delivery date. From September 2016 to August 2018, 6.85% of 95,082 delivered orders missed it, by 10.6 days on average. Late orders score 2.27 in reviews, against 4.29.

## 2. Objective

Lower the late rate from 6.85% to about 5.3% within 6 months of launch.

## 3. Scope

| In scope | Out of scope |
| --- | --- |
| At-risk order list | Payments and returns |
| Route dashboard | New courier contract |
| Seller reminder | Changes to the promised date rule |
| Busy-week warning and revised date | Mobile app redesign |

## 4. Stakeholders

Operations head (owner), operations executives, courier partner, seller team, sellers, customers and IT team.

## 5. Key findings

- The courier step takes 27.88 days on late orders, against 8.00 on on-time orders.
- In 72.1% of late orders, the seller handed over on time.
- Rio de Janeiro has 12.8% of orders and 22.9% of late orders.
- Three busy months hold 48.5% of late orders.

## 6. Requirements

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

## 7. Assumptions and constraints

- No at-risk alert exists today.
- The data covers 2016 to 2018 and does not name the courier.
- The 3-day, 24-hour and 8% limits are starting values, to be agreed with the operations head.

## 8. Risks

| Risk | Response |
| --- | --- |
| Too many alerts, so people ignore them | One alert per order |
| Courier partner cannot add capacity | Start with one route, SP to RJ |
| The fix does not lower the late rate | Run a pilot and compare before a full launch |

## 9. Expected impact

If Rio de Janeiro reaches the rate of the other states and the reminder fixes half of the seller-related late orders elsewhere, the late rate falls to about 5.27%. This is an estimate.

## 10. Approval

| Role | Name | Date |
| --- | --- | --- |
| Operations head | | |
| Courier partner | | |
| IT lead | | |
