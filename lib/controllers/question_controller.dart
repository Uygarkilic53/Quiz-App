import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:quiz_app/models/Questions.dart';
import 'package:quiz_app/screens/score/score_screen.dart';

class QuestionController extends GetxController
    with GetSingleTickerProviderStateMixin {
  // get package allows us to animate our progress bar

  late AnimationController _animationController;
  late Animation<double> _animation;

  // animation getter
  Animation<double> get animation => _animation;

  late PageController _pageController;
  PageController get pageController => _pageController;

  final List<Question> _questions = sample_data
      .map(
        (question) => Question(
          id: question['id'],
          question: question['question'],
          options: question['options'],
          answer: question['answer'],
        ),
      )
      .toList();

  List<Question> get questions => _questions;

  bool _isAnswered = false;
  bool get isAnswered => _isAnswered;

  late int _correctAnswer;
  int get correctAnswer => _correctAnswer;

  late int _selectedAns;
  int get selectedAns => _selectedAns;

  final RxInt _questionNumber = 1.obs;
  RxInt get questionNumber => _questionNumber;

  late int _numOfCorrectAns = 0;
  int get numOfCorrectAns => _numOfCorrectAns;

  // called on init
  @override
  void onInit() {
    // Animation duration is 60 seconds
    // progress bar's fill duration is 60 seconds
    _animationController = AnimationController(
      duration: const Duration(seconds: 60),
      vsync: this,
    );
    _animation = Tween(begin: 0.0, end: 1.0).animate(_animationController)
      ..addListener(() {
        update();
      });

    // start our animation
    // and after 60 seconds auto move to next question
    _animationController.forward();
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed && !isClosed) {
        nextQuestion();
      }
    });

    _pageController = PageController();

    super.onInit();
  }

  @override
  void onClose() {
    _animationController.dispose();
    _pageController.dispose();

    super.onClose();
  }

  void checkAns(Question question, int selectedIndex) {
    // because user can answer only one question at a time
    _isAnswered = true;
    _correctAnswer = question.answer;
    _selectedAns = selectedIndex;

    if (_correctAnswer == _selectedAns) _numOfCorrectAns++;

    // it will stop the counter
    _animationController.stop();
    update();

    // Skip after 0.5 seconds if correct, 1.5 seconds if wrong
    final isCorrect = _correctAnswer == _selectedAns;
    final delayDuration = isCorrect
        ? const Duration(milliseconds: 500)
        : const Duration(milliseconds: 1500);

    Future.delayed(delayDuration, () {
      nextQuestion();
    });
  }

  void nextQuestion() {
    // if it is not the last question
    if (_questionNumber.value != _questions.length) {
      // go to next question
      _isAnswered = false;
      _pageController.nextPage(
        duration: Duration(milliseconds: 250),
        curve: Curves.ease,
      );
      // restart to count our time again
      _animationController.reset();
      // start our animation
      _animationController.forward();
    } else {
      // if they finished all questions
      Get.to(
        () => ScoreScreen(
          score: _numOfCorrectAns,
          totalQuestions: _questions.length,
        ),
      );
    }
  }

  void resetQuiz() {
    _questionNumber.value = 1;
    _numOfCorrectAns = 0;
    _isAnswered = false;
    _pageController.jumpToPage(0);
    _animationController.reset();
    _animationController.forward().whenComplete(nextQuestion);
    update();
  }

  /*************  ✨ Windsurf Command ⭐  *************/
  /// Updates the question number to the given index plus one.
  ///
  /// This method is used to update the question number displayed on the
  /// screen when the user navigates to a different question.
  ///
  /// [index] is the index of the question to be displayed.
  /*******  f2bf6a84-b86a-4ce3-ae7c-ac21043f142f  *******/
  void updateTheQuestionNum(int index) {
    _questionNumber.value = index + 1;
  }
}
