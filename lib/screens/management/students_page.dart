import 'package:flutter/material.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  String _selectedDept = 'All';
  String _selectedYear = 'All';
  final List<String> _departments = [
    'All',
    'Computer Science',
    'Electronics',
    'Mechanical',
    'Civil',
    'Electrical',
  ];
  final List<String> _years = ['All', '1st Year', '2nd Year', '3rd Year', '4th Year'];

  final List<Map<String, dynamic>> _studentList = [
    {
      'name': 'Arun Kumar',
      'roll': 'CS23001',
      'dept': 'Computer Science',
      'year': '3rd Year',
      'email': 'arun@student.edu',
      'phone': '9876500001',
      'section': 'A',
    },
    {
      'name': 'Divya Priya',
      'roll': 'CS23002',
      'dept': 'Computer Science',
      'year': '3rd Year',
      'email': 'divya@student.edu',
      'phone': '9876500002',
      'section': 'A',
    },
    {
      'name': 'Karthik Raj',
      'roll': 'EC23001',
      'dept': 'Electronics',
      'year': '3rd Year',
      'email': 'karthik@student.edu',
      'phone': '9876500003',
      'section': 'B',
    },
    {
      'name': 'Meena Kumari',
      'roll': 'ME23001',
      'dept': 'Mechanical',
      'year': '3rd Year',
      'email': 'meena@student.edu',
      'phone': '9876500004',
      'section': 'A',
    },
    {
      'name': 'Suresh Babu',
      'roll': 'CV23001',
      'dept': 'Civil',
      'year': '2nd Year',
      'email': 'suresh@student.edu',
      'phone': '9876500005',
      'section': 'A',
    },
    {
      'name': 'Lakshmi Devi',
      'roll': 'CS24001',
      'dept': 'Computer Science',
      'year': '2nd Year',
      'email': 'lakshmi@student.edu',
      'phone': '9876500006',
      'section': 'B',
    },
    {
      'name': 'Prakash Reddy',
      'roll': 'EC24001',
      'dept': 'Electronics',
      'year': '2nd Year',
      'email': 'prakash@student.edu',
      'phone': '9876500007',
      'section': 'A',
    },
    {
      'name': 'Anitha Sharma',
      'roll': 'CS25001',
      'dept': 'Computer Science',
      'year': '1st Year',
      'email': 'anitha@student.edu',
      'phone': '9876500008',
      'section': 'A',
    },
  ];

  List<Map<String, dynamic>> get _filteredStudents {
    return _studentList.where((s) {
      bool deptMatch = _selectedDept == 'All' || s['dept'] == _selectedDept;
      bool yearMatch = _selectedYear == 'All' || s['year'] == _selectedYear;
      return deptMatch && yearMatch;
    }).toList();
  }

  void _showAddStudentDialog() {
    final nameController = TextEditingController();
    final rollController = TextEditingController();
    final deptController = TextEditingController();
    final emailController = TextEditingController();
    final phoneController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Add New Student',
          style: TextStyle(color: Color(0xFF1A237E)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogField(nameController, 'Full Name', Icons.person),
              const SizedBox(height: 12),
              _buildDialogField(rollController, 'Roll Number', Icons.badge),
              const SizedBox(height: 12),
              _buildDialogField(deptController, 'Department', Icons.business),
              const SizedBox(height: 12),
              _buildDialogField(emailController, 'Email', Icons.email),
              const SizedBox(height: 12),
              _buildDialogField(phoneController, 'Phone', Icons.phone),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  rollController.text.isNotEmpty) {
                setState(() {
                  _studentList.add({
                    'name': nameController.text,
                    'roll': rollController.text,
                    'dept': deptController.text,
                    'year': '1st Year',
                    'email': emailController.text,
                    'phone': phoneController.text,
                    'section': 'A',
                  });
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${nameController.text} added successfully',
                    ),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A237E),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('Add Student'),
          ),
        ],
      ),
    );
  }

  void _showRemoveStudentDialog(int index) {
    final student = _filteredStudents[index];
    final originalIndex = _studentList.indexOf(student);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Remove Student',
          style: TextStyle(color: Colors.red),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Text(
          'Are you sure you want to remove ${student['name']} (${student['roll']})?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = student['name'];
              setState(() {
                _studentList.removeAt(originalIndex);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$name removed'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredStudents;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Management'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddStudentDialog,
        backgroundColor: const Color(0xFF1A237E),
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: const Color(0xFF1A237E).withValues(alpha: 0.05),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedDept,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      isDense: true,
                    ),
                    items: _departments
                        .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedDept = v!),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: _selectedYear,
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      isDense: true,
                    ),
                    items: _years
                        .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedYear = v!),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Color(0xFF1A237E), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Showing ${filtered.length} of ${_studentList.length} students',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF1A237E),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final student = filtered[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.green.withValues(alpha: 0.1),
                          child: Text(
                            student['name'][0],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                student['name'],
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                '${student['roll']} • ${student['dept']}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${student['year']} • Section ${student['section']}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuButton(
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'view',
                              child: Row(
                                children: [
                                  Icon(Icons.visibility, size: 18),
                                  SizedBox(width: 8),
                                  Text('View Details'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(Icons.edit, size: 18),
                                  SizedBox(width: 8),
                                  Text('Edit'),
                                ],
                              ),
                            ),
                            const PopupMenuItem(
                              value: 'remove',
                              child: Row(
                                children: [
                                  Icon(Icons.delete, size: 18, color: Colors.red),
                                  SizedBox(width: 8),
                                  Text('Remove', style: TextStyle(color: Colors.red)),
                                ],
                              ),
                            ),
                          ],
                          onSelected: (value) {
                            if (value == 'remove') {
                              _showRemoveStudentDialog(index);
                            } else if (value == 'view') {
                              _showStudentDetails(student);
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showStudentDetails(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          student['name'],
          style: const TextStyle(color: Color(0xFF1A237E)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow('Roll No', student['roll']),
            _detailRow('Department', student['dept']),
            _detailRow('Year', student['year']),
            _detailRow('Section', student['section']),
            _detailRow('Email', student['email']),
            _detailRow('Phone', student['phone']),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  Widget _buildDialogField(
    TextEditingController controller,
    String hint,
    IconData icon,
  ) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
      ),
    );
  }
}