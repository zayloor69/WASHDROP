import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../models/order_model.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';

class CheckoutScreen extends StatefulWidget {
  final OrderModel order;
  const CheckoutScreen({super.key, required this.order});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedPayment = 'QRIS';

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final double totalAmount = widget.order.totalPrice - 5000;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout & Payment', style: TextStyle(color: Color(0xFF1E2E52), fontWeight: FontWeight.bold)),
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
            _buildSummaryCard(),
            const SizedBox(height: 30),
            const Text('Choose Payment Method', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF1E2E52))),
            const SizedBox(height: 15),
            _buildPaymentMethods(userProvider.balance),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomSheet: _buildPayButton(totalAmount),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 15)],
      ),
      child: Column(
        children: [
          const Text('Washdrop', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF1E2E52))),
          Text('ORDER ${widget.order.id}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFF81CCF9).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
            child: const Text('CONFIRMED', style: TextStyle(color: Color(0xFF81CCF9), fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          const SizedBox(height: 25),
          _buildSummaryRow(Icons.local_laundry_service, widget.order.serviceName, '${widget.order.weight.toStringAsFixed(1)} ${widget.order.service == OrderService.kiloan ? 'kg' : 'pcs'}'),
          const Divider(height: 30),
          _buildPriceRow('Subtotal', widget.order.totalPrice - 2500),
          _buildPriceRow('Promo: CLEAN20', -5000, isPromo: true),
          _buildPriceRow('Service Fee', 2500),
          const Divider(height: 30),
          _buildPriceRow('Total Amount', widget.order.totalPrice - 5000, isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: const Color(0xFF81CCF9).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, color: const Color(0xFF81CCF9), size: 20),
        ),
        const SizedBox(width: 15),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
        const Spacer(),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildPriceRow(String label, double amount, {bool isPromo = false, bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: isPromo ? Colors.green : (isTotal ? const Color(0xFF1E2E52) : Colors.grey), fontWeight: isTotal ? FontWeight.bold : FontWeight.normal, fontSize: isTotal ? 16 : 14)),
          Text(
            'Rp ${NumberFormat('#,###').format(amount)}',
            style: TextStyle(
              color: isPromo ? Colors.green : (isTotal ? const Color(0xFF1E2E52) : Colors.black),
              fontWeight: FontWeight.bold,
              fontSize: isTotal ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentMethods(double balance) {
    return Column(
      children: [
        _buildPaymentItem('QRIS', 'Scan & Pay Instant', Icons.qr_code),
        const SizedBox(height: 15),
        _buildPaymentItem('Washdrop Wallet', 'Balance: Rp ${NumberFormat('#,###').format(balance)}', Icons.account_balance_wallet),
      ],
    );
  }

  Widget _buildPaymentItem(String title, String subtitle, IconData icon) {
    bool isSelected = _selectedPayment == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedPayment = title),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFF81CCF9) : Colors.transparent, width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF81CCF9), size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ]),
            ),
            Icon(isSelected ? Icons.radio_button_checked : Icons.radio_button_off, color: isSelected ? const Color(0xFF81CCF9) : Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildPayButton(double totalAmount) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: () {
                if (_selectedPayment == 'QRIS') {
                  _showQRModal(totalAmount);
                } else {
                  _handleWalletPayment(totalAmount);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E2E52),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Pay Rp ${NumberFormat('#,###').format(totalAmount)} Now', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(width: 10),
                  const Icon(Icons.arrow_forward, color: Colors.white, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text('By tapping "Pay Now", you agree to our Terms of Service', style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  void _handleWalletPayment(double amount) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (userProvider.balance >= amount) {
      userProvider.payWithWallet(amount, widget.order.id);
      Provider.of<OrderProvider>(context, listen: false).addOrder(widget.order);
      
      _showSuccessPopup();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Saldo Wallet Tidak Mencukupi!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showSuccessPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 80),
              const SizedBox(height: 20),
              const Text('Pembayaran Berhasil!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              const Text('Pesanan Anda sedang diproses.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(); // Dialog
                    Navigator.of(context).pop(); // Checkout
                    Navigator.of(context).pop(); // New Order
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF81CCF9), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
                  child: const Text('Ke Dashboard', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showQRModal(double amount) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Scan QR Code', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Nominal: Rp ${NumberFormat('#,###').format(amount)}', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF81CCF9))),
              const SizedBox(height: 25),
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: Colors.grey[200]!, width: 2),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.qr_code_2, size: 150, color: Color(0xFF1E2E52)),
              ),
              const SizedBox(height: 25),
              const Text('Silakan lakukan pembayaran melalui aplikasi E-Wallet atau Bank Anda.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Provider.of<OrderProvider>(context, listen: false).addOrder(widget.order);
                    Navigator.of(context).pop(); // Dialog
                    Navigator.of(context).pop(); // Checkout
                    Navigator.of(context).pop(); // New Order
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                  child: const Text('Selesai Pembayaran', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal', style: TextStyle(color: Colors.red))),
            ],
          ),
        ),
      ),
    );
  }
}
