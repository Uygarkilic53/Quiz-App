class Question {
  final int id, answer;
  final String question;
  final List<String> options;

  Question({
    required this.id,
    required this.question,
    required this.answer,
    required this.options,
  });
}

const List sample_data = [
  // --- Existing Questions (1-6) ---
  {
    'id': 1,
    'question': "How many hearts does an octopus have?",
    'options': ['One', 'Two', 'Three', 'Four'],
    'answer': 2,
  },
  {
    'id': 2,
    'question': "Which country actually invented 'French' Fries?",
    'options': ['France', 'Belgium', 'USA', 'Germany'],
    'answer': 1,
  },
  {
    'id': 3,
    'question': "Which planet in our solar system rotates clockwise?",
    'options': ['Mars', 'Jupiter', 'Venus', 'Saturn'],
    'answer': 2,
  },
  {
    'id': 4,
    'question': "What was the very first computer 'bug'?",
    'options': ['A real moth', 'A software error', 'A fly', 'A spider'],
    'answer': 0,
  },
  {
    'id': 5,
    'question': "Which of these fruits is scientifically a berry?",
    'options': ['Strawberry', 'Raspberry', 'Banana', 'Cherry'],
    'answer': 2,
  },
  {
    'id': 6,
    'question': "What was Google's original name?",
    'options': ['BackRub', 'Googol', 'SearchMaster', 'NetFind'],
    'answer': 0,
  },

  {
    'id': 7,
    'question': "What shape is a Wombat's poop?",
    'options': ['Sphere', 'Pyramid', 'Cube', 'Star'],
    'answer': 2, // 'Cube' is at index 2
  },
  {
    'id': 8,
    'question': "What was Mario's name before it was Mario?",
    'options': ['Runman', 'Jumpman', 'Red Guy', 'Luigi\'s Bro'],
    'answer': 1, // 'Jumpman' is at index 1
  },
  {
    'id': 9,
    'question': "What color is a sunset on Mars?",
    'options': ['Red', 'Purple', 'Blue', 'Green'],
    'answer': 2, // 'Blue' is at index 2
  },
  {
    'id': 10,
    'question': "What color is a Polar Bear's skin?",
    'options': ['White', 'Pink', 'Black', 'Grey'],
    'answer': 2, // 'Black' is at index 2
  },
];
