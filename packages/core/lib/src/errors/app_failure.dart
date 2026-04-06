/// Simple failure type for repositories and services.
sealed class AppFailure implements Exception {
  const AppFailure(this.message);

  final String message;

  @override
  String toString() => message;
}

final class NotFoundFailure extends AppFailure {
  const NotFoundFailure(super.message);
}

final class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

final class UnknownFailure extends AppFailure {
  const UnknownFailure(super.message, [this.cause]);

  final Object? cause;
}
