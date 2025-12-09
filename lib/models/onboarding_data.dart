class OnboardingContent {
  final String title;
  final String subTitle;
  final String description;
  final String imagePath; // Local asset path
  final String characterName;

  OnboardingContent({
    required this.title,
    required this.subTitle,
    required this.description,
    required this.imagePath,
    required this.characterName,
  });
}

// Mock Data matching the video
final List<OnboardingContent> onboardingData = [
  OnboardingContent(
    title: "AHOY!",
    subTitle: "Welcome aboard!",
    description: "Learn Language as you sail\nthrough islands of\nadventure!",
    imagePath: "assets/images/frog_pirate.png",
    characterName: "HOPPIE",
  ),
  OnboardingContent(
    title: "FOCUS!",
    subTitle: "Your Mind!",
    description: "Master words, unlock\ntreasures and level up your\njourney.",
    imagePath: "assets/images/monk_pirate.png",
    characterName: "MOKSH",
  ),
  OnboardingContent(
    title: "PREPARE!",
    subTitle: "For the Quest!",
    description:
        "Face tougher challenges,\nearn rare rewards & rise as a\ntrue language warrior.",
    imagePath: "assets/images/standing_pirate.png",
    characterName: "MOKSH",
  ),
  OnboardingContent(
    title: "JOURNEY!",
    subTitle: "Awaits!",
    description:
        "Face tougher challenges,\nearn rare rewards & rise as a\ntrue language warrior.",
    imagePath: "assets/images/frog_circle.png",
    characterName: "LingoBreeze",
  ),
];
