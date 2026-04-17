import 'package:flutter/material.dart';

class PreviewCard extends StatelessWidget {
  final String fullName;
  final String jobTitle;
  final String email;
  final String phone;
  final String address1;
  final String address2;
  final String city;

  const PreviewCard({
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
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.orange.shade400, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 120,
            width: 120,
            child: Image.asset(
              'assets/Logo.jpg',
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.broken_image, size: 40),
            ),
          ),
          const SizedBox(width: 5),
          // Vertical orange line
          Container(width: 3, height: 120, color: Colors.orange.shade400),
          const SizedBox(width: 18),
          // Info Column
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                fullName.isNotEmpty ? fullName : 'Nombre Apellido',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              Text(
                jobTitle.isNotEmpty ? jobTitle : 'Cargo',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.email, size: 12, color: Colors.green.shade700),
                  const SizedBox(width: 8),
                  Text(
                    email.isNotEmpty ? email : 'email@empresa.com',
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.blueAccent,
                    ),
                  ),
                ],
              ),
              if (phone.isNotEmpty || (fullName.isEmpty && email.isEmpty))
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Row(
                    children: [
                      const Icon(Icons.phone, size: 12, color: Colors.black87),
                      const SizedBox(width: 8),
                      Text(
                        phone,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              if (address1.isNotEmpty ||
                  city.isNotEmpty ||
                  (fullName.isEmpty && email.isEmpty))
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        size: 12,
                        color: Colors.red.shade700,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        [
                          address1,
                          address2,
                          city,
                        ].where((e) => e.isNotEmpty).join(', '),
                        style: const TextStyle(
                          fontSize: 11,
                          color: Colors.black87,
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
