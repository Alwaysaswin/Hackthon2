import 'package:flutter/material.dart';

class CircularPage extends StatefulWidget {
  const CircularPage({super.key});

  @override
  State<CircularPage> createState() => _CircularPageState();
}

class _CircularPageState extends State<CircularPage> {
  final List<Map<String, dynamic>> _circulars = [
    {
      'title': 'Exam Schedule - Dec 2026',
      'content':
          'Mid-semester examinations will commence from 15th December 2026. All students are advised to check the timetable on the notice board.',
      'target': 'All',
      'date': '10 Dec 2026',
      'author': 'Admin',
      'priority': 'High',
    },
    {
      'title': 'Holiday Notice - Christmas',
      'content':
          'The college will remain closed from 24th to 26th December 2026 on account of Christmas.',
      'target': 'All',
      'date': '8 Dec 2026',
      'author': 'Admin',
      'priority': 'Medium',
    },
    {
      'title': 'Staff Meeting',
      'content':
          'Mandatory staff meeting on 20th December at 2:00 PM in Conference Hall.',
      'target': 'Staff',
      'date': '7 Dec 2026',
      'author': 'Admin',
      'priority': 'High',
    },
    {
      'title': 'Assignment Deadline Extended',
      'content':
          'Assignment submission deadline for 3rd year CSE has been extended to 22nd December.',
      'target': 'Students',
      'date': '5 Dec 2026',
      'author': 'Admin',
      'priority': 'Low',
    },
  ];

  void _showCreateCircularDialog() {
    final titleController = TextEditingController();
    final contentController = TextEditingController();
    String selectedTarget = 'All';
    String selectedPriority = 'Medium';

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text(
            'Create New Circular',
            style: TextStyle(color: Color(0xFF1A237E)),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    hintText: 'Circular Title',
                    prefixIcon: const Icon(Icons.title, size: 20),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: contentController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Circular Content...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Send To:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildRadioChip('All', selectedTarget, (v) {
                      setDialogState(() => selectedTarget = v!);
                    }),
                    const SizedBox(width: 8),
                    _buildRadioChip('Staff', selectedTarget, (v) {
                      setDialogState(() => selectedTarget = v!);
                    }),
                    const SizedBox(width: 8),
                    _buildRadioChip('Students', selectedTarget, (v) {
                      setDialogState(() => selectedTarget = v!);
                    }),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Priority:',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _buildPriorityChip('Low', Colors.green, selectedPriority,
                        (v) {
                      setDialogState(() => selectedPriority = v!);
                    }),
                    const SizedBox(width: 8),
                    _buildPriorityChip(
                        'Medium', Colors.orange, selectedPriority, (v) {
                      setDialogState(() => selectedPriority = v!);
                    }),
                    const SizedBox(width: 8),
                    _buildPriorityChip('High', Colors.red, selectedPriority,
                        (v) {
                      setDialogState(() => selectedPriority = v!);
                    }),
                  ],
                ),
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
                if (titleController.text.isNotEmpty &&
                    contentController.text.isNotEmpty) {
                  setState(() {
                    _circulars.insert(0, {
                      'title': titleController.text,
                      'content': contentController.text,
                      'target': selectedTarget,
                      'date': 'Just now',
                      'author': 'Admin',
                      'priority': selectedPriority,
                    });
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Circular sent successfully'),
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
              child: const Text('Send Circular'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioChip(
    String label,
    String selected,
    Function(String?) onChanged,
  ) {
    final isSelected = selected == label;
    return GestureDetector(
      onTap: () => onChanged(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1A237E)
              : const Color(0xFF1A237E).withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF1A237E)
                : const Color(0xFF1A237E).withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF1A237E),
          ),
        ),
      ),
    );
  }

  Widget _buildPriorityChip(
    String label,
    Color color,
    String selected,
    Function(String?) onChanged,
  ) {
    final isSelected = selected == label;
    return GestureDetector(
      onTap: () => onChanged(label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color : color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : color.withValues(alpha: 0.3),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : color,
          ),
        ),
      ),
    );
  }

  Color _getPriorityColor(String priority) {
    switch (priority) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  IconData _getTargetIcon(String target) {
    switch (target) {
      case 'Staff':
        return Icons.people;
      case 'Students':
        return Icons.school;
      default:
        return Icons.public;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Circulars'),
        backgroundColor: const Color(0xFF1A237E),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showCreateCircularDialog,
        backgroundColor: const Color(0xFF1A237E),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _circulars.length,
        itemBuilder: (context, index) {
          final circular = _circulars[index];
          final priorityColor = _getPriorityColor(circular['priority']);

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            elevation: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: priorityColor.withValues(alpha: 0.1),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(14),
                      topRight: Radius.circular(14),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        _getTargetIcon(circular['target']),
                        size: 18,
                        color: priorityColor,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        circular['target'],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: priorityColor,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: priorityColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          circular['priority'],
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        circular['title'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        circular['content'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          const Icon(
                            Icons.access_time,
                            size: 14,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            circular['date'],
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'By ${circular['author']}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}