import 'package:firmas/sign_view/widget/preview_section.dart';
import 'package:firmas/sign_view/widget/signature_form.dart';
import 'package:flutter/material.dart';
import 'package:super_clipboard/super_clipboard.dart';

class SignatureGeneratorPage extends StatefulWidget {
  const SignatureGeneratorPage({super.key});

  @override
  State<SignatureGeneratorPage> createState() => _SignatureGeneratorPageState();
}

class _SignatureGeneratorPageState extends State<SignatureGeneratorPage> {
  String fullName = '';
  String jobTitle = '';
  String email = '';
  String phone = '';
  String address1 = '';
  String address2 = '';
  String city = '';



  String _generateHtmlString() {
    String addressHtml = '';
    if (address1.isNotEmpty || city.isNotEmpty) {
      String fullAddress = [
        address1,
        address2,
        city,
      ].where((e) => e.isNotEmpty).join(', ');
      addressHtml =
          '<br><span style="color: #d93025; font-size: 14px;">📍</span> $fullAddress';
    }

    return '''
<table cellpadding="0" cellspacing="0" border="0" style="font-family: Arial, sans-serif; background-color: #ffffff;">
  <tr>
    <td style="padding-right: 20px; text-align: center; vertical-align: middle;">
      <div style="width: 90px; height: 90px; border-radius: 45px; border: 3px solid #338a3e; display: flex; align-items: center; justify-content: center; overflow: hidden; background-color: white;">
         <img src="https://www.grupocentral.net/Logo.jpg" alt="Grupo Central" style="width: 100%; height: auto; display: block;"/>
      </div>
    </td>
    <td style="border-left: 2px solid #ef8c22; padding-left: 20px; vertical-align: middle;">
      <p style="margin: 0; font-size: 18px; font-weight: bold; color: #000;">${fullName.isNotEmpty ? fullName : 'Nombre Apellido'}</p>
      <p style="margin: 0; font-size: 14px; color: #000; font-weight: 500;">${jobTitle.isNotEmpty ? jobTitle : 'Cargo'}</p>
      <p style="margin: 8px 0 0 0; font-size: 12px; color: #444; line-height: 1.5;">
        <span style="color: #338a3e; font-size: 14px;">✉</span> <a href="mailto:$email" style="color: #1a0dab; text-decoration: none;">${email.isNotEmpty ? email : 'email@empresa.com'}</a><br>
        <span style="color: #000000; font-size: 14px;">📞</span> ${phone.isNotEmpty ? phone : ''}
        $addressHtml
      </p>
    </td>
  </tr>
</table>
''';
  }

  Future<void> _copySignatureToClipboard() async {
    final htmlContent = _generateHtmlString();

    final textContent =
        '''
${fullName.isNotEmpty ? fullName : 'Nombre Apellido'}
${jobTitle.isNotEmpty ? jobTitle : 'Cargo'}
${email.isNotEmpty ? email : 'email@empresa.com'}
$phone
$address1 $address2 $city
''';

    final clipboard = SystemClipboard.instance;
    if (clipboard != null) {
      final item = DataWriterItem();
      item.add(Formats.htmlText(htmlContent));
      item.add(Formats.plainText(textContent));
      await clipboard.write([item]);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Firma copiada al portapapeles!')),
        );
      }
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'No se pudo acceder al portapapeles en esta plataforma.',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 800) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 4,
                  child: SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: SignatureForm(
                        onFullNameChanged: (val) => setState(() => fullName = val),
                        onJobTitleChanged: (val) => setState(() => jobTitle = val),
                        onEmailChanged: (val) => setState(() => email = val),
                        onPhoneChanged: (val) => setState(() => phone = val),
                        onAddress1Changed: (val) => setState(() => address1 = val),
                        onAddress2Changed: (val) => setState(() => address2 = val),
                        onCityChanged: (val) => setState(() => city = val),
                        onCopyClipboard: _copySignatureToClipboard,
                      ),
                    ),
                  ),
                ),
                Container(width: 1, color: Colors.grey.shade300),
                Expanded(
                  flex: 6,
                  child: PreviewSection(
                    fullName: fullName,
                    jobTitle: jobTitle,
                    email: email,
                    phone: phone,
                    address1: address1,
                    address2: address2,
                    city: city,
                  ),
                ),
              ],
            );
          } else {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SignatureForm(
                    onFullNameChanged: (val) => setState(() => fullName = val),
                    onJobTitleChanged: (val) => setState(() => jobTitle = val),
                    onEmailChanged: (val) => setState(() => email = val),
                    onPhoneChanged: (val) => setState(() => phone = val),
                    onAddress1Changed: (val) => setState(() => address1 = val),
                    onAddress2Changed: (val) => setState(() => address2 = val),
                    onCityChanged: (val) => setState(() => city = val),
                    onCopyClipboard: _copySignatureToClipboard,
                  ),
                  const Divider(height: 1),
                  SizedBox(
                    height: 500,
                    child: PreviewSection(
                      fullName: fullName,
                      jobTitle: jobTitle,
                      email: email,
                      phone: phone,
                      address1: address1,
                      address2: address2,
                      city: city,
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
