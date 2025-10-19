import 'package:flutter/material.dart';
import 'package:flutter_project/coustom_widget/course_item_view.dart';
import 'package:flutter_project/models/course.dart';
import 'package:flutter_project/models/enrollment.dart';
import 'package:flutter_project/models/student.dart';
import 'package:flutter_project/pages/course_details_page.dart';
import 'package:flutter_project/providers/app_data_provider.dart';
import 'package:provider/provider.dart';

import 'enrollment_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('All course')),
      // Aphimeral state or local state
      body: Consumer<AppDataProvider>(
        builder: (context, provider, _) => ListView.builder(
          itemCount: provider.courseList.length,
          itemBuilder: (context, index) => CourseItemView(
            course: provider.courseList[index],
            onEnrollmentPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => EnrollmentPage(
                    course: provider.courseList[index],

                  ),
                ),
              );
            },
            onDetailsButtonPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CourseDetailsPage(
                    course: provider.courseList[index],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
