import 'package:flutter/foundation.dart';

import '../models/course.dart';
import '../models/enrollment.dart';
import '../models/student.dart';

class AppDataProvider with ChangeNotifier {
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


  addStudent(Student student){
    students.add(student);
  }
  addEnrollment(Enrollment enrollment){
    enrollments.add(enrollment);
  }

  List<Student> getStudentByCourseId( int courseId){
    final List<Enrollment> enrollmentForSpecificCourse = enrollments.where((en) => courseId == en.courseId).toList();
    final List<Student> studentForSpecificCourse = [];
    for(final enrollment in enrollmentForSpecificCourse){
      final student = students.firstWhere((stu) => stu.id == enrollment.studentId);
      studentForSpecificCourse.add(student);
    }
    return studentForSpecificCourse;
  }



}
