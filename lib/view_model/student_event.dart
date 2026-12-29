//step 1 event

sealed class StudentEvent {}

class AddStudentEvent extends StudentEvent {
  AddStudentEvent({
    required this.name,
    required this.age,
    required this.course,
  });
  final String name;
  final int age;
  final String course;
}

class DeleteStudentEvent extends StudentEvent {
  DeleteStudentEvent({
    required this.studentID,
  });
  final String studentID;
}
