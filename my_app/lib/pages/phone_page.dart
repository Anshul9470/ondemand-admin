import 'package:flutter/material.dart';

class PhoneInputPage extends StatefulWidget {
  @override
  _PhoneInputPageState createState() => _PhoneInputPageState();
}

class _PhoneInputPageState extends State<PhoneInputPage> {
  String selectedCountry = "UK"; // default
  String countryCode = "+44";    // default
  TextEditingController phoneController = TextEditingController();

  void switchCountry(String country) {
    setState(() {
      selectedCountry = country;
      countryCode = (country == "IND") ? "+91" : "+44";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Enter Phone Number")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Select Country", style: TextStyle(fontSize: 18)),

            SizedBox(height: 15),

            Row(
              children: [
                GestureDetector(
                  onTap: () => switchCountry("UK"),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedCountry == "UK" ? Colors.black : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Image.asset("assets/uk_flag.jpg", width: 32),
                        SizedBox(width: 6),
                        Text("UK"),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 15),
                GestureDetector(
                  onTap: () => switchCountry("IND"),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: selectedCountry == "IND" ? Colors.black : Colors.grey,
                      ),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        Image.asset("assets/india.jpg", width: 32),
                        SizedBox(width: 6),
                        Text("India"),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            Text("Your Phone Number", style: TextStyle(fontSize: 18)),

            SizedBox(height: 10),

            Row(
              children: [
                Text(countryCode, style: TextStyle(fontSize: 20)),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: phoneController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: "Enter phone number",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 50),
                backgroundColor: Colors.black,
              ),
              onPressed: () {
                String fullPhone = countryCode + phoneController.text.trim();

                if (phoneController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Enter phone number")),
                  );
                  return;
                }

                Navigator.pushNamed(
                  context,
                  "/otp",
                  arguments: fullPhone,
                );
              },
              child: Text(
                "Send OTP",
                style: TextStyle(color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }
}
