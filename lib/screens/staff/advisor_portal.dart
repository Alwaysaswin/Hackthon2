import 'package:flutter/material.dart';

class AdvisorPortal extends StatefulWidget {
  const AdvisorPortal({super.key});

  @override
  State<AdvisorPortal> createState() => _AdvisorPortalState();
}

class _AdvisorPortalState extends State<AdvisorPortal> {
  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Arun Kumar',
      'roll': 'CS23001',
      'branch': 'Computer Science',
      'dept': 'CSE',
      'year': '3rd Year',
      'section': 'A',
      'email': 'arun@student.edu',
      'phone': '9876500001',
      'parentName': 'S. Kumar',
      'parentPhone': '9876510001',
      'address': 'Chennai, Tamil Nadu',
      'bloodGroup': 'B+',
    },
    {
      'name': 'Divya Priya',
      'roll': 'CS23002',
      'branch': 'Computer Science',
      'dept': 'CSE',
      'year': '3rd Year',
      'section': 'A',
      'email': 'divya@student.edu',
      'phone': '9876500002',
      'parentName': 'R. Priya',
      'parentPhone': '9876510002',
      'address': 'Coimbatore, Tamil Nadu',
      'bloodGroup': 'A+',
    },
    {
      'name': 'Karthik Raj',
      'roll': 'CS23003',
      'branch': 'Computer Science',
      'dept': 'CSE',
      'year': '3rd Year',
      'section': 'A',
      'email': 'karthik@student.edu',
      'phone': '9876500003',
      'parentName': 'M. Raj',
      'parentPhone': '9876510003',
      'address': 'Madurai, Tamil Nadu',
      'bloodGroup': 'O+',
    },
    {
      'name': 'Lakshmi Devi',
      'roll': 'CS23004',
      'branch': 'Computer Science',
      'dept': 'CSE',
      'year': '3rd Year',
      'section': 'A',
      'email': 'lakshmi@student.edu',
      'phone': '9876500004',
      'parentName': 'P. Devi',
      'parentPhone': '9876510004',
      'address': 'Salem, Tamil Nadu',
      'bloodGroup': 'AB+',
    },
    {
      'name': 'Prakash Reddy',
      'roll': 'CS23005',
      'branch': 'Computer Science',
      'dept': 'CSE',
      'year': '3rd Year',
      'section': 'A',
      'email': 'prakash@student.edu',
      'phone': '9876500005',
      'parentName': 'V. Reddy',
      'parentPhone': '9876510005',
      'address': 'Hyderabad, Telangana',
      'bloodGroup': 'B-',
    },
  ];

  void _showStudentDetails(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          student['name'],
          style: const TextStyle(color: Color(0xFF1A237E)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _detailRow('Roll No', student['roll']),
              _detailRow('Branch', student['branch']),
              _detailRow('Year', '${student['year']} - ${student['section']}'),
              _detailRow('Email', student['email']),
              _detailRow('Phone', student['phone']),
              _detailRow('Blood Group', student['bloodGroup']),
              _detailRow('Address', student['address']),
              const Divider(height: 20),
              const Text(
                'Parent Details',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A237E),
                ),
              ),
              const SizedBox(height: 6),
              _detailRow('Parent Name', student['parentName']),
              _detailRow('Parent Phone', student['parentPhone']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              _showEditStudentDialog(student);
            },
            icon: const Icon(Icons.edit, size: 16),
            label: const Text('Edit'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A237E),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  void _showEditStudentDialog(Map<String, dynamic> student) {
    final nameController = TextEditingController(text: student['name']);
    final emailController = TextEditingController(text: student['email']);
    final phoneController = TextEditingController(text: student['phone']);
    final parentNameController = TextEditingController(text: student['parentName']);
    final parentPhoneController = TextEditingController(text: student['parentPhone']);
    final addressController = TextEditingController(text: student['address']);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Edit Student Details',
          style: TextStyle(color: Color(0xFF1A237E)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogField(nameController, 'Name', Icons.person),
              const SizedBox(height: 10),
              _buildDialogField(emailController, 'Email', Icons.email),
              const SizedBox(height: 10),
              _buildDialogField(phoneController, 'Phone', Icons.phone),
              const SizedBox(height: 10),
              _buildDialogField(parentNameController, 'Parent Name', Icons.family_restroom),
              const SizedBox(height: 10),
              _buildDialogField(parentPhoneController, 'Parent Phone', Icons.phone),
              const SizedBox(height: 10),
              _buildDialogField(addressController, 'Address', Icons.home),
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
              setState(() {
                student['name'] = nameController.text;
                student['email'] = emailController.text;
                student['phone'] = phoneController.text;
                student['parentName'] = parentNameController.text;
                student['parentPhone'] = parentPhoneController.text;
                student['address'] = addressController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Student details updated'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A237E),
              foregroundColor: Colors.white,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void _showSendMessageDialog() {
    final messageController = TextEditingController();
    String selectedType = 'Text';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text(
            'Send Message to All Students',
            style: TextStyle(color: Color(0xFF1A237E)),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Message Type:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _buildTypeChip('Text', Icons.message, selectedType, (v) {
                      setDialogState(() => selectedType = v!);
                    }),
                    const SizedBox(width: 6),
                    _buildTypeChip('Voice', Icons.mic, selectedType, (v) {
                      setDialogState(() => selectedType = v!);
                    }),
                    const SizedBox(width: 6),
                    _buildTypeChip('File', Icons.attach_file, selectedType, (v) {
                      setDialogState(() => selectedType = v!);
                    }),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: messageController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: selectedType == 'Text'
                        ? 'Type your message...'
                        : selectedType == 'Voice'
                            ? 'Tap to record voice message'
                            : 'Add file description...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 12),
                if (selectedType == 'File')
                  Wrap(
                    spacing: 8,
                    children: [
                      _fileTypeChip('PDF', Icons.picture_as_pdf),
                      _fileTypeChip('Excel', Icons.table_chart),
                      _fileTypeChip('Word', Icons.description),
                      _fileTypeChip('Image', Icons.image),
                    ],
                  ),
                if (selectedType == 'Voice')
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.mic,
                        size: 40,
                        color: Colors.red,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Message sent to all students'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              icon: const Icon(Icons.send, size: 16),
              label: const Text('Send'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A237E),
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeChip(String label, IconData icon, String selected, Function(String?) onChanged) {
    final isSelected = selected == label;
    return GestureDetector(
      onTap: () => onChanged(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1A237E) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? Colors.white : Colors.grey),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: isSelected ? Colors.white : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fileTypeChip(String label, IconData icon) {
    return ActionChip(
      avatar: Icon(icon, size: 16),
      label: Text(label, style: const TextStyle(fontSize: 12)),
      onPressed: () {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advisor Portal'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Color(0xFF1A237E), size: 20),
                const SizedBox(width: 8),
                Text(
                  'My Advisory Students (${_students.length})',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1A237E),
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: _showSendMessageDialog,
                  icon: const Icon(Icons.send, size: 16),
                  label: const Text('Message All'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: _students.length,
              itemBuilder: (context, index) {
                final student = _students[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: const Color(0xFF1A237E).withValues(alpha: 0.1),
                      child: Text(
                        student['name'][0],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                    ),
                    title: Text(
                      student['name'],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      '${student['roll']} • ${student['branch']}',
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                    trailing: PopupMenuButton(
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
                      ],
                      onSelected: (value) {
                        if (value == 'view') {
                          _showStudentDetails(student);
                        } else {
                          _showEditStudentDialog(student);
                        }
                      },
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

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey,
                fontSize: 13,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontSize: 14)),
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
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }
}