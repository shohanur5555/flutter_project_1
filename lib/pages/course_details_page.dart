import 'package:flutter/material.dart';
import 'package:flutter_project/coustom_widget/const.dart';
import 'package:flutter_project/models/course.dart';
import 'package:flutter_project/models/enrollment.dart';
import 'package:flutter_project/models/student.dart';
import 'package:flutter_project/providers/app_data_provider.dart';
import 'package:provider/provider.dart';

class CourseDetailsPage extends StatelessWidget {
  const CourseDetailsPage({
    required this.course,
    super.key,
  });

  final Course course;

  @override
  Widget build(BuildContext context) {
    final studentList = context.read<AppDataProvider>().getStudentByCourseId(course.id);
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
            studentList.map((student) => ListTile(
                title: Text(student.name),
                subtitle: Text(student.email),
              )).toList(),
          )

        ],
      ),
    );
  }
}
