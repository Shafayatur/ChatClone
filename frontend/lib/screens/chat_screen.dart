import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({Key? key}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  List<Map<String, String>> historyMessages = [];
  List<Map<String, String>> sessionMessages = [];
  final controller = TextEditingController();
  bool showHistory = false;
  bool isTyping = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  void loadMessages() async {
    final data = await ApiService.getMessages();
    if (mounted) {
      setState(() {
        historyMessages = data;
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void send() async {
    final text = controller.text;
    if (text.isEmpty) return;

    setState(() {
      sessionMessages.add({"sender": "user", "text": text});
      isTyping = true;
    });
    controller.clear();
    _scrollToBottom();

    try {
      final reply = await ApiService.sendMessage(text, sessionMessages);
      if (mounted) {
        setState(() {
          sessionMessages.add({"sender": "bot", "text": reply});
          isTyping = false;
        });
        _scrollToBottom();
      }
    } catch (e) {
      if (mounted) {
        setState(() => isTyping = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayMessages = showHistory ? [...historyMessages, ...sessionMessages] : sessionMessages;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.lighterBlue,
                shape: BoxShape.circle,
                border: Border.all(color: AppTheme.cyanAccent, width: 1.5),
              ),
              child: const Icon(Icons.smart_toy, color: AppTheme.cyanAccent, size: 20),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("AI Friend", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(isTyping ? "Typing..." : "Online", style: TextStyle(fontSize: 12, color: AppTheme.cyanAccent)),
              ],
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Text(
                "History",
                style: TextStyle(fontSize: 12, color: AppTheme.textLight.withOpacity(0.7)),
              ),
              Switch(
                value: showHistory,
                activeColor: AppTheme.cyanAccent,
                onChanged: (val) {
                  setState(() {
                    showHistory = val;
                  });
                  _scrollToBottom();
                },
              ),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              itemCount: displayMessages.length + (isTyping ? 1 : 0),
              itemBuilder: (context, i) {
                if (i == displayMessages.length && isTyping) {
                  return _buildTypingIndicator();
                }

                final msg = displayMessages[i];
                final isUser = msg["sender"] == "user";
                // If it's history, the sender is usually the friend's actual name, so it's not "user"
                // Let's assume anything not "user" is the friend/AI.

                return _buildMessageBubble(msg["text"] ?? "", isUser, msg["sender"] ?? "");
              },
            ),
          ),
          _buildInputBar(),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(String text, bool isUser, String senderName) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isUser
              ? const LinearGradient(colors: [AppTheme.gradientStart, AppTheme.gradientEnd])
              : null,
          color: isUser ? null : AppTheme.lighterBlue,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isUser ? 20 : 0),
            bottomRight: Radius.circular(isUser ? 0 : 20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (!isUser && senderName != "bot")
              Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  senderName,
                  style: TextStyle(fontSize: 10, color: AppTheme.cyanAccent.withOpacity(0.8), fontWeight: FontWeight.bold),
                ),
              ),
            Text(
              text,
              style: TextStyle(
                color: isUser ? Colors.white : AppTheme.textLight,
                fontSize: 15,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          color: AppTheme.lighterBlue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomRight: Radius.circular(20),
          ),
        ),
        child: const Text("...", style: TextStyle(color: AppTheme.cyanAccent, fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.darkBlue,
        border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: AppTheme.glassmorphismColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.white.withOpacity(0.1)),
                ),
                child: TextField(
                  controller: controller,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: "Type your message...",
                    hintStyle: TextStyle(color: AppTheme.textLight.withOpacity(0.5)),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: [AppTheme.gradientStart, AppTheme.gradientEnd]),
                boxShadow: [
                  BoxShadow(color: AppTheme.cyanAccent.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 2)),
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white),
                onPressed: send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
