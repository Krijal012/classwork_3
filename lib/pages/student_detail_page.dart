import 'package:classwork_3/widget/my_button.dart';
import 'package:classwork_3/widget/my_text_form_field.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailPage extends StatefulWidget {
  const StudentDetailPage({super.key});

  @override
  State<StudentDetailPage> createState() => _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  final _formKey = GlobalKey<FormState>();

  String firstName = '';
  String lastName = '';
  String? gender, department;
  String details = '';

  void _showDetails() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      details =
          'Name: $firstName $lastName\n'
          'Gender: $gender\n'
          'Department: $department';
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
                label: 'First Name',
                keyboardType: TextInputType.name,
                onChanged: (value) {
                  firstName = value.trim();
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter first name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              MyTextFormField(
                label: 'Last Name',
                keyboardType: TextInputType.name,
                onChanged: (value) {
                  lastName = value.trim();
                },
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter last name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Gender',
                ),
                items: ['Male', 'Female', 'Other']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (value) {
                  gender = value;
                },
                validator: (value) =>
                    value == null ? 'Please select gender' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Department',
                ),
                items: ['Computing', 'Ethical Hacking', 'AI']
                    .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                    .toList(),
                onChanged: (value) {
                  department = value;
                },
                validator: (value) =>
                    value == null ? 'Please select department' : null,
              ),
              const SizedBox(height: 20),
              MyButton(text: 'Details', onPressed: _showDetails),
              const SizedBox(height: 20),
              Text(details),
            ],
          ),
        ),
      ),
    );
  }
}