# Manager — Features & Acceptance Criteria

## Feature Summary

| # | Feature | Status |
|---|---------|--------|
| 1 | Browse nearby service centers | In scope |
| 2 | Select appointment date (next 14 days) | In scope |
| 3 | View available time slots per date | In scope |
| 4 | Book an appointment | In scope |
| 5 | Booking confirmation with reference number | In scope |
| 6 | Loading + empty + error states | In scope |
| 7 | Weekend availability badge on location cards | In scope |

---

## Acceptance Criteria

### Step 1 — Location Selection
- [ ] App displays a list of at least 5 service center locations
- [ ] Each card shows: name, full address, distance in miles
- [ ] User can select exactly one location
- [ ] "Continue" is disabled until a location is selected
- [ ] Loading indicator shown while list is being fetched
- [ ] Error state shown with retry option if fetch fails

### Feature 7 — Weekend Availability Badge
- [ ] Each location card shows a "Weekend Available" badge if that location offers Saturday or Sunday appointment slots
- [ ] Badge is visually distinct (e.g. green label) so patients can identify weekend-friendly locations at a glance
- [ ] Locations without weekend slots show no badge — no clutter for patients who don't need weekends
- [ ] Weekend availability is determined per-location — different locations may have different weekend hours
- [ ] Badge reflects real availability — if a location has no slots on the upcoming Saturday/Sunday it should not show the badge

---

### Step 2 — Date & Time Selection
- [ ] Date picker allows selection from today up to 13 days forward (14 days total)
- [ ] Dates outside this range are not selectable
- [ ] Time slots update when the date changes
- [ ] At least some dates have fewer (or zero) available slots
- [ ] Empty state shown when no slots are available for selected date
- [ ] Loading indicator shown while slots are being fetched
- [ ] "Continue" is disabled until both a date and a slot are selected

### Step 3 — Review & Confirm
- [ ] Summary screen shows: service center name, address, date, and time
- [ ] "Confirm" button submits the booking
- [ ] Loading indicator shown during submission
- [ ] Success: navigates to confirmation screen with booking reference
- [ ] Error: shows error message; user can retry without losing selections
- [ ] Booking reference is unique and includes the booking date

---

## User Flow

```
Open app
  → View location list (loading → list)
  → See "Weekend Available" badge on qualifying locations
  → Tap a location
  → Tap "Continue"
  → View date picker + slots
  → Pick a date
  → View slots (loading → slots or empty)
  → Tap a slot
  → Tap "Continue"
  → View review summary
  → Tap "Confirm"
  → View confirmation screen with booking reference
```
