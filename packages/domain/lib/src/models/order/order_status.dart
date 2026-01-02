class OrderStatus {
  final int id;
  final String text;
  final String color;

  OrderStatus({required this.id, required this.text, required this.color});

 static OrderStatus  getOrderStatusById(int id) {
    return orderStatuses.firstWhere((status) => status.id == id, orElse: () => orderStatuses[0]);
  }

}

List<OrderStatus> orderStatuses = [
  OrderStatus(id: 14, text: 'Not Paid', color: '#5320DF'),
  OrderStatus(id: 13, text: 'Paid', color: '#5320DF'),
  OrderStatus(id: 12, text: 'Completed', color: '#39DA8A'),
  OrderStatus(id: 11, text: 'Waiting for Delivery/Pickup', color: '#5320DF'),
  OrderStatus(id: 10, text: 'Waiting for Pickup', color: '#5320DF'),
  OrderStatus(id: 9, text: 'Waiting for Delivery', color: '#5320DF'),
  OrderStatus(id: 8, text: 'Waiting for document', color: '#5320DF'),
];

// Function to get text and color by id

