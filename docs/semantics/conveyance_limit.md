---
term: Conveyance Limit
synonyms: [per conveyance limit, any one vessel limit, location limit]
domain: marine_cargo_loss_ratio
subdomain: claims
related_terms: [Open Cover, Loss Ratio]
sources: ['https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4', 'https://www.lloyds.com/market-resources/tools/crystal-plus/risk-location-guidance/class-of-business/marine']
---
## Definition

The maximum insured per vessel or conveyance, expressed in cargo certificates as an amount "by any one steamer and/or conveyances" ([Lloyd's Certificates Of Insurance](https://assets.lloyds.com/media/8144d4ca-7c48-4ecf-84be-57bbfb0fe2f6/Y3851.pdf#page=4)); storage is covered for up to 60 days before standalone storage cover applies ([Lloyd's Crystal marine guidance](https://www.lloyds.com/market-resources/tools/crystal-plus/risk-location-guidance/class-of-business/marine)).

## Business context

Because the limit attaches per conveyance, claims are grouped by vessel/voyage or storage location rather than by occurrence.

## Data usage

Source tables: published.loss_claims, raw.eclipse_loss

not yet mapped: grouping by risk_location_id / LocationName / DetailedLossLocation; no limit amount column.
