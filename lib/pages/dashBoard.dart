import 'package:flutter/material.dart';
import 'package:vendor_app/pages/slots.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _QueueInfo {
  final String name;
  final String nextTime;
  final int waiting;
  final bool active;
  _QueueInfo(this.name, this.nextTime, this.waiting, {this.active = false});
}

final List<_QueueInfo> _queuesToday = [
  _QueueInfo('Process1 Queue', '09:15', 2, active: false),
  _QueueInfo('Process2 Queue', '09:20', 1, active: false),
];

class _DashboardState extends State<Dashboard> {
  final _formKey = GlobalKey<FormState>();

  Widget _pillButton({
    required String label,
    required bool enabled,
    VoidCallback? onTap,
  }) {
    final bg = enabled ? Colors.black : const Color(0xFFF6F7FB);
    final fg = enabled ? Colors.white : Colors.black26;
    final border = enabled ? Colors.black : const Color(0xFFE8ECF4);

    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: border),
        ),
        child: Text(
          label,
          style: TextStyle(color: fg, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  Widget _quickActionCard({
    required String labelTop,
    String? labelBottom,
    VoidCallback? onTap,
    bool enabled = false,
  }) {
    final bg = enabled ? Colors.black : const Color(0xFFF6F7FB);
    final fgTop = enabled ? Colors.white : Colors.black26;
    final fgBottom = enabled ? Colors.white70 : Colors.black12;
    final borderColor = enabled ? Colors.black : const Color(0xFFE8ECF4);

    return GestureDetector(
      onTap: enabled ? onTap : () => onTap?.call(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              labelTop,
              style: TextStyle(color: fgTop, fontWeight: FontWeight.w700),
              overflow: TextOverflow.ellipsis,
            ),
            if (labelBottom != null) ...[
              const SizedBox(height: 3),
              Text(
                labelBottom!,
                style: TextStyle(color: fgBottom, fontWeight: FontWeight.w600),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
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
                      Icon(Icons.person_2_outlined, color: Colors.black54),
                      SizedBox(width: 8),
                      Text(
                        'Today',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Live queues and next bookings',
                    style: TextStyle(color: Colors.black54),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE8ECF4)),
                    ),
                    child: Column(
                      children: _queuesToday.map((q) {
                        final titleStyle = TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: q.active ? Colors.black87 : Colors.black45,
                        );
                        final subtitleStyle = TextStyle(
                          color: q.active ? Colors.black87 : Colors.black38,
                        );

                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFE8ECF4)),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(q.name, style: titleStyle),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Next at ${q.nextTime} • ${q.waiting} ${q.waiting == 1 ? 'person' : 'people'} waiting',
                                      style: subtitleStyle,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),

                              Wrap(
                                spacing: 10,
                                children: [
                                  _pillButton(
                                    label: 'Open',
                                    enabled: false,
                                    onTap: null,
                                  ),
                                  _pillButton(
                                    label: 'Pause',
                                    enabled: false,
                                    onTap: null,
                                  ),
                                  _pillButton(
                                    label: 'Close',
                                    enabled: false,
                                    onTap: null,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  Row(
                    children: const [
                      Icon(Icons.settings, color: Colors.black54),
                      SizedBox(width: 8),
                      Text(
                        'Quick Actions',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Common changes',
                    style: TextStyle(color: Colors.black54),
                  ),
                  GridView.count(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 2.4,
                    children: [
                      _quickActionCard(
                        labelTop: 'Block 12:00–13:00',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Block 12:00–13:00')),
                          );
                        },
                      ),
                      _quickActionCard(
                        labelTop: 'Add 1 extra slot',
                        labelBottom: '15:30',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Add extra slot at 15:30'),
                            ),
                          );
                        },
                      ),
                      _quickActionCard(
                        labelTop: 'Enable waitlist',
                        labelBottom: 'today',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Enable waitlist today'),
                            ),
                          );
                        },
                      ),
                      _quickActionCard(
                        labelTop: 'Auto-assign staff',
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Auto-assign staff')),
                          );
                        },
                      ),
                    ],
                  ),
                  //chatbot
                  const SizedBox(height: 30),
                  Row(
                    children: const [
                      Icon(Icons.chat_bubble_outline, color: Colors.black38),
                      SizedBox(width: 8),
                      Text(
                        'Chatbot Inbox',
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
                    'Vendor side',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 16),

                  Container(
                    width: double.infinity,
                    height: 200,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE8ECF4)),
                    ),
                    alignment: Alignment.topLeft,
                    child: const Text(
                      'converstations',
                      style: TextStyle(color: Colors.black87),
                    ),
                  ),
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
                          const SnackBar(content: Text('Onboarding finished')),
                        );
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => Slots()),
                        );
                      },
                      child: const Text(
                        'Create slots',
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
