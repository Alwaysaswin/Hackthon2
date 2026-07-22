import 'package:flutter/material.dart';

class ClassHandlingPortal extends StatefulWidget {
  const ClassHandlingPortal({super.key});

  @override
  State<ClassHandlingPortal> createState() => _ClassHandlingPortalState();
}

class _ClassHandlingPortalState extends State<ClassHandlingPortal>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<Map<String, dynamic>> _classes = [
    {
      'name': 'CSE 3rd A',
      'count': 45,
      'year': '3rd Year',
      'subjects': ['Data Structures', 'DBMS', 'Operating Systems'],
    },
    {
      'name': 'CSE 2nd B',
      'count': 42,
      'year': '2nd Year',
      'subjects': ['Digital Electronics', 'Computer Networks'],
    },
    {
      'name': 'CSE 1st A',
      'count': 48,
      'year': '1st Year',
      'subjects': ['Programming in C', 'Engineering Mathematics'],
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _classes.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Handling Portal'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: _classes.map((c) => Tab(text: c['name'])).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _classes.map((cls) => _ClassTab(classData: cls)).toList(),
      ),
    );
  }
}

class _ClassTab extends StatefulWidget {
  final Map<String, dynamic> classData;
  const _ClassTab({required this.classData});

  @override
  State<_ClassTab> createState() => _ClassTabState();
}

class _ClassTabState extends State<_ClassTab> {
  bool _showResponseTab = false;
  String _selectedSubTab = 'students';

  final List<Map<String, dynamic>> _assignments = [
    {
      'id': 'ASG001',
      'title': 'Data Structures - Assignment 3',
      'subject': 'Data Structures',
      'type': 'Assignment',
      'question': 'Explain the various types of tree traversals with examples. Write a program to implement BST operations.',
      'deadline': '25 Dec 2026, 11:59 PM',
      'target': 'All Students',
      'submitted': 4,
      'total': 6,
    },
    {
      'id': 'ACT001',
      'title': 'DBMS Activity - ER Diagram',
      'subject': 'DBMS',
      'type': 'Activity',
      'question': 'Design an ER diagram for a Library Management System with at least 5 entities and relationships.',
      'deadline': '28 Dec 2026, 5:00 PM',
      'target': 'All Students',
      'submitted': 2,
      'total': 6,
    },
    {
      'id': 'ASG002',
      'title': 'OS - Process Scheduling',
      'subject': 'Operating Systems',
      'type': 'Assignment',
      'question': 'Compare and contrast FCFS, SJF, Round Robin and Priority scheduling algorithms with examples.',
      'deadline': '30 Dec 2026, 11:59 PM',
      'target': 'Selected Students',
      'submitted': 0,
      'total': 3,
    },
  ];

  final List<Map<String, dynamic>> _students = [
    {
      'name': 'Arun Kumar',
      'roll': 'CS23001',
      'assignments': {
        'ASG001': {'status': 'submitted', 'marks': '18/20'},
        'ACT001': {'status': 'submitted', 'marks': '16/20'},
        'ASG002': {'status': 'not_submitted', 'marks': ''},
      },
    },
    {
      'name': 'Divya Priya',
      'roll': 'CS23002',
      'assignments': {
        'ASG001': {'status': 'submitted', 'marks': '19/20'},
        'ACT001': {'status': 'submitted', 'marks': ''},
        'ASG002': {'status': 'not_submitted', 'marks': ''},
      },
    },
    {
      'name': 'Karthik Raj',
      'roll': 'CS23003',
      'assignments': {
        'ASG001': {'status': 'submitted', 'marks': ''},
        'ACT001': {'status': 'not_submitted', 'marks': ''},
        'ASG002': {'status': 'not_submitted', 'marks': ''},
      },
    },
    {
      'name': 'Lakshmi Devi',
      'roll': 'CS23004',
      'assignments': {
        'ASG001': {'status': 'submitted', 'marks': '15/20'},
        'ACT001': {'status': 'submitted', 'marks': '14/20'},
        'ASG002': {'status': 'submitted', 'marks': ''},
      },
    },
    {
      'name': 'Prakash Reddy',
      'roll': 'CS23005',
      'assignments': {
        'ASG001': {'status': 'not_submitted', 'marks': ''},
        'ACT001': {'status': 'not_submitted', 'marks': ''},
        'ASG002': {'status': 'not_submitted', 'marks': ''},
      },
    },
    {
      'name': 'Anitha Sharma',
      'roll': 'CS23006',
      'assignments': {
        'ASG001': {'status': 'submitted', 'marks': '17/20'},
        'ACT001': {'status': 'submitted', 'marks': ''},
        'ASG002': {'status': 'not_submitted', 'marks': ''},
      },
    },
  ];

