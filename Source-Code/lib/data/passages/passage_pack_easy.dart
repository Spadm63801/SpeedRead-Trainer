import '../models/passage.dart';
import '../models/question.dart';

const List<Passage> easyPassages = [
  Passage(
    id: 'easy_sleep_focus',
    title: 'Why Short Naps Boost Alertness',
    category: 'Psychology',
    difficulty: DifficultyLevel.easy,
    recommendedWpm: 230,
    summary: 'How a twenty-minute rest clears mental fatigue without leaving you groggy.',
    content: '''
Many students reach for another cup of coffee when their concentration fades in the afternoon. Yet sleep researchers consistently find that a brief twenty-minute nap often restores alertness more effectively than caffeine. During a short rest, the brain enters light sleep, clearing small amounts of metabolic waste and calming overactive stress circuits.

The timing matters more than most people realize. When a nap stretches beyond thirty minutes, the body begins descending into deeper slow-wave sleep. Waking up from that deeper stage triggers sleep inertia, a heavy grogginess that can linger for an hour. Setting a reliable alarm keeps the rest brief and restorative.

To make a power nap work, pick a quiet room, dim the lights, and silence notifications. Even if you do not fall fully asleep, ten minutes of calm eyes-closed rest reduces mental friction and prepares your attention for the next study block.
''',
    questions: [
      QuizQuestion(
        id: 'e1_q1',
        prompt: 'What length of nap do sleep researchers recommend for restoring alertness?',
        options: ['5 minutes', '20 minutes', '45 minutes', '90 minutes'],
        correctIndex: 1,
        skillTag: SkillTag.memory,
        explanation: 'The passage notes that a brief twenty-minute nap restores alertness effectively.',
      ),
      QuizQuestion(
        id: 'e1_q2',
        prompt: 'What does the term "sleep inertia" describe in the passage?',
        options: [
          'Difficulty falling asleep at night',
          'Dreaming rapidly during light sleep',
          'Heavy grogginess after waking from deep sleep',
          'A sudden burst of afternoon energy',
        ],
        correctIndex: 2,
        skillTag: SkillTag.vocabulary,
        explanation: 'Sleep inertia is described as a heavy grogginess triggered by waking from deeper sleep.',
      ),
      QuizQuestion(
        id: 'e1_q3',
        prompt: 'Why should you set an alarm before taking a nap?',
        options: [
          'To skip light sleep entirely',
          'To avoid slipping into deep slow-wave sleep',
          'To measure how loudly you breathe',
          'To ensure caffeine wears off first',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
        explanation: 'An alarm keeps the nap under thirty minutes so the body stays in light sleep.',
      ),
    ],
  ),
  Passage(
    id: 'easy_urban_trees',
    title: 'How City Trees Cool Neighborhoods',
    category: 'Nature',
    difficulty: DifficultyLevel.easy,
    recommendedWpm: 240,
    summary: 'Shade and evapotranspiration make street trees natural air conditioners.',
    content: '''
Asphalt roads and concrete buildings absorb sunlight all day and slowly radiate heat well into the night. This pattern creates urban heat islands, making dense neighborhoods several degrees warmer than nearby parks or suburbs.

Planting street trees offers one of the simplest ways to soften that heat. First, their canopies block direct sunlight before it strikes dark pavement, lowering surface temperatures almost immediately. Second, leaves release tiny amounts of water vapor through a cooling process called evapotranspiration. As that moisture evaporates, it draws heat away from the surrounding air.

Beyond temperature, city trees filter airborne dust, absorb storm water after heavy rain, and encourage residents to walk rather than drive. Even a single row of mature trees can transform a harsh corridor into a calmer, more comfortable street.
''',
    questions: [
      QuizQuestion(
        id: 'e2_q1',
        prompt:
            'What happens when asphalt and concrete absorb sunlight all day?',
        options: [
          'They cool down rapidly at noon',
          'They radiate heat into the night',
          'They produce extra water vapor',
          'They block wind across parks',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'e2_q2',
        prompt: 'In this passage, what is "evapotranspiration"?',
        options: [
          'The reflection of light off concrete',
          'The release of cooling water vapor from leaves',
          'The collection of rainwater by storm drains',
          'The shedding of bark during summer',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'e2_q3',
        prompt: 'Which two primary mechanisms allow trees to cool a street?',
        options: [
          'Wind blocking and soil drying',
          'Shade from canopies and water vapor release',
          'Absorbing dust and slowing traffic',
          'Reflecting sunlight from trunks and roots',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'easy_two_minute_rule',
    title: 'The Two-Minute Habit Rule',
    category: 'Business',
    difficulty: DifficultyLevel.easy,
    recommendedWpm: 250,
    summary:
        'Lowering the starting barrier makes consistent practice effortless.',
    content: '''
Most ambitious goals fail not because people lack motivation, but because the starting step feels too heavy. Reading fifty pages a night or running five miles every morning sounds impressive on paper, yet after a tiring day it invites procrastination.

The two-minute rule flips that script by shrinking a new habit into a tiny opening action. Instead of promising to read a full chapter, commit to reading one single paragraph. Instead of planning a long workout, simply lace up your shoes and step outside.

Once you begin, momentum takes over naturally. Psychologists call this the Zeigarnik effect: unfinished tasks gently pull our attention forward, making it easier to keep going. Small starts protect your daily streak on busy days and steadily build a lasting identity.
''',
    questions: [
      QuizQuestion(
        id: 'e3_q1',
        prompt: 'Why do most ambitious goals fail according to the passage?',
        options: [
          'People forget their goals quickly',
          'The starting step feels too heavy',
          'There are too many reminders',
          'Schedules are never written down',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'e3_q2',
        prompt: 'What does the Zeigarnik effect refer to?',
        options: [
          'Fatigue after finishing a task',
          'Unfinished tasks pulling attention forward',
          'Rewarding yourself with extra rest',
          'Tracking goals with colored calendars',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'e3_q3',
        prompt: 'How does the two-minute rule help protect a daily streak?',
        options: [
          'By making busy-day starts small enough to complete',
          'By eliminating weekends from tracking',
          'By replacing reading with audio books',
          'By doubling the target every Monday',
        ],
        correctIndex: 0,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'easy_lighthouse_lenses',
    title: 'How Fresnel Lenses Saved Ships',
    category: 'History',
    difficulty: DifficultyLevel.easy,
    recommendedWpm: 245,
    summary: 'Clever concentric glass rings turned dim oil lamps into bright ocean beacons.',
    content: '''
Before modern GPS, sailors depended on lighthouses to warn them away from rocky coastlines during fog and darkness. Early beacons used simple mirrors and open flames, but most of the light scattered uselessly toward the sky or the floor.

In the 1820s, French physicist Augustin-Jean Fresnel solved this waste by carving a lens into concentric stepped rings. Each curved ring bent stray rays into a single concentrated beam pointing straight across the horizon. Because the glass was cut thin rather than cast as one massive dome, the lens weighed far less while shining dramatically brighter.

Sailors could suddenly spot coastal warnings from twenty miles away. Even today, similar stepped lens designs appear inside stage spotlights, traffic signals, and thin camera flashes.
''',
    questions: [
      QuizQuestion(
        id: 'e4_q1',
        prompt:
            'In which decade did Fresnel develop his stepped lighthouse lens?',
        options: ['1780s', '1820s', '1890s', '1920s'],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'e4_q2',
        prompt: 'What does "concentric" mean in describing the lens rings?',
        options: [
          'Shaped like sharp triangles',
          'Sharing the same center point',
          'Painted in alternating colors',
          'Stacked in a straight vertical line',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'e4_q3',
        prompt:
            'What dual advantage did cutting the lens into thin rings provide?',
        options: [
          'Lower cost and waterproof seals',
          'Less weight and a much brighter beam',
          'Automatic rotation and solar charging',
          'Resistance to lightning and warmer air',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
    ],
  ),
];
