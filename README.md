# Oyola AI

A platform that automates buying property: buyers set their criteria once, and Oyola finds matching homes, sends offers to the owners and tracks every reply.

## How it works

1. **Property data in.** Scheduled cloud functions pull listings from the ATTOM property-data API and Zillow. A separate Python scraper (Realtor.com) runs on AWS and feeds an ETL step that cleans and normalises listings.
2. **Matching.** Buyers filter by city, price, size and property type. City and property views come from a shared property store (Firebase / Supabase).
3. **Outreach.** With one action a buyer sends a purchase offer to many owners at once. Offers go out from the buyer's own Gmail account (OAuth), follow-ups are scheduled automatically, and opens are tracked.
4. **Responses.** Owners get their own dashboard where they can accept or decline with a message, and buyers follow each offer on a timeline.

## Features

- Buyer and owner accounts with separate dashboards
- Property search with filters, city grid and detail pages
- Bulk offer sending through the Gmail API, with automatic follow-ups and view tracking
- Scheduled data imports (ATTOM, Zillow) with import statistics
- Spreadsheet-style bulk property editing (Handsontable)

## Tech stack

| Part | Technologies |
| --- | --- |
| Frontend | React, styled-components, Handsontable |
| Backend | Firebase Cloud Functions (Node.js), Firestore, Firebase Auth, Supabase |
| Integrations | ATTOM property API, Zillow (via RapidAPI), Gmail API (OAuth) |
| Data pipeline | Python scraper and ETL for Realtor.com, run on AWS |

## Project layout

```
src/pages/            Sign-in, profile, owner dashboard, bulk editor
src/components/       Property cards, filters, offer form and results
src/services/         Auth, property, offer and user services
functions/            Cloud Functions: data imports, offers, Gmail, scheduled jobs
scrapers/realtor/     Python scraper, ETL and worker
```

## Running locally

```bash
npm install
npm start            # http://localhost:3000
```

Cloud Functions read their API keys from Firebase secrets:

```bash
cd functions
npm install
firebase functions:secrets:set ATTOM_API_KEY
firebase functions:secrets:set RAPIDAPI_KEY
firebase deploy --only functions
```

The Realtor scraper has its own setup in [scrapers/realtor/README.md](scrapers/realtor/README.md).
