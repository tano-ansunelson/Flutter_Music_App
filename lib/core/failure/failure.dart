// ignore_for_file: public_member_api_docs, sort_constructors_first
class AppFailure {

  final String message;
  AppFailure(resBodyMap, {this.message= "Sorry, an unexpected error occurred."});

  @override
  String toString() => 'AppFailure(message: $message)';
}
