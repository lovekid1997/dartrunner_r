class Generic<T> {
  Generic(this.value, this.items);

  T value;
  List<T?>? items;
  Generic<int>? other;
}
