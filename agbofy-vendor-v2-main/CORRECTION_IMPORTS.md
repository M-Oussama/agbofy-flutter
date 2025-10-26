# Correction des Imports - Projet Vendor

## Problème
Les fichiers importent les modèles de deux façons différentes :
- `package:agbofy_merchant_app/core/models/Shop.dart`
- `lib/core/models/Shop.dart`

Cela crée des conflits de type.

## Solution
Standardiser TOUS les imports en utilisant le chemin relatif `lib/`

## Fichiers à corriger

### 1. lib/core/repositories/app_repository.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 2. lib/Form/catalog_add_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 3. lib/Form/category_add_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 4. lib/Listing/catalog_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 5. lib/Listing/orders_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 6. lib/Record_view/orders_detail_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 7. lib/customer_screens/shop/create_shop_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 8. lib/customer_screens/shop/liste_shop_screen.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 9. lib/layout/customer_layout.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 10. lib/components/orders/orders_list.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 11. lib/core/state_manager/bloc/manage_shop_bloc.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs

### 12. lib/core/state_manager/bloc/profile_user_bloc.dart
Remplacer tous les imports `package:agbofy_merchant_app/` par des chemins relatifs
