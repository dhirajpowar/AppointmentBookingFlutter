# QA — Test Cases

---

## Step 1: Location List Screen

| # | Test Case | Expected Result |
|---|-----------|----------------|
| 1.1 | Open the app | Loading spinner appears, then location list renders |
| 1.2 | Location list loaded | At least 5 cards visible, each showing name, address, and distance |
| 1.3 | "Continue" before selecting | Button is disabled (greyed out, not tappable) |
| 1.4 | Tap a location card | Card shows selected state (highlight/checkmark) |
| 1.5 | "Continue" after selecting | Button becomes active and tappable |
| 1.6 | Tap "Continue" | Navigates to Step 2 (Date & Time screen) |
| 1.7 | Simulate load error | Error message shown with "Retry" button |
| 1.8 | Tap "Retry" after error | List reloads and renders correctly |

---

## Step 2: Date & Time Screen

| # | Test Case | Expected Result |
|---|-----------|----------------|
| 2.1 | Screen opens | Date picker shows today's date selected by default |
| 2.2 | Date picker range | Cannot select dates before today or after today + 13 days |
| 2.3 | Select a date with slots | Slot list loads and shows available time slots |
| 2.4 | Select a date with no slots | Empty state shown: "No appointments available for this date" |
| 2.5 | Change date | Slot list reloads (spinner) and updates |
| 2.6 | "Continue" before picking slot | Button is disabled |
| 2.7 | Tap a time slot | Slot shows selected state |
| 2.8 | "Continue" after selecting slot | Button becomes active |
| 2.9 | Tap "Continue" | Navigates to Step 3 (Review screen) |
| 2.10 | Slots loading | Spinner shown while slots fetch is in progress |
| 2.11 | Slots error | Error message shown with "Retry" button |

---

## Step 3: Review & Confirm Screen

| # | Test Case | Expected Result |
|---|-----------|----------------|
| 3.1 | Screen opens | Shows selected location name, address, date, and time |
| 3.2 | All selections visible | No placeholder or "N/A" values |
| 3.3 | Tap "Confirm" | Loading indicator shown on button; button disabled during submit |
| 3.4 | Booking success | Navigates to Confirmation screen with a booking reference |
| 3.5 | Booking reference format | Reference starts with "LCB-" followed by date and ID |
| 3.6 | Simulate booking error | Error message shown; button re-enabled; user can retry |

---

## Confirmation Screen

| # | Test Case | Expected Result |
|---|-----------|----------------|
| 4.1 | Booking reference shown | Non-empty string in `LCB-YYYYMMDD-XXXX` format |
| 4.2 | Summary still visible | Location, date, and time shown on confirmation screen |

---

## Edge Cases

| # | Scenario | Expected Result |
|---|----------|----------------|
| E.1 | Back navigation from Step 2 | Returns to Step 1 with previously selected location still highlighted |
| E.2 | Back navigation from Step 3 | Returns to Step 2 with previously selected date and slot still selected |
| E.3 | All slots booked on a date | Empty state shown (not a crash or blank screen) |
| E.4 | Rapid date tapping | No duplicate slot requests; last selected date wins |
