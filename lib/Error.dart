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
  String name = '';
  String email = '';
  String cardNumber = '';
  String expiryDate = '';
  String cvv = '';
  bool agreed = false;
  String cardError = '';

  void onContinue() {
    if (_formKey.currentState!.validate()) {
      // Handle payment submission
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          content: Text("Payment processed!"),
        ),
      );
    }
  }

  void onCancel() {
    // Reset all fields
    setState(() {
      name = '';
      email = '';
      cardNumber = '';
      expiryDate = '';
      cvv = '';
      agreed = false;
      cardError = '';
    });
    _formKey.currentState?.reset();
  }

  String? validateCard(String? value) {
    if (value == null || value.isEmpty || value.replaceAll(' ', '').length != 16) {
      setState(() {
        cardError = "Card number is invalid";
      });
      return '';
    }
    setState(() {
      cardError = '';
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
                    Expanded(child: Container()),
                    Icon(Icons.notifications_none),
                    SizedBox(width: 10),
                    CircleAvatar(
                      backgroundImage: AssetImage('assets/profile.jpg'), // Replace with user profile pic
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Text('Payment', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 30),
                Text('Name', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  initialValue: name,
                  decoration: InputDecoration(
                    hintText: 'Alex Meier',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onChanged: (val) => name = val,
                ),
                SizedBox(height: 16),
                Text('Email', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  initialValue: email,
                  decoration: InputDecoration(
                    hintText: 'alex@gmail.com',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onChanged: (val) => email = val,
                ),
                SizedBox(height: 16),
                Text('Card Number', style: TextStyle(fontWeight: FontWeight.bold)),
                TextFormField(
                  initialValue: cardNumber,
                  decoration: InputDecoration(
                    hintText: '1234 1234 1234 1234',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    errorText: cardError.isNotEmpty ? cardError : null,
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: (val) => cardNumber = val,
                  validator: validateCard,
                ),
                SizedBox(height: 5),
                (cardError.isNotEmpty)
                    ? Text(cardError, style: TextStyle(color: Colors.red, fontSize: 12))
                    : Container(),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Expire Date', style: TextStyle(fontWeight: FontWeight.bold)),
                          TextFormField(
                            initialValue: expiryDate,
                            decoration: InputDecoration(
                              hintText: 'MM/YY',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (val) => expiryDate = val,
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
                            initialValue: cvv,
                            decoration: InputDecoration(
                              hintText: 'CVV',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            keyboardType: TextInputType.number,
                            onChanged: (val) => cvv = val,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Checkbox(
                      value: agreed,
                      onChanged: (val) => setState(() => agreed = val!),
                      activeColor: Colors.orange,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'By clicking this, I agree to terms and conditions',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ButtonStyle(
                          backgroundColor: MaterialStateProperty.all<Color>(Colors.orange),
                          shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          )),
                        ),
                        onPressed: agreed ? onContinue : null,
                        child: Text('CONTINUE'),
                      ),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: OutlinedButton(
                        style: ButtonStyle(
                          side: MaterialStateProperty.all(BorderSide(color: Colors.orange)),
                          shape: MaterialStateProperty.all(RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          )),
                        ),
                        onPressed: onCancel,
                        child: Text('CANCEL', style: TextStyle(color: Colors.orange)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(icon: Icon(Icons.home), onPressed: () {}),
            IconButton(icon: Icon(Icons.search), onPressed: () {}),
            IconButton(icon: Icon(Icons.assignment), onPressed: () {}),
            IconButton(icon: Icon(Icons.add_circle_outline), onPressed: () {}),
            IconButton(icon: Icon(Icons.menu), onPressed: () {}),
          ],
        ),
      ),
    );
  }
}
