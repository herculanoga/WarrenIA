# Warren IA

Warren IA is an iOS app for personal finance management, built with Swift and SwiftUI. It is meant to give a clear view of balance, spending, and transaction history in one place.

The longer-term goal is to add AI-assisted analysis and categorization of transactions. That work has not started yet.

The project is in early development.

## Purpose

Warren IA aims to help someone follow their personal finances on iPhone and iPad: income, expenses, categories, and monthly trends, with bank-statement import as the way to bring transactions into the app.

## Technology

Confirmed from the Xcode project and source:

- Swift 5
- SwiftUI
- Xcode 26.3 (the version that created the project)
- iOS 26.2 deployment target
- iPhone and iPad

The project has no Swift Package Manager dependencies. It does not use networking, local persistence, or machine-learning frameworks.

## Current status

The screens below exist as SwiftUI views and use sample, hardcoded data. There is no separate data model layer, no saved user data, and no network or AI integration.

The app entry point (`WarrenIAApp`) currently launches the default `ContentView` template. The main interface is composed in `SplashView`, which transitions to `MainTabView`.

## Implemented

Values shown in the interface (balances, categories, transactions, and monthly totals) are static sample data.

- **Splash screen** (`SplashView`): branded launch screen that transitions to the main tabs after a short delay.
- **Tab navigation** (`MainTabView`): four tabs — Home, Statement (Extrato), History, and Profile.
- **Home** (`HomeView`): header with available balance; summary cards for income, expenses, savings rate, and transaction count; and a spending-by-category section.
- **Statement** (`ExtratoView`): layout for importing a bank statement as PDF, including a file-picker button whose action is not implemented yet, and a sample transaction list.
- **History** (`HistoricoView`, `HistoricoCard`): monthly spending cards with transaction counts, totals, and a savings percentage.
- **Transaction row** (`TransactionRow`): reusable row for a transaction name, date, amount, and icon.
- **Profile** (`PerfilView`): profile header and a preferences list for currency (EUR), language, and dark mode, shown as static values. The view declares state for an automatic-analysis preference that is not yet connected to the interface. `PerfilView` is not currently attached to the Profile tab, which still shows a placeholder.

## Planned

These items are part of the product direction, or are started in the UI but not implemented:

- AI-assisted analysis and categorization of transactions
- PDF statement import (the screen exists; file selection and parsing are not implemented)
- Persistence of real user data, including balances, transactions, and preferences
- Connecting `PerfilView` to the tab bar and wiring the automatic-analysis preference
- Using the main interface, rather than the default `ContentView`, as the app entry point

## Project structure

```
WarrenIA/
  WarrenIAApp.swift          App entry point
  ContentView.swift          Default template view (current launch view)
  Views/
    SplashView.swift         Launch screen and transition to tabs
    MainTabView.swift        Tab bar
    HomeView.swift           Dashboard
    ExtratoView.swift        Statement import UI and sample transactions
    HistoricoView.swift      Monthly history
    HistoricoCard.swift      Month summary card
    TransactionRow.swift     Transaction row
    PerfilView.swift         Profile and preferences
  Assets.xcassets
WarrenIA.xcodeproj
```

## Getting started

1. Clone this repository.
2. Open `WarrenIA.xcodeproj` in Xcode 26.3 or later.
3. Select an iPhone or iPad simulator (the project targets iOS 26.2 or later).
4. Build and run.
