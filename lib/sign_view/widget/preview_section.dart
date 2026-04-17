import 'package:flutter/material.dart';
import 'preview_card.dart';

class PreviewSection extends StatelessWidget {
  final String fullName;
  final String jobTitle;
  final String email;
  final String phone;
  final String address1;
  final String address2;
  final String city;

  const PreviewSection({
    super.key,
    required this.fullName,
    required this.jobTitle,
    required this.email,
    required this.phone,
    required this.address1,
    required this.address2,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32.0),
      color: const Color(0xFFF9F9F9),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Vista Previa en Vivo',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey.shade800,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 24),
          Expanded(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            PreviewCard(
                              fullName: fullName,
                              jobTitle: jobTitle,
                              email: email,
                              phone: phone,
                              address1: address1,
                              address2: address2,
                              city: city,
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Nota: La vista previa puede variar ligeramente dependiendo del cliente de correo.',
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
