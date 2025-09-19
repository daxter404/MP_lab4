enum OrderStatus {
  pending,
  processing,
  shipped,
  delivered,
  cancelled
}

void main() {
  OrderStatus status = OrderStatus.processing;

  print('Current order status: ${status.name}');
}
