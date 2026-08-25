# 💰 Flutter Expense Tracker App

A clean, modern, and highly responsive mobile Expense 
Tracker application built using
**Flutter**, 
**Dart (null-safe)**,
**BLoC State Management (`flutter_bloc`)**, 
**GoRouter (Navigator 2.0)**.

---

## 🌟 Key Features

### 1. Transaction List Screen (`/`)

- **Visual Financial Summary**: Dynamic hero card showing 
**Total Expenses**, **Total Income**, **Spent vs Income breakdown**, and **current filter count**.

- **Search Functionality**: Instant live search filtering
transactions by merchant name or category.

- **Category Filter Chips**: Interactive horizontally 
scrollable chips to filter by category
 (`All`, `Groceries`, `Transportation`, `Dining`,
 `Entertainment`, `Healthcare`, `Shopping`, 
 `Utilities`, `Income`).

- **Pull-to-Refresh**: Simulated network refresh 
(`RefreshIndicator`) fetching updated state via 
BLoC events.

- **Rich Transaction Cards**: Display merchant name,
category pill badge, formatted date, status indicator, and 
color-coded transaction amounts (red for expenses, green 
for income).

- **Empty States**: Clear visual feedback when searches or 
category filters return 0 matching items, with a quick 
"Reset Filters" action.

### 2. Transaction Detail Screen (`/transaction/:id`)

- **Hero Header**: Merchant avatar with category color 
accents, bold formatted amount, and status pill.

- **Comprehensive Metadata**: Displays Category, Formatted 
Date & Time, Transaction Type (Income vs Expense), 
Transaction ID, and Notes/Memos.

- **Delete Transaction**: Action with standard confirmation
dialog that dispatches `DeleteTransactionEvent` and
 returns to list view with SnackBar feedback.

### 3. Add Transaction Screen (`/add`)

- **Segmented Type Switcher**: Toggle between **Expense** 
and **Income**.

- **Native Form Input & Validation**:

- **Amount**: Numeric decimal keyboard 
(`TextInputType.numberWithOptions(decimal: true)`),
validation for values > 0.

- **Merchant Name**: Required text input with minimum 
character check.

- **Category Picker**: Category dropdown populated with 
predefined expense categories.

- **Native Date Picker**: Flutter `showDatePicker`
pre-selected with current date.

- **Note/Memo**: Optional description input.

- **Native UX & Touch Handling**: Auto-dismisses keyboard 
on outside taps, auto-scrolls on input focus.

---

## 📐 Architecture & Project Structure

The project follows a **Feature-First / Clean**
**Architecture** 
layout separating Data, Domain/State, and Presentation 
layers:

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart 
│   │   └── sample_data.dart 
│   ├── theme/
│   │   ├── app_text_styles.dart    
│   │   └── app_theme.dart 
│   └── utils/
│       └── formatters.dart 
├── features/ 
│   └── transactions/
│       ├── data/
│       │   ├── models/
│       │   │   └── transaction_model.dart      
|       |   |    Equatable & JSON serializable model
│       │   └── repositories/
│       │       └── transaction_repository.dart 
│       ├── bloc/
│       │   ├── transaction_bloc.dart       
│       │   ├── transaction_event.dart      
│       │   └── transaction_state.dart    
│       └── presentation/
│           ├── pages/
│           │   ├── transaction_list_page.dart   
│           │   ├── transaction_detail_page.dart 
│           │   └── add_transaction_page.dart   
│           └── widgets/
│               ├── category_filter_chips.dart        
│               ├── category_icon.dart           
│               ├── summary_card.dart           
│               └── transaction_tile.dart        
├── router/
│   └── app_router.dart            
└── main.dart                       
```

---

## 🧠 State Management & Technical Design

### BLoC Pattern (`flutter_bloc`)
- **Single Source of Truth**: `TransactionBloc` manages 
    state transitions deterministically.
- **Events**:
  - `LoadTransactions`: Triggers initial data load.
  - `RefreshTransactions`: Implements pull-to-refresh 
     re-indexing.
  - `SearchTransactions(query)`: Applies real-time 
     merchant substring search.
  - `FilterByCategory(category)`: Filters active 
     transactions by category.
  - `AddTransactionEvent(transaction)`: Inserts new 
     transaction to top of list.
  - `DeleteTransactionEvent(id)`: Removes transaction by 
     ID.
- **States**:
  - `TransactionInitial`, `TransactionLoading`,
  `TransactionLoaded`, `TransactionError`.
  - `TransactionLoaded` state encapsulates computed 
  properties (`totalSpent`, `totalIncome`, `netBalance`, 
  `transactionCount`) delegated to calculation logic in 
  `TransactionBloc`.

### Navigation (`go_router`)
- Declarative Navigator 2.0 router configuration.
- Supports path parameter parsing (`/transaction/:id`).

---
## App Download
- Click to download app [Download](https://drive.google.com/file/d/1det0X648T67E_wnogjSa3gfOl1N50Sav/view?usp=drivesdk)

## Screenshots
<p float="left" align="center">
  <img src="screenshot/images.jpeg" width="300" /> 
  <img src="screenshot/image1.jpeg" width="300" /> 
  <img src="screenshot/images2.jpeg" width="300" /> 
</p>

## 🚀 Setup & Run Instructions

### Prerequisites
- Flutter SDK (>=3.0.0)
- Dart SDK (>=3.0.0 <4.0.0)

### 1. Clone the repo

```bash
git clone https://github.com/Marvelousahaiwe/Expense-Tracker-App.git 
cd expense_tracker
``` 

### 2. Fetch Dependencies
```bash
flutter pub get
```

### 2. Run Tests
```bash
flutter test
```
  
### 3. Launch App
```bash
flutter run
```

## 📊 Sample Data Included
The application comes pre-loaded with 
    **18 mock transactions** spanning all required 
     categories:
- 🛒 **Groceries** (Shoprite, Wuse Market, Garki Market)
- ⛽ **Transportation** (TotalEnergies, Bolt)
- ☕ **Dining** (Chicken Republic, Kilishi & Co, The Place)
- 🎬 **Entertainment** (Netflix Nigeria, Genesis Deluxe 
      Cinemas, Spotify Premium)
- 🏥 **Healthcare** (HealthPlus Pharmacy, Nisa Premier 
      Hospital)
- 🛍️ **Shopping** (Jumia Nigeria, Slot Systems)
- 💡 **Utilities** (Abuja Electricity Distribution, Abuja
      Water Board)
- 💵 **Income** (Softnet Technologies)
