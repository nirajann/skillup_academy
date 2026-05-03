import 'package:flutter/material.dart';
import '../data/dummy_courses.dart';
import '../theme/app_theme.dart';
import 'course_detail_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  String selectedFilter = 'This Week';

  @override
  Widget build(BuildContext context) {
    final visibleCourses = selectedFilter == 'Today'
        ? courses.take(2).toList()
        : selectedFilter == 'Next Week'
        ? courses.reversed.take(3).toList()
        : courses;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'Calendar',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.calendar_month_rounded,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              const Center(
                child: Text(
                  'My Class Schedules',
                  style: TextStyle(color: Colors.white70),
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  _filterChip('This Week'),
                  _filterChip('Next Week'),
                  _filterChip('Today'),
                ],
              ),

              const SizedBox(height: 20),

              Expanded(
                child: ListView.builder(
                  itemCount: visibleCourses.length,
                  itemBuilder: (context, index) {
                    final course = visibleCourses[index];

                    return TweenAnimationBuilder<double>(
                      duration: Duration(milliseconds: 300 + (index * 80)),
                      tween: Tween(begin: 0, end: 1),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, 20 * (1 - value)),
                            child: child,
                          ),
                        );
                      },
                      child: GestureDetector(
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
                              Container(
                                width: 6,
                                height: 76,
                                decoration: BoxDecoration(
                                  color: course.isCompleted
                                      ? AppColors.lime
                                      : course.hasUnreadUpdate
                                      ? Colors.redAccent
                                      : AppColors.blue,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),

                              const SizedBox(width: 14),

                              Container(
                                width: 54,
                                height: 54,
                                decoration: BoxDecoration(
                                  color: AppColors.blue.withOpacity(0.16),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Icon(
                                  course.icon,
                                  color: AppColors.blue,
                                ),
                              ),

                              const SizedBox(width: 14),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                        if (course.hasUnreadUpdate)
                                          Container(
                                            width: 9,
                                            height: 9,
                                            decoration: const BoxDecoration(
                                              color: Colors.redAccent,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),

                                    const SizedBox(height: 5),

                                    Text(
                                      '${course.time} • ${course.duration} hrs',
                                      style: const TextStyle(
                                        color: Colors.white54,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Row(
                                      children: [
                                        Expanded(
                                          child: ClipRRect(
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
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          '${course.progress}%',
                                          style: const TextStyle(
                                            color: Colors.white54,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(width: 8),

                              const Icon(
                                Icons.arrow_forward_ios_rounded,
                                size: 14,
                                color: Colors.white38,
                              ),
                            ],
                          ),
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

  Widget _filterChip(String text) {
    final active = selectedFilter == text;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() => selectedFilter = text);
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.only(right: 8),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: active ? AppColors.lime : AppColors.darkCard,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: active ? AppColors.dark : Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ),
    );
  }
}