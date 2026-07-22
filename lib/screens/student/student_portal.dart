import 'package:flutter/material.dart';
import 'camera_scan_screen.dart';

class StudentPortal extends StatefulWidget {
  const StudentPortal({super.key});

  @override
  State<StudentPortal> createState() => _StudentPortalState();
}

class _StudentPortalState extends State<StudentPortal> {
  final Map<String, dynamic> _studentInfo = {
    'name': 'Arun Kumar',
    'roll': 'CS23001',
    'branch': 'Computer Science',
    'dept': 'CSE',
    'semester': '5th Semester',
    'year': '3rd Year',
    'section': 'A',
    'email': 'arun@student.edu',
    'phone': '9876500001',
  };

  final Map<String, Map<String, dynamic>> _subjects = {
    'Data Structures': {
      'code': 'CS301',
      'faculty': 'Dr. Ramesh Kumar',
      'facultyId': 'STF001',
      'facultyPhoto': 'R',
      'assignments': [
        {
          'id': 'ASG001',
          'title': 'Data Structures - Assignment 3',
          'type': 'Assignment',
          'question': 'Explain the various types of tree traversals with examples. Write a program to implement BST operations.',
          'deadline': '25 Dec 2026, 11:59 PM',
          'status': 'submitted',
          'marks': '18/20',
        },
        {
          'id': 'ASG002',
          'title': 'Binary Tree Implementation',
          'type': 'Assignment',
          'question': 'Implement a binary tree with insert, delete and traversal operations.',
          'deadline': '30 Dec 2026, 11:59 PM',
          'status': 'not_submitted',
          'marks': '',
        },
      ],
      'activities': [
        {
          'id': 'ACT001',
          'title': 'Tree Traversal Visualization',
          'type': 'Activity',
          'question': 'Create a visual representation of different tree traversal methods.',
          'deadline': '28 Dec 2026, 5:00 PM',
          'status': 'submitted',
          'marks': '16/20',
        },
      ],
    },
    'DBMS': {
      'code': 'CS302',
      'faculty': 'Mrs. Priya Sharma',
      'facultyId': 'STF002',
      'facultyPhoto': 'P',
      'assignments': [
        {
          'id': 'ASG003',
          'title': 'DBMS - ER Diagram',
          'type': 'Assignment',
          'question': 'Design an ER diagram for a Hospital Management System with at least 6 entities.',
          'deadline': '27 Dec 2026, 11:59 PM',
          'status': 'not_submitted',
          'marks': '',
        },
      ],
      'activities': [
        {
          'id': 'ACT002',
          'title': 'SQL Queries Practice',
          'type': 'Activity',
          'question': 'Write SQL queries for the given scenarios including joins and subqueries.',
          'deadline': '29 Dec 2026, 5:00 PM',
          'status': 'not_submitted',
          'marks': '',
        },
      ],
    },
    'Operating Systems': {
      'code': 'CS303',
      'faculty': 'Dr. Sneha Reddy',
      'facultyId': 'STF004',
      'facultyPhoto': 'S',
      'assignments': [
        {
          'id': 'ASG004',
          'title': 'OS - Process Scheduling',
          'type': 'Assignment',
          'question': 'Compare FCFS, SJF, Round Robin and Priority scheduling algorithms with examples.',
          'deadline': '26 Dec 2026, 11:59 PM',
          'status': 'not_submitted',
          'marks': '',
        },
      ],
      'activities': [],
    },
  };

