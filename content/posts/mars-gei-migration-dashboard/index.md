---
title: "MARS: one dashboard for GitHub Enterprise Importer migrations"
date: 2026-12-16
description: "MARS lists every GEI migration in an enterprise, updates each status within a minute, and keeps the migration logs after GitHub's 24-hour link expires."
tags: [mars, gei, migrations]
repo: homeles/MARS
build:
  publishResources: false
---

On Friday evening you start a wave of 300 repository migrations with [GitHub Enterprise Importer](https://docs.github.com/en/migrations/using-github-enterprise-importer) (GEI). On Monday morning someone asks which ones failed, and why.

GitHub doesn't have one page for that. The `gh gei` CLI reports one migration per call, and each organization lists only its own migrations. The migration log, which explains every error and warning, is a download link that [expires 24 hours after the migration finishes](https://docs.github.com/en/migrations/using-github-enterprise-importer/completing-your-migration-with-github-enterprise-importer/accessing-your-migration-logs-for-github-enterprise-importer).

[MARS](https://github.com/homeles/MARS) is a dashboard you run yourself. It collects the migrations of every organization in your enterprise into one table and keeps the log of each one.

![The MARS Migrations page. Five cards count 420 migrations: 358 succeeded, 46 failed, 8 in progress and 8 queued. Below them, a table lists each repository with its organization, status, start time, duration and warnings.](dashboard.png "Every migration in the enterprise on one page. Click a status card to filter the table. The screenshots use sample data.")

## Watch a wave while it runs

While migrations are running, MARS asks GitHub for their status every minute and updates the page. You don't reload anything. A banner names each migration that changed.

![Animation of the Migrations page. The first row changes from In progress to Succeeded, a queued row changes to In progress, the counts update, and a banner lists both changes.](live-update.webp "One migration finishes and the next one in the queue starts.")

GitHub has no webhook for GEI migrations, so MARS has to ask. One check costs 2 API points for up to 100 running migrations in up to 10 organizations. At one check a minute, that's 120 of the 5,000 points a token gets per hour. The counter in the header shows the points left, and MARS pauses if fewer than 200 remain.

## Read the log after the link expires

When a migration finishes, MARS downloads its log and saves it. The log page shows the errors first, then the warnings, then the phase that failed.

![The Migration log card of a failed migration. A red box lists 2 errors. A yellow box lists 3 warnings about rulesets that need a bypass for repository migrations. A Phases row shows that Git source migration failed.](migration-log.png "The cause of a failure is at the top. Click **Download** for the raw log.")

For migrations that finished before you installed MARS, it reads the "Migration Log" issue that GEI opens in the destination repository. MARS checks the migration ID in that issue, so it never shows the log of another migration of the same repository.

## See the trends

The **Reports** page shows the success rate and median duration for the time range you pick. Below the charts, it lists each organization and the most common failure reasons.

![The Reports page for all time: 420 migrations, 89% success rate, a median duration of 17 minutes and 2.0 warnings on average. A bar chart shows migrations per week by outcome, and a ring chart shows the share of each outcome.](reports.png "Reports for a range from 30 days to all time.")

## How it stays current

MARS keeps its own copy of the migrations in MongoDB. The pages read from that copy, so filtering and searching 400 migrations doesn't spend API points.

![Diagram. The GitHub API feeds two jobs in the MARS server: a live check every minute while migrations run, and an optional daily full sync. Both write to MongoDB, and the server pushes each change to the browser.](how-mars-syncs.svg "The live check follows running migrations. The full sync catches what the live check can't see, such as a deleted migration.")

MARS only reads from GitHub. It can't start, change or cancel a migration.

## Run it

You need Docker, your enterprise slug (the `acme` in `github.com/enterprises/acme`) and a personal access token (classic). GEI doesn't accept fine-grained tokens. The [README](https://github.com/homeles/MARS#before-you-start) lists the scopes for organization owners and for the migrator role.

```bash
git clone https://github.com/homeles/MARS.git
cd MARS
cp .env.example .env
# Set GITHUB_TOKEN and GITHUB_ENTERPRISE_NAME in .env
docker compose up -d --build
```

1. Open `http://localhost:3001` and go to **Settings**.
2. Click **Check access**. MARS lists the organizations your token can read.
3. Select the organizations to track and click **Sync N selected**.
4. Turn on **Full sync on a schedule**, pick **Daily at midnight**, and click **Save**.

Live updates are on by default.

## Limits

MARS has no login, and the UI receives the token from `.env`. Anyone who can open the UI can read your migration data and the token. Run it on a network you trust and don't expose it to the internet.

MARS reads the first 100 organizations of an enterprise. A status in MARS can be up to a minute behind GitHub.

MARS is a personal project, not an official GitHub product.
