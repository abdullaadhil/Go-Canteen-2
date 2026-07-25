import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:canteengo_core/canteengo_core.dart';

class OrderManagementScreen extends ConsumerWidget {
  const OrderManagementScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Orders'),
          bottom: const TabBar(
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            tabs: [
              Tab(text: 'Incoming (15)'),
              Tab(text: 'Preparing (8)'),
              Tab(text: 'Ready (4)'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.qr_code_scanner),
              onPressed: () {
                // QR Scanner logic
              },
            ),
          ],
        ),
        body: const TabBarView(
          children: [
            _OrderList(status: 'Incoming'),
            _OrderList(status: 'Preparing'),
            _OrderList(status: 'Ready'),
          ],
        ),
      ),
    );
  }
}

class _OrderList extends ConsumerWidget {
  final String status;
  const _OrderList({required this.status});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsyncValue = ref.watch(activeOrdersStreamProvider);

    return ordersAsyncValue.when(
      loading: () => const Center(child: CircularProgressIndicator(color: AppTheme.primaryGreen)),
      error: (err, stack) => Center(child: Text('Error: $err')),
      data: (allOrders) {
        // Filter orders by status
        // Note: For demo before firebase setup, we just show mock cards if empty
        final statusOrders = allOrders.where((o) => o.status.toLowerCase() == status.toLowerCase()).toList();
        
        if (allOrders.isEmpty) {
          // Mock data fallback
          return _buildMockList(status);
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: statusOrders.length,
          itemBuilder: (context, index) {
            final order = statusOrders[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Order #${order.id.substring(0, 4)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text('₹${order.totalPrice.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primaryGreen)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text('${order.items.length} Items', style: const TextStyle(color: Colors.black87)),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        if (status.toLowerCase() == 'pending' || status.toLowerCase() == 'incoming')
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => ref.read(databaseServiceProvider).updateOrderStatus(order.id, 'rejected'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.red,
                                side: const BorderSide(color: Colors.red),
                              ),
                              child: const Text('Reject'),
                            ),
                          ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              String nextStatus = 'preparing';
                              if (status.toLowerCase() == 'preparing') nextStatus = 'ready';
                              if (status.toLowerCase() == 'ready') nextStatus = 'collected';
                              ref.read(databaseServiceProvider).updateOrderStatus(order.id, nextStatus);
                            },
                            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryGreen),
                            child: Text(status == 'Incoming' ? 'Accept' : (status == 'Preparing' ? 'Mark Ready' : 'Collected')),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMockList(String status) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Order #${2580 + index}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text('₹290', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.primaryGreen)),
                  ],
                ),
                const SizedBox(height: 8),
                const Text('2x Veg Meals, 1x Tea', style: TextStyle(color: Colors.black87)),
                const SizedBox(height: 4),
                const Text('Note: Less spicy', style: TextStyle(color: Colors.red, fontSize: 12)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.red,
                          side: const BorderSide(color: Colors.red),
                        ),
                        child: const Text('Reject'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryGreen,
                        ),
                        child: Text(status == 'Incoming' ? 'Accept' : (status == 'Preparing' ? 'Mark Ready' : 'Collected')),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
