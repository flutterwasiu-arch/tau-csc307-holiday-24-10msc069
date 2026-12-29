import 'package:flutter/material.dart';
import 'logic.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _unitsController = TextEditingController();
  String _grade = 'A';
  final List<Course> _courses = [];

  @override
  void dispose() {
    _nameController.dispose();
    _unitsController.dispose();
    super.dispose();
  }

  String? _validateName(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter course code';
    return null;
  }

  String? _validateUnits(String? text) {
    if (text == null || text.trim().isEmpty) return 'Enter units';
    final units = int.tryParse(text.trim());
    if (units == null) return 'Whole number only';
    if (units <= 0) return 'Must be above 0';
    if (units > 10) return 'Max is 10';
    return null;
  }

  void _addCourse() {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _courses.add(Course(
        _nameController.text.trim(),
        int.parse(_unitsController.text.trim()),
        _grade,
      ));
      _nameController.clear();
      _unitsController.clear();
    });
  }

  void _removeCourse(int index) {
    setState(() => _courses.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    final gpa = calculateGpa(_courses);
    final totalUnits = _courses.fold<int>(0, (sum, c) => sum + c.units);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Course code (e.g. CSC307)',
                    border: OutlineInputBorder(),
                  ),
                  validator: _validateName,
                ),
                const SizedBox(height: 12),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _unitsController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Credit units',
                          border: OutlineInputBorder(),
                        ),
                        validator: _validateUnits,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _grade,
                        decoration: const InputDecoration(
                          labelText: 'Grade',
                          border: OutlineInputBorder(),
                        ),
                        items: gradePoints.keys
                            .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                            .toList(),
                        onChanged: (v) => setState(() => _grade = v!),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: _addCourse,
                  icon: const Icon(Icons.add),
                  label: const Text('Add course'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: Text(
                'GPA: ${gpa.toStringAsFixed(2)}',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              subtitle: Text('${_courses.length} courses, $totalUnits units'),
            ),
          ),
          const SizedBox(height: 8),
          if (_courses.isEmpty)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Text('No courses yet. Add one above.'),
            ),
          for (int i = 0; i < _courses.length; i++)
            Card(
              child: ListTile(
                title: Text(_courses[i].name),
                subtitle: Text(
                  '${_courses[i].units} units, grade ${_courses[i].grade}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => _removeCourse(i),
                ),
              ),
            ),
        ],
      ),
    );
  }
}