  String _selectedAssignmentId = 'ASG001';

  void _showCreateAssignmentDialog() {
    final titleController = TextEditingController();
    final questionController = TextEditingController();
    String selectedSubject = widget.classData['subjects'][0];
    String type = 'Assignment';
    String target = 'All Students';
    DateTime selectedDate = DateTime.now().add(const Duration(days: 7));
    TimeOfDay selectedTime = const TimeOfDay(hour: 23, minute: 59);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text(
            'Create Assignment / Activity',
            style: TextStyle(color: Color(0xFF1A237E), fontSize: 18),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Subject:', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: selectedSubject,
                      isExpanded: true,
                      items: (widget.classData['subjects'] as List<String>)
                          .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                          .toList(),
                      onChanged: (v) => setDialogState(() => selectedSubject = v!),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text('Type:', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _chip('Assignment', type, (v) => setDialogState(() => type = v!)),
                    const SizedBox(width: 8),
                    _chip('Activity', type, (v) => setDialogState(() => type = v!)),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Title',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 14),
                const Text('Question:', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                TextField(
                  controller: questionController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Enter the assignment/activity question...',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    contentPadding: const EdgeInsets.all(12),
                  ),
                ),
                const SizedBox(height: 14),
                const Text('Send To:', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _chip('All Students', target, (v) => setDialogState(() => target = v!)),
                    const SizedBox(width: 8),
                    _chip('Selected', target, (v) => setDialogState(() => target = v!)),
                  ],
                ),
                const SizedBox(height: 14),
                const Text('Deadline:', style: TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showDatePicker(
                            context: context,
                            initialDate: selectedDate,
                            firstDate: DateTime.now(),
                            lastDate: DateTime.now().add(const Duration(days: 90)),
                          );
                          if (picked != null) setDialogState(() => selectedDate = picked);
                        },
                        icon: const Icon(Icons.calendar_today, size: 16),
                        label: Text(
                          '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          final picked = await showTimePicker(
                            context: context,
                            initialTime: selectedTime,
                          );
                          if (picked != null) setDialogState(() => selectedTime = picked);
                        },
                        icon: const Icon(Icons.access_time, size: 16),
                        label: Text(
                          selectedTime.format(context),
                          style: const TextStyle(fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text.isNotEmpty && questionController.text.isNotEmpty) {
                  final newId = '${type.substring(0, 3).toUpperCase()}${_assignments.length + 1}';
                  setState(() {
                    _assignments.insert(0, {
                      'id': newId,
                      'title': titleController.text,
                      'subject': selectedSubject,
                      'type': type,
                      'question': questionController.text,
                      'deadline':
                          '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}, ${selectedTime.format(context)}',
                      'target': target,
                      'submitted': 0,
                      'total': _students.length,
                    });
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Assignment created successfully'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A237E),
                foregroundColor: Colors.white,
              ),
              child: const Text('Create'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, String selected, Function(String?) onChanged) {
    final isSelected = selected == label;
    return GestureDetector(
      onTap: () => onChanged(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1A237E) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 13, color: isSelected ? Colors.white : Colors.grey),
        ),
      ),
    );
  }

  void _showAssignmentDetailDialog(Map<String, dynamic> assignment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          assignment['title'],
          style: const TextStyle(color: Color(0xFF1A237E), fontSize: 16),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: assignment['type'] == 'Activity'
                      ? Colors.orange.withValues(alpha: 0.1)
                      : Colors.blue.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${assignment['type']} • ${assignment['subject']}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: assignment['type'] == 'Activity' ? Colors.orange : Colors.blue,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Question:',
                style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
              ),
              const SizedBox(height: 6),
              Text(
                assignment['question'],
                style: const TextStyle(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('Due: ${assignment['deadline']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.people, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('${assignment['target']} • ${assignment['submitted']}/${assignment['total']} submitted',
                      style: const TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ],
          ),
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

  void _showMarkEntryDialog(Map<String, dynamic> student, String assignmentId) {
    final assignment = _assignments.firstWhere((a) => a['id'] == assignmentId);
    final currentMarks = student['assignments'][assignmentId]['marks'];
    final markController = TextEditingController(text: currentMarks);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Enter Marks - ${student['name']}',
          style: const TextStyle(color: Color(0xFF1A237E), fontSize: 16),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Roll: ${student['roll']}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 6),
            Text('Assignment: ${assignment['title']}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            const SizedBox(height: 14),
            TextField(
              controller: markController,
              decoration: InputDecoration(
                hintText: 'Enter marks (e.g., 18/20)',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              keyboardType: TextInputType.text,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() {
                student['assignments'][assignmentId]['marks'] = markController.text;
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Marks saved for ${student['name']}'),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${widget.classData['name']} • ${widget.classData['count']} Students',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: (widget.classData['subjects'] as List<String>).map((subject) {
                    return Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A237E).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        subject,
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF1A237E)),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _showResponseTab = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: !_showResponseTab ? const Color(0xFF1A237E) : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.assignment, size: 18, color: !_showResponseTab ? Colors.white : Colors.grey),
                          const SizedBox(width: 6),
                          Text('Assignments', style: TextStyle(fontWeight: FontWeight.w600, color: !_showResponseTab ? Colors.white : Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _showResponseTab = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _showResponseTab ? const Color(0xFF1A237E) : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.rate_review, size: 18, color: _showResponseTab ? Colors.white : Colors.grey),
                          const SizedBox(width: 6),
                          Text('Responses', style: TextStyle(fontWeight: FontWeight.w600, color: _showResponseTab ? Colors.white : Colors.grey)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (!_showResponseTab)
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 12),
                child: ElevatedButton.icon(
                  onPressed: _showCreateAssignmentDialog,
                  icon: const Icon(Icons.add, size: 16),
                  label: const Text('New'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ),
            ),
          Expanded(
            child: _showResponseTab ? _buildResponseTab() : _buildAssignmentTab(),
          ),
        ],
      ),
    );
  }

  Widget _buildAssignmentTab() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: _assignments.length,
      itemBuilder: (context, index) {
        final a = _assignments[index];
        final isActivity = a['type'] == 'Activity';
        final color = isActivity ? Colors.orange : Colors.blue;

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: InkWell(
            onTap: () => _showAssignmentDetailDialog(a),
            borderRadius: BorderRadius.circular(12),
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
                        child: Text(a['type'], style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.purple.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(a['subject'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.purple)),
                      ),
                      const Spacer(),
                      Text(
                        '${a['submitted']}/${a['total']} submitted',
                        style: TextStyle(
                          fontSize: 12,
                          color: a['submitted'] == a['total'] ? Colors.green : Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(a['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Text(
                    a['question'],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, color: Colors.grey, height: 1.4),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('Due: ${a['deadline']}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildResponseTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Select Assignment:', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              const SizedBox(height: 6),
              SizedBox(
                height: 36,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _assignments.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final a = _assignments[index];
                    final isSelected = _selectedAssignmentId == a['id'];
                    return GestureDetector(
                      onTap: () => setState(() => _selectedAssignmentId = a['id']),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: isSelected ? const Color(0xFF1A237E) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          a['title'],
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isSelected ? Colors.white : Colors.grey,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            children: [
              _subTabChip('students', 'Student List'),
              const SizedBox(width: 8),
              _subTabChip('report', 'Report Card'),
              const SizedBox(width: 8),
              _subTabChip('generated', 'Generated Reports'),
            ],
          ),
        ),
        Expanded(
          child: _selectedSubTab == 'students'
              ? _buildStudentResponseList()
              : _selectedSubTab == 'report'
                  ? _buildReportCard()
                  : _buildGeneratedReports(),
        ),
      ],
    );
  }

  Widget _subTabChip(String value, String label) {
    final isSelected = _selectedSubTab == value;
    return GestureDetector(
      onTap: () => setState(() => _selectedSubTab = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF1A237E) : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : Colors.grey),
        ),
      ),
    );
  }

  Widget _buildStudentResponseList() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: _students.length,
      itemBuilder: (context, index) {
        final s = _students[index];
        final assignmentData = s['assignments'][_selectedAssignmentId];
        final isSubmitted = assignmentData['status'] == 'submitted';
        final hasMarks = assignmentData['marks'].toString().isNotEmpty;
        final assignment = _assignments.firstWhere((a) => a['id'] == _selectedAssignmentId);

        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          elevation: 1,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            leading: CircleAvatar(
              radius: 20,
              backgroundColor: isSubmitted ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
              child: Icon(isSubmitted ? Icons.check : Icons.close, size: 18, color: isSubmitted ? Colors.green : Colors.red),
            ),
            title: Text(s['name'], style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            subtitle: Text(
              '${s['roll']} • ${assignment['title']}',
              style: const TextStyle(fontSize: 11, color: Colors.grey),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSubmitted)
                  IconButton(
                    icon: const Icon(Icons.picture_as_pdf, color: Colors.red, size: 22),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Opening PDF for ${s['name']}...'), backgroundColor: Colors.blue),
                      );
                    },
                  ),
                if (isSubmitted)
                  IconButton(
                    icon: Icon(hasMarks ? Icons.grade : Icons.edit_note, color: hasMarks ? Colors.green : Colors.orange, size: 22),
                    onPressed: () => _showMarkEntryDialog(s, _selectedAssignmentId),
                  ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSubmitted ? Colors.green.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isSubmitted ? (hasMarks ? assignmentData['marks'] : 'Submitted') : 'Pending',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isSubmitted ? Colors.green : Colors.red),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReportCard() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          columns: [
            const DataColumn(label: Text('Roll No', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
            const DataColumn(label: Text('Name', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12))),
            ..._assignments.map((a) => DataColumn(
              label: Text(a['title'].length > 15 ? '${a['title'].substring(0, 15)}...' : a['title'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11)),
            )),
          ],
          rows: _students.map((s) {
            return DataRow(cells: [
              DataCell(Text(s['roll'], style: const TextStyle(fontSize: 11))),
              DataCell(Text(s['name'], style: const TextStyle(fontSize: 11))),
              ..._assignments.map((a) {
                final data = s['assignments'][a['id']];
                final marks = data['marks'].toString();
                return DataCell(Text(
                  marks.isNotEmpty ? marks : (data['status'] == 'submitted' ? 'Done' : '-'),
                  style: TextStyle(
                    fontSize: 11,
                    color: data['status'] == 'submitted' ? Colors.green : Colors.red,
                    fontWeight: data['status'] == 'submitted' ? FontWeight.w600 : FontWeight.normal,
                  ),
                ));
              }),
            ]);
          }).toList(),
        ),
      ),
    );
  }

  bool _isDeadlinePassed(String deadline) {
    try {
      final parts = deadline.split(',');
      final datePart = parts[0].trim();
      final timePart = parts[1].trim();
      final dateComponents = datePart.split('/');
      final day = int.parse(dateComponents[0]);
      final month = int.parse(dateComponents[1]);
      final year = int.parse(dateComponents[2]);
      final timeComponents = timePart.replaceAll(RegExp(r' (AM|PM)'), '').split(':');
      var hour = int.parse(timeComponents[0]);
      final minute = int.parse(timeComponents[1]);
      if (timePart.contains('PM') && hour != 12) hour += 12;
      if (timePart.contains('AM') && hour == 12) hour = 0;
      final deadlineDate = DateTime(year, month, day, hour, minute);
      return DateTime.now().isAfter(deadlineDate);
    } catch (e) {
      return false;
    }
  }

  void _showDownloadDialog(Map<String, dynamic> assignment) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(
          'Download Report Card',
          style: TextStyle(color: Color(0xFF1A237E)),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(assignment['title'], style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Subject: ${assignment['subject']}', style: const TextStyle(color: Colors.grey)),
            Text('Deadline: ${assignment['deadline']}', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                children: [
                  Icon(Icons.picture_as_pdf, color: Colors.red, size: 24),
                  SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Report_Card.pdf', style: TextStyle(fontWeight: FontWeight.w600)),
                        Text('Contains marks of all students', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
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
                  content: Text('Report card PDF downloaded successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.download, size: 16),
            label: const Text('Download PDF'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A237E),
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneratedReports() {
    final expiredAssignments = _assignments.where((a) => _isDeadlinePassed(a['deadline'])).toList();
    final activeAssignments = _assignments.where((a) => !_isDeadlinePassed(a['deadline'])).toList();

    if (expiredAssignments.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.hourglass_empty, size: 60, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            const Text(
              'No reports generated yet',
              style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              'Reports will appear here after\nassignment deadline passes',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (expiredAssignments.isNotEmpty) ...[
          const Text(
            'Completed (Deadline Passed)',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green),
          ),
          const SizedBox(height: 8),
          ...expiredAssignments.map((a) => _buildGeneratedReportCard(a, true)),
          const SizedBox(height: 16),
        ],
        if (activeAssignments.isNotEmpty) ...[
          const Text(
            'Pending (Deadline Active)',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          const SizedBox(height: 8),
          ...activeAssignments.map((a) => _buildGeneratedReportCard(a, false)),
        ],
      ],
    );
  }

  Widget _buildGeneratedReportCard(Map<String, dynamic> assignment, bool isExpired) {
    final submittedCount = assignment['submitted'];
    final totalCount = assignment['total'];
    final completionRate = totalCount > 0 ? (submittedCount / totalCount * 100).round() : 0;

    final submittedMarks = _students.where((s) {
      final data = s['assignments'][assignment['id']];
      return data['status'] == 'submitted' && data['marks'].toString().isNotEmpty;
    }).length;

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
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
                    color: (isExpired ? Colors.green : Colors.orange).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isExpired ? 'Completed' : 'In Progress',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: isExpired ? Colors.green : Colors.orange,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.purple.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(assignment['subject'], style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.purple)),
                ),
                const Spacer(),
                if (isExpired)
                  IconButton(
                    icon: const Icon(Icons.download, color: Color(0xFF1A237E)),
                    onPressed: () => _showDownloadDialog(assignment),
                    tooltip: 'Download Report PDF',
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Text(assignment['title'], style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Row(
              children: [
                _reportStat('Submitted', '$submittedCount/$totalCount', Colors.green),
                const SizedBox(width: 16),
                _reportStat('Marked', '$submittedMarks', Colors.blue),
                const SizedBox(width: 16),
                _reportStat('Completion', '$completionRate%', Colors.orange),
              ],
            ),
            const SizedBox(height: 10),
            if (isExpired)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _showDownloadDialog(assignment),
                  icon: const Icon(Icons.picture_as_pdf, size: 16),
                  label: const Text('Download Report Card as PDF'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1A237E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'Report will be available after deadline: ${assignment['deadline']}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.orange, fontWeight: FontWeight.w600),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _reportStat(String label, String value, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color),
        ),
      ],
    );
  }
}