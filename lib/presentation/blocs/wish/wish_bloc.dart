import 'package:e_commerce_bloc_test/data/data_models/produce_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'wish_event.dart';
part 'wish_state.dart';

class WishBloc extends Bloc<WishEvent, WishState> {
  WishBloc() : super(WishInitial());
}
