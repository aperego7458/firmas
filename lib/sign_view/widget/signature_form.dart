import 'package:flutter/material.dart';

class SignatureForm extends StatelessWidget {
  final ValueChanged<String> onFullNameChanged;
  final ValueChanged<String> onJobTitleChanged;
  final ValueChanged<String> onEmailChanged;
  final ValueChanged<String> onPhoneChanged;
  final ValueChanged<String> onAddress1Changed;
  final ValueChanged<String> onAddress2Changed;
  final ValueChanged<String> onCityChanged;
  final VoidCallback onCopyClipboard;

  const SignatureForm({
    super.key,
    required this.onFullNameChanged,
    required this.onJobTitleChanged,
    required this.onEmailChanged,
    required this.onPhoneChanged,
    required this.onAddress1Changed,
    required this.onAddress2Changed,
    required this.onCityChanged,
    required this.onCopyClipboard,
  });

  Widget _buildTextField(
    String label,
    Function(String) onChanged, {
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: TextField(
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.grey),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 0.5),
          ),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey, width: 0.5),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 8),
          isDense: true,
        ),
        keyboardType: keyboardType,
        onChanged: onChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32.0),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.data_usage, color: Colors.black54),
              const SizedBox(width: 8),
              Text(
                'Datos de la Firma',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'serif',
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Ingresa tus datos para generar tu firma corporativa estandarizada.',
            style: TextStyle(color: Colors.grey, fontSize: 13),
          ),
          const SizedBox(height: 32),
          _buildTextField('Nombre Completo', onFullNameChanged),
          _buildTextField('Cargo', onJobTitleChanged),
          _buildTextField(
            'Correo Electrónico',
            onEmailChanged,
            keyboardType: TextInputType.emailAddress,
          ),
          _buildTextField(
            'Teléfono / Extensión',
            onPhoneChanged,
            keyboardType: TextInputType.phone,
          ),
          _buildTextField('Dirección Línea 1', onAddress1Changed),
          _buildTextField('Dirección Línea 2', onAddress2Changed),
          _buildTextField('Ciudad', onCityChanged),

          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: onCopyClipboard,
            icon: const Icon(Icons.content_paste),
            label: const Text('Copiar Firma al Portapapeles'),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              foregroundColor: Colors.black87,
              side: const BorderSide(color: Colors.grey, width: 0.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
