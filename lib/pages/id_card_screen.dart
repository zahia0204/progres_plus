import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';


class IdCardScreen extends StatelessWidget {
  const IdCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.navyBlue, width: 1.5),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.navyBlue.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
              
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.navyBlue,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.navyBlue.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        backgroundColor: AppColors.navyBlue,
                        child: Icon(
                          Icons.school,
                          size: 40,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16),
                    

                    const Text(
                      ' Saad Dahleb\nBlida 1 university',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navyBlue,
                      ),
                    ),
                    
                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildInfoPair('name', 'bensafrar'),
                            const SizedBox(height: 8),
                            _buildInfoPair('family name', 'Samah'),
                            const SizedBox(height: 8),
                            _buildInfoPair('birth date', '02/04/2004'),
                            const SizedBox(height: 8),
                            _buildInfoPair('N°', '222232139609'),
                            const SizedBox(height: 8),
                            _buildInfoPair('major', 'Cybersecurity'),
                          ],
                        ),
                        

                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                            _buildInfoPair('اللقب', 'بن صفرار'),
                            const SizedBox(height: 8),
                            _buildInfoPair('الاسم', 'سماح'),
                            const SizedBox(height: 8),
                            _buildInfoPair('تاريخ الميلاد', '2004/04/02'),
                            const SizedBox(height: 8),
                            _buildInfoPair('المعيار', '222232139609'),
                            const SizedBox(height: 8),
                            _buildInfoPair('الاختصاص', 'الأمن السيبراني'),
                          ],
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: AppColors.lightestBlue,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.navyBlue, width: 1),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/images/qr_code.png', 
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Center(
                              child: Text(
                                'QR Code',
                                style: TextStyle(color: AppColors.navyBlue),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.valideGreen, width: 1.5),
                      ),
                      child: const Text(
                        '✅ Valid until: 2025/2026',
                        style: TextStyle(
                          color: AppColors.valideGreen,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                  
                    const Text(
                      'Master 1 · Cybersecurity',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.anotherGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoPair(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            color: AppColors.anotherGrey,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.navyBlue,
          ),
        ),
      ],
    );
  }
}