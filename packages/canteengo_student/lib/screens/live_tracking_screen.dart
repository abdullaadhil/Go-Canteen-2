import 'package:flutter/material.dart';
import 'package:canteengo_core/canteengo_core.dart';
import 'package:go_router/go_router.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mocking current status as 'Preparing'
    int currentStep = 2;

    final statuses = [
      {'title': 'Order Placed', 'time': '12:00 PM'},
      {'title': 'Accepted', 'time': '12:02 PM'},
      {'title': 'Preparing', 'time': 'Now'},
      {'title': 'Ready', 'time': 'Est: 12:15 PM'},
      {'title': 'Collected', 'time': ''},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Tracking'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Order ID #2587', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 32),
            Expanded(
              child: ListView.builder(
                itemCount: statuses.length,
                itemBuilder: (context, index) {
                  bool isCompleted = index < currentStep;
                  bool isCurrent = index == currentStep;
                  
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Timeline indicator
                      Column(
                        children: [
                          Container(
                            width: 24,
                            height: 24,
                            decoration: BoxDecoration(
                              color: isCompleted || isCurrent ? AppTheme.primaryGreen : Colors.white,
                              border: Border.all(color: isCompleted || isCurrent ? AppTheme.primaryGreen : Colors.grey),
                              shape: BoxShape.circle,
                            ),
                            child: isCompleted
                                ? const Icon(Icons.check, size: 16, color: Colors.white)
                                : (isCurrent ? const Icon(Icons.circle, size: 8, color: Colors.white) : null),
                          ),
                          if (index < statuses.length - 1)
                            Container(
                              width: 2,
                              height: 40,
                              color: isCompleted ? AppTheme.primaryGreen : Colors.grey.shade300,
                            ),
                        ],
                      ),
                      const SizedBox(width: 16),
                      // Text details
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                statuses[index]['title']!,
                                style: TextStyle(
                                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                                  color: isCompleted || isCurrent ? Colors.black87 : Colors.grey,
                                  fontSize: 16,
                                ),
                              ),
                              if (statuses[index]['time']!.isNotEmpty)
                                Text(
                                  statuses[index]['time']!,
                                  style: TextStyle(
                                    color: isCurrent ? AppTheme.primaryGreen : Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
