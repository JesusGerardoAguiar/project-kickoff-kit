---
name: estimate-check
description: Check a sold estimate against the SOW, timeline, discovery findings and your team's DevOps standard. Split the hour buckets across design, development, QA and DevOps, and flag every moved hour.
---

# Estimate check

Use this skill when a project has a sold estimate or SOW and you must show how the hours split across the disciplines, or check the estimate after discovery. The output is one doc with a summary, a line-by-line table and flags.

## 1. The rule for sold hours

The SOW hours are **sold** hours. The total is a contract value.
- Never just cut a line. If a line is too big, move the hours to another line and say so: "adding 24 h from Middleware foundation here".
- Every moved hour appears two times: "Moved out: 24 h to X" on the source line, and "24 h from Y" on the target line.
- New work that no line can fund is a **new** hour. Show it apart from the moved hours, with a reason.
- Do not count one piece of work in two lines. If a part now has its own line, take its hours out of the old line.
- Do not re-count areas that the person already agreed.

## 2. Collect the inputs

- The SOW or estimate: each bucket, its hours, and the assumptions text. Copy the numbers exactly. Check that the buckets add up to the total.
- The timeline: phases, dates, launch cohorts. Use it to check that the hours fit the weeks and the team size.
- Discovery outputs: ADRs, actor catalog, POC results, meeting notes. These show what changed since the sale.
- Hours already spent (timesheets), if the person gives them.
- Your team's DevOps estimation standard. Read `standards/devops.md` and any current standard that the person gives you. If there is no standard, ask the person for one. If none exists, estimate each DevOps task from the project inputs and mark the numbers as assumptions.
- Follow the rules of that standard for environments, hosting and testing. If the project has fewer environments, remove those stories and say so. If the project differs from the standard, say how.

## 3. Split the buckets

If the SOW gives buckets that are not split by discipline, split each bucket into **Design, Development, QA, DevOps** (and PM or Discover if the SOW has them). For each split, give the reason in one line.

Default guides (change them when the project is different, and say why):
- A CMS-based marketing site (for example on Webflow): split the hours across design, development and QA using your team's usual proportions or the scope of each task. Estimate DevOps using your team's DevOps standard.
- Localization with a translation proxy (for example GTranslate or Weglot): add DevOps for the proxy domain and DNS per language, QA per language, and SEO checks (hreflang, sitemaps). A proxy is not Webflow Localize. Say which one the project uses.
- Integrations (CRM, PIM, DAM, forms): one development line per integration, plus QA for each flow end to end.
- Lower environments add QA and DevOps time for each environment.

Use the timeline to check the split: the design hours must fit before the development weeks that need them, and QA must have time before each launch.

## 4. Write the doc

Use `templates/estimate-check.md` in a repo, or a Claude Doc in a Claude project. Sections:

1. **Summary by stage**: one paragraph with the sold total, the suggested total and the difference. Then a table `Stage | Original (h) | Suggested (h) | Change (h) | Main reason`.
2. **Split by discipline**: table `Bucket | Sold (h) | Design | Development | QA | DevOps | Note`. Totals must equal the sold hours unless you flag new hours.
3. **Where the moved hours go**: table `From | Hours | To`, with a total.
4. **Line by line**: one table per stage, `Line | Orig. | Sugg. | Change | Funded from | Reason`. Verdict words: Under, Over, OK.
5. **DevOps against the standard**: table `Story | Standard (h) | Project (h) | Note`.
6. **Missing work**: lines the SOW does not have.
7. **No longer applies**: work that discovery removed, and where its hours went.
8. **Options and risks**: not in the baseline. Each one has hours and a trigger.
9. **Assumptions to update in the SOW text**.
10. **Flags for the person**: one line each. Examples: "Timeline gives QA 1 week for 6 languages", "SOW has no DevOps line".
11. **Sources**: each file, with its date.

## 5. Check before you reply

- Add up every table again. The moved hours in and out must be equal.
- Each new hour has a reason. Each moved hour has a source and a target.
- These are planning numbers, not timesheet data. Say so in the doc.

## 6. Reply

Give the doc link, the sold and suggested totals, the split by discipline in one line, and the three largest flags. Do not paste the tables into the chat.
