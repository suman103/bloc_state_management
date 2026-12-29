import 'package:bloc_state_management/view_model/arithmetic_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//state :CUBIT
class ArithmeticViewmodel extends Cubit<ArithmeticState> {
  ArithmeticViewmodel() : super(ArithmeticState());
  //REsult :null
  //error: null
  void add(double first, double second) {
    final double result = first + second;
    emit(ArithmeticState(result: result));
    //emit : new state farkauxa =>jasle bolako xa
  }

  void sub(double first, double second) {
    final double result = first - second;
    emit(ArithmeticState(result: result));
  }

  void divide(double first, double second) {
    if (second == 0) {
      emit(ArithmeticState(error: 'cannot be divided by zero'));
    } else {
      emit(ArithmeticState(result: first / second));
    }
  }

  void mult(double first, double second) {
    final double result = first * second;
    emit(ArithmeticState(result: result));
  }
}
