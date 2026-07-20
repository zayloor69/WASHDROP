import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../providers/order_provider.dart';
import '../../providers/user_provider.dart';
import '../../models/order_model.dart';
import 'checkout_screen.dart';

class NewOrderScreen extends StatefulWidget {
  const NewOrderScreen({super.key});

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  OrderService _selectedService = OrderService.kiloan;
  double _value = 1.0; // Can be KG or Item Count
  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '09:00 - 11:00';
  String _address = '';

  final List<String> _timeSlots = ['09:00 - 11:00', '13:00 - 15:00', '16:00 - 18:00', '19:00 - 21:00'];

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    _address = userProvider.savedAddress.isEmpty
        ? 'Sudirman Tower, Floor 12, Unit A'
        : userProvider.savedAddress;

    _value = _selectedService == OrderService.kiloan ? 4.5 : 1.0;
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    final totalPrice = orderProvider.calculatePrice(_selectedService, _value);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Start New Order', style: TextStyle(color: Color(0xFF1E2E52), fontWeight: FontWeight.bold)),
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
            const Text('Select Service', style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 15),
            _buildServiceSelection(),
            const SizedBox(height: 30),
            Text(
              _selectedService == OrderService.kiloan ? 'Estimasi Berat (Kg)' : 'Jumlah Item/Pasang',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 15),
            _buildDynamicInput(),
            const SizedBox(height: 30),
            const Text('Schedule Pick-up', style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 15),
            _buildSchedule(),
            const SizedBox(height: 30),
            const Text('Pickup Location', style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 15),
            _buildLocation(),
            const SizedBox(height: 100), // Spacer for footer
          ],
        ),
      ),
      bottomSheet: _buildFooter(totalPrice),
    );
  }

  Widget _buildServiceSelection() {
    return Column(
      children: [
        _buildServiceItem(OrderService.kiloan, 'Kiloan', 'Daily Wash', Icons.local_laundry_service),
        const SizedBox(height: 15),
        _buildServiceItem(OrderService.satuan, 'Satuan', 'Premium Care', Icons.checkroom),
        const SizedBox(height: 15),
        _buildServiceItem(OrderService.sepatu, 'Sepatu', 'Deep Clean', Icons.directions_run),
      ],
    );
  }

  Widget _buildServiceItem(OrderService service, String title, String subtitle, IconData icon) {
    bool isSelected = _selectedService == service;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedService = service;
          // Reset default value when service changes
          _value = service == OrderService.kiloan ? 4.5 : 1.0;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? const Color(0xFF81CCF9) : Colors.transparent, width: 2),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFF81CCF9).withValues(alpha: 0.1) : Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: isSelected ? const Color(0xFF81CCF9) : Colors.grey),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDynamicInput() {
    if (_selectedService == OrderService.kiloan) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('APPROXIMATE WEIGHT ', style: TextStyle(color: Colors.grey, fontSize: 14)),
                Text(_value.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24, color: Color(0xFF1E2E52))),
                const Text(' kg', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1E2E52))),
              ],
            ),
            const SizedBox(height: 20),
            Slider(
              value: _value,
              min: 1.0,
              max: 20.0,
              divisions: 190,
              activeColor: const Color(0xFF81CCF9),
              inactiveColor: Colors.grey[200],
              onChanged: (val) => setState(() => _value = val),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text('1 KG', style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('10 KG', style: TextStyle(color: Colors.grey, fontSize: 12)),
                Text('20 KG', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ],
        ),
      );
    } else {
      // Counter for Satuan or Sepatu
      return Container(
        padding: const EdgeInsets.all(25),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedService == OrderService.satuan ? 'TOTAL ITEMS' : 'TOTAL PAIRS',
                  style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${_value.toInt()} ${_selectedService == OrderService.satuan ? 'pcs' : 'pair'}',
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E2E52)),
                ),
              ],
            ),
            Row(
              children: [
                _buildCounterButton(Icons.remove, () {
                  if (_value > 1) setState(() => _value--);
                }),
                const SizedBox(width: 20),
                Text('${_value.toInt()}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(width: 20),
                _buildCounterButton(Icons.add, () {
                  if (_value < 50) setState(() => _value++);
                }),
              ],
            ),
          ],
        ),
      );
    }
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color(0xFF81CCF9).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: const Color(0xFF81CCF9), size: 20),
      ),
    );
  }

  Widget _buildSchedule() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(7, (index) {
                DateTime date = DateTime.now().add(Duration(days: index));
                bool isSelected = DateFormat('yyyy-MM-dd').format(_selectedDate) == DateFormat('yyyy-MM-dd').format(date);
                return GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 15),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF81CCF9).withValues(alpha: 0.1) : Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: isSelected ? const Color(0xFF81CCF9) : Colors.grey[200]!),
                    ),
                    child: Column(
                      children: [
                        Text(DateFormat('EEE').format(date).toUpperCase(), style: TextStyle(color: isSelected ? const Color(0xFF81CCF9) : Colors.grey, fontSize: 10)),
                        const SizedBox(height: 5),
                        Text(DateFormat('d').format(date), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: isSelected ? const Color(0xFF81CCF9) : const Color(0xFF1E2E52))),
                        if (index == 0) Text('TODAY', style: TextStyle(color: isSelected ? const Color(0xFF81CCF9) : Colors.green, fontSize: 8, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: _timeSlots.map((slot) {
              bool isSelected = _selectedTime == slot;
              return GestureDetector(
                onTap: () => setState(() => _selectedTime = slot),
                child: Container(
                  width: (MediaQuery.of(context).size.width - 95) / 2,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF81CCF9).withValues(alpha: 0.1) : Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: isSelected ? const Color(0xFF81CCF9) : Colors.grey[200]!),
                  ),
                  child: Center(
                    child: Text(slot, style: TextStyle(color: isSelected ? const Color(0xFF81CCF9) : const Color(0xFF1E2E52), fontWeight: FontWeight.bold, fontSize: 14)),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLocation() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.grey[100]),
              child: Image.asset(
                'assets/images/map.png', // New image for Pickup Location
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.map, color: Colors.grey, size: 40),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(color: const Color(0xFF81CCF9).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.home_outlined, color: Color(0xFF81CCF9)),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Home', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(_address, style: const TextStyle(color: Colors.grey, fontSize: 12), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              TextButton(onPressed: () => _showAddressModal(), child: const Text('CHANGE', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12))),
            ],
          ),
        ],
      ),
    );
  }

  void _showAddressModal() {
    final controller = TextEditingController(text: _address);
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(25))),
      builder: (context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 30, right: 30, top: 30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Alamat Lengkap', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Masukkan alamat lengkap...',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  setState(() => _address = controller.text);
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF81CCF9),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                ),
                child: const Text('Save Address', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(double price) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, -5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('ESTIMATED PRICE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
              Text('Rp ${NumberFormat('#,###').format(price)}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF1E2E52))),
            ],
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CheckoutScreen(
                    order: OrderModel(
                      id: '#WD-${DateFormat('yyyyMMdd').format(DateTime.now())}-${(1000 + (DateTime.now().millisecond % 9000)).toString()}',
                      service: _selectedService,
                      weight: _value,
                      date: _selectedDate,
                      timeSlot: _selectedTime,
                      location: _address,
                      totalPrice: price,
                      status: OrderStatus.waiting,
                      progress: 0,
                    ),
                  ),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF81CCF9),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 0,
            ),
            child: const Text('Proceed to Payment', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14)),
          ),
        ],
      ),
    );
  }
}
