import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';
import 'package:progres_plus/pages/financialScreen.dart';
import 'package:progres_plus/pages/transcriptsScreen.dart';
import 'package:progres_plus/pages/scheduleScreen.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  // List of notifications
  final List<Map<String, String>> notifications = const [
    {'title': 'New grade: Mobile app ', 'subtitle': '13'},
    {'title': 'New grade: Network', 'subtitle': '12'},
    {'title': 'Time table updated', 'subtitle': '3 days'},
    {'title': 'New grade: Mathematics', 'subtitle': '14.5'},
    {'title': 'Payment received', 'subtitle': '1950DA'},
    {'title': 'New grade: Web apps ', 'subtitle': '9'},
    {'title': 'New time table', 'subtitle': 'available'},
    {'title': 'New grade:intro into sec', 'subtitle': '15'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Big beige card with Hello Samah + Scrollable notifications
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.beige,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Hello Samah!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.navyBlue,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.lightestBlue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.notifications_outlined,
                          color: AppColors.navyBlue,
                          size: 24,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Scrollable notifications - shows 3, scroll for more
                  SizedBox(
                    height: 140, // Height for exactly 3 notifications
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: notifications.length,
                      separatorBuilder: (context, index) => const Divider(
                        color: AppColors.anotherGrey,
                        thickness: 1,
                        height: 20,
                      ),
                      itemBuilder: (context, index) {
                        final notif = notifications[index];
                        return _buildNotificationRow(
                          notif['title']!, 
                          notif['subtitle']!,
                        );
                      },
                    ),
                  ),
                  
                  // Small hint that there are more notifications
                  if (notifications.length > 3)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        '${notifications.length - 3} more notifications',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.anotherGrey,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Big Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildBigButton(
                    title: 'Time Table',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ScheduleScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildBigButton(
                    title: 'Academic transcripts',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const TranscriptsScreen(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildBigButton(
                    title: 'Administrative & Financial information',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FinancialScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationRow(String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: AppColors.navyBlue,
          ),
        ),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.anotherGrey,
          ),
        ),
      ],
    );
  }

  Widget _buildBigButton({
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 25),
        decoration: BoxDecoration(
          color: AppColors.anotherBlue,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.navyBlue.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.beige,
            ),
          ),
        ),
      ),
    );
  }
}