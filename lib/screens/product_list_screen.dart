import 'package:flutter/material.dart';
import '../main.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Shop'),
        backgroundColor: const Color.fromARGB(255, 168, 6, 6),
        centerTitle: true,
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.shopping_cart), onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Opening Cart...')),
              );
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
          }),
        ],
      ),
      // ListView lets you scroll through many items
      body: ListView.builder(
        itemCount: 10, // Let's pretend we have 10 products
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Container(
                width: 50,
                height: 50,
                color: Colors.grey[300], // Placeholder for image
                child: const Icon(Icons.image),
              ),
              title: Text('Product Item #${index + 1}'),
              subtitle: Text('\$${(index + 1) * 20}.00'),
              trailing: ElevatedButton(
                onPressed: () {
                  final product = {
                    'name': 'Product Item #${index + 1}',
                    'price': (index + 1) * 20.0,
                  };
                  cartItemsNotifier.value = [...cartItemsNotifier.value, product];
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Added Product #${index + 1} to cart')),
                  );
                },
                child: const Text("Buy", style: TextStyle(color: Color.fromARGB (255, 168, 6, 6))),
              ),
            ),
          );
        },
      ),
    );
  }
}