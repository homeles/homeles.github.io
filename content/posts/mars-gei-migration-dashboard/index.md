---
title: "MARS: one dashboard for GitHub Enterprise Importer migrations"
date: 2026-12-15
description: "MARS lists every GEI migration across the organizations in an enterprise and saves each migration log before GitHub's 24-hour link expires."
tags: [mars, gei, migrations]
repo: homeles/MARS
---

[GitHub Enterprise Importer](https://docs.github.com/en/migrations/using-github-enterprise-importer) (GEI) migrates one repository at a time, and GitHub has no page that lists the migrations of a whole enterprise. The `gh gei` CLI reports one migration per call. The migration log, which explains every warning, is a download link that [expires 24 hours after the migration finishes](https://docs.github.com/en/migrations/using-github-enterprise-importer/completing-your-migration-with-github-enterprise-importer/accessing-your-migration-logs-for-github-enterprise-importer).

During a wave of a few hundred repositories, that makes simple questions slow to answer. Which migrations failed last night? Which ones finished with warnings, and what did GEI skip?

[MARS](https://github.com/homeles/MARS) syncs the migration history of every organization in an enterprise into MongoDB and shows it in one table.

![The MARS dashboard with 420 migrations across 7 organizations and a count per status](dashboard.png)

## What it does

- Lists the migrations of all organizations in the enterprise, or only the ones you select. You can filter by status, organization, repository name, or failure reason, and export to CSV.
- Downloads the GEI log of each finished migration while GitHub's link still works, and keeps it.
- For older migrations, reads the "Migration Log" issue that GEI opens in the destination repository. MARS checks the migration ID in the log, so a log from another migration of the same repository never shows up.
- Shows the errors and warnings first, then the time each phase took, then the full log.
- Reports the success rate, median duration, and the most common failure reasons per organization.

![The log of a failed migration, with errors and the failed phase at the top](migration-log-failed.png)

## Run it

You need Docker, your enterprise slug (the `acme` in `github.com/enterprises/acme`), and a personal access token (classic). GEI doesn't accept fine-grained tokens. The [README](https://github.com/homeles/MARS#before-you-start) lists the scopes for organization owners and for the migrator role.

```bash
git clone https://github.com/homeles/MARS.git
cd MARS
cp .env.example .env
# Set GITHUB_TOKEN and GITHUB_ENTERPRISE_NAME in .env
docker compose up -d --build
```

Open `http://localhost:3001`, go to **Settings**, click **Check access**, select the organizations, and sync them.

## Limits

MARS has no login, and the UI receives the token from `.env`. Anyone who can open the UI can read your migration data and the token. Run it on a network you trust and don't expose it to the internet.
