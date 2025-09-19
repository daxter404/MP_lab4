mixin Flyer {
  void fly() {
    print('Taking off!');
  }
}

class Bird with Flyer {
  String species;
  Bird(this.species);
}

class Plane with Flyer {
  String model;
  Plane(this.model);
}

void main() {
  var bird = Bird('Sparrow');
  var plane = Plane('Boeing 747');

  bird.fly();   
  plane.fly(); 
}
