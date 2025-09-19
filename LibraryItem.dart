
class LibraryItem {
  String title;
  int id;

  LibraryItem(this.title, this.id);

  String getDetails() {
    return 'ID: $id | Title: $title';
  }
}

class Book extends LibraryItem {
  String author;

  Book(String title, int id, this.author) : super(title, id);

  @override
  String getDetails() {
    return 'Book - ID: $id | Title: $title | Author: $author';
  }
}

class DVD extends LibraryItem {
  String director;

  DVD(String title, int id, this.director) : super(title, id);

  @override
  String getDetails() {
    return 'DVD - ID: $id | Title: $title | Director: $director';
  }
}

void main() {
  var book = Book('The Covenant', 101, 'Guy Ritchie');
  var dvd = DVD('Inception', 202, 'Christopher Nolan');

  print(book.getDetails());
  print(dvd.getDetails());
}
