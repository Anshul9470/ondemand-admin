import 'package:flutter/material.dart';
import '../services/api_service.dart';

class OtpPage extends StatefulWidget {
  @override
  _OtpPageState createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  TextEditingController otpController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final phone = ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      appBar: AppBar(title: Text("Verify OTP")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("OTP sent to $phone"),

            TextField(
              controller: otpController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Enter OTP"),
            ),

            SizedBox(height: 20),

            // -----------------------------
            // Button 1 : VERIFY (original)
            // -----------------------------
            loading
                ? Center(child: CircularProgressIndicator())
                : ElevatedButton(
                    onPressed: () async {
                      setState(() => loading = true);

                      bool verified = await ApiService.verifyOtp(
                        phone, 
                        otpController.text.trim(),
                      );

                      setState(() => loading = false);

                      if (verified) {
                        Navigator.pushReplacementNamed(context, "/profile");
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Invalid OTP")),
                        );
                      }
                    },
                    child: Text("Verify OTP"),
                  ),

            SizedBox(height: 10),

            // -----------------------------
            // Button 2 : SKIP (no verification)
            // -----------------------------
            OutlinedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, "/profile");
              },
              child: Text("Skip / Continue Without OTP"),
            ),
          ],
        ),
      ),
    );
  }
}
