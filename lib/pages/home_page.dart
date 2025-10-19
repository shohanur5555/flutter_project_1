import 'package:flutter/material.dart';
import 'package:flutter_project/coustom_widget/course_item_view.dart';
import 'package:flutter_project/models/course.dart';
import 'package:flutter_project/models/enrollment.dart';
import 'package:flutter_project/models/student.dart';
import 'package:flutter_project/pages/course_details_page.dart';

import 'enrollment_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Course> courseList = [
    //item update
    Course(
      id: 1,
      title: 'Dart & Flutter',
      duration: '90 hrs',
      fee: 15000.0,
      image: 'assets/images/flutter.png',
    ),
    Course(
      id: 2,
      title: 'Web Development',
      duration: '60 hrs',
      fee: 12000.0,
      image: 'assets/images/webDevelopment.png',
    ),
    Course(
      id: 1,
      title: 'Networking',
      duration: '70 hrs',
      fee: 10000.0,
      image: 'assets/images/network.png',
    ),
  ];
  List<Student> students = []; //app state or global state
  List<Enrollment> enrollments = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All course')), // Aphimeral state or local state
      body: ListView.builder(
        itemCount: courseList.length,
        itemBuilder: (context, index) =>
            CourseItemView(
              course: courseList[index],
              onEnrollmentPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        EnrollmentPage(
                          course: courseList[index],
                          onSave: (enroll, student) {
                            enrollments.add(enroll);
                            students.add(student);
                          },
                        ),
                  ),
                );
              }, onDetailsButtonPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) =>
                  CourseDetailsPage(course: courseList[index], enrollments : enrollments, students: students,)));
            },
            ),
      ),
    );
  }
}
