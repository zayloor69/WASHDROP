import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../providers/user_provider.dart';
import '../../models/transaction_model.dart';
import '../../widgets/custom_formatters.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('My Wallet', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52))),
              const SizedBox(height: 20),
              _buildBalanceCard(context, userProvider.balance),
              const SizedBox(height: 30),
              _buildQuickActions(),
              const SizedBox(height: 30),
              const Text('Transaksi Terbaru', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 15),
              _buildTransactions(userProvider.transactions),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBalanceCard(BuildContext context, double balance) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF81CCF9),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(color: const Color(0xFF81CCF9).withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Current Balance', style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              'Rp ${NumberFormat('#,###').format(balance)}',
              style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: const [
                    Icon(Icons.verified_user, color: Colors.white, size: 14),
                    SizedBox(width: 5),
                    Text('Verified', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () => _showTopUpDialog(context),
                icon: const Icon(Icons.add_circle_outline, size: 18),
                label: const Text('Top up', style: TextStyle(fontSize: 12)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1E2E52),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  elevation: 0,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildActionItem(Icons.send, 'Send'),
        _buildActionItem(Icons.payments_outlined, 'Request'),
        _buildActionItem(Icons.history, 'History'),
      ],
    );
  }

  Widget _buildActionItem(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
          ),
          child: Icon(icon, color: const Color(0xFF81CCF9)),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF1E2E52))),
      ],
    );
  }

  Widget _buildTransactions(List<TransactionModel> transactions) {
    if (transactions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.only(top: 40),
          child: Text('Belum ada transaksi', style: TextStyle(color: Colors.grey)),
        ),
      );
    }
    return Column(
      children: transactions.map((tx) => _buildTransactionItem(tx)).toList(),
    );
  }

  Widget _buildTransactionItem(TransactionModel tx) {
    bool isPositive = tx.type == TransactionType.topup;
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10)],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isPositive ? Colors.green.withValues(alpha: 0.1) : const Color(0xFF81CCF9).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isPositive ? Icons.arrow_downward : Icons.local_laundry_service,
              color: isPositive ? Colors.green : const Color(0xFF81CCF9),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(DateFormat('dd MMM, yyyy • HH:mm').format(tx.date), style: const TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
          ),
          const SizedBox(width: 5),
          Text(
            '${isPositive ? '+' : '-'} Rp ${NumberFormat('#,###').format(tx.amount)}',
            style: TextStyle(fontWeight: FontWeight.bold, color: isPositive ? Colors.green : Colors.red, fontSize: 12),
          ),
        ],
      ),
    );
  }

  void _showTopUpDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Top Up Balance', style: TextStyle(fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Masukkan nominal yang ingin Anda tambahkan ke wallet.', style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
                IndonesianCurrencyFormatter(),
              ],
              decoration: InputDecoration(
                prefixText: 'Rp ',
                hintText: 'Contoh: 50.000',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              // Remove dots before parsing
              String cleanValue = controller.text.replaceAll('.', '');
              double? amount = double.tryParse(cleanValue);
              if (amount != null && amount > 0) {
                Navigator.pop(context);
                _showQRModal(context, amount);
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF81CCF9), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: const Text('Lanjut Pembayaran', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showQRModal(BuildContext context, double amount) {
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
                    Provider.of<UserProvider>(context, listen: false).topUp(amount);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Top up Rp ${NumberFormat('#,###').format(amount)} Berhasil!'), backgroundColor: Colors.green));
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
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
