import 'package:flutter/material.dart';


void main() {
  runApp(const CompanyDetailsApp());
}

class CompanyDetailsApp extends StatelessWidget {
  const CompanyDetailsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Company Details',
      theme: ThemeData(
        fontFamily: 'DMSans',
          primarySwatch: Colors.deepOrange),
      home: const CompanyDetailsPage(),
    );
  }
}

class CompanyDetailsPage extends StatefulWidget {
  const CompanyDetailsPage({super.key});

  @override
  State<CompanyDetailsPage> createState() => _CompanyDetailsPageState();
}

class _CompanyDetailsPageState extends State<CompanyDetailsPage> {
  final _formKey = GlobalKey<FormState>();
  DateTime? _selectedDate;

  final TextEditingController _dateController = TextEditingController();

  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Company Details'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Company Logo Upload
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.orange.shade50,
                      child: Icon(Icons.upload, color: Colors.deepOrange, size: 40),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Company Logo Upload',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Company Name
              _buildTextField('Company Name'),

              const SizedBox(height: 16),

              // About Us
              _buildTextField('About us', maxLines: 4),

              const SizedBox(height: 16),

              // Year of Establishment (with date picker)
              TextFormField(
                controller: _dateController,
                readOnly: true,
                decoration: InputDecoration(
                  labelText: 'Year Of Establishment',
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today, color: Colors.deepOrange),
                    onPressed: () => _pickDate(context),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Organization Type dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Organization Type',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: ['Private', 'Public', 'NGO', 'Startup']
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) {},
              ),

              const SizedBox(height: 16),

              // Company Size dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'Company Size',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                items: [
                  '1-10',
                  '11-50',
                  '51-200',
                  '201-500',
                  '500+'
                ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (val) {},
              ),

              const SizedBox(height: 16),

              // Company Vision
              _buildTextField('Company Vision', maxLines: 4),

              const SizedBox(height: 16),

              // Company website
              _buildTextField('Company website', prefixIcon: Icons.link),

              const SizedBox(height: 16),

              // Social Links
              _buildTextField('Facebook', prefixIcon: Icons.facebook),
              const SizedBox(height: 8),
              _buildTextField('Twitter', prefixIcon: Icons.alternate_email),
              const SizedBox(height: 8),
              _buildTextField('Instagram', prefixIcon: Icons.camera_alt),

              const SizedBox(height: 16),

              // Map location
              _buildTextField('Map Location', prefixIcon: Icons.location_on),

              const SizedBox(height: 16),

              // Phone
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Phone (+49)',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              // Email
              _buildTextField('Email', prefixIcon: Icons.email),

              const SizedBox(height: 30),

              // Save & Continue Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepOrange,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Save & Continue',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label,
      {int maxLines = 1, IconData? prefixIcon}) {
    return TextFormField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon:
        prefixIcon != null ? Icon(prefixIcon, color: Colors.deepOrange) : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
