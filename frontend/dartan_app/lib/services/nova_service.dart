class NovaService {
  static Future<String> generate(String msg) async {
    await Future.delayed(Duration(milliseconds: 350));

    return _mentorReply(msg);
  }

  static String _mentorReply(String msg) {
    return """
Based on what you shared, here’s a direction you can consider:  
1️⃣ Clarify your short-term goal  
2️⃣ Identify the skills needed  
3️⃣ Plan action steps you can execute this week  

Would you like me to help you break this down?
""";
  }
}
