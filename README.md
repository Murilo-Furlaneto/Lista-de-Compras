# Lista de Compras — iOS Shopping List (Swift / SwiftUI)

A native iOS shopping-list app built with Swift and SwiftUI. I am primarily a Flutter developer; this project is my deliberate study of native iOS development — SwiftUI's declarative model, MVVM with `ObservableObject`, and SwiftData persistence — building the same kind of feature I ship cross-platform, the Apple way.

## Why this exists

Cross-platform experience transfers, but native platforms have their own idioms. Rather than only reading about SwiftUI, I built a complete, usable app with it: a shopping list with quantities, prices, categories, search and a running total, persisted locally. It is small enough to finish and real enough to force the decisions that matter — state ownership, view composition, and data modeling.

## Features

- **Add items** — name, quantity, price and category (Mercado, Padaria, Bebidas, Higiene, Outros)
- **Pending / purchased sections** — the list is grouped into "Pendentes" and "Comprados"; checking an item moves it between sections with animation
- **Quantity stepper** — increment/decrement quantity directly on the row (minimum 1)
- **Estimated total** — the pending total is computed from quantity × price and shown in the summary header
- **Search** — filter items by name with the native searchable field
- **Categories** — each item carries a category shown as a colored label
- **Delete** — remove items from the list
- **Local persistence** — items are stored with SwiftData, so the list survives app restarts
- **Native look & feel** — SwiftUI `List`, sections, `NavigationStack`, SF Symbols and system materials throughout

## Screenshots

<img width="373" height="761" alt="image" src="https://github.com/user-attachments/assets/97647aef-6534-46ef-a804-79f8798551e5" />
<img width="386" height="760" alt="image" src="https://github.com/user-attachments/assets/f624b958-b585-4c6b-a7bb-be073fe3273d" />
<img width="372" height="749" alt="image" src="https://github.com/user-attachments/assets/b8091891-a7f5-4e38-b46c-4594c6b640c1" />
<img width="381" height="754" alt="Captura de Tela 2026-12-13 às 00 50 46" src="https://github.com/user-attachments/assets/7ec44625-13b9-448d-a00f-98ab28cebe2f" />

## Tech stack

| Area | Choice |
| --- | --- |
| Language | Swift (100% of the codebase) |
| UI | SwiftUI — `NavigationStack`, `List`, sections, `.searchable` |
| Architecture | MVVM — `ObservableObject` view model with `@Published` state |
| Persistence | SwiftData (`@Model` `Item`) |
| Project | Xcode project `Lista de Compras.xcodeproj`, unit + UI test targets |

## Architecture

```
Lista de Compras/
├── Lista_de_ComprasApp.swift   # @main entry point, SwiftData model container
├── ContentView.swift           # Root view
├── Model/                      # SwiftData @Model types (Item)
├── ViewModel/                  # ShoppingListViewModel (ObservableObject)
├── page/
│   ├── HomePage.swift          # Main list: summary, search, sections
│   └── AddItemSheet.swift      # Add-item form (sheet)
└── Assets.xcassets
```

### Key technical decisions

1. **MVVM with a single source of truth.** `HomePage` observes `ShoppingListViewModel` (`@StateObject` + `@Published`); the view never mutates items directly — every change (toggle, quantity, delete) goes through the view model, which keeps the pending/purchased grouping and totals consistent.
2. **Derived state, not duplicated state.** Pending and purchased lists, the filtered search results and the estimated total are computed properties of the one `items` array, so they can never disagree with each other.
3. **SwiftData over manual persistence.** The `Item` model is a SwiftData `@Model`, giving type-safe local storage with almost no boilerplate — the modern Apple replacement for hand-rolled Core Data or `UserDefaults` hacks.
4. **Native components first.** `List` with sections, `.searchable`, sheets and SF Symbols give correct iOS behavior (swipe actions, Dynamic Type, accessibility) for free instead of re-implementing it.

## How to run

Prerequisites: macOS with Xcode.

```bash
git clone https://github.com/Murilo-Furlaneto/Lista-de-Compras.git
cd Lista-de-Compras
open "Lista de Compras.xcodeproj"
```

Select an iPhone simulator (or a connected device) and press **⌘R**.

## Author

**Murilo Furlaneto** — Flutter Developer · Mobile Engineer, studying native iOS
[LinkedIn](https://linkedin.com/in/murilo-furlaneto-aaab66246) · [GitHub](https://github.com/Murilo-Furlaneto)
