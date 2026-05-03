import 'package:flutter/material.dart';
import '../data/dummy_courses.dart';
import '../models/course_model.dart';
import '../theme/app_theme.dart';
import 'course_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String query = '';
  String selectedCategory = 'All';

  List<Course> get results {
    return courses.where((course) {
      final matchesQuery =
          course.title.toLowerCase().contains(query.toLowerCase()) ||
              course.category.toLowerCase().contains(query.toLowerCase()) ||
              course.instructor.toLowerCase().contains(query.toLowerCase());

      final matchesCategory =
          selectedCategory == 'All' || course.category == selectedCategory;

      return matchesQuery && matchesCategory;
    }).toList();
  }

  final categories = const [
    'All',
    'Design',
    'Programming',
    'Science',
    'Security',
    'Technology',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Search",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                onChanged: (value) => setState(() => query = value),
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Search courses',
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  filled: true,
                  fillColor: AppColors.darkCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 14),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((category) {
                    final active = selectedCategory == category;

                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedCategory = category);
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: active ? AppColors.blue : Colors.white12,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          category,
                          style: TextStyle(
                            color: active ? Colors.white : Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Results (${results.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 14),

              Expanded(
                child: results.isEmpty
                    ? const Center(
                  child: Text(
                    'No matching courses found',
                    style: TextStyle(color: Colors.white70),
                  ),
                )
                    : ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final course = results[index];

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
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color:
                                    AppColors.blue.withOpacity(0.16),
                                    borderRadius:
                                    BorderRadius.circular(16),
                                  ),
                                  child: Icon(
                                    course.icon,
                                    color: AppColors.blue,
                                  ),
                                ),
                                if (course.hasUnreadUpdate)
                                  Positioned(
                                    top: 0,
                                    right: 0,
                                    child: Container(
                                      width: 10,
                                      height: 10,
                                      decoration: const BoxDecoration(
                                        color: Colors.redAccent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            const SizedBox(width: 14),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    course.title,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    '${course.instructor} • ${course.duration} hrs',
                                    style: const TextStyle(
                                      color: Colors.white54,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 9),
                                  ClipRRect(
                                    borderRadius:
                                    BorderRadius.circular(20),
                                    child: LinearProgressIndicator(
                                      value: course.progress / 100,
                                      minHeight: 6,
                                      backgroundColor: Colors.white12,
                                      color: course.isCompleted
                                          ? AppColors.lime
                                          : AppColors.blue,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              course.isCompleted ? 'Done' : 'Free',
                              style: TextStyle(
                                color: course.isCompleted
                                    ? AppColors.lime
                                    : Colors.white54,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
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
      ),
    );
  }
}