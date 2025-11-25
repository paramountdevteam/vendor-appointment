import 'package:flutter/material.dart';
import 'package:vendor_app/pages/chatBot.dart';

class ServiceRowData {
  final TextEditingController name;
  final TextEditingController duration;
  final TextEditingController slots;

  ServiceRowData({
    required this.name,
    required this.duration,
    required this.slots,
  });
}

class Slots extends StatefulWidget {
  const Slots({super.key});

  @override
  State<Slots> createState() => _SlotsState();
}

class _SlotsState extends State<Slots> {
  final _formKey = GlobalKey<FormState>();

  final List<ServiceRowData> _services = [];

  // Overrides controllers
  final TextEditingController _dateController = TextEditingController(
    text: '2025-10-27',
  );
  final TextEditingController _timeRangeController = TextEditingController(
    text: '13:00–15:00',
  );
  String _selectedAction = 'Block';

  @override
  void initState() {
    super.initState();
    // initial service rows
    _services.addAll([
      ServiceRowData(
        name: TextEditingController(text: 'Haircut'),
        duration: TextEditingController(text: '15 min'),
        slots: TextEditingController(text: '2'),
      ),
      ServiceRowData(
        name: TextEditingController(text: 'Shave'),
        duration: TextEditingController(text: '15 min'),
        slots: TextEditingController(text: '2'),
      ),
      ServiceRowData(
        name: TextEditingController(text: 'Color'),
        duration: TextEditingController(text: '15 min'),
        slots: TextEditingController(text: '2'),
      ),
    ]);
  }

  @override
  void dispose() {
    for (final s in _services) {
      s.name.dispose();
      s.duration.dispose();
      s.slots.dispose();
    }
    _dateController.dispose();
    _timeRangeController.dispose();
    super.dispose();
  }

  // ---------- shared UI helpers ----------

  InputDecoration _pillDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: Color(0xffe5e7eb), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: Color(0xffe5e7eb), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(24),
        borderSide: const BorderSide(color: Color(0xff2563eb), width: 1.2),
      ),
    );
  }

  // ---------- Services card ----------

  Widget _buildServiceRow(ServiceRowData data) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: TextFormField(
              controller: data.name,
              decoration: _pillDecoration('Service'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: TextFormField(
              controller: data.duration,
              textAlign: TextAlign.center,
              decoration: _pillDecoration('Duration'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 2,
            child: TextFormField(
              controller: data.slots,
              textAlign: TextAlign.center,
              keyboardType: TextInputType.number,
              decoration: _pillDecoration('Slots'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _servicesCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xfff3f4f6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.groups_rounded,
                  size: 18,
                  color: Color(0xff6b7280),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Services',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4b5563),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Queues create per service',
                    style: TextStyle(fontSize: 12, color: Color(0xff2563eb)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),

          // service rows
          ..._services.map(_buildServiceRow),

          const SizedBox(height: 4),

          // Add service button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                side: const BorderSide(color: Color(0xffe5e7eb)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              onPressed: () {
                setState(() {
                  _services.add(
                    ServiceRowData(
                      name: TextEditingController(),
                      duration: TextEditingController(),
                      slots: TextEditingController(),
                    ),
                  );
                });
              },
              child: const Text(
                'Add service',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xff6b7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickDate(BuildContext context) async {
    FocusScope.of(context).unfocus(); // hide keyboard if any

    final now = DateTime.now();
    DateTime initialDate = now;

    try {
      if (_dateController.text.isNotEmpty) {
        initialDate = DateTime.parse(_dateController.text);
      }
    } catch (_) {}

    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      final y = picked.year.toString().padLeft(4, '0');
      final m = picked.month.toString().padLeft(2, '0');
      final d = picked.day.toString().padLeft(2, '0');
      setState(() {
        _dateController.text = '$y-$m-$d';
      });
    }
  }

  Widget _overridesCard(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // header
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Color(0xfff3f4f6),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.access_time_filled_rounded,
                  size: 18,
                  color: Color(0xff6b7280),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Overrides',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4b5563),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Block or extend availability',
                    style: TextStyle(fontSize: 12, color: Color(0xff6b7280)),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // column labels
          const Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Date',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xff6b7280),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: Text(
                  'Action',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xff6b7280),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                flex: 5,
                child: Text(
                  'Time range',
                  style: TextStyle(
                    fontSize: 12,
                    color: Color(0xff6b7280),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // inputs row
          Row(
            children: [
              // Date (opens date picker)
              Expanded(
                flex: 3,
                child: InkWell(
                  onTap: () => _pickDate(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: const Color(0xffe5e7eb),
                        width: 1,
                      ),
                    ),
                    child: Text(
                      _dateController.text.isEmpty
                          ? 'YYYY-MM-DD'
                          : _dateController.text,
                      style: TextStyle(
                        fontSize: 13,
                        color: _dateController.text.isEmpty
                            ? const Color(0xff9ca3af) // hint grey
                            : const Color(0xff6b7280), // normal text
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),

              // Action dropdown
              Expanded(
                flex: 4,
                child: DropdownButtonFormField<String>(
                  value: _selectedAction,
                  isExpanded: true,
                  decoration: _pillDecoration('Action'),
                  icon: const Icon(Icons.arrow_drop_down),
                  items: const [
                    DropdownMenuItem(value: 'Block', child: Text('Block')),
                    DropdownMenuItem(value: 'Extend', child: Text('Extend')),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() {
                      _selectedAction = value;
                    });
                  },
                ),
              ),
              const SizedBox(width: 8),

              // Time range
              Expanded(
                flex: 5,
                child: TextFormField(
                  controller: _timeRangeController,
                  decoration: _pillDecoration('13:00–15:00'),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Add override button
          SizedBox(
            width: 160,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                side: const BorderSide(color: Color(0xffe5e7eb)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
              ),
              onPressed: () {
                // later you can make overrides dynamic
                debugPrint('Add override tapped');
              },
              child: const Text(
                'Add override',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xff6b7280),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ------------ build ------------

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
                  _servicesCard(context),
                  _overridesCard(context),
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
                        
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Chatbot()),
                        );
                      },
                      child: const Text(
                        'Finish',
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
