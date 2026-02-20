# Quiz App Randomization Documentation

## Overview

The quiz app now randomizes question order every time you start a new quiz or retry. This is achieved by maintaining a shuffled `questionOrder` list in the quiz state.

## How It Works

### 1. Data Structure

**`quiz_state.dart`** stores:
- `selectedAnswers`: Map of questionId → user's selected answer index
- `questionOrder`: List of question IDs in randomized order (e.g., `[5, 2, 9, 1, 3, ...]`)

### 2. Randomization Flow

```
User clicks "Start Quiz" or "Try Again"
    ↓
quizState.resetQuiz() is called
    ↓
questionOrder = [1,2,3,4,5,6,7,8,9,10] → shuffled → [7,2,9,1,5,3,8,4,10,6]
    ↓
Navigate to /quiz/1 (position 1)
    ↓
Router looks up questionId from questionOrder[0] → displays question #7
```

### 3. Navigation System

URLs use **position** (1, 2, 3...) not question ID:
- `/quiz/1` = First question in shuffled order
- `/quiz/2` = Second question in shuffled order
- etc.

**Example:**
```dart
// User sees "Question 1 of 10" but it's actually question #7 from the database
questionOrder = [7, 2, 9, 1, 5, 3, 8, 4, 10, 6]
Position 1 → questionId 7
Position 2 → questionId 2
Position 3 → questionId 9
```

### 4. Key Methods

| Method | Purpose |
|--------|---------|
| `QuizState.resetQuiz()` | Clears answers and shuffles questionOrder |
| `QuizState.getQuestionIdAt(index)` | Gets actual question ID from shuffled position |
| `AppRouter.goToFirstQuestion()` | Navigates to position 1 |
| `AppRouter.goToNextQuestion()` | Navigates to next position |

### 5. Answer Storage

Answers are stored by **question ID**, not position:
```dart
// User at position 1 clicks answer #2
quizState.saveAnswer(7, 2);  // questionId=7, answerIndex=2
```

This ensures score calculation works regardless of shuffle order.

## Code Changes Summary

### Files Modified

| File | Changes |
|------|---------|
| `quiz_state.dart` | Added `questionOrder` list, `shuffleQuestions()`, `getQuestionIdAt()` |
| `app_router.dart` | Route changed from `/quiz/:questionId` to `/quiz/:position` |
| `solve_quiz_screen.dart` | Accepts `position` and `questionId`, navigation uses position |
| `quiz_list_screen.dart` | Uses `goToFirstQuestion()` which triggers shuffle |

## Example Session

**First attempt:**
1. Click Start Quiz → questions shuffled to `[3, 1, 7, 2, 5, 9, 4, 8, 6, 10]`
2. Question 1 displays actual question #3
3. Question 2 displays actual question #1
4. ...and so on

**Second attempt (retry):**
1. Click Try Again → questions shuffled to `[9, 4, 2, 6, 10, 1, 3, 5, 7, 8]`
2. Question 1 now displays actual question #9
3. Completely different order from first attempt

## Notes

- Progress bar and "Question X of Y" display show **position**, not question ID
- Scoring works correctly because answers are keyed by question ID
- The original question database (`QuizData.questions`) is never modified
- Only the `questionOrder` array changes between sessions



