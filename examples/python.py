"""Connecticut New Contractors - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# New contractor companies in the last 7 days
run = client.actor("Turboextract/connecticut-new-contractors").call(run_input={
    "issuedWithinDays": 7,
    "businessesOnly": True,
    "maxResults": 500
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("contractorName"), item.get("contractorType"), item.get("city"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
