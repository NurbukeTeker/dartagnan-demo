class AtlasService {
  static Future<String> generate(String msg) async {
    await Future.delayed(Duration(milliseconds: 300));

    return _assistantReply(msg);
  }

  static String _assistantReply(String msg) {
    return """
Done! I can help with that.  
Would you like me to summarize this, create a task, or look something up?
""";
  }
}
