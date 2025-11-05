import 'package:flutter/material.dart';


void main() => runApp(PaymentApp());

class PaymentApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: PaymentPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PaymentPage extends StatefulWidget {
  @override
  _PaymentPageState createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final _formKey = GlobalKey<FormState>();
  bool agreed = false;
  String expiryError = '';
  String name = '';
  String email = '';
  String cardNumber = '';
  String expiryDate = '';
  String cvv = '';

  void onContinue() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          content: Text("Payment processed!"),
        ),
      );
    }
  }

  void onCancel() {
    setState(() {
      name = '';
      email = '';
      cardNumber = '';
      expiryDate = '';
      cvv = '';
      expiryError = '';
      agreed = false;
    });
    _formKey.currentState?.reset();
  }

  String? validateExpiry(String? value) {
    if (value == null || value.isEmpty) return '';
    final now = DateTime.now();
    try {
      final parts = value.split('/');
      int month = int.parse(parts[0]);
      int year = int.parse(parts[1]);
      // Ensure year is 2000+
      year += (year < 100) ? 2000 : 0;
      final inputDate = DateTime(year, month + 1, 0);
      if (inputDate.isBefore(now)) {
        setState(() {
          expiryError = "Expiry date cannot be in the past";
        });
        return '';
      }
    } catch (_) {
      setState(() {
        expiryError = "Invalid date format";
      });
      return '';
    }
    setState(() {
      expiryError = '';
    });
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back),
                      onPressed: () {},
                    ),
                    SizedBox(width: 8),
                    Text('Payment', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    Expanded(child: Container()),
                    Icon(Icons.notifications_none),
                    SizedBox(width: 10),
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/profile.jpg'), // Replace with user profile pic if needed
                    ),
                  ],
                ),
                SizedBox(height: 30),
                Text('Name', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'Alex Meier',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  initialValue: name,
                  onChanged: (v) => name = v,
                ),
                SizedBox(height: 16),
                Text('Email', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: 'alex@gmail.com',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  initialValue: email,
                  onChanged: (v) => email = v,
                ),
                SizedBox(height: 16),
                Text('Card Number', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  decoration: InputDecoration(
                    hintText: '1234 1234 1234 1234',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  initialValue: cardNumber,
                  keyboardType: TextInputType.number,
                  onChanged: (v) => cardNumber = v,
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Expire Date', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextFormField(
                            decoration: InputDecoration(
                              hintText: 'MM/YY',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: expiryError.isNotEmpty ? Colors.red : Colors.orange,
                                ),
                              ),
                            ),
                            initialValue: expiryDate,
                            onChanged: (v) => expiryDate = v,
                            validator: validateExpiry,
                          ),
                          if (expiryError.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(expiryError, style: TextStyle(color: Colors.red, fontSize: 12)),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CVV', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextFormField(
                            decoration: InputDecoration(
                              hintText: 'CVV',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            initialValue: cvv,
                            keyboardType: TextInputType.number,
                            onChanged: (v) => cvv = v,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        ),
                        onPressed: agreed && expiryError.isEmpty ? onContinue : null,
                        child: Text('CONTINUE'),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.orange),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        ),
                        onPressed: onCancel,
                        child: Text('CANCEL', style: TextStyle(color: Colors.orange)),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Checkbox(
                      value: agreed,
                      onChanged: (v) => setState(() => agreed = v!),
                      activeColor: Colors.orange,
                    ),
                    SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'By clicking this, I agree to terms and conditions',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
