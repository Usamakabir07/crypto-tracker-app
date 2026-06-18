import 'enums/app_error.dart';

class Failure {
  final String? content;
  final AppError? error;
  const Failure({this.content, this.error});
}
