enum OrderService { kiloan, satuan, sepatu }

enum OrderStatus { waiting, washing, ironing, ready, delivered }

class OrderModel {
  final String id;
  final OrderService service;
  final double weight; // kg or items count
  final DateTime date;
  final String timeSlot;
  final String location;
  final double totalPrice;
  final OrderStatus status;
  final int progress; // percentage

  OrderModel({
    required this.id,
    required this.service,
    required this.weight,
    required this.date,
    required this.timeSlot,
    required this.location,
    required this.totalPrice,
    required this.status,
    required this.progress,
  });

  String get serviceName {
    switch (service) {
      case OrderService.kiloan:
        return 'Kiloan Daily Wash';
      case OrderService.satuan:
        return 'Satuan Premium Care';
      case OrderService.sepatu:
        return 'Sepatu Deep Clean';
    }
  }

  String get statusText {
    switch (status) {
      case OrderStatus.waiting:
        return 'Menunggu Kurir';
      case OrderStatus.washing:
        return 'Sedang Dicuci';
      case OrderStatus.ironing:
        return 'Proses Setrika';
      case OrderStatus.ready:
        return 'Siap Diantar';
      case OrderStatus.delivered:
        return 'Sudah Diterima';
    }
  }
}
