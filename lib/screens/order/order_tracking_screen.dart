import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/order_model.dart';

class OrderTrackingScreen extends StatelessWidget {
  final OrderModel order;
  const OrderTrackingScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Active Order ${order.id}', style: const TextStyle(color: Color(0xFF1E2E52), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E2E52)),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Estimated delivery: Tomorrow, 10:00 AM', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
            const SizedBox(height: 30),
            _buildTrackingTimeline(),
            const SizedBox(height: 30),
            _buildOrderSummary(),
          ],
        ),
      ),
    );
  }

  Widget _buildTrackingTimeline() {
    return Column(
      children: [
        _buildTimelineItem('Menunggu Kurir', 'Completed at 09:15 AM', true, true, Icons.check_circle),
        _buildTimelineItem('Sedang Dicuci', 'Your premium linens are currently undergoing professional eco-wash treatment.', false, true, Icons.local_laundry_service, isInProgress: true, showHandler: true),
        _buildTimelineItem('Proses Setrika', 'Expected start at 18:00 PM', false, false, Icons.iron),
        _buildTimelineItem('Siap Diantar', 'Delivery scheduled for tomorrow morning', false, false, Icons.local_shipping, isLast: true),
      ],
    );
  }

  Widget _buildTimelineItem(String title, String desc, bool isCompleted, bool isPast, IconData icon, {bool isLast = false, bool isInProgress = false, bool showHandler = false}) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted ? const Color(0xFF81CCF9) : Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: isCompleted || isPast ? const Color(0xFF81CCF9) : Colors.grey[300]!, width: 2),
                  boxShadow: [if (isCompleted || isInProgress) BoxShadow(color: const Color(0xFF81CCF9).withOpacity(0.3), blurRadius: 10)],
                ),
                child: Icon(icon, color: isCompleted ? Colors.white : (isPast ? const Color(0xFF81CCF9) : Colors.grey[300]), size: 20),
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isPast ? const Color(0xFF81CCF9) : Colors.grey[200],
                  ),
                ),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isPast ? const Color(0xFF1E2E52) : Colors.grey)),
                    if (isInProgress) ...[
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: const Color(0xFF81CCF9).withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                        child: const Text('IN PROGRESS', style: TextStyle(color: Color(0xFF81CCF9), fontSize: 8, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 5),
                Text(desc, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                if (showHandler) _buildHandlerCard(),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHandlerCard() {
    return Container(
      margin: const EdgeInsets.only(top: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(backgroundColor: Color(0xFF81CCF9), radius: 20, child: Icon(Icons.person, color: Colors.white)),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Handler', style: TextStyle(color: Colors.grey, fontSize: 10)),
                  Text('Budi Santoso', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            height: 100,
            width: double.infinity,
            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
            child: const Center(child: Icon(Icons.map, color: Colors.grey, size: 30)),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Order Summary', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 20),
          _buildSummaryRow('${order.weight.toStringAsFixed(1)} kg Clothes', order.totalPrice - 2500),
          _buildSummaryRow('Service Fee', 2500),
          const Divider(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Total Paid', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              Text('IDR ${NumberFormat('#,###').format(order.totalPrice)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, double price) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
          Text('IDR ${NumberFormat('#,###').format(price)}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ],
      ),
    );
  }
}
