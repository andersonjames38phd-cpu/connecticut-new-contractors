// Connecticut New Contractors - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Electrical and plumbing contractors
const run = await client.actor('Turboextract/connecticut-new-contractors').call({
    "contractorTypes": [
        "electrical",
        "plumbing"
    ],
    "issuedWithinDays": 60,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.contractorName, item.contractorType, item.city);
}
