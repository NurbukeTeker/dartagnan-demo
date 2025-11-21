class EVAService {
  static Future<String> generate(String msg) async {
    await Future.delayed(Duration(milliseconds: 350)); // fake delay

    return _empathicReply(msg);
  }

  static String _empathicReply(String msg) {
    return """
I hear you. Thank you for sharing that with me.  
It sounds like this means something important to you.  
Would you like to tell me a bit more about how this makes you feel?
""";
  }
}
