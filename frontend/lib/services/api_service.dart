import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

const String baseUrl = "http://127.0.0.1:8000";

class ApiService {
  // Upload chat file
  static Future<void> uploadFile(PlatformFile file) async {
    var request = http.MultipartRequest(
      "POST",
      Uri.parse("$baseUrl/upload-chat"),
    );

    request.files.add(
      http.MultipartFile.fromBytes("file", file.bytes!, filename: file.name),
    );

    final res = await request.send();

    if (res.statusCode != 200) {
      throw Exception("Upload failed");
    }
  }

  // Load chat history
  static Future<List<Map<String, String>>> getMessages() async {
    final res = await http.get(Uri.parse("$baseUrl/messages"));

    final data = jsonDecode(res.body);

    return List<Map<String, String>>.from(
      data.map((m) => <String, String>{
            "sender": m["sender"]?.toString() ?? "",
            "text": m["content"]?.toString() ?? ""
          }),
    );
  }

  // Send message
  static Future<String> sendMessage(String message, List<Map<String, String>> history) async {
    final formattedHistory = history
        .where((m) => m["sender"] == "user" || m["sender"] == "bot")
        .map((m) => {
              "role": m["sender"] == "user" ? "user" : "model",
              "text": m["text"] ?? ""
            })
        .toList();

    final res = await http.post(
      Uri.parse("$baseUrl/chat"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "persona": "friend", 
        "message": message,
        "history": formattedHistory
      }),
    );

    final data = jsonDecode(res.body);
    return data["reply"];
  }
}
