enum ViewStatus {
  initial,
  loading,
  success,
  empty,
  error,
}

class ViewState<T> {
  final ViewStatus status;
  final T? data;
  final String? errorMessage;

  const ViewState({
    required this.status,
    this.data,
    this.errorMessage,
  });

  factory ViewState.initial() => const ViewState(status: ViewStatus.initial);

  factory ViewState.loading() => const ViewState(status: ViewStatus.loading);

  factory ViewState.success(T data) =>
      ViewState(status: ViewStatus.success, data: data);

  factory ViewState.empty() => const ViewState(status: ViewStatus.empty);

  factory ViewState.error(String message) =>
      ViewState(status: ViewStatus.error, errorMessage: message);
}
