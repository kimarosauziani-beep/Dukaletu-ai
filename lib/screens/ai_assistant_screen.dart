import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/store_provider.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({Key? key}) : super(key: key);

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final List<Map<String, String>> messages = [
    {
      'sender': 'ai',
      'text': 'Habari! Mimi ni Mshauri wako wa Biashara wa DukaBot AI. Unaweza kuniuliza kwa Kiswahili au Sauti kuhusu mauzo yako, faida, au stoki za dukani leo!'
    }
  ];

  final TextEditingController _msgCtrl = TextEditingController();

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({'sender': 'user', 'text': text});
      _msgCtrl.clear();
    });

    Future.delayed(const Duration(milliseconds: 600), () {
      String response = 'Habari! Kulingana na taarifa za duka lako leo: Umefanya mauzo mazuri ya bidhaa. Pendekezo: Ongeza stoki ya maji ya Uhai na Kilimanjaro kabla ya mwisho wa wiki!';
      if (text.contains('mauzo') || text.contains('siku')) {
        response = 'Mauzo yako leo yamefikia TSh 185,000. Bidhaa inayoongoza ni Mchele wa Kyela Mbeya!';
      } else if (text.contains('faida')) {
        response = 'Faida safi ya duka lako leo ni TSh 42,500 baada ya kutoa gharama za kununulia!';
      }

      setState(() {
        messages.add({'sender': 'ai', 'text': response});
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF0D1B2A),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFFF6600),
                  child: const Icon(Icons.psychology, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAlignment.start,
                  children: const [
                    Text('DukaBot AI Voice & Chat Advisor', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Text('Mshauri wa Biashara kwa Kiswahili', style: TextStyle(color: Colors.white70, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),

          // Messages
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final msg = messages[index];
                final isUser = msg['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    decoration: BoxDecoration(
                      color: isUser ? const Color(0xFFFF6600) : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 4)
                      ],
                    ),
                    child: Text(
                      msg['text']!,
                      style: TextStyle(
                        color: isUser ? Colors.white : Colors.black87,
                        fontSize: 13,
                        fontWeight: isUser ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Input Bar
          Container(
            padding: const EdgeInsets.all(12),
            color: Colors.white,
            child: SafeArea(
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.orange.shade100,
                    child: const Icon(Icons.mic, color: Color(0xFFFF6600)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _msgCtrl,
                      decoration: InputDecoration(
                        hintText: 'Uliza kitu (mfano: Nimetengeneza faida kiasi gani?)...',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 0),
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send, color: Color(0xFFFF6600)),
                    onPressed: _sendMessage,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
