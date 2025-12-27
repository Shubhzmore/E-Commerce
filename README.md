# Mini E-Commerce App

A Flutter e-commerce application that displays products from FakeStore API with offline caching, search, filtering, and favorites functionality using BLoC pattern for state management.

## ✨ Features

- 📱 **Product List**: Display products in a responsive 2-column grid
- 🔍 **Search**: Real-time product search by title
- 🏷️ **Category Filter**: Filter products by category
- ♾️ **Pagination**: Infinite scroll with load more functionality
- ❤️ **Favorites**: Add/remove products to favorites (persisted locally)
- 💾 **Offline Support**: View cached products when offline
- 🔄 **Error Handling**: Network error handling with retry functionality
- ⚡ **Performance**: Shimmer loading effects and smooth scrolling
- 🎨 **Modern UI**: Clean, modern interface with animations

## 🛠️ Tech Stack

- **Framework**: Flutter
- **State Management**: BLoC (flutter_bloc)
- **Local Storage**: Hive
- **HTTP Client**: http
- **Animations**: Lottie
- **UI Effects**: Shimmer

## 📱 App Flow

### 1. **App Initialization**
- Hive database initialized for local storage
- ProductBloc created and wrapped with BlocProvider
- `LoadProducts` event dispatched automatically

### 2. **Product Fetching**
- API call to `https://fakestoreapi.com/products`
- Products saved to Hive cache on successful fetch
- Categories fetched from API endpoint
- On network error: loads from cache (offline support)

### 3. **Product List Page**
- **Display**: 2-column responsive grid with product cards
- **Search**: TextField dispatches `SearchProducts` event → filters products by title
- **Filter**: Dropdown dispatches `FilterProducts` event → filters by category
- **Pagination**: ScrollController detects bottom → dispatches `LoadMoreProducts` event
- **Loading States**: Shimmer loader during initial load, Lottie animation for pagination

### 4. **Product Details**
- Navigate by tapping product card
- Shows full product details (image, title, price, description)
- Favorite button toggles using Hive storage
- Favorite status persisted across app restarts

### 5. **Error Handling**
- Network errors show error message with WiFi-off icon
- Retry button to reload products
- Cached products displayed if available offline
- Empty state shown when no products found

### 6. **State Management (BLoC)**
- **Events**: LoadProducts, LoadMoreProducts, SearchProducts, FilterProducts
- **State**: Products list, filtered list, categories, loading flags, error messages
- **Flow**: User Action → Event → BLoC Handler → State Update → UI Rebuild

## 📁 Project Structure

```
lib/
├── main.dart                    # App entry point
├── app.dart                     # MaterialApp configuration
├── bloc/                        # State Management
│   ├── product_bloc.dart       # Business logic
│   ├── product_event.dart      # Events
│   └── product_state.dart      # State
├── data/
│   ├── models/
│   │   └── product_model.dart  # Product data model
│   ├── services/
│   │   └── api_service.dart    # API calls
│   └── local/
│       └── hive_cache.dart     # Local storage
└── ui/
    ├── pages/
    │   ├── product_list_page.dart
    │   └── product_detail_page.dart
    └── widgets/
        ├── product_item.dart
        └── shimmer_loader.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.4 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions



## 📝 Key Files

- **`lib/main.dart`**: App initialization, Hive setup, BLoC provider
- **`lib/bloc/product_bloc.dart`**: All business logic and state management
- **`lib/data/services/api_service.dart`**: API calls to FakeStore API
- **`lib/data/local/hive_cache.dart`**: Local storage operations (cache & favorites)
- **`lib/ui/pages/product_list_page.dart`**: Main product listing UI
- **`lib/ui/pages/product_detail_page.dart`**: Product detail page with favorites

## 🔑 Key Features Implementation

### Offline Caching
Products are cached in Hive when successfully fetched. On network error, app loads from cache, allowing users to browse previously loaded products offline.

### Search & Filter
- **Search**: Real-time filtering as user types (case-insensitive title search)
- **Filter**: Category-based filtering using dropdown selection
- Both operations work on the full product list and update filtered results

### Favorites
Product IDs stored in Hive box. Favorite status persists across app restarts and works offline.

### Pagination
Infinite scroll implementation: ScrollController detects when user reaches bottom, automatically loads next page and appends to existing list.

