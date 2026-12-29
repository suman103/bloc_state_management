import 'package:bloc_state_management/view_model/arithmetic_state.dart';
import 'package:bloc_state_management/view_model/arithmetic_viewmodel.dart';
import 'package:bloc_state_management/widgets/my_operation_button.dart';
import 'package:bloc_state_management/widgets/my_textfield.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// Cubit : state lai hold garna ra manage garna lai
// provider Provide le child lai cubit (viewmodel) pass garna

class ArithmeticPage extends StatelessWidget {
  ArithmeticPage({super.key});

  final _formKey = GlobalKey<FormState>();
  final _firstNumberController = TextEditingController();
  final _secondNumberController = TextEditingController();

  bool _isValid() => _formKey.currentState!.validate();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              MyTextField(
                controller: _firstNumberController,
                labelText: 'First number',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'First number is required';
                  }
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              MyTextField(
                controller: _secondNumberController,
                labelText: 'Second number',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'[0-9.-]')),
                ],
                validator: (v) {
                  if (v == null || v.trim().isEmpty) {
                    return 'Second number is required';
                  }
                  if (double.tryParse(v.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  MyOperationButton(
                    symbol: '+',
                    onPressed: () {
                      if (!_isValid()) return;
                      context.read<ArithmeticViewmodel>().add(
                        double.parse(_firstNumberController.text.trim()),
                        double.parse(_secondNumberController.text.trim()),
                      );
                    },
                  ),
                  MyOperationButton(
                    symbol: '−',
                    onPressed: () {
                      if (!_isValid()) return;
                      context.read<ArithmeticViewmodel>().sub(
                        double.parse(_firstNumberController.text.trim()),
                        double.parse(_secondNumberController.text.trim()),
                      );
                    },
                  ),
                  MyOperationButton(
                    symbol: '×',
                    onPressed: () {
                      if (!_isValid()) return;
                      context.read<ArithmeticViewmodel>().mult(
                        double.parse(_firstNumberController.text.trim()),
                        double.parse(_secondNumberController.text.trim()),
                      );
                    },
                  ),
                  MyOperationButton(
                    symbol: '÷',
                    onPressed: () {
                      if (!_isValid()) return;
                      context.read<ArithmeticViewmodel>().divide(
                        double.parse(_firstNumberController.text.trim()),
                        double.parse(_secondNumberController.text.trim()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),

              //viewmodel le farkako data lai dekhaune -emit
              //blocbuilder -1 / blocconsumer -2
              BlocBuilder<ArithmeticViewmodel, ArithmeticState>(
                builder: (context, state) {
                  return Text(
                    state.error ?? state.result.toString(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
