import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:vendor_app/pages/dashBoard.dart';

class Onboard extends StatefulWidget {
  const Onboard({super.key});

  @override
  State<Onboard> createState() => _OnboardState();
}

class _OnboardState extends State<Onboard> {
  final _formKey = GlobalKey<FormState>();
  final _storeName = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _logo;

  Future<void> _pickLogo() async {
    final XFile? img = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      imageQuality: 90,
    );
    if (img != null) {
      setState(() => _logo = img);
    }
  }

  final List<String> _days = const [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];
  late final Map<String, TextEditingController> _openCtrls;
  late final Map<String, TextEditingController> _closeCtrls;

  String _timezone = 'America/New_York';
  final List<String> _timezones = const [
    'Australia/Sydney',
    'Australia/Melbourne',
    'Australia/Brisbane',
    'Australia/Perth',
    'America/New_York',
    'America/Los_Angeles',
    'Europe/London',
    'Asia/Singapore',
  ];

  final List<int> _durChoices = [10, 15, 20, 30];
  int? _selectedDur = 15;
  final _customDurCtrl = TextEditingController();
  final _parallelSlotsCtrl = TextEditingController(text: '2');
  final _capacityCtrl = TextEditingController(text: '2');

  String _previewText() {
    final durMin = _selectedDur ?? int.tryParse(_customDurCtrl.text) ?? 15;
    final cap = int.tryParse(_capacityCtrl.text ?? '') ?? 2;

    final base = const TimeOfDay(hour: 9, minute: 0);
    String fmt(TimeOfDay t) =>
        '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';
    TimeOfDay add(TimeOfDay t, int m) {
      final total = t.hour * 60 + t.minute + m;
      return TimeOfDay(hour: (total ~/ 60) % 24, minute: total % 60);
    }

    final t1 = base;
    final t2 = add(base, durMin);
    final t3 = add(base, durMin * 2);

    return 'Preview: ${fmt(t1)}, ${fmt(t2)}, ${fmt(t3)} …  Capacity $cap per slot';
  }

  final TextEditingController _greetingCtrl = TextEditingController();

  String _defaultLanguage = 'English';
  final List<String> _languages = const [
    'English',
    'Hindi',
    'Tamil',
    'Telugu',
    'Kannada',
    'Malayalam',
    'Punjabi',
  ];

  @override
  void dispose() {
    _customDurCtrl.dispose();
    _parallelSlotsCtrl.dispose();
    _capacityCtrl.dispose();
    for (final c in _openCtrls.values) c.dispose();
    for (final c in _closeCtrls.values) c.dispose();
    _greetingCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _openCtrls = {for (final d in _days) d: TextEditingController(text: '')};
    _closeCtrls = {for (final d in _days) d: TextEditingController(text: '')};
  }

  Future<void> _pickTime(
    BuildContext context,
    TextEditingController ctrl,
  ) async {
    final now = TimeOfDay.now();
    final picked = await showTimePicker(
      context: context,
      initialTime: now,
      builder: (ctx, child) {
        return Theme(
          data: Theme.of(ctx).copyWith(
            timePickerTheme: const TimePickerThemeData(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      final hh = picked.hour.toString().padLeft(2, '0');
      final mm = picked.minute.toString().padLeft(2, '0');
      ctrl.text = '$hh:$mm';
      setState(() {});
    }
  }

  bool _googleConnected = false;

  //implementing just the front end view.
  Future<void> _onGoogleConnect() async {
    // TODO: implement real OAuth with google_sign_in
    setState(() => _googleConnected = true);
  }

  void _disconnectGoogle() {
    setState(() => _googleConnected = false);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: const Color(0xfff6f7fb),
        resizeToAvoidBottomInset: true,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.home_outlined, color: Colors.black54),
                      SizedBox(width: 8),
                      Text(
                        'Brand & Basics',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Create your store account to start receiving bookings',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  const Text('Store Name'),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _storeName,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: 'your store name',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Enter a valid store name'
                        : null,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Logo upload',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFFE8ECF4)),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.insert_drive_file_outlined,
                          color: Colors.black45,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _logo == null
                                ? 'Choose File : No file chosen'
                                : File(_logo!.path).uri.pathSegments.last,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 40,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black87,
                              elevation: 0,
                              side: const BorderSide(color: Color(0xFFE8ECF4)),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: _pickLogo,
                            icon: const Icon(Icons.upload_outlined),
                            label: const Text('Upload'),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_logo != null) ...[
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.file(
                        File(_logo!.path),
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.location_on_outlined, color: Colors.black54),
                      SizedBox(width: 8),
                      Text(
                        'Location',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Exact map and address',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Address',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _addressController,
                    //readOnly: true,
                    decoration: InputDecoration(
                      hintText: 'Tap to enter or fetch address later',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  Container(
                    height: 120,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE8ECF4)),
                    ),
                    alignment: Alignment.center,
                    child: const Text(
                      'Location preview placeholder\n(Geolocation feature coming soon)',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Latitude',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _latitudeController,
                              readOnly: true,
                              decoration: InputDecoration(
                                hintText: '—',
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Longitude',
                              style: TextStyle(fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: _longitudeController,
                              readOnly: true,
                              decoration: InputDecoration(
                                hintText: '—',
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.access_time, color: Colors.black54),
                      SizedBox(width: 8),
                      Text(
                        'Hours of operation',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Weekly schedule',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 20),

                  ..._days.map(
                    (d) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 48,
                            child: Text(
                              d,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: GestureDetector(
                              onTap: () => _pickTime(context, _openCtrls[d]!),
                              child: AbsorbPointer(
                                child: TextFormField(
                                  controller: _openCtrls[d],
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    hintText: '09:00',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE8ECF4),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: GestureDetector(
                              onTap: () => _pickTime(context, _closeCtrls[d]!),
                              child: AbsorbPointer(
                                child: TextFormField(
                                  controller: _closeCtrls[d],
                                  readOnly: true,
                                  decoration: InputDecoration(
                                    hintText: '17:00',
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 14,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(15),
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE8ECF4),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const SizedBox(
                        width: 48,
                        child: Text(
                          'Time zone',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _timezone,
                          items: _timezones
                              .map(
                                (z) =>
                                    DropdownMenuItem(value: z, child: Text(z)),
                              )
                              .toList(),
                          onChanged: (v) => setState(() => _timezone = v!),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.white,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFFE8ECF4)),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(
                        Icons.calendar_month_outlined,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Slots',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Duration and capacity',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    'Duration',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final m in _durChoices)
                        ChoiceChip(
                          label: Text('$m min'),
                          selected: _selectedDur == m,
                          onSelected: (_) => setState(() {
                            _selectedDur = m;
                            _customDurCtrl.clear();
                          }),
                          selectedColor: Colors.black,
                          labelStyle: TextStyle(
                            color: _selectedDur == m
                                ? Colors.white
                                : Colors.black87,
                            fontWeight: FontWeight.w600,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                          backgroundColor: const Color(0xFFF7F8FB),
                        ),

                      // Custom chip
                      ChoiceChip(
                        label: const Text('Custom'),
                        selected: _selectedDur == null,
                        onSelected: (_) => setState(() => _selectedDur = null),
                        selectedColor: Colors.black,
                        labelStyle: TextStyle(
                          color: _selectedDur == null
                              ? Colors.white
                              : Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        backgroundColor: const Color(0xFFF7F8FB),
                      ),
                    ],
                  ),

                  if (_selectedDur == null) ...[
                    const SizedBox(height: 12),
                    SizedBox(
                      width: 180,
                      child: TextFormField(
                        controller: _customDurCtrl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Minutes (e.g. 45)',
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(color: Color(0xFFE8ECF4)),
                          ),
                        ),
                        onChanged: (_) => setState(() {}),
                        validator: (v) {
                          if (_selectedDur != null) return null;
                          final n = int.tryParse(v ?? '');
                          if (n == null || n <= 0) return 'Enter minutes';
                          return null;
                        },
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Right-side small numeric inputs: Parallel slots & Capacity
                  // Row(
                  //   children: [
                  //     Expanded(
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           const Text(
                  //             '# of parallel slots per interval',
                  //             style: TextStyle(fontWeight: FontWeight.w600),
                  //           ),
                  //           const SizedBox(height: 8),
                  //           TextFormField(
                  //             controller: _parallelSlotsCtrl,
                  //             keyboardType: TextInputType.number,
                  //             decoration: InputDecoration(
                  //               hintText: '2',
                  //               filled: true,
                  //               fillColor: Colors.white,
                  //               contentPadding: const EdgeInsets.symmetric(
                  //                 horizontal: 16,
                  //                 vertical: 14,
                  //               ),
                  //               border: OutlineInputBorder(
                  //                 borderRadius: BorderRadius.circular(15),
                  //               ),
                  //               enabledBorder: const OutlineInputBorder(
                  //                 borderSide: BorderSide(
                  //                   color: Color(0xFFE8ECF4),
                  //                 ),
                  //               ),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     const SizedBox(width: 14),
                  //     Expanded(
                  //       child: Column(
                  //         crossAxisAlignment: CrossAxisAlignment.start,
                  //         children: [
                  //           const Text(
                  //             'Capacity per slot',
                  //             style: TextStyle(fontWeight: FontWeight.w600),
                  //           ),
                  //           const SizedBox(height: 8),
                  //           TextFormField(
                  //             controller: _capacityCtrl,
                  //             keyboardType: TextInputType.number,
                  //             decoration: InputDecoration(
                  //               hintText: '2',
                  //               filled: true,
                  //               fillColor: Colors.white,
                  //               contentPadding: const EdgeInsets.symmetric(
                  //                 horizontal: 16,
                  //                 vertical: 14,
                  //               ),
                  //               border: OutlineInputBorder(
                  //                 borderRadius: BorderRadius.circular(15),
                  //               ),
                  //               enabledBorder: const OutlineInputBorder(
                  //                 borderSide: BorderSide(
                  //                   color: Color(0xFFE8ECF4),
                  //                 ),
                  //               ),
                  //             ),
                  //             onChanged: (_) => setState(() {}),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE8ECF4)),
                    ),
                    child: Text(
                      _previewText(),
                      style: const TextStyle(color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 30),
                  //Google calender section.
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.settings_outlined, color: Colors.black38),
                      SizedBox(width: 8),
                      Text(
                        'Connect Google Calendar',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Two-way availability sync',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 16),

                  // Simple container with icon, button, and stub text
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Color(0xFFE8ECF4)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Google calender')),
                            );
                          },
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF6F7FB),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Color(0xFFE8ECF4)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1A73E8),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                const Text(
                                  'Sign in with Google',
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // const Text(
                        //   'Stub: OAuth to request calendar.read/write scopes and manage ACL.\n'
                        //   'On success, save and use refresh tokens for background sync.',
                        //   style: TextStyle(color: Colors.black54),
                        // ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.chat_bubble_outline, color: Colors.black38),
                      SizedBox(width: 8),
                      Text(
                        'Multilingual chatbot',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Auto-replies, waitlist, policy answers',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Default language',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    value: _defaultLanguage,
                    items: _languages
                        .map((l) => DropdownMenuItem(value: l, child: Text(l)))
                        .toList(),
                    onChanged: (v) => setState(
                      () => _defaultLanguage = v ?? _defaultLanguage,
                    ),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE8ECF4)),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Greeting message',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _greetingCtrl,
                    maxLength: 120,
                    decoration: InputDecoration(
                      hintText: 'Welcome, How can we help you?',
                      counterText: '',
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      enabledBorder: const OutlineInputBorder(
                        borderSide: BorderSide(color: Color(0xFFE8ECF4)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Onboarding finished',
                            ),
                          ),
                        );
                        Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Dashboard(),
                                  ),
                                );
                      },
                      child: const Text(
                        'Finish onboarding',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
