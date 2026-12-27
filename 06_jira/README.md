# 06_jira

[`jira_backlog.csv`](jira_backlog.csv) has 24 work items: 3 epics, 15 tasks and 6 user stories.

| Sprint, 1 week each | Goal | Points |
| --- | --- | --- |
| 1 | Data ready, board ready | 4 |
| 2 | SQL answers | 13 |
| 3 | Excel checks, root cause, impact | 6 |
| 4 | BRD, FRD, process maps | 7 |
| 5 | Dashboard, UAT, GitHub | 18 |

Four stories carry the label `proposed-system`. They describe the alert system in the BRD, which is not built here.

## How to import

1. In Jira, open Settings, then **System**, then **External system import**, and pick **CSV**. You need to be the site admin. Menu names can differ by version.
2. Choose `jira_backlog.csv` and your project.
3. Match the columns: Work item ID, Parent, Summary, Work type, Description, Priority, Story Points, Labels.
4. In the Backlog, create Sprint 1 and drag in the items labelled `sprint-1`.

If the import gives trouble, create the 3 epics and the Sprint 1 tasks by hand.

![Board plan](board_plan.png)

> The picture shows the planned board, not a screenshot. Real Jira screenshots will be added as the sprints are done. This is a solo project, so there was no Scrum team.
