import 'package:bloc_state_management/model/student_model.dart';
import 'package:bloc_state_management/view_model/student_event.dart';
import 'package:bloc_state_management/view_model/student_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

class StudentViewmodel extends Bloc<StudentEvent, StudentState> {
  StudentViewmodel() : super(const StudentState()) {
    on<AddStudentEvent>(_onAddStudent);
    on<DeleteStudentEvent>(_onDeleteStudent);
  }
  //add student event
  Future<void> _onAddStudent(
    AddStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    await Future<void>.delayed(const Duration(seconds: 2));

    final uuid = const Uuid().v4();
    // Object create garne
    final StudentModel studentModel = StudentModel(
      studentId: uuid,
      name: event.name,
      age: event.age,
      course: event.course,
    );
    emit(
      state.copyWith(
        lstStudent: [...state.lstStudent, studentModel],
        isLoading: false,
      ),
    );
  }

  // delete student event
  Future<void> _onDeleteStudent(
    DeleteStudentEvent event,
    Emitter<StudentState> emit,
  ) async {
    emit(
      state.copyWith(
        lstStudent: state.lstStudent
            .where((s) => s.studentId != event.studentID)
            .toList(),
      ),
    );
  }
}
