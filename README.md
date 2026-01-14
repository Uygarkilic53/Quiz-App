# 📚 Quiz App

A fun and interactive quiz application built with Flutter! Test your knowledge with a timed quiz experience featuring a beautiful circular progress bar, instant feedback, and score tracking.

## ✨ Features

- **Timed Questions** - Each question has a 60-second timer that counts down with a circular progress bar
- **Beautiful UI** - Modern dark theme design with smooth animations
- **Instant Feedback** - Get immediate feedback on whether your answer is correct or wrong
- **Score Tracking** - View your final score and percentage at the end of the quiz
- **Play Again** - Retake the quiz and improve your score
- **Multiple Choice** - Select from 4 options for each question
- **Skip Button** - Skip questions if you're unsure (or want to move faster)

## 🚀 How It Works

1. **Welcome Screen** - Start by tapping the "Start Quiz" button
2. **Quiz Screen** - Answer questions within 60 seconds
   - The circular progress bar shows remaining time
   - Select an answer from 4 options
   - Get instant feedback (green for correct, red for wrong)
   - Auto-advance to next question after 0.5-1.5 seconds
3. **Score Screen** - See your final results
   - View your score and percentage
   - Tap "Play Again" to retake the quiz
   - Tap "Back to Home" to return to the welcome screen

## 📱 Screenshots

- **Welcome Screen** - Clean start page
- **Quiz Screen** - Question with timer circle and 4 answer options
- **Score Screen** - Final results with circular progress indicator

## 🛠️ Tech Stack

- **Framework** - Flutter
- **State Management** - GetX
- **Language** - Dart

## 📋 Requirements

- Flutter SDK (version 3.0 or higher)
- Dart SDK
- Android Studio / Xcode (for iOS) / VS Code

## 🎯 Getting Started

### Clone the Repository

```bash
git clone <uygarkilic53/quiz-appl>
cd quiz-app
```

### Install Dependencies

```bash
flutter pub get
```

### Run the App

```bash
flutter run
```

## 📝 Project Structure

```
lib/
├── main.dart                 # App entry point
├── constants.dart            # App constants (colors, padding)
├── controllers/
│   └── question_controller.dart    # Quiz logic & state management
├── models/
│   └── Questions.dart        # Question data model
└── screens/
    ├── welcome/
    │   └── welcome_screen.dart     # Start screen
    ├── quiz/
    │   ├── quiz_screen.dart        # Quiz main screen
    │   └── components/
    │       ├── body.dart           # Quiz content
    │       ├── progress_bar.dart    # Circular timer
    │       ├── question_card.dart   # Question display
    │       └── option.dart         # Answer options
    └── score/
        └── score_screen.dart       # Results screen
```

## 🎮 How to Play

1. Read each question carefully
2. Select one of the four answer options
3. The timer counts down - try to answer before time runs out!
4. Get instant feedback on your answer
5. Complete all questions to see your final score
6. Play again to beat your score!

## 📧 Feedback

If you have any suggestions or found bugs, feel free to reach out!

## 📄 License

This project is open source and available under the MIT License.

---

**Happy Quizzing! 🎓**

## 📸 Screenshots

![Screenshot 1](images/img1.png)

![Screenshot 2](images/img2.png)

![Screenshot 3](images/img3.png)
