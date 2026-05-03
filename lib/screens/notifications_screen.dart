import 'package:flutter/material.dart';
import '../data/dummy_courses.dart';
import '../data/local_activity.dart';
import '../theme/app_theme.dart';
import 'course_detail_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool showUnread = true;
  List<String> activities = [];

  @override
  void initState() {
    super.initState();
    loadActivities();
  }

  Future<void> loadActivities() async {
    final data = await LocalActivity.getAll();
    setState(() => activities = data);
  }

  Future<void> clearActivities() async {
    await LocalActivity.clear();
    setState(() => activities = []);
  }

  @override
  Widget build(BuildContext context) {
    final courseUpdates =
    courses.where((c) => c.hasUnreadUpdate).toList();

    final combinedList = [
      ...activities.map((a) => {'type': 'activity', 'data': a}),
      ...courseUpdates.map((c) => {'type': 'course', 'data': c}),
    ];

    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Notifications',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                '${activities.length + courseUpdates.length} updates',
                style: const TextStyle(color: Colors.white60),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  _tab('Unread', showUnread, () {
                    setState(() => showUnread = true);
                  }),
                  const SizedBox(width: 20),
                  _tab('All', !showUnread, () {
                    setState(() => showUnread = false);
                  }),
                  const Spacer(),
                  if (activities.isNotEmpty)
                    TextButton(
                      onPressed: clearActivities,
                      child: const Text('Clear'),
                    ),
                ],
              ),

              const SizedBox(height: 18),

              Expanded(
                child: combinedList.isEmpty
                    ? const Center(
                  child: Text(
                    'No notifications yet',
                    style: TextStyle(color: Colors.white54),
                  ),
                )
                    : ListView.builder(
                  itemCount: combinedList.length,
                  itemBuilder: (context, index) {
                    final item = combinedList[index];

                    if (item['type'] == 'activity') {
                      final text = item['data'] as String;

                      return _activityCard(text);
                    } else {
                      final course = item['data'];

                      return _courseCard(context, course);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _activityCard(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active, color: AppColors.blue),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget _courseCard(BuildContext context, dynamic course) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CourseDetailScreen(course: course),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(22),
          border: course.hasUnreadUpdate
              ? Border.all(color: Colors.redAccent.withOpacity(0.5))
              : null,
        ),
        child: Row(
          children: [
            Stack(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.blue.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(course.icon, color: AppColors.blue),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'New lesson available. Continue learning.',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String text, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Text(
            text,
            style: TextStyle(
              color: active ? Colors.white : Colors.white54,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: active ? 36 : 0,
            height: 3,
            decoration: BoxDecoration(
              color: AppColors.blue,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ],
      ),
    );
  }
}