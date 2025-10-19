import 'package:flutter/material.dart';
import 'package:flutter_project/models/course.dart';

import 'const.dart';

class CourseItemView extends StatelessWidget {
  const CourseItemView({
    required this.course,
    required this.onEnrollmentPressed,
    required this.onDetailsButtonPressed,
    super.key,
  });
  final VoidCallback onDetailsButtonPressed;

  final Course course;
  final VoidCallback onEnrollmentPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            course.image!,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),
          ListTile(
            title: Text('$currency ${course.fee}'),
            trailing: TextButton(
              onPressed: onEnrollmentPressed,
              child: Text('Enroll now'),
            ),
          ),
          Text(course.title, style: TextStyle(fontSize: 22.0)),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onDetailsButtonPressed,
              label: Text('SEE DETAILS'),
              icon: Icon(Icons.arrow_forward),
              iconAlignment: IconAlignment.end,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,    // Background color
                foregroundColor: Colors.white,    // Text color
              ),
            ),
          ),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
