import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/course_model.dart';
import '../theme/app_theme.dart';
import '../data/local_activity.dart';

class CourseDetailScreen extends StatefulWidget {
  final Course course;

  const CourseDetailScreen({super.key, required this.course});

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  bool isFavourite = false;

  @override
  void initState() {
    super.initState();
    loadFavourite();
  }

  Future<void> loadFavourite() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favourites') ?? [];

    setState(() {
      isFavourite = favs.contains(widget.course.title);
    });
  }

  Future<void> toggleFavourite() async {
    final prefs = await SharedPreferences.getInstance();
    final favs = prefs.getStringList('favourites') ?? [];

    if (isFavourite) {
      favs.remove(widget.course.title);
    } else {
      favs.add(widget.course.title);
    }

    await prefs.setStringList('favourites', favs);

    await LocalActivity.add(
      isFavourite
          ? 'Removed ${widget.course.title} from favourites'
          : 'Added ${widget.course.title} to favourites',
    );

    setState(() {
      isFavourite = !isFavourite;
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isFavourite ? 'Added to favourites' : 'Removed from favourites',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final course = widget.course;

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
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
                  const Spacer(),
                  IconButton(
                    onPressed: toggleFavourite,
                    icon: Icon(
                      isFavourite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFavourite ? Colors.redAccent : Colors.white70,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          height: 170,
                          decoration: BoxDecoration(
                            color: AppColors.blue.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        const Icon(
                          Icons.play_circle_fill_rounded,
                          size: 76,
                          color: AppColors.blue,
                        ),
                        if (course.hasUnreadUpdate)
                          Positioned(
                            right: 14,
                            top: 14,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Text(
                                'New update',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            course.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 28,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: course.isCompleted
                                ? AppColors.lime
                                : AppColors.blue.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            course.isCompleted ? 'Completed' : 'Free',
                            style: TextStyle(
                              color: course.isCompleted
                                  ? AppColors.dark
                                  : Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${course.category} • ${course.instructor}',
                      style: const TextStyle(color: Colors.white60),
                    ),

                    const SizedBox(height: 18),

                    Row(
                      children: [
                        _miniStat(
                          Icons.access_time_rounded,
                          '${course.duration} hrs',
                        ),
                        const SizedBox(width: 10),
                        _miniStat(
                          Icons.menu_book_rounded,
                          '${course.totalLessons} lessons',
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: course.progress / 100,
                        minHeight: 8,
                        backgroundColor: Colors.white12,
                        color: course.isCompleted
                            ? AppColors.lime
                            : AppColors.blue,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '${course.completedLessons}/${course.totalLessons} lessons completed • ${course.progress}%',
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                'About this course',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                course.description,
                style: const TextStyle(color: Colors.white70, height: 1.6),
              ),

              const SizedBox(height: 24),

              const Text(
                'Lessons',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 12),

              _lessonTile('Introduction', true),
              _lessonTile('Core Concepts', course.completedLessons >= 2),
              _lessonTile('Practice Session', course.completedLessons >= 3),
              _lessonTile('Final Activity', course.isCompleted),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Opening video: ${course.videoUrl}'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(
                    course.isCompleted
                        ? 'Review Course'
                        : 'Continue Learning',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniStat(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.dark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.lime, size: 18),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _lessonTile(String title, bool completed) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            completed
                ? Icons.check_circle_rounded
                : Icons.play_circle_outline_rounded,
            color: completed ? AppColors.lime : AppColors.blue,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Colors.white38,
            size: 14,
          ),
        ],
      ),
    );
  }
}