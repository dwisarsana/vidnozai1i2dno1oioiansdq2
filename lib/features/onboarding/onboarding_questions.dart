class OnboardingQuestion {
  final String id;
  final String text;
  final List<String> options;
  final bool isMultiSelect;

  const OnboardingQuestion({
    required this.id,
    required this.text,
    required this.options,
    this.isMultiSelect = false,
  });
}

const List<OnboardingQuestion> kOnboardingQuestions = [
  // Step 2
  OnboardingQuestion(
    id: 'goal',
    text: 'What is your main goal with AI art?',
    options: [
      'Personal Fun',
      'Professional Design',
      'Social Media Content',
      'Game Assets',
      'Concept Art',
    ],
  ),
  // Step 3
  OnboardingQuestion(
    id: 'style_pref',
    text: 'Which styles do you prefer?',
    options: [
      'Realistic',
      'Anime/Manga',
      'Oil Painting',
      'Cyberpunk',
      '3D Render',
      'Sketch',
    ],
    isMultiSelect: true,
  ),
  // Step 4
  OnboardingQuestion(
    id: 'experience',
    text: 'How experienced are you with AI tools?',
    options: [
      'Beginner',
      'Intermediate',
      'Expert',
    ],
  ),
  // Step 5
  OnboardingQuestion(
    id: 'frequency',
    text: 'How often do you plan to create?',
    options: [
      'Daily',
      'Weekly',
      'Occasionally',
    ],
  ),
  // Step 6
  OnboardingQuestion(
    id: 'subjects',
    text: 'What subjects interest you most?',
    options: [
      'Portraits',
      'Landscapes',
      'Animals',
      'Abstract',
      'Sci-Fi',
    ],
    isMultiSelect: true,
  ),
  // Step 7
  OnboardingQuestion(
    id: 'platform',
    text: 'Where will you share your art?',
    options: [
      'Instagram',
      'Twitter/X',
      'TikTok',
      'Portfolio',
      'Private Collection',
    ],
    isMultiSelect: true,
  ),
  // Step 8
  OnboardingQuestion(
    id: 'inspiration',
    text: 'What inspires you the most?',
    options: [
      'Movies',
      'Games',
      'Nature',
      'Dreams',
      'Other Artists',
    ],
  ),
  // Step 9
  OnboardingQuestion(
    id: 'format',
    text: 'Preferred aspect ratio?',
    options: [
      'Square (1:1)',
      'Portrait (9:16)',
      'Landscape (16:9)',
    ],
  ),
  // Step 10
  OnboardingQuestion(
    id: 'notification',
    text: 'Enable notifications for new styles?',
    options: [
      'Yes, please',
      'Maybe later',
    ],
  ),
];
