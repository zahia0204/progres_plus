import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';

class TranscriptsScreen extends StatefulWidget {
  const TranscriptsScreen({super.key});

  @override
  State<TranscriptsScreen> createState() => _TranscriptsScreenState();
}

class _TranscriptsScreenState extends State<TranscriptsScreen> {
  String selectedYear = '2025/2026';
  final List<String> years = ['2025/2026', '2024/2025', '2023/2024'];

  // Semester 1
  final List<Map<String, dynamic>> semester1Modules = [
    {
      'name': 'App security',
      'exam': 12,
      'td': 12,
      'tp': 12,
      'coef': '03',
      'credit': '06',
      'moyenne': 12, // Make sure key is 'moyenne' not 'Average'
    },
    {
      'name': 'Operating systems',
      'exam': 8,
      'td': 8,
      'tp': 8,
      'coef': '03',
      'credit': '06',
      'moyenne': 8,
    },
    {
      'name': 'Intro into sec',
      'exam': 12,
      'td': 12,
      'tp': 12,
      'coef': '03',
      'credit': '06',
      'moyenne': 12,
    },
    {
      'name': 'Math',
      'exam': 12,
      'td': 12,
      'tp': 12,
      'coef': '03',
      'credit': '06',
      'moyenne': 12,
    },
    {
      'name': 'Architecture',
      'exam': 12,
      'td': 12,
      'tp': 12,
      'coef': '03',
      'credit': '06',
      'moyenne': 12,
    },
  ];

  // Semester 2
  final List<Map<String, dynamic>> semester2Modules = [
    {
      'name': 'Data Structures',
      'exam': 14,
      'td': 13,
      'tp': 15,
      'coef': '03',
      'credit': '06',
      'moyenne': 14,
    },
    {
      'name': 'Algorithms',
      'exam': 11,
      'td': 12,
      'tp': 10,
      'coef': '03',
      'credit': '06',
      'moyenne': 11,
    },
    {
      'name': 'Web Development',
      'exam': 15,
      'td': 14,
      'tp': 16,
      'coef': '03',
      'credit': '06',
      'moyenne': 15,
    },
  ];

  double get semester1Average {
    double total = 0;
    for (var module in semester1Modules) {
      double moyenne = (module['moyenne'] ?? 0).toDouble();
      total += moyenne;
    }
    return semester1Modules.isEmpty ? 0 : total / semester1Modules.length;
  }

  double get semester2Average {
    double total = 0;
    for (var module in semester2Modules) {
      double moyenne = (module['moyenne'] ?? 0).toDouble();
      total += moyenne;
    }
    return semester2Modules.isEmpty ? 0 : total / semester2Modules.length;
  }

  double get yearAverage {
    return (semester1Average + semester2Average) / 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      appBar: AppBar(
        title: const Text(
          'Academic transcripts',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppColors.navyBlue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Year selector
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: years.map((year) {
                  bool isSelected = year == selectedYear;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedYear = year;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.navyBlue : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: AppColors.navyBlue,
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        year,
                        style: TextStyle(
                          color: isSelected ? Colors.white : AppColors.navyBlue,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // Semester 1 Card
            _buildSemesterCard(
              title: 'Semester 1',
              moyenne: semester1Average,
              isAdmis: semester1Average >= 10,
            ),

            const SizedBox(height: 12),

            // Semester 1 Modules
            ...semester1Modules.map((module) => _buildModuleCard(module)),

            const SizedBox(height: 20),

            // Semester 2 Card
            _buildSemesterCard(
              title: 'Semester 2',
              moyenne: semester2Average,
              isAdmis: semester2Average >= 10,
            ),

            const SizedBox(height: 12),

            // Semester 2 Modules
            ...semester2Modules.map((module) => _buildModuleCard(module)),

            const SizedBox(height: 20),

            // Year Average Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.valideGreen,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Annual average: ',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColors.valideGreen,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    yearAverage.toStringAsFixed(1),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.valideGreen,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSemesterCard({
    required String title,
    required double moyenne,
    required bool isAdmis,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.navyBlue,
            ),
          ),
          Row(
            children: [
              Text(
                'Average: ${moyenne.toStringAsFixed(1)}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.navyBlue,
                ),
              ),
              const SizedBox(width: 12),
            
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: isAdmis ? AppColors.valideGreen : AppColors.nonValideRed,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isAdmis ? 'Passed' : 'Failed',
                  style: TextStyle(
                    color: isAdmis ? AppColors.valideGreen : AppColors.nonValideRed,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildModuleCard(Map<String, dynamic> module) {
    // Fix: Use 'moyenne' not 'Average'
    double moyenne = (module['moyenne'] ?? 0).toDouble();
    bool isPassed = moyenne >= 10;
    
    int exam = module['exam'] ?? 0;
    int td = module['td'] ?? 0;
    int tp = module['tp'] ?? 0;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Row 1: Module name + coef/credit
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                module['name'] ?? 'Unknown',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.navyBlue,
                ),
              ),
              Row(
                children: [
                  Text(
                    'coef: ${module['coef'] ?? '00'}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.navyBlue,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'credit: ${module['credit'] ?? '00'}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.navyBlue,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 12),
          
        
          Row(
            children: [
              const SizedBox(width: 20), 
              SizedBox(
                width: 40,
                child: const Text(
                  'exam',
                  style: TextStyle(color: AppColors.anotherGrey),
                ),
              ),
              SizedBox(
                width: 40,
                child: const Text(
                  'TD',
                  style: TextStyle(color: AppColors.anotherGrey),
                ),
              ),
              SizedBox(
                width: 40,
                child: const Text(
                  'TP',
                  style: TextStyle(color: AppColors.anotherGrey),
                ),
              ),
              const Spacer(),
            ],
          ),
          
          const SizedBox(height: 4),
          

          Row(
            children: [
              const SizedBox(width: 20),
              SizedBox(
                width: 40,
                child: Text(
                  exam.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: exam >= 10 ? AppColors.valideGreen : AppColors.nonValideRed,
                  ),
                ),
              ),
              SizedBox(
                width: 40,
                child: Text(
                  td.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: td >= 10 ? AppColors.valideGreen : AppColors.nonValideRed,
                  ),
                ),
              ),
              SizedBox(
                width: 40,
                child: Text(
                  tp.toString(),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: tp >= 10 ? AppColors.valideGreen : AppColors.nonValideRed,
                  ),
                ),
              ),
              const Spacer(),
              

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color: isPassed ? AppColors.valideGreen : AppColors.nonValideRed,
                    width: 1.5,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Average: ',
                      style: TextStyle(
                        fontSize: 12,
                        color: isPassed ? AppColors.valideGreen : AppColors.nonValideRed,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      moyenne.toStringAsFixed(0),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isPassed ? AppColors.valideGreen : AppColors.nonValideRed,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}