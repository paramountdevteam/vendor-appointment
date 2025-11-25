import 'package:flutter/material.dart';

class Chatbot extends StatefulWidget {
  const Chatbot({super.key});

  @override
  State<Chatbot> createState() => _ChatbotState();
}

class _ChatbotState extends State<Chatbot> {
  String _selectedLanguage = 'English';

  Widget _pillActionButton(String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(999),
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: _pillBoxDecoration(
          borderColor: const Color(0xffe5e7eb),
          bgColor: Colors.white,
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xff4b5563),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  // pill-style decoration reused for the top controls
  BoxDecoration _pillBoxDecoration({
    Color borderColor = const Color(0xffe5e7eb),
    Color bgColor = Colors.white,
  }) {
    return BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: borderColor, width: 1),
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [_chatbotCard(context)],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chatbotCard(BuildContext context) {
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
          // Header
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
                  Icons.chat_bubble_outline_rounded,
                  size: 18,
                  color: Color(0xff6b7280),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Multilingual chatbot',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff4b5563),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Try a flow',
                    style: TextStyle(fontSize: 12, color: Color(0xff6b7280)),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Top controls row
          Row(
            children: [
              // Language dropdown pill
              Expanded(
                child: Container(
                  decoration: _pillBoxDecoration(),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 4,
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedLanguage,
                      isExpanded: true,
                      icon: const Icon(Icons.arrow_drop_down),
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xff4b5563),
                        fontWeight: FontWeight.w500,
                      ),
                      onChanged: (value) {
                        if (value == null) return;
                        setState(() => _selectedLanguage = value);
                      },
                      items: const [
                        DropdownMenuItem(
                          value: 'English',
                          child: Text('English'),
                        ),
                        DropdownMenuItem(
                          value: 'Spanish',
                          child: Text('Spanish'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Train FAQs (disabled style)
              // Train FAQs (enabled)
              Expanded(
                child: _pillActionButton('Train FAQs', () {
                  debugPrint('Train FAQs tapped');
                }),
              ),
              const SizedBox(width: 12),

             
              Expanded(
                child: _pillActionButton('Connect ChatGPT', () {
                  debugPrint('Connect ChatGPT tapped');
                }),
              ),

              const SizedBox(width: 10),

              // Connect ChatGPT (disabled style)
              // Expanded(
              //   child: Container(
              //     height: 40,
              //     decoration: _pillBoxDecoration(
              //       borderColor: const Color(0xffe5e7eb),
              //       bgColor: const Color(0xfff9fafb),
              //     ),
              //     alignment: Alignment.center,
              //     child: const Text(
              //       'Connect ChatGPT10
              //       textAlign: TextAlign.center,
              //       style: TextStyle(
              //         fontSize: 13,
              //         color: Color(0xffd1d5db),
              //         fontWeight: FontWeight.w500,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),

          const SizedBox(height: 20),

          // Chat preview box
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: const Color(0xffe5e7eb), width: 1),
            ),
            padding: const EdgeInsets.all(16),
            child: const Text(
              'Chat preview • Type: "Book a 10-min slot tomorrow at 2 PM"',
              style: TextStyle(fontSize: 13, color: Color(0xff4b5563)),
            ),
          ),
        ],
      ),
    );
  }
}
