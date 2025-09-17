import 'package:flutter_bloc/flutter_bloc.dart';

part 'quantity_event.dart';
part 'quantity_state.dart';

class QuantityBloc extends Bloc<QuantityEvent, QuantityState> {
  QuantityBloc() : super(QuantitySuccess(quantity: 1)) {
    on<QuantityIncrementPressed>((event, emit) {
      final currentState = state;
      if (currentState is QuantitySuccess) {
        emit(currentState.copyWith(quantity: currentState.quantity + 1));
      }
    });
    on<QuantityDecrementPressed>((event, emit) {
      final currentState = state;
      if (currentState is QuantitySuccess && currentState.quantity > 1) {
        emit(currentState.copyWith(quantity: currentState.quantity - 1));
      }
    });
    on<QuantityReset>((event, emit) => emit(QuantitySuccess(quantity: 1)));
  }
}
