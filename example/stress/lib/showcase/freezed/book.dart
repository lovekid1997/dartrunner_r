import 'package:freezed_annotation/freezed_annotation.dart';

part 'book.freezed.dart';

enum Cover { hard, soft }

mixin Priced {}

abstract class Titled {
  String get title;
}

/// A writer of books.
@freezed
class Author with _$Author {
  const factory Author({
    required String name,
    String? country,
    @Default(<String>[]) List<String> awards,
  }) = _Author;
}

/// One book on a shelf. The private constructor allows extra members.
@freezed
class Book with _$Book implements Titled {
  const Book._();

  @Assert('pages > 0', 'a book has pages')
  @With<Priced>()
  const factory Book({
    /// The title on the cover.
    required String title,
    required Author author,
    Author? translator,
    @Default(100) int pages,
    @Default(Cover.soft) Cover cover,
    @Default(<String, int>{}) Map<String, int> stock,
    Set<String>? tags,
    @Deprecated('use stock') int? copies,
  }) = _Book;

  bool get isLong => pages > 500;
}

@unfreezed
class Basket with _$Basket {
  factory Basket({required final String id, List<Book>? books}) = _Basket;
}

@Freezed(equal: false, toStringOverride: false)
class Ticket with _$Ticket {
  const factory Ticket(int number, [String? note]) = _Ticket;
}
