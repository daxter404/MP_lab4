class Animal {
  void eat() {
    print('Animal is eating.');
  }
}

class Lion extends Animal {
  @override
  void eat() {
    print('Eating meat.');
  }
}

class Goat extends Animal {
  @override
  void eat() {
    print('Eating grass.');
  }
}

void feed(Animal animal) {
  animal.eat();
}

void main() {
  var lion = Lion();
  var goat = Goat();

  feed(lion); 
  feed(goat); 
}
