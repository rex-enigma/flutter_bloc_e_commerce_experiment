part of 'quantity_bloc.dart';

sealed class QuantityState {}

final class QuantityInitial extends QuantityState {}

final class QuantitySuccess extends QuantityState {
  final int quantity;

  QuantitySuccess({required this.quantity});

  @override
  int get hashCode => quantity.hashCode;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return (other is QuantitySuccess) && other.quantity == quantity;
  }

  QuantitySuccess copyWith({int? quantity}) {
    return QuantitySuccess(quantity: quantity ?? this.quantity);
  }

  @override
  String toString() => 'QuantitySuccess: (quantity: $quantity)';
}

final class QuantityFailure extends QuantityState {
  final String message;
  QuantityFailure({required this.message});
}
