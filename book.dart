class Book {
  String title;
  String author;
  int numberOfPages;

  Book(this.title, this.author, this.numberOfPages);
}

void main() {
  var myBook = Book('The Great Gatsby', 'F.Scott Fitzferald', 208);
  print('Book Title: ${myBook.title}');
  print('Author: ${myBook.author}');
  print('Number of Pages: ${myBook.numberOfPages}');
}
