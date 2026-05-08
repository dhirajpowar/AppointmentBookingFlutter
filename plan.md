# LabCorp Appointment Booking — Project Plan

## Overview
A Flutter mobile app that lets users find a nearby LabCorp service center and book a lab appointment in three steps.

---

## Screen Flow

```
LocationListScreen
    │  (select a location)
    ▼
DateTimeScreen
    │  (pick a date + time slot)
    ▼
ReviewScreen
    │  (confirm booking)
    ▼
ConfirmationScreen
```

---

## Step 1 — Select Location

- Display a scrollable list of service center locations loaded from mock data
- Each card shows: **location name**, **address**, **distance** (miles)
- Tapping a card selects it; a Continue button becomes active
- Cannot proceed without selecting a location

## Step 2 — Select Date & Time

- Date picker restricted to **today through today + 13 days** (14 days total)
- Available time slots for the selected date are loaded from mock data
- Slot availability **varies by date** to simulate real-world conditions
- If no slots are available for a date, an empty state message is shown
- Tapping a slot selects it; Continue becomes active
- Cannot proceed without selecting both a date and a slot

## Step 3 — Review & Confirm

- Summary card showing: selected **location name + address**, **date**, **time**
- A **Confirm** button submits the booking
- On success: navigates to ConfirmationScreen showing a **booking reference** (e.g. `LCB-20260507-0042`)
- On error: shows an error message; user can retry

---

## State Management

Cubit (flutter_bloc). One Cubit per feature with explicit state classes.
See `engineering.md` for architectural decisions.

---

## Mock Data

- 6 service center locations with realistic names, addresses, and distances
- Time slots from 08:00–17:00; availability seeded by date so some dates have fewer slots
- Booking generates a reference using date + random suffix
