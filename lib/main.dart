import 'dart:math';
import 'package:flutter/material.dart';
void main() {
  runApp(const SmartAttendanceQrApp());
}
/// Smart Attendance QR — an unpublished portfolio app for class attendance
/// with a simulated session code (no camera or QR package yet; the teacher
/// displays the code and students enter it with their roll number).
/// Sample data only, in-memory state, no backend.
class SmartAttendanceQrApp extends StatefulWidget {
  const SmartAttendanceQrApp({super.key});
  @override
  State<SmartAttendanceQrApp> createState() => _SmartAttendanceQrAppState();
}
class _SmartAttendanceQrAppState extends State<SmartAttendanceQrApp> {
  ThemeMode _themeMode = ThemeMode.system;
  void _toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp( title: 'Smart Attendance QR',
      debugShowCheckedModeBanner: false, themeMode: _themeMode,
      theme: ThemeData( useMaterial3: true,
        colorScheme: ColorScheme.fromSeed( seedColor: Colors.green,
          brightness: Brightness.light,
        ),
      ), darkTheme: ThemeData(
        useMaterial3: true, colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green, brightness: Brightness.dark,
        ),
      ), home: AttendanceHomePage(onToggleTheme: _toggleTheme),
    );
  }
}
class Student {
  Student({
    required this.id, required this.name,
    required this.rollNo, required this.className,
    required this.isPresentToday, required this.presentDays,
    required this.totalDays,
  });
  final int id;
  String name;
  String rollNo;
  String className;
  bool isPresentToday;
  int presentDays;
  int totalDays;
  double get attendancePercent =>
      totalDays == 0 ? 0 : (presentDays / totalDays) * 100;
}
const List<String> kClasses = <String>[
  'Grade 8 - ICT', 'Grade 9 - ICT',
  'Grade 10 - ICT', 'Hifz Level 1 - ICT',
  'Hifz Level 2 - ICT',
];
const List<String> kFilters = <String>['All', 'Present', 'Absent'];
class AttendanceHomePage extends StatefulWidget {
  const AttendanceHomePage({super.key, required this.onToggleTheme});
  final VoidCallback onToggleTheme;
  @override
  State<AttendanceHomePage> createState() => _AttendanceHomePageState();
}
class _AttendanceHomePageState extends State<AttendanceHomePage> {
  final List<Student> _students = <Student>[
    Student( id: 1,
      name: 'Muhammad Ahmad', rollNo: '9A-01',
      className: 'Grade 9 - ICT', isPresentToday: true,
      presentDays: 42, totalDays: 45,
    ), Student(
      id: 2, name: 'Ali Hassan',
      rollNo: '9A-02', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 40,
      totalDays: 45,
    ), Student(
      id: 3, name: 'Fatima Noor',
      rollNo: '9A-03', className: 'Grade 9 - ICT',
      isPresentToday: false, presentDays: 44,
      totalDays: 45,
    ), Student(
      id: 4, name: 'Usman Tariq',
      rollNo: '9A-04', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 35,
      totalDays: 45,
    ), Student(
      id: 5, name: 'Ayesha Khan',
      rollNo: '9A-05', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 43,
      totalDays: 45,
    ), Student(
      id: 6, name: 'Bilal Ahmed',
      rollNo: '9A-06', className: 'Grade 9 - ICT',
      isPresentToday: false, presentDays: 30,
      totalDays: 45,
    ), Student(
      id: 7, name: 'Maryam Aslam',
      rollNo: '9A-07', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 45,
      totalDays: 45,
    ), Student(
      id: 8, name: 'Hamza Iqbal',
      rollNo: '9A-08', className: 'Grade 9 - ICT',
      isPresentToday: false, presentDays: 38,
      totalDays: 45,
    ), Student(
      id: 9, name: 'Zainab Bibi',
      rollNo: '9A-09', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 41,
      totalDays: 45,
    ), Student(
      id: 10, name: 'Abdullah Shahid',
      rollNo: '9A-10', className: 'Grade 9 - ICT',
      isPresentToday: true, presentDays: 39,
      totalDays: 45,
    ),
  ];
  String _searchQuery = '';
  String _filter = 'All';
  int _nextId = 11;
  String _sessionCode = 'ICT-4821';
  List<Student> get _filteredStudents {
    final query = _searchQuery.trim().toLowerCase();
    return _students.where((student) {
      final matchesFilter = switch (_filter) {
        'Present' => student.isPresentToday, 'Absent' => !student.isPresentToday,
        _ => true,
      };
      final matchesSearch = query.isEmpty || student.name.toLowerCase().contains(query) ||
          student.rollNo.toLowerCase().contains(query) ||
          student.className.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();
  }
  int get _presentCount =>
      _students.where((student) => student.isPresentToday).length;
  int get _absentCount => _students.length - _presentCount;
  double get _todayPercent =>
      _students.isEmpty ? 0 : (_presentCount / _students.length) * 100;
  void _regenerateCode() {
    final random = Random();
    setState(() {
      _sessionCode = 'ICT-${1000 + random.nextInt(9000)}';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('New session code: $_sessionCode')),
    );
  }
  void _togglePresent(Student student) {
    setState(() => student.isPresentToday = !student.isPresentToday);
  }
  void _markAllPresent() {
    setState(() {
      for (final student in _students) {
        student.isPresentToday = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All students marked present')),
    );
  }
  void _resetAttendance() {
    setState(() {
      for (final student in _students) {
        student.isPresentToday = false;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Attendance reset for a new session')),
    );
  }
  Future<void> _openCodeEntry() async {
    final formKey = GlobalKey<FormState>();
    final codeController = TextEditingController();
    final rollController = TextEditingController();
    final submitted = await showDialog<bool>( context: context,
      builder: (dialogContext) {
        return AlertDialog( title: const Text('Enter attendance code'),
          content: Form( key: formKey,
            child: Column( mainAxisSize: MainAxisSize.min,
              children: [
                const Text( 'Simulated QR flow: in the full version the student '
                  'scans the QR code shown by the teacher. Here, type '
                  'the session code and roll number instead.',
                ), const SizedBox(height: 16),
                TextFormField( controller: codeController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration( labelText: 'Session code',
                    hintText: 'e.g. ICT-4821', prefixIcon: Icon(Icons.qr_code_2),
                  ), validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'Session code is required'
                          : null,
                ), const SizedBox(height: 12),
                TextFormField( controller: rollController,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration( labelText: 'Roll number',
                    hintText: 'e.g. 9A-03', prefixIcon: Icon(Icons.badge),
                  ), validator: (value) =>
                      value == null || value.trim().isEmpty
                          ? 'Roll number is required'
                          : null,
                ),
              ],
            ),
          ), actions: [
            TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ), FilledButton(
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  Navigator.of(dialogContext).pop(true);
                }
              }, child: const Text('Mark present'),
            ),
          ],
        );
      },
    );
    if (submitted != true || !mounted) {
      return;
    }
    final enteredCode = codeController.text.trim().toUpperCase();
    final enteredRoll = rollController.text.trim().toUpperCase();
    if (enteredCode != _sessionCode) {
      ScaffoldMessenger.of(context).showSnackBar( const SnackBar(
          content: Text('Wrong session code. Please check and try again.'),
        ),
      );
      return;
    }
    Student? matched;
    for (final student in _students) {
      if (student.rollNo.toUpperCase() == enteredRoll) {
        matched = student;
        break;
      }
    }
    if (matched == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No student found with roll $enteredRoll')),
      );
      return;
    }
    setState(() => matched!.isPresentToday = true);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${matched.name} marked present')),
    );
  }
  Future<void> _confirmDelete(Student student) async {
    final confirmed = await showDialog<bool>( context: context,
      builder: (dialogContext) => AlertDialog( title: const Text('Remove student?'),
        content: Text( 'Remove ${student.name} (${student.rollNo}) from the class list? '
          'This cannot be undone.',
        ), actions: [
          TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ), FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true), child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      setState(() => _students.removeWhere((entry) => entry.id == student.id));
    }
  }
  void _showDetails(Student student) {
    showModalBottomSheet<void>( context: context,
      showDragHandle: true, builder: (sheetContext) {
        final percent = student.attendancePercent;
        return Padding( padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column( mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row( children: [
                  CircleAvatar( radius: 26,
                    child: Text( student.name.isEmpty ? '?' : student.name[0],
                    ),
                  ), const SizedBox(width: 12),
                  Expanded( child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text( student.name,
                          style: Theme.of(sheetContext).textTheme.titleLarge,
                        ), Text('${student.rollNo} • ${student.className}'),
                      ],
                    ),
                  ), Chip(
                    label: Text(student.isPresentToday ? 'Present' : 'Absent'),
                    backgroundColor: (student.isPresentToday
                            ? Colors.green
                            : Theme.of(sheetContext).colorScheme.error)
                        .withValues(alpha: 0.15),
                  ),
                ],
              ), const SizedBox(height: 20),
              Text( 'Attendance this term: ${student.presentDays} of '
                '${student.totalDays} days '
                '(${percent.toStringAsFixed(1)}%)',
                style: Theme.of(sheetContext).textTheme.titleSmall,
              ), const SizedBox(height: 8),
              LinearProgressIndicator( value: percent / 100,
                minHeight: 10, borderRadius: BorderRadius.circular(8),
                color: percent >= 75
                    ? Colors.green
                    : Theme.of(sheetContext).colorScheme.error,
              ), const SizedBox(height: 8),
              Text( percent >= 75
                    ? 'Attendance is satisfactory (75% or above).'
                    : 'Below 75% - follow up with the student and parents.',
              ), const SizedBox(height: 20),
              Wrap( spacing: 8,
                runSpacing: 8, children: [
                  FilledButton.icon( onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _togglePresent(student);
                    }, icon: Icon(student.isPresentToday
                        ? Icons.person_off
                        : Icons.how_to_reg), label: Text(student.isPresentToday
                        ? 'Mark absent'
                        : 'Mark present'),
                  ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _openEditor(student);
                    }, icon: const Icon(Icons.edit),
                    label: const Text('Edit'),
                  ), OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _confirmDelete(student);
                    }, icon: const Icon(Icons.delete_outline),
                    label: const Text('Remove'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
  Future<void> _openEditor([Student? existing]) async {
    final formKey = GlobalKey<FormState>();
    final nameController = TextEditingController(text: existing?.name ?? '');
    final rollController = TextEditingController(text: existing?.rollNo ?? '');
    var className = existing?.className ?? kClasses[1];
    final saved = await showDialog<bool>( context: context,
      builder: (dialogContext) {
        return StatefulBuilder( builder: (context, setDialogState) {
            return AlertDialog( title: Text(existing == null ? 'Add student' : 'Edit student'),
              content: SingleChildScrollView( child: Form(
                  key: formKey, child: Column(
                    mainAxisSize: MainAxisSize.min, children: [
                      TextFormField( controller: nameController,
                        decoration: const InputDecoration(labelText: 'Student name'),
                        validator: (value) => value == null || value.trim().isEmpty
                                ? 'Name is required'
                                : null,
                      ), const SizedBox(height: 12),
                      TextFormField( controller: rollController,
                        textCapitalization: TextCapitalization.characters, decoration:
                            const InputDecoration(labelText: 'Roll number'), validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Roll number is required';
                          }
                          final duplicate = _students.any( (student) =>
                                student.rollNo.toUpperCase() == value.trim().toUpperCase() &&
                                student.id != existing?.id,
                          );
                          if (duplicate) {
                            return 'This roll number already exists';
                          }
                          return null;
                        },
                      ), const SizedBox(height: 12),
                      DropdownButtonFormField<String>( value: className,
                        decoration: const InputDecoration(labelText: 'Class'),
                        items: kClasses
                            .map((entry) => DropdownMenuItem<String>( value: entry,
                                  child: Text(entry),
                                ))
                            .toList(), onChanged: (value) => setDialogState(
                            () => className = value ?? className),
                      ),
                    ],
                  ),
                ),
              ), actions: [
                TextButton( onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ), FilledButton(
                  onPressed: () {
                    if (formKey.currentState?.validate() ?? false) {
                      Navigator.of(dialogContext).pop(true);
                    }
                  }, child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
    if (saved != true) {
      return;
    }
    setState(() {
      if (existing == null) {
        _students.add( Student(
            id: _nextId++, name: nameController.text.trim(),
            rollNo: rollController.text.trim().toUpperCase(), className: className,
            isPresentToday: false, presentDays: 0,
            totalDays: 0,
          ),
        );
      } else {
        existing.name = nameController.text.trim();
        existing.rollNo = rollController.text.trim().toUpperCase();
        existing.className = className;
      }
    });
  }
  Widget _statCard(String label, String value, IconData icon, Color color) {
    return Expanded( child: Card(
        child: Padding( padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: Column( children: [
              Icon(icon, color: color), const SizedBox(height: 6),
              Text( value,
                style: Theme.of(context).textTheme.titleLarge,
              ), Text(
                label, style: Theme.of(context).textTheme.labelMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _sessionCodeCard() {
    final scheme = Theme.of(context).colorScheme;
    return Card( color: scheme.primaryContainer,
      child: Padding( padding: const EdgeInsets.all(16),
        child: Row( children: [
            Icon( Icons.qr_code_2,
              size: 56, color: scheme.onPrimaryContainer,
            ), const SizedBox(width: 16),
            Expanded( child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text( 'Today\'s session code',
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                  ), Text(
                    _sessionCode, style: Theme.of(context)
                        .textTheme
                        .headlineMedium
                        ?.copyWith( color: scheme.onPrimaryContainer,
                          fontWeight: FontWeight.bold, letterSpacing: 2,
                        ),
                  ), Text(
                    'Show this code to the class. Students enter it '
                    'with their roll number.',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onPrimaryContainer,
                        ),
                  ),
                ],
              ),
            ), IconButton(
              tooltip: 'Generate new code', onPressed: _regenerateCode,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final visible = _filteredStudents;
    return Scaffold( appBar: AppBar(
        title: const Text('Smart Attendance QR'), actions: [
          IconButton( tooltip: 'Toggle dark mode',
            onPressed: widget.onToggleTheme, icon: const Icon(Icons.brightness_6),
          ),
        ],
      ), floatingActionButton: FloatingActionButton.extended(
        onPressed: _openCodeEntry, icon: const Icon(Icons.qr_code_scanner),
        label: const Text('Enter code'),
      ), body: Column(
        children: [
          Padding( padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column( crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text( 'Grade 9 - ICT Attendance',
                  style: Theme.of(context).textTheme.headlineSmall,
                ), const SizedBox(height: 4),
                Text( 'Sample class list from a school in Sargodha. '
                  'Long-press a student to remove them.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ), const SizedBox(height: 12),
                _sessionCodeCard(), const SizedBox(height: 12),
                Row( children: [
                    _statCard('Students', '${_students.length}', Icons.groups, scheme.primary),
                    const SizedBox(width: 8), _statCard('Present', '$_presentCount',
                        Icons.how_to_reg, Colors.green), const SizedBox(width: 8),
                    _statCard('Absent', '$_absentCount', Icons.person_off, scheme.error),
                    const SizedBox(width: 8), _statCard(
                      'Today', '${_todayPercent.round()}%',
                      Icons.percent, Colors.teal,
                    ),
                  ],
                ), const SizedBox(height: 12),
                SearchBar( hintText: 'Search name or roll number',
                  leading: const Icon(Icons.search), onChanged: (value) =>
                      setState(() => _searchQuery = value),
                ), const SizedBox(height: 12),
                Row( children: [
                    for (final filter in kFilters)
                      Padding( padding: const EdgeInsets.only(right: 8),
                        child: FilterChip( label: Text(filter),
                          selected: _filter == filter, onSelected: (_) =>
                              setState(() => _filter = filter),
                        ),
                      ), const Spacer(),
                    IconButton( tooltip: 'Mark all present',
                      onPressed: _markAllPresent, icon: const Icon(Icons.done_all),
                    ), IconButton(
                      tooltip: 'Reset attendance', onPressed: _resetAttendance,
                      icon: const Icon(Icons.restart_alt),
                    ), IconButton(
                      tooltip: 'Add student', onPressed: () => _openEditor(),
                      icon: const Icon(Icons.person_add),
                    ),
                  ],
                ),
              ],
            ),
          ), Expanded(
            child: visible.isEmpty
                ? Center( child: Padding(
                      padding: const EdgeInsets.all(32), child: Column(
                        mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.search_off, size: 56, color: scheme.outline),
                          const SizedBox(height: 12), Text(
                            'No students found', style:
                                Theme.of(context).textTheme.titleMedium,
                          ), const SizedBox(height: 4),
                          const Text( 'Try a different search or filter.',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder( padding: const EdgeInsets.fromLTRB(16, 4, 16, 96),
                    itemCount: visible.length, itemBuilder: (context, index) {
                      final student = visible[index];
                      return Card( child: ListTile(
                          leading: CircleAvatar( backgroundColor: (student.isPresentToday
                                    ? Colors.green
                                    : scheme.error)
                                .withValues(alpha: 0.15), child: Text(
                              student.name.isEmpty ? '?' : student.name[0],
                            ),
                          ), title: Text(student.name),
                          subtitle: Text( '${student.rollNo} • ${student.className}\n'
                            'Term attendance '
                            '${student.attendancePercent.toStringAsFixed(0)}%',
                          ), isThreeLine: true,
                          trailing: Switch( value: student.isPresentToday,
                            onChanged: (_) => _togglePresent(student),
                          ), onTap: () => _showDetails(student),
                          onLongPress: () => _confirmDelete(student),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
