import 'package:flutter/material.dart';
import '../data/dummy_courses.dart';
import '../models/course_model.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  List<Course> filteredCourses = courses;
  String searchText = '';

  void search(String value) {
    setState(() {
      searchText = value;
      filteredCourses = courses
          .where((c) =>
          c.title.toLowerCase().contains(value.toLowerCase()))
          .toList();
    });
  }

  void filterProgramming() {
    setState(() {
      filteredCourses =
          courses.where((c) => c.category == "Programming").toList();
    });
  }

  void resetFilter() {
    setState(() {
      filteredCourses = courses;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1F1E3A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F1E3A),
        title: const Text('Courses'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              onChanged: search,
              decoration: InputDecoration(
                hintText: 'Search courses...',
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                ElevatedButton(
                  onPressed: filterProgramming,
                  child: const Text("Programming"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: resetFilter,
                  child: const Text("All"),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: filteredCourses.length,
                itemBuilder: (context, index) {
                  final course = filteredCourses[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              CourseDetailScreen(course: course),
                        ),
                      );
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.school,
                              color: Color(0xFF4F63FF)),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              course.title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Text("\$${course.price}"),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}