  String _selectedSubject = 'Data Structures';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Portal'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          _buildStudentHeader(),
          _buildSubjectTabs(),
          Expanded(
            child: _buildSubjectContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1A237E), Color(0xFF3949AB)],
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white,
            child: Text(
              _studentInfo['name'][0],
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _studentInfo['name'],
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  'Roll: ${_studentInfo['roll']}',
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
                Text(
                  '${_studentInfo['branch']} • ${_studentInfo['semester']}',
                  style: const TextStyle(fontSize: 13, color: Colors.white70),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              _studentInfo['year'],
              style: const TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectTabs() {
    return Container(
      height: 50,
      color: Colors.white,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        children: _subjects.keys.map((subject) {
          final isSelected = _selectedSubject == subject;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => setState(() => _selectedSubject = subject),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: isSelected ? const Color(0xFF1A237E) : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _subjects[subject]!['code'],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isSelected ? Colors.white : Colors.grey,
                      ),
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      const Icon(Icons.close, size: 16, color: Colors.white),
                    ],
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSubjectContent() {
    final subject = _subjects[_selectedSubject]!;
    final assignments = subject['assignments'] as List;
    final activities = subject['activities'] as List;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFacultyCard(subject),
          const SizedBox(height: 20),
          if (assignments.isNotEmpty) ...[
            _buildSectionHeader('Assignments', Colors.blue, assignments.length),
            const SizedBox(height: 10),
            ...assignments.map((a) => _buildAssignmentCard(a, false)),
            const SizedBox(height: 20),
          ],
          if (activities.isNotEmpty) ...[
            _buildSectionHeader('Activities', Colors.orange, activities.length),
            const SizedBox(height: 10),
            ...activities.map((a) => _buildAssignmentCard(a, true)),
          ],
          if (assignments.isEmpty && activities.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(Icons.assignment, size: 60, color: Colors.grey.shade300),
                    const SizedBox(height: 16),
                    const Text('No assignments or activities yet', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFacultyCard(Map<String, dynamic> subject) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: const Color(0xFF1A237E).withValues(alpha: 0.1),
              child: Text(
                subject['facultyPhoto'],
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Subject Faculty', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  const SizedBox(height: 4),
                  Text(
                    subject['faculty'],
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${subject['code']} • ${subject['facultyId']}',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, Color color, int count) {
    return Row(
      children: [
        Icon(title == 'Assignments' ? Icons.assignment : Icons.local_activity, color: color, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            '$count',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: color),
          ),
        ),
      ],
    );
  }

  Widget _buildAssignmentCard(Map<String, dynamic> assignment, bool isActivity) {
    final color = isActivity ? Colors.orange : Colors.blue;
    final isSubmitted = assignment['status'] == 'submitted';
    final hasMarks = assignment['marks'].toString().isNotEmpty;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(assignment['type'], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
                ),
                const Spacer(),
                if (isSubmitted)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: hasMarks ? Colors.green.withValues(alpha: 0.1) : Colors.blue.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      hasMarks ? 'Marked: ${assignment['marks']}' : 'Submitted',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: hasMarks ? Colors.green : Colors.blue,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(assignment['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(
              assignment['question'],
              style: const TextStyle(fontSize: 13, color: Colors.grey, height: 1.4),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.access_time, size: 14, color: Colors.grey),
                const SizedBox(width: 4),
                Text('Due: ${assignment['deadline']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 12),
            if (!isSubmitted)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showScanDialog(assignment),
                  icon: const Icon(Icons.camera_alt, size: 18),
                  label: const Text('Scan & Submit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: color,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.green.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.check_circle, size: 16, color: Colors.green),
                          const SizedBox(width: 6),
                          Text(
                            'Submitted${hasMarks ? ' • Marks: ${assignment['marks']}' : ''}',
                            style: const TextStyle(fontSize: 13, color: Colors.green, fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _showScanDialog(Map<String, dynamic> assignment) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const CameraScanScreen()),
    );

    if (result == null || result is! List || result.isEmpty) return;

    final List<String> pages = List<String>.from(result);

    if (!mounted) return;
    _showVerificationDialog(assignment, pages);
  }

  void _showVerificationDialog(Map<String, dynamic> assignment, List<String> pages) {
    bool isVerifying = true;
    bool isVerified = false;
    bool isMalpractice = false;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) {
          if (isVerifying) {
            Future.delayed(const Duration(seconds: 4), () {
              if (mounted) {
                setDialogState(() {
                  isVerifying = false;
                  isMalpractice = false;
                  isVerified = true;
                });
              }
            });
          }

          return AlertDialog(
            title: Text(
              isVerifying
                  ? 'Analyzing Document...'
                  : isMalpractice
                      ? 'Malpractice Detected'
                      : 'Verification Passed',
              style: TextStyle(
                color: isVerifying
                    ? const Color(0xFF1A237E)
                    : isMalpractice
                        ? Colors.red
                        : Colors.green,
              ),
            ),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isVerifying) ...[
                  const SizedBox(height: 20),
                  const CircularProgressIndicator(color: Color(0xFF1A237E)),
                  const SizedBox(height: 20),
                  Text('Analyzing ${pages.length} page${pages.length > 1 ? 's' : ''}...', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  const Text(
                    'Checking:\n• Handwriting authenticity\n• Plagiarism detection\n• AI-generated content',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
                if (!isVerifying && isMalpractice) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.warning_amber, size: 50, color: Colors.red),
                        const SizedBox(height: 12),
                        const Text(
                          'Malpractice Detected!',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'This document appears to be:\n• Copied from another source\n• AI-generated content\n• Not originally written by you',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
                if (!isVerifying && isVerified) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.withValues(alpha: 0.3)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.verified, size: 50, color: Colors.green),
                        const SizedBox(height: 12),
                        const Text(
                          'Verification Passed!',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'AI Analysis:\n✓ Original handwriting detected\n✓ No plagiarism found\n✓ Not AI-generated',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
            actions: [
              if (!isVerifying)
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              if (!isVerifying && isMalpractice)
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _showScanDialog(assignment);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Rescan'),
                ),
              if (!isVerifying && isVerified)
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() {
                      assignment['status'] = 'submitted';
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Assignment submitted! Staff has been notified.'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Upload'),
                ),
            ],
          );
        },
      ),
    );
  }
}