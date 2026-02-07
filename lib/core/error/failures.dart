import 'package:equatable/equatable.dart';

/// Base class for handling errors
abstract class Failure extends Equatable {
  final String message;
  
  const Failure(this.message);
  
  @override
  List<Object> get props => [message];
}

/// Server-related failures (HTTP errors, API errors)
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Network-related failures (no connection, timeout)
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

/// Parse-related failures (JSON parsing errors)
class ParseFailure extends Failure {
  const ParseFailure(super.message);
}
