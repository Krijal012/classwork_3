import 'package:classwork_3/widget/my_button.dart';
import 'package:classwork_3/widget/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final _formKey = GlobalKey<FormState>();

  double? principal, rate, time;
  double result = 0;

  void _simpleInterest() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      result = (principal! * rate! * time!) / 100;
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
                label: 'Enter the principal amount',
                onChanged: (value) {
                  principal = double.tryParse(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter principal amount';
                  }
                  final number = double.tryParse(value);
                  if (number == null || number < 0) {
                    return 'Enter a valid principal amount';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                label: 'Enter the rate (% per year)',
                onChanged: (value) {
                  rate = double.tryParse(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter rate';
                  }
                  final number = double.tryParse(value);
                  if (number == null || number < 0) {
                    return 'Enter a valid rate';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                label: 'Enter the time (years)',
                onChanged: (value) {
                  time = double.tryParse(value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter time';
                  }
                  final number = double.tryParse(value);
                  if (number == null || number < 0) {
                    return 'Enter a valid time';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyButton(text: 'Calculate Interest', onPressed: _simpleInterest),
              const SizedBox(height: 20),
              Text('Simple Interest: ${result.toStringAsFixed(2)}'),
            ],
          ),
        ),
      ),
    );
  }
}