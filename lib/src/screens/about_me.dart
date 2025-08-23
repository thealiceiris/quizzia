import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/widgets/custom_textfield.dart';
import 'package:quizzia/core/widgets/default_generic_button.dart';
import 'package:quizzia/core/widgets/generic_appbar.dart';

class AboutMeScreen extends StatefulWidget {
  const AboutMeScreen({super.key});

  @override
  State<AboutMeScreen> createState() => _AboutMeScreenState();
}

class _AboutMeScreenState extends State<AboutMeScreen> {
  // ! form keys
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _otherNameController = TextEditingController();
  final _describeController = TextEditingController();

  @override
  // ! clearing contrllers
  void dispose() {
    _firstNameController.dispose();
    _otherNameController.dispose();
    _describeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: GenericAppbar(label: 'About Me'),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          onChanged: () => setState(() {}),
          child: Column(
            children: [
              CustomTextFormField(
                controller: _firstNameController,
                label: "Enter your First Name",
                hint: "Iris",
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Required' : null,
              ),
              SizedBox(height: Sizes.height(context, 0.036)),
              CustomTextFormField(
                controller: _otherNameController,
                label: "Other Names",
                hint: "Alice",
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Required' : null,
              ),
              SizedBox(height: Sizes.height(context, 0.036)),
              CustomTextFormField(
                controller: _describeController,
                label: "Describe yourself",
                hint:
                    "My name is Alice Iris, I like to code and read books. I have a german sheperd called Otis",
                maxLines: 4,
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Required' : null,
                alignLabelWithHint: true,
              ),
              SizedBox(height: Sizes.height(context, 0.45)),
              GenericButton(
                label: 'Submit',
                onTap: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Profile saved successfully!'),
                        backgroundColor: quizziaOrange,
                      ),
                    );
                  }
                },
                isActive: _formKey.currentState?.validate() ?? false,
                fontWeight: FontWeight.bold,
                color: quizziaOrange,
                textColor: quizziaWhite,
                height: Sizes.height(context, 0.066),
                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
