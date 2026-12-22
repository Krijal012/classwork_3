import 'package:classwork_3/widget/my_button.dart';
import 'package:classwork_3/widget/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();

  double? first, second;
  double result = 0;

  void _add() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      result = first! + second!;
    });
  }

  void _subtract() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      result = first! - second!;
    });
  }

  void _multiply() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      result = first! * second!;
    });
  }

  void _divide() {
    if (!_formKey.currentState!.validate()) return;
    if (second == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot divide by zero')),
      );
      return;
    }
    setState(() {
      result = first! / second!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              MyTextFormField(
                label: 'Enter the first number',
                onChanged: (value) {
                  first = double.tryParse(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter first number';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Enter a valid first number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                label: 'Enter the second number',
                onChanged: (value) {
                  second = double.tryParse(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter second number';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Enter a valid second number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyButton(text: 'Add', onPressed: _add),
              const SizedBox(height: 20),
              MyButton(text: 'Subtract', onPressed: _subtract),
              const SizedBox(height: 20),
              MyButton(text: 'Multiply', onPressed: _multiply),
              const SizedBox(height: 20),
              MyButton(text: 'Divide', onPressed: _divide),
              const SizedBox(height: 20),
              Text('Result: ${result.toStringAsFixed(2)}'),
            ],
          ),
        ),
      ),
    );
  }
}