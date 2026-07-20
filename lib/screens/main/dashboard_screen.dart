import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../models/order_model.dart';
import '../order/order_tracking_screen.dart';
import 'main_navigation.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);
    final activeOrders = orderProvider.activeOrders;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(userProvider.fullName),
              const SizedBox(height: 30),
              _buildActiveOrders(context, activeOrders),
              const SizedBox(height: 30),
              const Text(
                'Layanan kami',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52)),
              ),
              const SizedBox(height: 15),
              _buildServices(),
              const SizedBox(height: 30),
              const Text(
                'Tawaran Spesial',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52)),
              ),
              const SizedBox(height: 15),
              _buildSpecialOffers(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Selamat Datang!', style: TextStyle(color: Colors.grey, fontSize: 14)),
              Text(
                'Hello, $name!',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
          ),
          child: const Icon(Icons.notifications_none, color: Color(0xFF81CCF9)),
        ),
      ],
    );
  }

  Widget _buildActiveOrders(BuildContext context, List<OrderModel> orders) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Pesanan berlangsung', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52))),
            TextButton(
              onPressed: () {
                final navState = context.findAncestorStateOfType<MainNavigationState>();
                navState?.setTab(1); // Switch to Orders tab
              },
              child: const Text('View All', style: TextStyle(color: Color(0xFF81CCF9))),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (orders.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Center(
              child: Text(
                'Anda Belum Melakukan Order!',
                style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
              ),
            ),
          )
        else
          _buildOrderCard(context, orders.first), // Only show the single latest active order
      ],
    );
  }

  Widget _buildOrderCard(BuildContext context, OrderModel order) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => OrderTrackingScreen(order: order)));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15)],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Order ID', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E2E52)), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF81CCF9).withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      order.statusText,
                      style: const TextStyle(color: Color(0xFF81CCF9), fontWeight: FontWeight.bold, fontSize: 10),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Washing Progress', style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('${order.progress}%', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: order.progress / 100,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF81CCF9)),
              minHeight: 8,
              borderRadius: BorderRadius.circular(10),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                const Icon(Icons.local_shipping_outlined, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(child: Text('Estimated arrival: Tomorrow, 10:00 AM', style: TextStyle(color: Colors.grey[600], fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServices() {
    return Column(
      children: [
        _buildMainServiceCard(
          'Kiloan (Laundry)',
          'Perfect for your daily wear',
          'assets/images/kiloan.png',
          const Color(0xFFE3F2FD),
        ),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(
              child: _buildSmallServiceCard(
                'Satuan (Dry Clean)',
                'Suits, dresses & premium fabrics',
                Icons.checkroom,
                const Color(0xFFFFF3E0),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: _buildSmallServiceCard(
                'Sepatu',
                'Deep clean for your Sneakers',
                Icons.directions_run,
                const Color(0xFFF1F8E9),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainServiceCard(String title, String subtitle, String imagePath, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
                child: const Icon(Icons.local_laundry_service, color: Color(0xFF81CCF9)),
              ),
            ],
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.5),
              ),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.image, color: Colors.white, size: 40),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSmallServiceCard(String title, String subtitle, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: const Color(0xFF81CCF9), size: 20),
          ),
          const SizedBox(height: 15),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildSpecialOffers() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildOfferCard('20% Discount', 'Get 20% off your first Dry Cleaning\norder this month', const Color(0xFF81CCF9)),
          const SizedBox(width: 15),
          _buildOfferCard('Free Shipping', 'Use promo code WASHFREE\nfor orders over Rp 50.000', const Color(0xFF1E2E52)),
        ],
      ),
    );
  }

  Widget _buildOfferCard(String title, String subtitle, Color color) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          const SizedBox(height: 10),
          Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12), maxLines: 2),
          const SizedBox(height: 15),
          Row(
            children: const [
              Text('Claim Now', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward, color: Colors.white, size: 16),
            ],
          ),
        ],
      ),
    );
  }
}
