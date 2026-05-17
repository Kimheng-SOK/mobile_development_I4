// Exercise 2+3: Convert Navigator.push flow to go_router + Add deep link support
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'lab4_ex4.dart'; // Importing the checkout screen for navigation
import 'lab4_ex5.dart'; // Importing the product catalog

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  MyApp({super.key});

  // Declarative route configuration with go_router
  final GoRouter _router = GoRouter(
    initialLocation: '/home',
    routes: [
      // Declarative route definition
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
        routes: [
          // Nested route with path parameter
          GoRoute(
            path: 'item/:id',
            name: 'itemDetail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              // Safely pass and receive data
              final extraData = state.extra as String?;
              return ItemDetailScreen(id: id, extraData: extraData);
            },
          ),
        ],
      ),
      GoRoute(
        path: '/checkout',
        name: 'checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),

      // Used for Exercise 5 - product catalog screen
      GoRoute(
        path: '/catalog',
        name: 'catalog',
        builder: (context, state) => const ProductCatalog(),
      ),
      // Deep link support - handles /home/item/:id pattern
      GoRoute(
        path: '/home/item/:id',
        name: 'deepLinkItem',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return ItemDetailScreen(id: id, fromDeepLink: true);
        },
      ),
    ],

    // Error handling for invalid routes
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Error: ${state.error.toString()}'))),
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: _router,
      title: 'GoRouter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('Products')),

      // used for Exercise 5 - product catalog screen
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            tooltip: 'Open catalog',
            icon: const Icon(Icons.grid_view),
            onPressed: () => context.push('/catalog'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 20,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(child: Text('$index')),
            title: Text('Product ${index + 1}'),
            subtitle: Text('\$${(index + 1) * 19.99}'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              // Named navigation with parameters
              context.pushNamed(
                'itemDetail',
                pathParameters: {'id': (index + 1).toString()},
                extra: 'From home screen', // Passing extra data
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Open checkout screen and handle result via openCheckout
          await openCheckout(context);
        },
        child: const Icon(Icons.shopping_cart),
      ),
    );
  }
}

// class CheckoutScreen extends StatelessWidget {
//   const CheckoutScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Checkout')),
//       body: const Center(
//         child: Text('Checkout Screen'),
//       ),
//     );
//   }
// }

class ItemDetailScreen extends StatelessWidget {
  final String id;
  final String? extraData;
  final bool fromDeepLink;

  const ItemDetailScreen({
    super.key,
    required this.id,
    this.extraData,
    this.fromDeepLink = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Item $id Details')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (fromDeepLink)
              Container(
                padding: const EdgeInsets.all(8),
                color: Colors.green.shade100,
                child: const Text('🔗 Opened via Deep Link'),
              ),
            const SizedBox(height: 16),
            Text('Product ID: $id', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 8),
            Text('Price: \$${int.parse(id) * 19.99}'),
            if (extraData != null) ...[
              const SizedBox(height: 8),
              Text('Additional info: $extraData'),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                // Return data to previous screen
                context.pop('Item $id added to cart');
              },
              child: const Text('Add to Cart'),
            ),
          ],
        ),
      ),
    );
  }
}
