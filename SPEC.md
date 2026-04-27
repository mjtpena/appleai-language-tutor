# AI Language Tutor — SPEC.md

## App Overview
**Name:** AI Language Tutor  
**Bundle ID:** com.appleai.languagetutor  
**Category:** Education  
**Monetization:** Freemium — $9.99/week, $24.99/month, $79.99/year via RevenueCat  
**Target:** iOS 17.0+, iPhone only  
**Revenue Estimate:** $5–10M/year (Language learning: Duolingo $500M/yr benchmark)

## Core Value Proposition
AI-powered language tutor that enables realistic conversation practice in 10+ languages. Users pick a language and scenario (café, interview, travel), then practice with an AI tutor that corrects mistakes, explains grammar, and tracks vocabulary.

## App Structure

### Tabs
1. **Learn** — Daily lesson card, vocabulary drill, quick practice
2. **Converse** — Choose scenario → AI conversation chat
3. **Vocabulary** — Personal word bank with spaced repetition
4. **Progress** — XP, streak, fluency score, lesson history
5. **Settings** — Language selection, OpenAI key, subscription

### Data Models (Core Data)
```swift
ConversationSession:
  - id: UUID
  - language: String
  - scenario: String
  - messages: String   // JSON [{"role":"user","content":"..."}]
  - xpEarned: Int16
  - date: Date
  - durationSeconds: Int32

VocabularyWord:
  - id: UUID
  - language: String
  - word: String
  - translation: String
  - exampleSentence: String
  - reviewCount: Int16
  - nextReviewDate: Date
  - masteryLevel: Int16  // 0-5

LearningProgress:
  - id: UUID
  - language: String
  - totalXP: Int32
  - currentStreak: Int16
  - longestStreak: Int16
  - lessonsCompleted: Int32
  - wordsLearned: Int32
  - lastPracticeDate: Date
```

### Supported Languages
Spanish, French, German, Japanese, Mandarin, Italian, Portuguese, Korean, Arabic, Hindi

### Conversation Scenarios
- ☕ At the Café
- ✈️ At the Airport  
- 🏨 Hotel Check-in
- 🛒 Shopping
- 👔 Job Interview
- 🩺 Doctor Visit
- 🎉 Meeting Friends
- 📞 Phone Call
- 🍽️ Restaurant Order
- 🗺️ Asking Directions

### Key Features
1. **AI Conversation** — ChatGPT-powered tutor responds naturally in target language
2. **Error Correction** — After each message, tutor gently notes grammar/vocab mistakes
3. **Vocabulary Extraction** — Auto-adds new words to personal word bank
4. **Spaced Repetition** — Daily vocabulary review using SM-2 algorithm
5. **Fluency Score** — Dynamic 0–100 score based on accuracy, speed, variety
6. **Scenario Practice** — Context-specific conversations with realistic prompts
7. **Translation Toggle** — Show/hide English translation for any message
8. **XP System** — Earn XP per conversation, level up from Beginner to Fluent

### AI System Prompt Template
```
You are a [LANGUAGE] tutor helping a [LEVEL] student practice conversational [LANGUAGE].
Current scenario: [SCENARIO]
Rules:
1. Respond naturally in [LANGUAGE] (use simple language for beginners)
2. After your response, add a "💡 Tip:" line in English noting any grammar/vocab improvements
3. Keep responses to 2-3 sentences
4. If the student makes a mistake, gently correct it in your tip
5. Encourage the student warmly
Start by greeting them and setting up the scenario.
```

### Screens
- `LanguagePickerView` — Grid of 10 language flags with progress indicators
- `ScenarioPickerView` — Card grid of 10 scenarios with emoji icons
- `ConversationView` — Chat bubbles, typing indicator, send button, tip display
- `VocabularyView` — Word cards with flip animation (word → translation)
- `ReviewSessionView` — Spaced repetition flashcard drill
- `ProgressView` — XP bar, streak flame, fluency ring chart, history list
- `SettingsView` — Language preferences, API key (Keychain), subscription CTA

