import 'package:flutter/material.dart';
import '../widgets/custom_text_field.dart';
import '../utils/validators.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = "";

  void submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Hello $name")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.asset(
                "assets/avt.png", 
                width: 150, 
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 150,
                    height: 150,
                    color: Colors.grey[300],
                    child: Icon(Icons.person, size: 80, color: Colors.grey[600]),
                  );
                },
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "First Name",
                  onSaved: (val) => name = val!,
                  validator: Validators.required,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "Last Name",
                  onSaved: (val) => name = val!,
                  validator: Validators.required,
                ),
              ),

              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "Email",
                  onSaved: (val) {},
                  validator: Validators.email,
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "Phone",
                  onSaved: (val) {},
                  validator: Validators.required,
                ),
              ),

              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "Password",
                  obscure: true,
                  onSaved: (val) {},
                  validator: Validators.required,
                ),
              ),

              Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: CustomTextField(
                  label: "Confirm Password",
                  obscure: true,
                  onSaved: (val) {},
                  validator: Validators.required,
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: submit,
                child: const Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}