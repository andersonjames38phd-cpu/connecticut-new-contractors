# Connecticut New Contractors: Home Improvement, Electrical, Plumbing and HVAC Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/connecticut-new-contractors)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20contractor-brightgreen)](#pricing)

**Export newly licensed Connecticut contractors with name, trade name, license type, license number, issue date, expiry date and address.** Home improvement, new home construction, major, electrical, plumbing and HVAC contractors. Filter by type, city, ZIP or keyword. No API key.

Connecticut issued 350 contractor licenses in the 30 days to 12 December: 261 home improvement, 47 new home construction and the rest electrical, plumbing, HVAC and major contractors.

**Try it now →** [apify.com/Turboextract/connecticut-new-contractors](https://apify.com/Turboextract/connecticut-new-contractors)

---

## Why this exists

- Connecticut publishes over a hundred license types in one dataset, from nurses to cannabis products.
- A few records carry issue dates in the future.
- New contractors need insurance, bonding, supplies and software in their first weeks.
- Sellers want only the contractors, newest first, with license type and address.

---

## Who this is for

- **Contractor insurance and bonding** agents
- **Building material suppliers** and tool brands
- **Contractor software, payments and lead generation** vendors
- **Accountants and payroll** providers
- **Vehicle and equipment finance** reps

---

## What you get

```json
{
  "contractorName": "LANDAU HOME SOLUTIONS LLC",
  "tradeName": null,
  "contractorType": "Home Improvement Contractor",
  "entityType": "Limited Liability Company",
  "isBusiness": true,
  "licenseNumber": "HIC.0707941",
  "issueDate": "2026-12-10",
  "effectiveDate": "2026-12-10",
  "expirationDate": "2027-03-31",
  "status": "Approved",
  "address": "116 Taylor Rd",
  "city": "New Milford",
  "state": "CT",
  "zip": "06776",
  "licenseLookupUrl": "https://www.elicense.ct.gov/Lookup/LicenseLookup.aspx"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[Connecticut eLicense data on CT Open Data] --> C[Contractor licenses only, newest first] --> D[Clean rows with license and address]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Issued within days**, like 30.
3. Add **Contractor types**, like `electrical`, or **Cities**, like `Stamford`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~connecticut-new-contractors/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"issuedWithinDays":7,"businessesOnly":true,"maxResults":500}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/connecticut-new-contractors").call(run_input={"contractorTypes":["home improvement"],"zipCodes":["069"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["contractorName"], row["contractorType"], row["city"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `issuedWithinDays` | 30 | Licenses issued in the last N days |
| `contractorTypes` | – | Words in the license type |
| `businessesOnly` | false | Skip individuals and sole proprietors |
| `includeOutOfState` | true | Include contractors based in other states |
| `cities` | – | City or town names |
| `zipCodes` | – | ZIP codes or prefixes |
| `keywords` | – | Words in the contractor or trade name |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per contractor delivered.** 1,000 contractors cost $2.

| Option | Cost |
|---|---|
| **Connecticut New Contractors** | **$2 per 1,000 contractors** |
| Paid contractor lists | $100s per list |
| Searching eLicense by hand | hours every week |

---

## Common use cases

- **New contractor outreach** in their first month
- **Insurance and bonding leads** by license type
- **Territory lists** by town and ZIP
- **License checks** by name and number
- **Datasets** on contractor growth for research or AI

---

## Tips for best results

- Schedule a weekly run with **Issued within days** at 7.
- Turn on **Businesses only** for a list of companies without sole proprietors.
- Home improvement registrations expire on 31 March, so spring is renewal season.

---

## Pairs well with

- [Washington New Contractors](https://apify.com/Turboextract/washington-new-contractors): new contractors with phone numbers
- [Oregon New Contractors](https://apify.com/Turboextract/oregon-new-contractors): new contractors with bond and insurer
- [UCC Filings Scraper](https://apify.com/Turboextract/ucc-filings): Connecticut businesses that just financed equipment

---

## FAQ

**Do I need a key?** No. The actor reads the State Licenses and Credentials dataset on CT Open Data.

**Are phone numbers included?** No. The state does not publish them in this dataset.

**Which licenses count as contractors?** Every active credential with Contractor in its name. Journeypersons and apprentices are left out.

**Can I look up one contractor?** Yes. Put the name in **Keywords** and raise **Issued within days**.

**How fresh is the data?** The state updates it daily.

---

## SEO keywords

Connecticut contractors list, CT home improvement contractors, Connecticut contractor leads, CT eLicense scraper, new contractor licenses, Connecticut electrician license list, plumbing contractor leads, HVAC contractor leads

---

## Support

- Actor page: https://apify.com/Turboextract/connecticut-new-contractors
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
