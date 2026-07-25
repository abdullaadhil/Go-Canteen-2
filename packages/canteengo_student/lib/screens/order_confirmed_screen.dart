import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'package:go_router/go_router.dart';

class OrderConfirmedScreen extends StatelessWidget {
  const OrderConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Confirmed'),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primaryGreen.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle, color: AppTheme.primaryGreen, size: 80),
            ),
            const SizedBox(height: 24),
            const Text(
              'Order Placed Successfully!',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
            const SizedBox(height: 8),
            const Text(
              'Your food is being prepared',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 32),
            
            // Order Details Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Column(
                children: [
                  _DetailRow(label: 'Order ID', value: '#2587'),
                  SizedBox(height: 12),
                  _DetailRow(label: 'Pickup Slot', value: '12:10 PM - 12:20 PM'),
                  SizedBox(height: 12),
                  _DetailRow(label: 'Pickup Counter', value: 'Counter 2'),
                  SizedBox(height: 12),
                  _DetailRow(label: 'Queue Number', value: '18'),
                  SizedBox(height: 12),
                  _DetailRow(label: 'Estimated Time', value: '9 Minutes'),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // QR Code Placeholder
            Container(
              width: 150,
              height: 150,
              color: Colors.black87,
              child: const Center(child: Icon(Icons.qr_code_2, color: Colors.white, size: 100)),
            ),
            const SizedBox(height: 16),
            const Text('Show this QR at the counter', style: TextStyle(color: Colors.grey)),
            
            const SizedBox(height: 32),
            PrimaryButton(
              text: 'Track Order',
              onPressed: () => context.push('/tracking'),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
