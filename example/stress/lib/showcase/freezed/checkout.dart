import 'package:freezed_annotation/freezed_annotation.dart';

import 'book.dart';

part 'checkout.freezed.dart';

/// The steps of a sale: a union with shared properties.
@freezed
class Checkout with _$Checkout {
  const factory Checkout.open(String id, {Book? book}) = CheckoutOpen;

  // A comment before a constructor.
  const factory Checkout.paid(String id, {required Book book}) = CheckoutPaid;

  @Implements<Exception>()
  const factory Checkout.failed(String id, {Book? book, String? reason}) =
      CheckoutFailed;
}

/// A generic page of results, with a bound.
@freezed
class Page<T extends Object> with _$Page<T> {
  const factory Page(List<T> items, {T? selected, @Default(0) int offset}) =
      _Page<T>;
}

/// Deep copy: `copyWith.shelf.featured.author(name: ...)`.
@freezed
class Shop with _$Shop {
  const factory Shop({required Shelf shelf, Page<Book>? news}) = _Shop;
}

@freezed
class Shelf with _$Shelf {
  const factory Shelf({
    required Book featured,
    required List<Book> books,
    String Function(Book book)? label,
  }) = _Shelf;
}
