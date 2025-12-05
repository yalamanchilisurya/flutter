import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart'; 
import 'package:flutter_application_11_2/providers/cart_provider_q11_2.dart'; // Adjust import 
import 'dart:math'; // For random price 
void main() => runApp( 
ChangeNotifierProvider( 
create: (_) => CartProviderQ11_2(), 
child: QuestionApp(), 
), 
); 
class QuestionApp extends StatelessWidget {
  const QuestionApp({super.key});
 
@override 
Widget build(BuildContext context) { 
return MaterialApp( 
debugShowCheckedModeBanner: false, 
home: CartScreen(), 
); 
} 
} 
class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
 
@override 
Widget build(BuildContext context) { 
// Watch for changes to rebuild AppBar title and body 
final cart = context.watch<CartProviderQ11_2>(); 
// Read for calling actions 
final cartActions = context.read<CartProviderQ11_2>(); 
return Scaffold( 
appBar: AppBar( 
title: Text('Shopping Cart (${cart.itemCount})'), 
actions: [ // Add clear button 
if (cart.itemCount > 0) 
IconButton(icon: Icon(Icons.clear_all), tooltip: 'Clear Cart', onPressed: cartActions.clearCart) 
], 
), 
body: Column( children: [ 
// Display total amount 
Padding( padding: EdgeInsets.all(12), 
child: Text('Total: ₹${cart.totalAmount.toStringAsFixed(2)}', style: TextStyle(fontSize: 20, 
fontWeight: FontWeight.bold)) 
), 
Divider(), 
// Display cart items or empty message 
Expanded( child: cart.items.isEmpty 
? Center(child: Text('Your cart is empty!', style: TextStyle(fontSize: 18, color: Colors.grey))) 
: ListView.builder( itemCount: cart.items.length, 
itemBuilder: (context, i) { 
final item = cart.items[i]; 
return ListTile( 
leading: CircleAvatar(child: Text(item.name[0])), 
title: Text(item.name), 
subtitle: Text('₹${item.price.toStringAsFixed(2)}'), 
trailing: IconButton( 
icon: Icon(Icons.remove_shopping_cart, color: Colors.red), 
tooltip: 'Remove', 
onPressed: () => cartActions.removeItem(item.id), 
), 
); 
}, 
), 
), 
]), 
// Button to add a sample item 
floatingActionButton: FloatingActionButton( 
onPressed: () { 
final newItemNumber = cart.itemCount + 1; 
final newItem = CartItem( 
id: DateTime.now().toString(), // Unique ID 
name: 'Product $newItemNumber', 
price: Random().nextDouble() * 100 + 10, // Random price 
); 
cartActions.addItem(newItem); 
}, 
tooltip: 'Add Item', 
child: Icon(Icons.add_shopping_cart), 
), 
); 
} 
}