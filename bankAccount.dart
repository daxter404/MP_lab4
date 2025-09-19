class BankAccount {
  String accountNumber;
  String accountHolderName;
  double balance;

  BankAccount(this.accountNumber, this.accountHolderName, this.balance);

  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    print('Deposited \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal amount must be positive.');
      return;
    }
    if (amount > balance) {
      print('Error: Insufficient funds. Current balance: \$${balance.toStringAsFixed(2)}');
    } else {
      balance -= amount;
      print('Withdrew \$${amount.toStringAsFixed(2)}. New balance: \$${balance.toStringAsFixed(2)}');
    }
  }
}

void main() {
  var account = BankAccount('123456789', 'Capital Guy', 500.00);

  print('--- Initial Balance: \$${account.balance.toStringAsFixed(2)} ---\n');

  account.deposit(200.00);       
  account.withdraw(100.00);      
  account.withdraw(700.00);      
  account.deposit(-50.00);       
  account.withdraw(-30.00);      
  print('\n--- Final Balance: \$${account.balance.toStringAsFixed(2)} ---');
}
