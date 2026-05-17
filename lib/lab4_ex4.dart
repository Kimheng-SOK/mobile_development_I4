// Exercise 4: Return checkout result to previous screen
import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () {
            // Return cancellation result
            Navigator.pop(context, 'cancelled');
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Card(
              child: ListTile(
                leading: Icon(Icons.shopping_bag),
                title: Text('Order Summary'),
                subtitle: Text('2 items'),
                trailing: Text('\$49.98'),
              ),
            ),
            const SizedBox(height: 24),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Card Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: const TextField(
                    decoration: InputDecoration(
                      labelText: 'MM/YY',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: const TextField(
                    decoration: InputDecoration(
                      labelText: 'CVV',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),
            const Spacer(),
            // Material 3 button with proper elevation
            FilledButton(
              onPressed: () {
                // Return success result
                Navigator.pop(context, 'success');
              },
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Pay \$49.98'),
            ),
          ],
        ),
      ),
    );
  }
}

// Complete implementation with result handling
Future<void> openCheckout(BuildContext context) async {
  // Type-safe navigation with result
  final result = await Navigator.push<String>(
    context,
    MaterialPageRoute(builder: (_) => const CheckoutScreen()),
  );

  // Handle different result types safely
  switch (result) {
    case 'success':
      // Material 3 SnackBar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('✅ Purchase completed successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
          action: SnackBarAction(
            label: 'OK',
            textColor: Colors.white,
            onPressed: () {},
          ),
        ),
      );
      break;

    case 'cancelled':
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('❌ Purchase cancelled'),
            backgroundColor: Colors.orange,
            behavior: SnackBarBehavior.floating,
            duration: Duration(seconds: 2),
          ),
        );
      }
      break;

    default:
      // Handle unexpected results
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('⚠️ Something went wrong'),
            backgroundColor: Colors.red,
          ),
        );
      }
  }
}
