# Streak Card

A Flutter streak card for the Prep4E screening task (Option A).

## Features
- Shows the current streak, the best streak and the last 7 days
- The button "I practised today" updates the streak
- The streak goes up only once per day and resets after a missed day
- Uses a fake in-memory data source with sample data, so Firebase is not needed

## Project structure
- lib/models: data classes
- lib/logic: streak rules (StreakCalculator) and state (StreakController)
- lib/data: repository interface and the fake data source
- lib/ui: streak card and screen
- test: unit tests for the rules and the controller

## How to run
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. Run these commands:

    flutter pub get
    flutter test
    flutter run -d chrome