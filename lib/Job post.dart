import 'package:flutter/material.dart';
import 'package:myappnew/Dash%20Board.dart';

void main() {
  runApp(const JobPostApp());
}

class JobPostApp extends StatelessWidget {
  const JobPostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Post Job UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'DMSans',
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const PostJobPage(),
    );
  }
}

class PostJobPage extends StatefulWidget {
  const PostJobPage({Key? key}) : super(key: key);

  @override
  _PostJobPageState createState() => _PostJobPageState();
}

class _PostJobPageState extends State<PostJobPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _jobTitleController = TextEditingController();
  final TextEditingController _tagsController = TextEditingController();
  final TextEditingController _salaryController = TextEditingController();
  final TextEditingController _vacanciesController = TextEditingController();
  final TextEditingController _expirationController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Dropdown values
  String? _jobRole;
  String? _education;
  String? _experience;
  String? _city;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post Job", style: TextStyle(color: Colors.black)),
        centerTitle: false,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {},
        ),
        actions: const [
          Icon(Icons.notifications_none_outlined, color: Colors.black),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: CircleAvatar(radius: 18, backgroundImage: AssetImage("assets/images/Ellipse 1.jpg")),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Job Title", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              _buildTextField(_jobTitleController, "Add job title, role, vacancies etc."),

              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: _buildTextField(_tagsController, "Job keyword, tags etc.")),
                  const SizedBox(width: 10),
                  Expanded(child: _buildDropdown("Job role", ["Designer", "Developer", "Manager"], (val) => _jobRole = val)),
                ],
              ),

              const SizedBox(height: 16),
              const Text("Salary (monthly)", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              _buildTextField(_salaryController, "Enter salary"),

              const SizedBox(height: 24),
              const Text("Advance Information", style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildDropdown("Education", ["High School", "Bachelor", "Master"], (val) => _education = val)),
                  const SizedBox(width: 10),
                  Expanded(child: _buildDropdown("Experience", ["0-1 yrs", "2-5 yrs", "5+ yrs"], (val) => _experience = val)),
                ],
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _buildTextField(_vacanciesController, "Vacancies")),
                  const SizedBox(width: 10),
                  Expanded(child: _buildTextField(_expirationController, "Expiration")),
                ],
              ),

              const SizedBox(height: 16),
              _buildDropdown("City", ["New York", "London", "Tokyo"], (val) => _city = val),

              const SizedBox(height: 20),
              const Text("Job Description", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              _buildTextField(_descriptionController, "Write about your company here...", maxLines: 5),

              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Job Posted Successfully!")),
                      );
                    }
                  },
                  child: const Text("Post Job", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.deepOrange,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          switch (index) {
            case 0:
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Home Clicked')));
              break;
            case 1:
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Jobs Clicked')));
              break;
            case 2:
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Newsletter Clicked')));
              break;
            case 3:
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Add Clicked')));
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => DashboardPage()));
              break;
            case 4:
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Profile Clicked')));
              break;
          }
        },
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 1.png", height: 72),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 11.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 12.png", height: 72),
            label: '',
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 13.png", height: 72),
            label: '',
          ),

          BottomNavigationBarItem(
            icon: Image.asset("assets/images/Menu 5.png", height: 72),
            label: '',
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hint, {int maxLines = 1}) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.orange),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  Widget _buildDropdown(String hint, List<String> items, Function(String?) onChanged) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        hintText: hint,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.orange),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      items: items.map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }
}

