import 'package:flutter/material.dart';
import '../data/dummy_courses.dart';
import '../models/course_model.dart';
import '../theme/app_theme.dart';
import 'course_detail_screen.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  List<Course> filteredCourses = courses;
  String selectedCategory = "All";
  String searchText = "";

  String selectedProgress = "All";

  void applyFilters() {
    setState(() {
      filteredCourses = courses.where((course) {
        final matchesSearch =
            course.title.toLowerCase().contains(searchText.toLowerCase()) ||
                course.category.toLowerCase().contains(searchText.toLowerCase()) ||
                course.instructor.toLowerCase().contains(searchText.toLowerCase());

        final matchesCategory =
            selectedCategory == "All" || course.category == selectedCategory;

        final matchesProgress =
            selectedProgress == "All" ||
                (selectedProgress == "In Progress" &&
                    course.progress > 0 &&
                    course.progress < 100) ||
                (selectedProgress == "Completed" && course.progress == 100) ||
                (selectedProgress == "Unread" && course.hasUnreadUpdate);

        return matchesSearch && matchesCategory && matchesProgress;
      }).toList();
    });
  }

  void openFilter() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text(
                        "Search Filter",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  const Text("Categories",
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _filterChip("All", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                      _filterChip("Programming", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                      _filterChip("Design", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                      _filterChip("Science", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                      _filterChip("Security", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                      _filterChip("Technology", selectedCategory, (value) {
                        setModalState(() => selectedCategory = value);
                      }),
                    ],
                  ),

                  const SizedBox(height: 22),

                  const Text("Progress",
                      style: TextStyle(color: Colors.white70)),
                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _filterChip("All", selectedProgress, (value) {
                        setModalState(() => selectedProgress = value);
                      }),
                      _filterChip("In Progress", selectedProgress, (value) {
                        setModalState(() => selectedProgress = value);
                      }),
                      _filterChip("Completed", selectedProgress, (value) {
                        setModalState(() => selectedProgress = value);
                      }),
                      _filterChip("Unread", selectedProgress, (value) {
                        setModalState(() => selectedProgress = value);
                      }),
                    ],
                  ),

                  const SizedBox(height: 26),

                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            setModalState(() {
                              selectedCategory = "All";
                              selectedProgress = "All";
                            });
                          },
                          child: const Text("Clear"),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            applyFilters();
                            Navigator.pop(context);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: const Text("Apply Filter"),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _filterChip(
      String text,
      String selected,
      Function(String) onSelected,
      ) {
    final isSelected = selected == text;

    return GestureDetector(
      onTap: () => onSelected(text),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue : Colors.white12,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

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
                "Course",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                onChanged: (value) {
                  searchText = value;
                  applyFilters();
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "Find Course",
                  hintStyle: const TextStyle(color: Colors.white54),
                  prefixIcon: const Icon(Icons.search, color: Colors.white54),
                  suffixIcon: IconButton(
                    onPressed: openFilter,
                    icon: const Icon(Icons.tune_rounded, color: Colors.white),
                  ),
                  filled: true,
                  fillColor: AppColors.darkCard,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _categoryChip("All"),
                    _categoryChip("Programming"),
                    _categoryChip("Design"),
                    _categoryChip("Science"),
                    _categoryChip("Security"),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: filteredCourses.isEmpty
                    ? const Center(
                  child: Text(
                    "No courses found",
                    style: TextStyle(color: Colors.white70),
                  ),
                )
                    : ListView.builder(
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
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.darkCard,
                          borderRadius: BorderRadius.circular(22),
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
                                    right: 0,
                                    top: 0,
                                    child: Container(
                                      width: 11,
                                      height: 11,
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
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          course.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                      Text(
                                        course.isCompleted
                                            ? "Completed"
                                            : "Free",
                                        style: TextStyle(
                                          color: course.isCompleted
                                              ? AppColors.lime
                                              : Colors.white60,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    "${course.instructor} • ${course.duration} hours",
                                    style: const TextStyle(
                                      color: Colors.white54,
                                      fontSize: 12,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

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

                                  const SizedBox(height: 6),

                                  Text(
                                    "${course.completedLessons}/${course.totalLessons} lessons • ${course.progress}% complete",
                                    style: const TextStyle(
                                      color: Colors.white38,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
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

  Widget _categoryChip(String text) {
    final isSelected = selectedCategory == text;

    return GestureDetector(
      onTap: () {
        selectedCategory = text;
        applyFilters();
      },
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.blue : AppColors.darkCard,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.white70,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}