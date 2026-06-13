import 'dart:io';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; 

class EmailService {
  // NOTE: You must use an App Password if using Gmail, NOT your standard account password!
  final String _senderEmail = dotenv.env['EMAIL_ADDRESS'] ?? '';
  final String _appPassword = dotenv.env['EMAIL_APP_PASSWORD'] ?? '';

  Future<bool> sendReceiptEmail({
    required String userEmail,
    required String userName,
    required String bugDescription,
    required List<String> mediaPaths,
  }) async {
    // Configure the SMTP server
    final smtpServer = gmail(_senderEmail, _appPassword);

    // Build the email message
    final message = Message()
      ..from = Address(_senderEmail, 'Remoteward Feedback App')
      ..recipients.add(userEmail)
      ..subject = 'Feedback Received: Copy of your submission'
      ..text =
          'Hello $userName,\n\nThank you for your feedback! Here is a copy of what you submitted:\n\nIssue Description:\n$bugDescription\n\nAny attached media is included below.\n\n- The Remoteward Team';

    // Attach the selected media files
    for (String path in mediaPaths) {
      message.attachments.add(FileAttachment(File(path)));
    }

    try {
      // Send the email
      await send(message, smtpServer);
      return true; // Success
    } catch (e) {
      print('Error sending email: $e');
      return false; // Failed
    }
  }
}
