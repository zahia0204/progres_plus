import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDayIndex = 0;
  
  final List<String> days = ['Sunday', 'Monday', 'Tuesday', 'Wednesday', 'Thursday'];

final List<List<Map<String, String>>> weeklySchedule = [
  // SUNDAY
  [
    {
      'subject': 'intro into security',
      'type': 'Lecture',
      'location': 'Amphi 3',
      'teacher': 'mr.remmide',
      'start': '8:00',
      'end': '9:35',
      'group': 'Group 2',
    },
    {
      'subject': 'Web Programming',
      'type': 'TD',
      'location': 'Room 204',
      'teacher': 'Ms. Zahra',
      'start': '11:10',
      'end': '12:45',
      'group': 'Group 2',
    },
    {
      'subject': 'Database',
      'type': 'TP',
      'location': 'Lab 3',
      'teacher': 'Dr. hammouda',
      'start': '12:45',
      'end': '14:20',
      'group': 'Group 2A',
    },
  ],
  
  // MONDAY
  [
    {
      'subject': 'Networks',
      'type': 'Lecture',
      'location': 'Amphi 1',
      'teacher': 'mr. douga',
      'start': '8:00',
      'end': '9:35',
      'group': 'Group 2',
    },
    {
      'subject': 'Cyber Security',
      'type': 'TD',
      'location': 'Room 105',
      'teacher': 'Ms. cherfa',
      'start': '11:10',
      'end': '12:45',
      'group': 'Group 2',
    },
    {
      'subject': 'Discrete Math',
      'type': 'Lecture',
      'location': 'Amphi 4',
      'teacher': 'mrs.farah',
      'start': '14:20',
      'end': '15:55',
      'group': 'Group 1+2',
    },
  ],
  
  // TUESDAY
  [
    {
      'subject': 'Numerical Analysis',
      'type': 'TD',
      'location': 'Room 301',
      'teacher': 'mme.toubaline',
      'start': '8:00',
      'end': '9:35',
      'group': 'Group 2',
    },
    {
      'subject': 'Database',
      'type': 'Lecture',
      'location': 'Amphi 3',
      'teacher': 'mme. arkam',
      'start': '12:45',
      'end': '14:20',
      'group': 'Group 1+2',
    },
  ],
  
  // WEDNESDAY
  [
    {
      'subject': 'Web Programming',
      'type': 'TP',
      'location': 'Lab 5',
      'teacher': 'Ms.guessoum',
      'start': '9:35',
      'end': '11:10',
      'group': 'Group 2A',
    },
    {
      'subject': 'Cyber Security',
      'type': 'TP',
      'location': 'Lab 4',
      'teacher': 'Ms. cherfa',
      'start': '11:10',
      'end': '12:45',
      'group': 'Group 2B',
    },
    {
      'subject': 'Discrete Math',
      'type': 'TD',
      'location': 'Room 301',
      'teacher': 'dr.hammouda',
      'start': '14:20',
      'end': '15:55',
      'group': 'Group 2',
    },
  ],
  
  // THURSDAY
  [
    {
      'subject': 'Numerical Analysis',
      'type': 'TP',
      'location': 'Lab 1',
      'teacher': 'ms.ferfara',
      'start': '8:00',
      'end': '9:35',
      'group': 'Group 2A',
    },
    {
      'subject': 'Web Programming',
      'type': 'Lecture',
      'location': 'Amphi 2',
      'teacher': 'Ms. guessoum',
      'start': '9:35',
      'end': '11:10',
      'group': 'Group 1+2',
    },
    {
      'subject': 'Database',
      'type': 'TD',
      'location': 'Room 204',
      'teacher': 'dr.hammouda',
      'start': '11:10',
      'end': '12:45',
      'group': 'Group 2',
    },
  ],
];

  Color getTypeColor(String type) {
    switch(type) {
      case 'Cours':
        return AppColors.navyBlue;
      case 'TD':
        return AppColors.valideGreen;
      case 'TP':
        return AppColors.neutralBlue;
      default:
        return AppColors.anotherGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      appBar: AppBar(
        title: const Text(
          'Time table',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.navyBlue,
        elevation: 0,
      ),
      body: Column(
        children: [
          
          Container(
            margin: const EdgeInsets.all(16),
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              itemBuilder: (context, index) {
                bool isSelected = _selectedDayIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedDayIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.navyBlue : Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(color: AppColors.navyBlue, width: 1),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 5,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        days[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.navyBlue,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: weeklySchedule[_selectedDayIndex].length,
              itemBuilder: (context, index) {
                final session = weeklySchedule[_selectedDayIndex][index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: getTypeColor(session['type']!),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 5,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${session['start']} - ${session['end']}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.navyBlue,
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: getTypeColor(session['type']!).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              session['type']!,
                              style: TextStyle(
                                color: getTypeColor(session['type']!),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 12),
                      
                      
                      Text(
                        session['subject']!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.navyBlue,
                        ),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      Row(
                        children: [
                          Icon(Icons.location_on, size: 16, color: AppColors.anotherGrey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              session['location']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.anotherGrey,
                              ),
                            ),
                          ),
                          Icon(Icons.person, size: 16, color: AppColors.anotherGrey),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              session['teacher']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColors.anotherGrey,
                              ),
                            ),
                          ),
                        ],
                      ),
                      
                      const SizedBox(height: 8),
                      
                      
                      Row(
                        children: [
                          Icon(Icons.group, size: 16, color: AppColors.anotherGrey),
                          const SizedBox(width: 4),
                          Text(
                            session['group']!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppColors.anotherGrey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}