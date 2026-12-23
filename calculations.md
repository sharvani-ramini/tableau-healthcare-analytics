# Tableau Calculations
- Paid Ratio: SUM([Paid]) / SUM([Billed])
- Member Cohort (LOD): { FIXED [Member Key] : MIN([Service Date]) }
- Claims PMPM: COUNT([Claim Id]) / SUM([Member Months])
- Denial Rate: SUM(IF [Status]="DENIED" THEN 1 ELSE 0 END) / COUNT([Claim Id])
- Rolling 3M Paid: WINDOW_SUM(SUM([Paid]), -2, 0)
Parameters: Cohort (All/Chronic/High Utilisation), Date Range, Provider Region.
Filters: context filters for cohort, action filters dashboard -> provider detail.
