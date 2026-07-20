import 'package:flutter/material.dart';
import '../models/order_model.dart';

class OrderProvider with ChangeNotifier {
  final List<OrderModel> _orders = [];

  List<OrderModel> get orders => [..._orders];

  List<OrderModel> get activeOrders =>
      _orders.where((o) => o.status != OrderStatus.delivered).toList();

  void addOrder(OrderModel order) {
    _orders.insert(0, order);
    notifyListeners();
  }

  double calculatePrice(OrderService service, double val) {
    double basePrice = 0;
    switch (service) {
      case OrderService.kiloan:
        basePrice = 10000 * val;
        if (val < 3) basePrice = 30000; // Min 3kg
        break;
      case OrderService.satuan:
        basePrice = 25000 * val; // val is item count
        break;
      case OrderService.sepatu:
        basePrice = 45000 * val; // val is pair count
        break;
    }
    return basePrice + 2500; // + Service Fee
  }
}
