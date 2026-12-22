import 'package:classwork_3/widget/my_button.dart';
import 'package:classwork_3/widget/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  final _formKey = GlobalKey<FormState>();

  double? radius;
  double result = 0;

  void _areaOfCircle() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      result = 3.14 * radius! * radius!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              MyTextFormField(
                label: 'Enter the radius of a circle',
                onChanged: (value) {
                  radius = double.tryParse(value);
                },
                validator: (value) {
                  if(value == null || value.isEmpty){
                    return 'Please enter radius';
                  }
                  final number = double.tryParse(value);
                  if(number == null || number <= 0){
                    return 'Enter a valid number';
                  }
                  return null;
                }
                ),
              const SizedBox(height: 20),
              SizedBox(
                height: 50,
                width: double.infinity,
                child: MyButton(
                  text: 'Calculate Area',
                  onPressed: _areaOfCircle
                  ),
              ),
              const SizedBox(height: 20),
              Text('Area: ${result.toStringAsFixed(2)}'),
            ],
          ),
        ),
      ),
    );
  }
}