// Exercise 2: Convert Navigator.push flow to go_router
// But first, let's demonstrate scroll view selection

import 'package:flutter/material.dart';

class Lab4Ex2 extends StatelessWidget {
  const Lab4Ex2({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Product Catalog'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'List View'),
              Tab(text: 'Grid View'),
              Tab(text: 'Mixed Scroll'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // ListView - Best for linear, single-column content
            ProductListView(),

            // GridView - Best for visual, multi-column content
            ProductGridView(),

            // CustomScrollView - Best for complex mixed layouts
            ProductMixedScrollView(),
          ],
        ),
      ),
    );
  }
}

// Using ListView for scrollable list of items
class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 20,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: Stack(
              // Layered UI with Stack
              children: [
                Container(
                  width: 50,
                  height: 50,
                  color: Colors.blue.shade100,
                  child: const Icon(Icons.inventory),
                ),
                if (index == 0) // Badge overlay
                  Positioned(
                    right: -5,
                    top: -5,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        'NEW',
                        style: TextStyle(color: Colors.white, fontSize: 8),
                      ),
                    ),
                  ),
              ],
            ),
            title: Text('Product ${index + 1}'),
            subtitle: Text('\$${(index + 1) * 19.99}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        );
      },
    );
  }
}

// Using GridView for 2D grid layout
class ProductGridView extends StatelessWidget {
  const ProductGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: 20,
      itemBuilder: (context, index) {
        return Stack(
          // Layered UI with Stack and Positioned
          fit: StackFit.expand,
          children: [
            // Background
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      color: Colors.blue.shade100,
                      child: const Center(child: Icon(Icons.image, size: 50)),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Product ${index + 1}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text('\$${(index + 1) * 19.99}'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Discount badge overlay
            if (index % 3 == 0)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    '-20%',
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ),

            // Favorite button overlay
            Positioned(
              top: 8,
              left: 8,
              child: CircleAvatar(
                backgroundColor: Colors.white,
                radius: 16,
                child: Icon(
                  Icons.favorite_border,
                  size: 16,
                  color: Colors.grey[600],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// Using CustomScrollView for mixed layouts
class ProductMixedScrollView extends StatelessWidget {
  const ProductMixedScrollView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        // Hero header with parallax effect
        SliverAppBar(
          expandedHeight: 200,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            title: const Text('Special Offers'),
            background: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  'https://picsum.photos/800/400',
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.7),
                      ],
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 16,
                  left: 16,
                  child: Text(
                    'Up to 50% OFF',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        // Featured section header
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Featured Products',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        // Horizontal scrolling grid for featured items
        SliverToBoxAdapter(
          child: SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: 10,
              itemBuilder: (context, index) {
                return Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Stack(
                    children: [
                      Center(
                        child: Icon(
                          Icons.star,
                          size: 40,
                          color: Colors.amber[300],
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Text('Featured ${index + 1}'),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),

        // All products section
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'All Products',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),

        // Grid of all products
        SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            return Card(
              child: Stack(
                children: [
                  Center(child: Text('Product ${index + 1}')),
                  if (index % 2 == 0)
                    Positioned(
                      top: 4,
                      right: 4,
                      child: Icon(
                        Icons.new_releases,
                        size: 20,
                        color: Colors.green,
                      ),
                    ),
                ],
              ),
            );
          }, childCount: 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
        ),
      ],
    );
  }
}
