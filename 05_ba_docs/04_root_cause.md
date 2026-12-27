# 4. Root cause

| Why? | Answer | Evidence |
| --- | --- | --- |
| Why are orders late? | The courier step takes 27.88 days on late orders, against 8.00 on on-time orders | SQL A2 |
| Why does the courier step take long? | Parcels going to another state take 11.91 days, against 4.82 in the same state | SQL A9 |
| Where is it worst? | On busy routes, São Paulo to Rio de Janeiro: 14.25% late | SQL A11 |
| When does it get worse? | Nov 2017, Feb 2018 and Mar 2018 hold 48.5% of late orders | SQL A7 |
| Why does nobody act in time? | No alert for orders at risk | Assumption |

## What about the sellers?

When a seller misses the handover deadline, 20.88% of orders arrive late, against 5.43% otherwise. That looks like the main cause, but it covers only 27.9% of late orders. In the other 72.1% the seller handed over on time. So courier routes come first and the seller reminder second.

## Limits

- The data shows where time is lost, not why the courier was slow. The courier's name is not in the data.
- These are links, not proof of cause. A pilot on one route is needed to test a fix.
