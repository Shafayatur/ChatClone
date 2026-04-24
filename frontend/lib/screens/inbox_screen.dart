import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'chat_screen.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({Key? key}) : super(key: key);

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Inbox", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: _currentIndex == 0 ? _buildInboxList() : const Center(child: Text("Coming Soon")),
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              backgroundColor: AppTheme.cyanAccent,
              onPressed: () {},
              child: const Icon(Icons.message, color: AppTheme.darkBlue),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppTheme.darkBlue,
        selectedItemColor: AppTheme.cyanAccent,
        unselectedItemColor: AppTheme.textLight.withOpacity(0.5),
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.inbox), label: "Inbox"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "Chat"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildInboxList() {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      children: [
        _buildChatTile("AI Friend", "Simulating your imported chat...", "10:32 AM", true),
      ],
    );
  }

  Widget _buildChatTile(String name, String preview, String time, bool online) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      leading: Stack(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppTheme.lighterBlue,
              shape: BoxShape.circle,
              border: Border.all(color: AppTheme.cyanAccent.withOpacity(0.5), width: 2),
            ),
            child: const Icon(Icons.smart_toy, color: AppTheme.cyanAccent, size: 28),
          ),
          if (online)
            Positioned(
              right: 2,
              bottom: 2,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.greenAccent,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.darkBlue, width: 2),
                ),
              ),
            )
        ],
      ),
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4.0),
        child: Text(
          preview,
          style: TextStyle(color: AppTheme.textLight.withOpacity(0.7)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      trailing: Text(
        time,
        style: TextStyle(color: AppTheme.textLight.withOpacity(0.5), fontSize: 12),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ChatScreen()),
        );
      },
    );
  }
}
