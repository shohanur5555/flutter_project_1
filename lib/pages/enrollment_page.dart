import 'package:flutter/material.dart';
import 'package:flutter_project/coustom_widget/const.dart';
import 'package:flutter_project/models/course.dart';
import 'package:flutter_project/models/enrollment.dart';
import 'package:flutter_project/models/student.dart';
import 'package:flutter_project/pages/helper_function.dart';
import 'package:provider/provider.dart';

import '../providers/app_data_provider.dart';

class EnrollmentPage extends StatefulWidget {
  const EnrollmentPage({required this.course, super.key});

  final Course course;
  @override
  State<EnrollmentPage> createState() => _EnrollmentPageState();
}

class _EnrollmentPageState extends State<EnrollmentPage> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final addressController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String genderGroupValue = '';
  String? city;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.course.title),
        actions: [
          IconButton(
            onPressed: () {
              if (genderGroupValue.isEmpty) {
                showMsg(context, 'Please select your gender');
                return;
              }
              if (formKey.currentState!.validate()) {
                formKey.currentState!.save();
                final student = Student(
                  id: DateTime.now().millisecondsSinceEpoch,
                  name: nameController.text,
                  email: emailController.text,
                  mobile: mobileController.text,
                  address: addressController.text,
                  gender: genderGroupValue,
                  city: city!,
                );
                final enrollment = Enrollment(
                  courseId: widget.course.id,
                  studentId: student.id,
                  date: DateTime.now().toIso8601String(),
                  paymentStatus: 'paid',
                );
                context.read<AppDataProvider>().addStudent(student);
                context.read<AppDataProvider>().addEnrollment(enrollment);
                Navigator.pop(context);
              }
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
          children: [
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'name can not be empty';
                }
                return null;
              },
            ),
            SizedBox(height: 16.0),
            TextFormField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Enter email',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'email can not be empty';
                }
                return null;
              },
            ),
            SizedBox(height: 16.0),
            TextFormField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: 'Mobile',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'mobile can not be empty';
                }
                return null;
              },
            ),
            SizedBox(height: 16.0),
            TextFormField(
              controller: addressController,
              decoration: InputDecoration(
                labelText: 'Street Address',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Street Address can not be empty';
                }
                return null;
              },
            ),
            SizedBox(height: 16.0),
            Text('Select gender'),
            SizedBox(height: 16.0),
            Row(
              children: [
                Radio<String>(
                  value: 'Male',
                  groupValue: genderGroupValue,
                  onChanged: (value) {
                    setState(() {
                      genderGroupValue = value!;
                    });
                  },
                ),
                Text('Male'),
                Radio<String>(
                  value: 'Female',
                  groupValue: genderGroupValue,
                  onChanged: (value) {
                    setState(() {
                      genderGroupValue = value!;
                    });
                  },
                ),
                Text('Female'),
              ],
            ),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              hint: Text('Select city'),
              items: cities
                  .map(
                    (city) => DropdownMenuItem<String>(
                      value: city,
                      child: Text(city),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                value:
                city;
                setState(() {
                  city = value;
                });
              },
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select a city';
                }
                return null;
              },
            ),
          ],
        ),
      ),
    );
  }
}
