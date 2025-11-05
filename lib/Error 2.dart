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
  String cvvError = '';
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
      cvvError = '';
      agreed = false;
    });
    _formKey.currentState?.reset();
  }

  String? validateCVV(String? value) {
    if (value == null || value.length != 3) {
      setState(() {
        cvvError = "CVV must be 3 digits";
      });
      return '';
    }
    setState(() {
      cvvError = '';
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
                      backgroundImage: AssetImage('assets/profile.jpg'), // Placeholder, replace as needed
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
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            initialValue: expiryDate,
                            onChanged: (v) => expiryDate = v,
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
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                                borderSide: BorderSide(
                                  color: cvvError.isNotEmpty ? Colors.red : Colors.orange,
                                ),
                              ),
                            ),
                            initialValue: cvv,
                            keyboardType: TextInputType.number,
                            maxLength: 3,
                            onChanged: (v) => cvv = v,
                            validator: validateCVV,
                          ),
                          if (cvvError.isNotEmpty)
                            Padding(
                              padding: EdgeInsets.only(top: 4),
                              child: Text(cvvError, style: TextStyle(color: Colors.red, fontSize: 12)),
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
                        onPressed: agreed && cvvError.isEmpty ? onContinue : null,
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
                SizedBox(height: 30),
                // Bottom navigation bar mockup
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.home, color: Colors.orange, size: 32),
                    Icon(Icons.search, color: Colors.orange, size: 32),
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.orange,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Icon(Icons.assignment, color: Colors.white, size: 32),
                      ),
                    ),
                    Icon(Icons.add_circle_outline, color: Colors.orange, size: 32),
                    Icon(Icons.menu, color: Colors.orange, size: 32),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
