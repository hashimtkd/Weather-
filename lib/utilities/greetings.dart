class Greetings {
  List<String> greetingData = [
    'Good Morning',
    'Good Afternoon',
    'Good Evening',
    'Good Night',
  ];

  getGreeting() {
    final time = DateTime.now().hour;

    if (time >= 5 && time < 12) {
      return greetingData[0];
    }
    if (time >= 12 && time < 16) {
      return greetingData[1];
    }
    if (time >= 16 && time < 22) {
      return greetingData[2];
    }
    if (time >= 22 && time < 5) {
      return greetingData[3];
    }
  }
}
