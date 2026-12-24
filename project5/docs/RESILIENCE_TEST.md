# Resilience test record
| Test | Steps | Expected | Actual | Date |
|---|---|---|---|---|
| Data recovery | Delete a note, restore the table with PITR to a new table | Note present | | |
| Backup job | Check AWS Backup after 02:00 UTC | Completed | | |
| Task failure | Stop one ECS task | Replacement starts, service stays up | | |
| Request flood | Send over 300 requests in 5 minutes from one IP | WAF blocks, alarm, report | | |

Measured recovery time: ____  (target 1 hour). Data loss window: ____ (target 5 minutes).
