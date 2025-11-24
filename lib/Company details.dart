import 'package:flutter/material.dart';

void main() {
  runApp(const CompanyDetailsApp());
}

class CompanyDetailsApp extends StatelessWidget {
  const CompanyDetailsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Company Details',
      theme: ThemeData(
        fontFamily: 'DMSans',
      ),
      debugShowCheckedModeBanner: false,
      home: const CompanyDetailsScreen(),
    );
  }
}

class CompanyDetailsScreen extends StatefulWidget {
  const CompanyDetailsScreen({super.key});

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  String? orgType;
  String? companySize;
  String? countryCode = "+49";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),
                const Text(
                  "Company Details",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),

                // Logo Upload Section
                GestureDetector(
                  onTap: () {
                    // Handle logo upload
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 100,
                        height: 100,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFF5F0),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.upload,
                          color: Colors.deepOrange,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        "Company Logo Upload",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),
                buildLabel("Company Name"),
                buildTextField("Enter company name"),

                buildLabel("About us"),
                buildMultilineField(
                    "Write down about your company here. Let the candidate know who we are."),

                buildLabel("Year Of Establishment"),
                buildTextField("Enter year", icon: Icons.calendar_today),

                buildLabel("Organization Type"),
                buildDropdown(
                  hint: "Select",
                  value: orgType,
                  items: const [
                    "Private",
                    "Public",
                    "Government",
                    "Startup",
                  ],
                  onChanged: (value) => setState(() => orgType = value),
                ),

                buildLabel("Company Size"),
                buildDropdown(
                  hint: "Select",
                  value: companySize,
                  items: const [
                    "1-10",
                    "11-50",
                    "51-200",
                    "200+",
                  ],
                  onChanged: (value) => setState(() => companySize = value),
                ),

                buildLabel("Company Vision"),
                buildMultilineField(
                    "Write down about your company vision here."),

                buildLabel("Company Website"),
                buildTextField("Website URL...", icon: Icons.link),

                buildLabel("Social Links 1"),
                buildSocialField("Facebook", Icons.facebook),

                buildLabel("Social Links 2"),
                buildSocialField("Twitter", Icons.alternate_email),

                buildLabel("Social Links 3"),
                buildSocialField("Instagram", Icons.camera_alt),

                buildLabel("Map Location"),
                buildTextField("Enter location", icon: Icons.location_on),

                buildLabel("Phone"),
                buildPhoneField(),

                buildLabel("Email"),
                buildTextField("Enter email", icon: Icons.email),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Form Submitted!')),
                        );
                      }
                    },
                    child: const Text(
                      "Save & continue",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- UI Helper Widgets ---

  Widget buildLabel(String text) => Align(
    alignment: Alignment.centerLeft,
    child: Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 20),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
  );

  Widget buildTextField(String hint, {IconData? icon}) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: icon != null
            ? Icon(icon, color: Colors.deepOrange)
            : const SizedBox(),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.orange),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.deepOrange),
        ),
      ),
    );
  }

  Widget buildMultilineField(String hint) {
    return TextField(
      maxLines: 4,
      decoration: InputDecoration(
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.orange),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.deepOrange),
        ),
      ),
    );
  }

  Widget buildDropdown({
    required String hint,
    required List<String> items,
    required String? value,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.orange),
        ),
      ),
      hint: Text(hint),
      value: value,
      items: items
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: onChanged,
    );
  }

  Widget buildSocialField(String hint, IconData icon) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.deepOrange),
        hintText: hint,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.orange),
        ),
      ),
    );
  }

  Widget buildPhoneField() {
    return TextField(
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        prefixIcon: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Text(
            "🇩🇪 $countryCode",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        hintText: "Phone number",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.orange),
        ),
      ),
    );
  }
}