### ViewModels
- `LanguageTutorViewModel` — Manage active language, progress tracking
- `ConversationViewModel` — OpenAI streaming chat, message history, vocabulary extraction
- `VocabularyViewModel` — Word bank CRUD, spaced repetition scheduling
- `ProgressViewModel` — XP calculation, streak management

### Subscription Features
- **Free:** 3 conversations/day, 50 words in vocabulary, 2 languages
- **Premium:** Unlimited conversations, unlimited vocabulary, all 10 languages, offline vocabulary

## Technical Requirements

### project.yml (xcodegen)
```yaml
name: AILanguageTutor
options:
  bundleIdPrefix: com.appleai
  deploymentTarget:
    iOS: "17.0"
  xcodeVersion: "16.0"

settings:
  base:
    DEVELOPMENT_TEAM: 6564A59YJ2
    SWIFT_VERSION: "6.0"
    MARKETING_VERSION: "1.0"
    CURRENT_PROJECT_VERSION: "1"
    CODE_SIGN_STYLE: Automatic

targets:
  AILanguageTutor:
    type: application
    platform: iOS
    sources: [Sources]
    resources: [Sources/Resources]
    settings:
      base:
        PRODUCT_BUNDLE_IDENTIFIER: com.appleai.languagetutor
        INFOPLIST_FILE: Sources/App/Info.plist
    dependencies:
      - package: RevenueCat
    entitlements:
      com.apple.developer.team-identifier: 6564A59YJ2

  AILanguageTutorTests:
    type: bundle.unit-test
    platform: iOS
    sources: [Tests]
    dependencies:
      - target: AILanguageTutor

  AILanguageTutorUITests:
    type: bundle.ui-testing
    platform: iOS
    sources: [UITests]
    dependencies:
      - target: AILanguageTutor

packages:
  RevenueCat:
    url: https://github.com/RevenueCat/purchases-ios
    from: "5.0.0"
```

### File Structure
```
Sources/
  App/
    AILanguageTutorApp.swift
    Info.plist
    PrivacyInfo.xcprivacy
  Models/
    ConversationSession+CoreData.swift
    VocabularyWord+CoreData.swift
    LearningProgress+CoreData.swift
    Language.swift
    Scenario.swift
    Persistence.swift
  ViewModels/
    LanguageTutorViewModel.swift
    ConversationViewModel.swift
    VocabularyViewModel.swift
    ProgressViewModel.swift
  Views/
    ContentView.swift
    LanguagePickerView.swift
    ScenarioPickerView.swift
    ConversationView.swift
    VocabularyView.swift
    ReviewSessionView.swift
    ProgressView.swift
    SettingsView.swift
    Components/
      MessageBubble.swift
      VocabularyCard.swift
      XPProgressBar.swift
      FluencyRing.swift
  Services/
    OpenAIService.swift
    KeychainService.swift
    SpacedRepetitionService.swift
  Resources/
    Assets.xcassets/
    AILanguageTutor.xcdatamodeld/
Tests/
  SpacedRepetitionTests.swift
  FluencyScoreTests.swift
  VocabularyViewModelTests.swift
UITests/
  AILanguageTutorUITests.swift
```

### Design
- **Color scheme:** Warm amber (#F59E0B), deep indigo (#3730A3), white cards
- **Icons:** Language flags, chat bubbles, graduation cap, flame SF Symbols
- **Typography:** Large flag + language name on picker, clean chat bubbles
- **Mood:** Energetic, educational, fun

## App Store Metadata
- **Name:** AI Language Tutor - Chat
- **Subtitle:** Learn Languages with AI
- **Keywords:** language learning,AI tutor,Spanish,French,language practice,conversation
- **Description:** Practice any language with a smart AI tutor. Have real conversations, get instant corrections, and build vocabulary. 10 languages, 10 scenarios — learn naturally.
