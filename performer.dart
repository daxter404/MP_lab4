mixin Performer {
  void perform() {
    print('Performing on stage...');
  }
}

mixin Musician {
  void playInstrument() {
    print('Playing an instrument...');
  }
}

// Base class
class Artist {
  String name;
  Artist(this.name);
}

// Dancer uses only Performer
class Dancer extends Artist with Performer {
  Dancer(String name) : super(name);
}

// Guitarist uses both Performer and Musician
class Guitarist extends Artist with Performer, Musician {
  Guitarist(String name) : super(name);
}

void main() {
  var dancer = Dancer('php Guy');
  var guitarist = Guitarist('Capitol Guy');

  print('${dancer.name}:');
  dancer.perform();

  print('\n${guitarist.name}:');
  guitarist.perform();
  guitarist.playInstrument();
}
