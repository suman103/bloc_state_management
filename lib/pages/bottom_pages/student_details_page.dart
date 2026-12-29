import 'package:bloc_state_management/view_model/student%20_viewmodel.dart';
import 'package:bloc_state_management/view_model/student_event.dart';
import 'package:bloc_state_management/view_model/student_state.dart';
import 'package:bloc_state_management/widgets/my_loading_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatelessWidget {
  StudentDetailsPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  final _selectedCourse = ValueNotifier<String?>(null);

  static const _courses = [
    'Flutter Development',
    'Web Development',
    'Data Science',
    'Machine Learning',
  ];

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) return;

    // Data lai view model ma send garne
    context.read<StudentViewmodel>().add(
      AddStudentEvent(
        name: _nameController.text.trim(),
        age: int.parse(_ageController.text.trim()),
        course: _selectedCourse.value!,
      ),
    );

    _formKey.currentState!.reset();
    _nameController.clear();
    _ageController.clear();
    _selectedCourse.value = null;
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<StudentViewmodel, StudentState>(
          builder: (context, state) =>
              Text('Student Details (${state.lstStudent.length})'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    MyTextField(
                      controller: _nameController,
                      labelText: 'Name',
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    MyTextField(
                      controller: _ageController,
                      labelText: 'Age',
                      keyboardType: TextInputType.number,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Age is required';
                        }
                        final age = int.tryParse(v.trim());
                        if (age == null) return 'Enter a valid age';
                        if (age < 1) return 'Age must be 1 or more';
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      decoration: const InputDecoration(
                        labelText: 'Course',
                      ),
                      items: _courses
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                      onChanged: (v) => _selectedCourse.value = v,
                      validator: (v) => v == null ? 'Course is required' : null,
                    ),
                    const SizedBox(height: 16),
                    MyLoadingButton(
                      text: 'Add Student',
                      icon: Icons.person_add,
                      isLoading: false,
                      onPressed: () => _submit(context),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            BlocBuilder<StudentViewmodel, StudentState>(
              builder: (context, state) {
                final students = state.lstStudent;
                if (students.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('No students yet'),
                  );
                } else {
                  return ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: students.length,
                    itemBuilder: (context, index) {
                      final s = students[index];
                      return ListTile(
                        leading: CircleAvatar(
                          child: Text(s.name[0].toUpperCase()),
                        ),
                        title: Text(s.name),
                        subtitle: Text('ID ${s.studentId}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () {
                            context.read<StudentViewmodel>().add(
                              DeleteStudentEvent(studentID: s.studentId),
                            );
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
