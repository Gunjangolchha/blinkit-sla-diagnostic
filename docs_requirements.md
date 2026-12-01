***BLINKIT 10-MIN DELIVERY SLA DIAGNOSTIC***

***PART A: Requirement and KPI Definition***

1\.  Stakeholder grid

| STAKEHOLDER | INTEREST | INFLUENCE | QUADRANT | ACTION TO TAKE |
| :---- | :---- | :---- | :---- | :---- |
| **Regional Operations Director**  | Cares a lot | Can change, approve, or block it. | Manage closely. | Agree the business question. Run requirements playback, align on the 80%cell target, and review weekly diagnostic findings to trigger interventions. |
| **Dark-store Cluster managers** | Cares a lot | Cannot change the work. | Keep  informed. | Validate store-level causes, review cluster/hour findings and own corrective actions at their store. |
| **Data \&Analytics engineering Lead (DATA TEAM)** | Cares a lot | Can change, approve, or block it. | Manage closely. | Confirms SQLite schema definitions, COUNT(delivery\_minutes) denominator, and \<= 10 boundary logic before Part B queries run.  |
| **Finance \&SLA compliance Team** | Cares less | Can change the work. | Keep satisfied.  | Reconcile our overall compliance baseline with Finance’s weekly SLA numbers so there is only one version of the truth. |
| **Rider-fleet Lead** | Cares a lot | Cannot change the work. | Keep informed. | Validate rider allocation and hand-off explanations; review fleet-related patterns and coordinate operational changes.  |
| **Category team** | Cares less | Cannot change the work. | Monitor.  | Share relevant category-level findings and gather context on demand or product mix; provide concise weekly updates. |

 

***Quadrant rule:*** high interest \+ high influence \= Manage Closely; high interest \+ low influence \= Keep Informed; low interest \+ high influence \= Keep Satisfied; low interest \+ low influence \= Monitor.

***Official-number ownership:*** The Regional Operations Director is the accountable owner for the official SLA/KPI definition and target. The rider-fleet lead should validate operational timestamp meanings used to calculate delivery time. The data team implements the agreed calculation but does not independently redefine the official SLA.

2\. QUESTIONS AND PLAYBACK

**REWRITTEN QUESTIONS**

 1\. Original:  
 **"Do you want a bar chart or a line chart?"**

* **Why it was poor:** It jumps straight to visual chart types before establishing what comparison or decision the director needs to make.  
* **Rewritten: "**When you review weekly delivery performance, what comparison helps you decide where to act first—differences across dark-store clusters, shifts across hours of the day, or day-by-day trends over the four weeks?"


 2\. Original:  
 **"Should it be real-time?"**

* **Why it was poor:** It asks a closed yes/no question about an expensive technical feature instead of uncovering how quickly operational teams actually act on the data.  
* **Rewritten:** "How quickly do you need to spot a slipping cluster or hour band, and how often can store and rider-fleet teams realistically adjust staffing or dispatch?"

3\. Original:   
**"Do you need every late order listed?"**

* **Why it was poor:** It focuses on raw row-level volume rather than the level of grouping required to diagnose systemic bottlenecks.  
* **Rewritten:** "What level of detail—such as dark-store cluster, hour band, or product category—do you need to pinpoint the root cause of late deliveries and assign an owner?"

***PLAYBACK***

You currently see a single city-wide weekly delivery average that signals performance is slipping, but it hides where the 10-minute promise is actually breaking down. What you need is a clear, trustworthy diagnostic that pinpoints which dark-store clusters, hour bands, and product categories are missing the 80% on-time target, and separates genuine operational bottlenecks from small-sample noise.   
To deliver this, I will first lock down the metric rules, then segment the 4-week SQLite dataset (6,000 orders across 12 dark stores) in SQL, validate the worst-performing cluster × hour-band cells with 95% confidence intervals and boundary checks in a spreadsheet, and deliver a written 5-worksheet dashboard specification alongside a concise one-page executive report.  
3\. ASK    NEED     BUILD

| *WHAT SHE ASKED FOR* | *WHAT SHE NEEDS* | *WHAT WE WILL BUILD* |
| :---- | :---- | :---- |
| Real-time dashboard | Information at a cadence that supports decisions. | Weekly review dashboard, not real-time alerting. |
| Every late order | Quickly locate weakest cluster/hour patterns | Ranked cluster |
| One city-wide average | Actionable comparisons | City, cluster, hour-band and category breakdowns plus daily trend. |
| Add riders everywhere | Evidence for targeted capacity | Ranked bottleneck cells and focus- order extract. |
| Protect the promise | Measurable success threshold | 80% reference and fixed delivered-only KPI. |

**Need statement:** The regional operations director needs to identify and prioritise cluster-and-hour combinations for staffing, rider deployment or promotion decisions each week so that every cluster and hour band can reach at least 80% on-time compliance.

4\. KPI DEFINITION

| *FIELD* | *DEFINITION* |
| :---- | :---- |
| Name  | Sub \-10- minute compliance |
| Definition  | Percentage of delivered orders with delivery time of 10 minutes or less; cancelled orders are excluded. |
| Question answered | What share of completed deliveries met the 10-minute promise overall and within each segment? |
| Formula  | SUM(within\_sla) \* 100.0 / COUNT(delivery\_minutes) where within\_sla=1 when delivery\_minutes \<= 10; denominator is delivered orders only (non-NULL delivery minutes). |
| Counted on  | Delivered orders only; cancelled orders excluded. |
| Date used | order\_date |
| Cut by | City, cluster, hour band, product category; trend by order date. |
| Target  | At least 80% in every cluster and every hour band. |
| Deadline  | At the end of the next quarter. |
| Starting point | 79.01% overall for 2026-10-05 to 2026-11-01. |
| Owner  | Regional operations director. |
| Source  | orders in blinkit\_sla.db, joined to dark\_stores and hour\_bands for segmentation. |

**Boundary note:** Exactly 10 minutes counts as on time, so the agreed rule is delivery\_minutes \<= 10\. This dataset gives 79.01% under the inclusive rule but 57.75% under a strict \< 10 rule. The difference is material; the boundary must be fixed to avoid inconsistent reporting and decisions.

5\. DECISION LOG AND SCOPE

Decision log

| DATE | DECISION | ROLE AGREEING | WHY IT MATTERS |
| :---- | :---- | :---- | :---- |
| 2026-11-24 | Delivered orders only; cancelled orders excluded. | Regional operations director, data/BL lead, store operative representative | Cancelled orders have no delivery duration and must not distort compliance. |
| 2026-11-24 | Exactly 10 minutes is on  time(\<=10) | Regional operations director, data/ BI lead | Fixes the KPI boundary for all downstream work. |
| 2026-11-24 | Weekly review rather than real-time alerting. | Regional operations director, Rider-fleet lead | Matches the actual action cadence. |

**Out of scope**

* **Real-time streaming and alerts:** weekly review is sufficient and daily action is not possible.  
* **A live queue of every late order:** the decision need is pattern identification; only a focus-cell extract is supplied.  
* **Automated rider scheduling or promotion suppression:** the dashboard informs human decisions; it does not execute them.  
* **Causal attribution:** the simulated data lacks traffic, weather, staffing and promotion exposure, so patterns are not proof of cause.

