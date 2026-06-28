# Cloudflare Reader Portal Deployment

This setup keeps the reader experience simple:

- readers open the public site;
- readers read drafts and submit feedback without an account;
- feedback is stored in a Cloudflare D1 database controlled by the project owner.

## Project Shape

```text
docs/
  index.html
  drafts/
    Order_Before_Meaning_Book1_ReaderCircle_v1.pdf
functions/
  api/
    feedback.js
migrations/
  0001_feedback.sql
wrangler.toml
```

## Cloudflare Pages Settings

Use these settings when creating the Pages project:

- Framework preset: `None`
- Build command: leave blank
- Build output directory: `docs`
- Functions directory: `functions`

The current repo can stay private when connected to Cloudflare through the owner's GitHub account.

## Database Setup

Create a D1 database named:

```text
obm_feedback
```

After Cloudflare creates it, copy the database ID into `wrangler.toml` in place of:

```text
replace-with-cloudflare-d1-database-id
```

Then apply `migrations/0001_feedback.sql` to the database using the Cloudflare dashboard or Wrangler.

## Binding

The Pages project needs a D1 binding named:

```text
OBM_FEEDBACK_DB
```

Bind that name to the `obm_feedback` database for Production. Add the same binding for Preview if you want preview deployments to accept test feedback.

## Domain

Once the domain is registered:

1. Add the domain to Cloudflare.
2. Point the registrar nameservers to the Cloudflare nameservers shown in the dashboard.
3. Add the domain as a custom domain on the Cloudflare Pages project.
4. Wait for Cloudflare to issue the SSL certificate.

## Feedback Export

The database stores one row per submission. The `markdown_backup` column keeps a readable copy of the full response, so feedback can later be exported into Markdown files, spreadsheets, or private project notes.
