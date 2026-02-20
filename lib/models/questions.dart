// Question model to store quiz data
class Question {
  final int id;
  final String questionText;
  final List<String> sampleAnswers;
  final int correctAnswerIndex;

  Question({
    required this.id,
    required this.questionText,
    required this.sampleAnswers,
    required this.correctAnswerIndex,
  });
}

// Quiz data stored in memory (10 questions)
class QuizData {
  static final List<Question> questions = [
  Question(
    id: 1,
    questionText: "Which widget allows embedding web content?",
    sampleAnswers: ["WebView", "HtmlWidget", "IFrame", "Both A and B"],
    correctAnswerIndex: 3,
  ),
  Question(
    id: 2,
    questionText: "Which widget is used to validate forms?",
    sampleAnswers: ["Form", "FormField", "TextFormField", "All of the above"],
    correctAnswerIndex: 3,
  ),
  Question(
    id: 3,
    questionText: "Which widget allows creating themes globally?",
    sampleAnswers: ["Theme", "ThemeData", "MaterialApp", "All of the above"],
    correctAnswerIndex: 3,
  ),
  Question(
    id: 4,
    questionText: "Which widget is used for material design icons?",
    sampleAnswers: ["Icon", "ImageIcon", "Icons", "IconButton"],
    correctAnswerIndex: 0,
  ),
  Question(
    id: 5,
    questionText: "Which widget allows displaying a horizontal line?",
    sampleAnswers: ["Divider", "Line", "Container", "HorizontalRule"],
    correctAnswerIndex: 0,
  ),
  Question(
    id: 6,
    questionText: "Which widget is used to draw custom graphics?",
    sampleAnswers: ["CustomPaint", "Canvas", "Paint", "GraphicWidget"],
    correctAnswerIndex: 0,
  ),
  Question(
    id: 7,
    questionText: "Which widget allows you to handle focus events?",
    sampleAnswers: ["Focus", "FocusNode", "TextField", "All of the above"],
    correctAnswerIndex: 3,
  ),
  Question(
    id: 8,
    questionText: "Which widget is used for routing between screens?",
    sampleAnswers: ["Navigator", "PageRoute", "GoRouter", "All of the above"],
    correctAnswerIndex: 3,
  ),
  Question(
    id: 9,
    questionText: "Which widget is used to display snack bars?",
    sampleAnswers: ["SnackBar", "Toast", "AlertDialog", "MaterialBanner"],
    correctAnswerIndex: 0,
  ),
  Question(
    id: 10,
    questionText: "Which widget is used to create a switch button?",
    sampleAnswers: ["Switch", "Checkbox", "Radio", "ToggleButton"],
    correctAnswerIndex: 0,
  ),
  ];
}
