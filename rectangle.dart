class Rectangle {
  double width;
  double height;

  Rectangle(this.width, this.height);

  double get area => width * height;

  double get perimeter => 2 * (width + height);
}

void main() {
  var rect = Rectangle(5.0, 3.0);

  print('Width: ${rect.width}');
  print('Height: ${rect.height}');
  print('Area: ${rect.area}');
  print('Perimeter: ${rect.perimeter}');
}
