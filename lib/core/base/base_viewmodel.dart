// lib/core/base/base_viewmodel.dart

import 'package:flutter/foundation.dart';
import 'view_state.dart';

abstract class BaseViewModel<T> extends ChangeNotifier {
  ViewState<T> _state = const InitialState();

  ViewState<T> get state => _state;
  T? get currentData => _state.dataOrNull;
  T? get data => currentData;

  bool get isInitial => _state is InitialState;
  bool get isLoading => _state is LoadingState;
  bool get isSuccess => _state is SuccessState;
  bool get isError => _state is ErrorState;

  String? get errorMessage => switch (_state) {
        ErrorState<T>(message: final m) => m,
        _ => null,
      };

  @protected
  void setState(ViewState<T> newState) {
    _state = newState;
    notifyListeners();
  }

  @protected
  void setLoadingState() => setState(LoadingState<T>(currentData));

  @protected
  void setErrorState({required String message, String? title}) {
    setState(ErrorState<T>(data: currentData, title: title, message: message));
  }

  /// Apply a change to the data inline and emit a SuccessState.
  ///
  /// Usage:
  /// ```dart
  /// updateState((prev) => prev!.copyWith(items: newItems));
  /// ```
  @protected
  void updateState(T Function(T? currentData) updater) {
    _state = SuccessState(updater(currentData));
    notifyListeners();
  }
}
