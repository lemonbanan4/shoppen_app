import 'package:flutter/material.dart';
import '../main.dart';

class PaymentScreen extends StatelessWidget {
  final double totalAmount;

  const PaymentScreen({super.key, required this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        backgroundColor: const Color.fromARGB (255, 168, 6 ,6),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.credit_card, size: 100, color: Color.fromARGB (255, 168, 6, 6)),
            const SizedBox(height: 32),
            Text(
              'Total to Pay: \$${totalAmount.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 48),
            ElevatedButton(
              onPressed: () {
                // Simulate payment processing
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Processing Payment...')),
                );
                
                Future.delayed(const Duration(seconds: 2), () {
                  if (context.mounted) {
                    // Clear cart
                    cartItemsNotifier.value = [];
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Payment Successful! Order Placed.')),
                    );
                    // Go back to the main screen
                    Navigator.popUntil(context, (route) => route.isFirst);
                  }
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB (255, 168, 6, 6),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Pay Now', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}