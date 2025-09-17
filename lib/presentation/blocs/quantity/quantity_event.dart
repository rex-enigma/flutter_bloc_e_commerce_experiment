part of 'quantity_bloc.dart';

sealed class QuantityEvent {}

// final class QuantityStarted extends QuantityEvent {}

final class QuantityIncrementPressed extends QuantityEvent {}

final class QuantityDecrementPressed extends QuantityEvent {}

final class QuantityReset extends QuantityEvent {}
