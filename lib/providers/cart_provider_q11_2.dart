import 'package:flutter/material.dart'; 
// Simple item model 
class CartItem { 
final String id; 
final String name; 
final double price; 
CartItem({required this.id, required this.name, required this.price}); 
} 
class CartProviderQ11_2 extends ChangeNotifier { 
final List<CartItem> _items = []; 
List<CartItem> get items => List.unmodifiable(_items); 
int get itemCount => _items.length; 
double get totalAmount { 
return _items.fold(0.0, (sum, item) => sum + item.price); 
} 
void addItem(CartItem item) { 
_items.add(item); 
notifyListeners(); 
} 
void removeItem(String itemId) { 
_items.removeWhere((item) => item.id == itemId); 
notifyListeners(); 
} 
void clearCart() { 
_items.clear(); 
notifyListeners(); 
} 
} 