/// A sealed class that is only a type argument of a supertype.
library;

sealed class Status {}

class Ready extends Status {}

class Cubit<S> {
  S get state => throw '';
}

class StatusCubit extends Cubit<Status> {}
