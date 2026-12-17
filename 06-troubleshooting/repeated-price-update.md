# SQL Troubleshooting: Repeated Price Updates

## Background

During my SQL and database coursework, I encountered
an issue involving a percentage-based price update
and an automated lab grading system.

## Expected Behavior

Product prices should increase by 5% once.

## Actual Behavior

While attempting to resolve a grading issue,
repeated execution of the UPDATE statement caused
the product prices to increase cumulatively.

## Investigation

- Reviewed the SQL statement and its intended behavior.
- Compared expected prices against actual database values.
- Identified that repeated execution applied the percentage
  increase to already modified prices.
- Recognized the resulting data integrity issue.

## Resolution

Restored the affected prices to their original values
to correct the unintended cumulative increases.

## Lessons Learned

- Verify data before and after executing UPDATE statements.
- Exercise caution when rerunning data modification queries.
- Understand whether an operation is idempotent.
- Use transactions where appropriate.
- Document unexpected behavior and troubleshooting steps.

## Skills Demonstrated

- SQL troubleshooting
- Data validation
- Root cause investigation
- Data integrity
- Technical documentation
- Quality assurance
