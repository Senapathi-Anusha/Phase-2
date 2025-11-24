import 'package:flutter/material.dart';

void main() {
  runApp(DeleteAccountApp());
}

class DeleteAccountApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DeleteAccountScreen(),
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
    );
  }
}

class DeleteAccountScreen extends StatefulWidget {
  @override
  _DeleteAccountScreenState createState() => _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends State<DeleteAccountScreen> {
  String? _reason;
  final TextEditingController _textController = TextEditingController();

  void _showDeleteConfirmationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            CircleAvatar(
              backgroundImage: AssetImage("assets/images/bin.png"),
              radius: 30,
            ),
            const SizedBox(height: 12),
            const Text(
              "Are You Sure?",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
            const SizedBox(height: 4),
            const Text(
              "You want to delete your account permanently.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF545454),fontSize: 16),
            ),

          ],
        ),
        actionsAlignment: MainAxisAlignment.spaceEvenly,
        actions: [
          ElevatedButton(
            onPressed: () {
              // TODO: Add delete logic
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF545454)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text("Delete"),
          ),
          OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(0xFF545454)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text("Keep Account"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "Delete Account",
          style: TextStyle(color: Colors.black),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {},
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "If you need to delete an account and you’re prompted to provide a reason.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            RadioListTile<String>(
              title: const Text("No Longer Using the Service/platform"),
              value: "No Longer Using",
              groupValue: _reason,
              onChanged: (value) => setState(() => _reason = value),
            ),
            RadioListTile<String>(
              title: const Text("Found a better alternative"),
              value: "Found Alternative",
              groupValue: _reason,
              onChanged: (value) => setState(() => _reason = value),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showDeleteConfirmationDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: const Text(
                  "DELETE",
                  style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

