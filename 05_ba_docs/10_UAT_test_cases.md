# 10. UAT test cases

| ID | Story | Scenario | Expected result | Status |
| --- | --- | --- | --- | --- |
| UAT-1 | US-1 | Order with the courier, promise in 2 days | Order is on the at-risk list | Planned |
| UAT-2 | US-1 | Order already delivered | Order is not on the list | Planned |
| UAT-3 | US-2 | Open Root cause page, find SP to RJ | 14.25%, same as SQL A11 | To run after the Power BI build |
| UAT-4 | US-3 | Deadline in 24 hours, parcel not handed over | Seller gets one reminder | Planned |
| UAT-5 | US-4 | Weekly Late % of 8.1%, then 7.9% | Warning for 8.1%, none for 7.9% | Planned |
| UAT-6 | US-5 | Open an at-risk order as a customer | Revised date is shown | Planned |
| UAT-7 | US-6 | Pick one category | Every visual changes | To run after the Power BI build |

The alert system has not been built, so its tests are planned only. Dashboard tests will be run on the finished Power BI file.
