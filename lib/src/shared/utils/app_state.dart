
class AppState<T> {
  get data => data;

  static SuccessState success<T>({T? data}) {
    return SuccessState<T>(data: data);
  }

  static ErrorState error({String? message}) {
    return ErrorState(message: message);
  }

  static FailState fail({String? message}) {
    return FailState(message: message);
  }

  static LoadingState loading({String? message}) {
    return LoadingState(message: message);
  }

  static EmptyState empty({String? message}) {
    return EmptyState(message: message);
  }

  static InitialState initial({String? message}) {
    return InitialState(message: message);
  }
}

class SuccessState<T> extends AppState<T> {
  T? data;

  SuccessState({this.data});
}

class ErrorState<T> extends AppState<T> {
  String? message;

  ErrorState({this.message});
}

class FailState<T> extends AppState<T> {
  String? message;

  FailState({this.message});
}

class LoadingState<T> extends AppState<T> {
  String? message;

  LoadingState({this.message});
}

class EmptyState<T> extends AppState<T> {
  String? message;

  EmptyState({this.message});
}

class InitialState<T> extends AppState<T> {
  String? message;

  InitialState({this.message});
}