# ZohoWorkDrive Reorganization Status

**Last Updated:** 2026-01-25
**Status:** MOSTLY COMPLETE

## New Folder Structure

```
/home/kaika/ZohoWorkDrive/
├── 00 - Entities/
│   ├── 00 - TourScale Enterprises/
│   ├── 01 - Kaapro & Cole Ventures/
│   ├── 02 - TourScale Franchising/
│   ├── 03 - TourCraft/
│   ├── 04 - Trolley Pub of North Carolina/
│   ├── 05 - Paddle Pub/
│   ├── 06 - Tiki Pub/
│   ├── 09 - Consolidated/
│   └── XX - Inactive Entities/
├── 01 - Finance/
├── 02 - HR/
├── 03 - Operations/
├── 04 - Marketing/
├── 05 - Content Library/
│   ├── 01 - Photography/
│   │   ├── 05 - Trolley Pub NC/
│   │   └── 06 - Paddle Pub/
│   └── 02 - Logos/
│       └── Trolley Pub Beer Shop/
├── 06 - Sales/
│   ├── 01 - Franchise Sales/
│   ├── 02 - Product Specs/TourCraft/
│   └── 05 - Proposals/
├── 07 - Assets/
├── 08 - Franchisee Resources/
└── 09 - Due Diligence/
```

## Completed Tasks

### 1. TourCraft Pricing Specs (33 files) ✅
- **From:** `00 - Entities/03 - TourCraft/05 - Operations/02 - Finance/99 - Current Pricing & Spec Sheets/`
- **To:** `06 - Sales/02 - Product Specs/TourCraft/`

### 2. Trolley Pub NC Beer Shops ✅
- **Legal docs** (Operating Agreement, Articles of Org, Subleases, W-9, etc.)
  - **To:** `00 - Entities/04 - Trolley Pub NC/01 - Legal/Beer Shops/`
- **Photos** (interior shots, misc JPGs)
  - **To:** `05 - Content Library/01 - Photography/05 - Trolley Pub NC/Beer Shop Interior/`
- **Logos** (Beer Shop Logo files)
  - **To:** `05 - Content Library/02 - Logos/Trolley Pub Beer Shop/`

### 3. Trolley Pub NC Photos ✅
- **From:** `00 - Entities/04 - Trolley Pub NC/05 - Operations/07 - Photos/`
- **To:** `05 - Content Library/01 - Photography/05 - Trolley Pub NC/General Photos/`

### 4. Paddle Pub Florida (Partial) ⚠️
- **Legal docs moved** to `00 - Entities/05 - Paddle Pub/01 - Legal/`
- **USCG docs moved** to `00 - Entities/05 - Paddle Pub/04 - Compliance/USCG/`
- **89 photos copied** to `05 - Content Library/01 - Photography/06 - Paddle Pub/`
- **~16 files couldn't be copied** - Zoho sync issue ("Operation not permitted" - files not fully downloaded locally)

### 5. Tiki Pub Owned Locations ✅
- **Ponce Inlet Legal** → `00 - Entities/06 - Tiki Pub/01 - Legal/Ponce Inlet/`
- **Ponce Inlet Insurance** → `00 - Entities/06 - Tiki Pub/03 - Insurance/Ponce Inlet/`
- **Wilmington Insurance** → `00 - Entities/06 - Tiki Pub/03 - Insurance/Wilmington/`
- **Wilmington City Permit** → `00 - Entities/06 - Tiki Pub/04 - Compliance/Permits/Wilmington/`
- **Marina info** kept in `05 - Operations/Marina - Wilmington/`

## Remaining Files (Appropriately Placed)

| Entity | Location | Files | Notes |
|--------|----------|-------|-------|
| TourScale Franchising | 05 - Operations | 1 | Zoho Sheet link - appropriate |
| Trolley Pub NC | 05 - Operations/03 - Cities | 405 | City-specific location operations - appropriate to stay |
| Paddle Pub | 05 - Operations/04 - Paddle Pub Florida | ~102 | Zoho sync issues - files not locally accessible |
| Tiki Pub | 05 - Operations/Marina - Wilmington | 2 | Marina operational docs - appropriate |

## Known Issues

### Zoho Sync Problems
Some files in Paddle Pub Florida couldn't be moved due to Zoho sync issues:
- Error: "Operation not permitted"
- Cause: Files not fully downloaded to local filesystem
- Solution: Wait for Zoho to sync these files, or force sync via web interface, then move manually

Files affected:
- `Cycle Party - Ft L/Photos/` (some DSC*.jpg files)
- `Cycle Party - Ft L/Term Sheet*.doc`
- `Cycle Party - Ft L/20200206_South Florida Proposal_v1.pptx`
- `Cycle Party - Ft L/PP-CP LOI_Signed.pdf`

## Technical Notes

- **Cross-Team-Folder moves:** Use `cp` then `rm` (mv fails across Team Folders)
- **Within-Team-Folder moves:** `mv` works fine
- **Root folder creation:** Requires admin via Zoho web interface

## What's Done

1. ✅ New folder structure created and standardized
2. ✅ Entity subfolders standardized (01-Legal, 02-Tax, 03-Insurance, 04-Compliance, 05-Operations, XX-Archive)
3. ✅ TourCraft pricing specs moved to Sales
4. ✅ Trolley Pub NC legal/photos/logos organized
5. ✅ Paddle Pub legal/compliance docs moved (photos partial)
6. ✅ Tiki Pub location docs organized
7. ✅ Content Library populated with photos and logos

## Manual Follow-up Needed

1. **Paddle Pub sync issues** - After Zoho syncs the remaining files, manually move:
   - Remaining photos → `05 - Content Library/01 - Photography/06 - Paddle Pub/Ft Lauderdale/`
   - Business docs → `06 - Sales/05 - Proposals/Paddle Pub Florida/`
