import 'package:flutter/material.dart';
import 'package:progres_plus/themes/app_colors.dart';

class FinancialScreen extends StatelessWidget {
  const FinancialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightBlue,
      appBar: AppBar(
        title: const Text(
          'Administrative & Financial',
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

            // Bourse 
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                  const Center(
                    child: Text(
                      'Bourse',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navyBlue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow('Status:', 'Valid', isStatus: true),
                  const SizedBox(height: 12),
                  _buildInfoRow('Amount:', '1950DA'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Next payment:', 'March 27th, 2026'),
                ],
              ),
            ),

            // COUSSSS
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                  const Center(
                    child: Text(
                      'University transport',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navyBlue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow('Card:', 'Valid', isStatus: true),
                  const SizedBox(height: 12),
                  _buildInfoRow('Valid until:', 'July 27th, 2026'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            //  Holidayssss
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
                  const Center(
                    child: Text(
                      'Academic Holidays',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.navyBlue,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow('Winter break:', '18/12/2025–04/01/2026'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Amazigh year:', '12/01/2026'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Spring break:', '18/03/2026–04/04/2026'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Eid holiday:', '06/05/2026'),
                  const SizedBox(height: 12),
                  _buildInfoRow('Summer break:', '22/06/2026'),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
  Widget _buildInfoRow(String label, String value, {bool isStatus = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.navyBlue,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            color: isStatus ? AppColors.valideGreen : AppColors.anotherGrey,
            fontWeight: isStatus ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}