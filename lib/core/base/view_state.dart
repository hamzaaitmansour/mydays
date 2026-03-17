// lib/core/base/view_state.dart

sealed class ViewState<T> {
  const ViewState();

  T? get dataOrNull => switch (this) {
        SuccessState<T>(data: final d) => d,
        LoadingState<T>(data: final d) => d,
        ErrorState<T>(data: final d) => d,
        _ => null,
      };
}

class InitialState<T> extends ViewState<T> {
  const InitialState();
}

class LoadingState<T> extends ViewState<T> {
  final T? data;
  const LoadingState([this.data]);
}

class SuccessState<T> extends ViewState<T> {
  final T data;
  const SuccessState(this.data);
}

class ErrorState<T> extends ViewState<T> {
  final T? data;
  final String? title;
  final String? message;

  const ErrorState({
    this.data,
    this.title,
    required this.message,
  });
}
