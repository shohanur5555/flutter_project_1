import 'package:flutter/material.dart';
import 'package:flutter_project/coustom_widget/const.dart';
import 'package:flutter_project/models/course.dart';
import 'package:flutter_project/models/enrollment.dart';
import 'package:flutter_project/models/student.dart';

class CourseDetailsPage extends StatelessWidget {
  const CourseDetailsPage({
    required this.course,
    required this.students,
    required this.enrollments,
    super.key,
  });

  final Course course;
  final List<Student> students;
  final List<Enrollment> enrollments;

  @override
  Widget build(BuildContext context) {
    final List<Enrollment> enrollmentForSpecificCourse = enrollments.where((en) => course.id == en.courseId).toList();
    final List<Student> studentForSpecificCourse = [];
    for(final enrollment in enrollmentForSpecificCourse){
      final student = students.firstWhere((stu) => stu.id == enrollment.studentId);
      studentForSpecificCourse.add(student);
    }
    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: ListView(
        padding: EdgeInsets.all(8.0),
        children: [
          Image.asset(
            course.image!,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 16.0),
          ListTile(
            title: Text(course.title),
            subtitle: Text(course.duration),
            trailing: Text('$currency ${course.fee}'),
          ),
          Column(
            children:
              studentForSpecificCourse.map((student) => ListTile(
                title: Text(student.name),
                subtitle: Text(student.email),
              )).toList(),
          )

        ],
      ),
    );
  }
}
