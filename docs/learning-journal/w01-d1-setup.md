# Week 1 Day 1: Exam path, baseline and lab guardrails

Date: 2026-11-28

## 1. Exam path

**Claim:** I picked AZ-104 (Azure Administrator) as the prerequisite for AZ-401.

**Why:** I want deep, hands-on Azure infrastructure skills (identity, networking, storage, governance), not only the shortest route to the Expert credential. Tradeoff: it's a bigger exam, and the roadmap doesn't cover every AZ-104 topic, so I'll need extra study.

## 2. Practice assessment baseline

**Claim:** This records my starting point on the AZ-104 practice assessment.

**Command:** Microsoft Learn AZ-104 practice assessment (50 questions, notes closed).

**Output:**

- First attempt dropped partway through and restarted with a new question set. I ended the retake early.
- Estimated about 20-25 of 50 correct (target 80%). Not an official score, because unanswered questions likely count as wrong.

| Section (weight) | Result |
| --- | --- |
| Manage Azure identities and governance (20-25%) | ~0% |
| Implement and manage storage (15-20%) | ~10% |
| Deploy and manage Azure compute resources (20-25%) | ~40% (strongest) |
| Configure and manage virtual networking (20-25%) | ~0% |
| Monitor and maintain Azure resources (10-15%) | ~0% |

**Weakest areas, by risk:** Networking, Identity and governance, Storage. Monitor is also weak but carries less weight, and the roadmap barely covers it.

**What it proves:** Only where I'm starting, roughly. The zeros could mean wrong answers or unanswered questions. **Next step:** take one complete, uninterrupted attempt before Week 2 and use that as the official baseline for the Week 10 comparison.

## 3. Budget

**Claim:** A $25 monthly budget alerts me before lab spend gets out of hand.

**Command:** Azure portal → Cost Management → Budgets → Add. $25 a month, email alerts at 50%, 80% and 100% of actual cost and 100% of forecast.

**Output:**

![Budget configuration](images/w01-d1-budget.png)

**What it proves:** I'll be notified as spend grows. A budget only alerts; it doesn't stop or delete anything, so cleanup at the end of each session is still what controls cost.

## 4. Azure DevOps parallel jobs

**Claim:** My Azure DevOps organization can run pipelines on Microsoft-hosted agents without a request.

**Command:** dev.azure.com → Organization settings → Pipelines → Parallel jobs.

**Output:**

![Parallel jobs page](images/w01-d1-parallel-jobs.png)

- Private projects, Microsoft-hosted: Free tier, 1 parallel job, 1,800 minutes a month. 3 of 1,800 used.
- Public projects, Microsoft-hosted: 0.

**What it proves:** The free grant is already active, so no request form is needed. The free minutes only apply to private projects, so the `azure-learning-lab` project stays private. The 3 minutes used came from an earlier run; I'll confirm which pipeline it was in Pipelines → Runs.

## 5. GitHub secret protection

**Claim:** Pushes that contain a secret are blocked for this repo, whoever pushes them.

**Command:** Repo → Settings → Advanced Security → Secret Protection: enabled, Push protection: on. Push protection for my account is also on, in Account settings → Code security.

**What it proves:** Two layers. Account-level push protection covers me pushing to any public repo. Repo-level protection covers anyone pushing to this repo and scans its history for secrets already committed.
