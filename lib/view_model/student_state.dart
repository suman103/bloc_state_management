// Step 2: State

import 'package:bloc_state_management/model/student_model.dart';
import 'package:equatable/equatable.dart';

class StudentState extends Equatable {
  const StudentState({
    this.lstStudent = const [],
    this.isLoading = false,
  });

  final List<StudentModel> lstStudent;
  final bool isLoading;

  // copyWith
  StudentState copyWith({List<StudentModel>? lstStudent, bool? isLoading}) {
    return StudentState(
      lstStudent: lstStudent ?? this.lstStudent,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  // object lai campare garda value le campare hunxa
  @override
  List<Object?> get props => [lstStudent, isLoading];
}

// OBJECT COmpare
// reference
// ArithmeticState([],false) == ArithmeticState([],false)

// lststudent = [] , isLoading = false
// lststudent = [] , isLoading = true
// lststudent = [suman,flutter] , isLoading = true
// lststudent = [suman,flutter] , isLoading = false
