# SplitTrip

Split trip costs without arguments.

## Problem
Friends lose track of who paid for what.

## What makes it smart
Computes the exact transfers that settle everyone, splitting evenly among payers.

## Run
The platform folders are not included. Generate them once, then run:
```
flutter create .
flutter pub get
flutter run
```
Tests: `flutter test`

## Structure
- `lib/domain` – scoring and insights (the part worth showing judges)
- `lib/data` – local storage and sample data
- `lib/state` – app state
- `lib/screens`, `lib/widgets` – UI

## Demo limits
Data stays on the device. Sample data is made up.

## Ideas to build next
- Choose who shares each expense
- Multiple trips
- Share summary
