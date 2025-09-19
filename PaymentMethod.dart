abstract class PaymentMethod {
  void pay(double amount);
}

class CreditCard extends PaymentMethod {
  @override
  void pay(double amount) {
    print('Paid \$${amount.toStringAsFixed(2)} using Credit Card.');
  }
}

class PayPal extends PaymentMethod {
  @override
  void pay(double amount) {
    print('Paid \$${amount.toStringAsFixed(2)} using PayPal.');
  }
}

void processPayment(PaymentMethod method, double amount) {
  method.pay(amount);
}

void main() {
  var creditCard = CreditCard();
  var paypal = PayPal();

  processPayment(creditCard, 150.0);
  processPayment(paypal, 89.99);
}
