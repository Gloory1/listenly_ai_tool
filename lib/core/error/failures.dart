sealed class Failure {
  final String message;
  final dynamic originalError;

  const Failure(this.message, [this.originalError]);

  @override
  String toString() => 'Failure: $message ${originalError != null ? '($originalError)' : ''}';
}

class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.originalError]);
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message, [super.originalError]);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class AIProviderFailure extends Failure {
  const AIProviderFailure(super.message, [super.originalError]);
}

class UnexpectedFailure extends Failure {
  const UnexpectedFailure([super.message = 'An unexpected error occurred', super.originalError]);
}
