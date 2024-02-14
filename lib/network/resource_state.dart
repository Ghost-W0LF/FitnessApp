abstract class Resource<T> {
  final T? data;
  final String? message;

  Resource({this.data, this.message});
}

class ApiSuccess<T> extends Resource<T> {
  ApiSuccess(T data) : super(data: data);
}

class ApiError<T> extends Resource<T> {
  ApiError(String message, {T? data}) : super(data: data, message: message);
}

class Loading<T> extends Resource<T> {
  Loading({T? data}) : super(data: data);
}
