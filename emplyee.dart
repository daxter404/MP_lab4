class Employee {
  String name;
  double baseSalary;

  Employee(this.name, this.baseSalary);

  double calculateSalary() {
    return baseSalary;
  }
}

class Manager extends Employee {
  double bonus;

  Manager(String name, double baseSalary, this.bonus)
      : super(name, baseSalary);

  @override
  double calculateSalary() {
    return baseSalary + bonus;
  }
}

void main() {
  var emp = Employee('Capital Guy', 3000.0);
  var mgr = Manager('C++ Guy', 5000.0, 2000.0);

  print('${emp.name} salary: \$${emp.calculateSalary()}');
  print('${mgr.name} salary: \$${mgr.calculateSalary()}');
}
