import '../models/passage.dart';
import '../models/question.dart';

const List<Passage> mediumPassages = [
  Passage(
    id: 'med_subvocalization',
    title: 'Managing the Inner Voice While Reading',
    category: 'Psychology',
    difficulty: DifficultyLevel.medium,
    recommendedWpm: 290,
    summary: 'Why silent pronunciation caps reading speed and how visual pacing loosens it.',
    content: '''
Almost every fluent reader hears a faint internal voice pronouncing words silently while moving across a line. That habit, known as subvocalization, begins in childhood when we first learn to match printed letters with spoken sounds. It helps with unfamiliar vocabulary and dense technical phrases, yet it also imposes a natural ceiling around 250 words per minute because silent speech mirrors the pace of talking aloud.

Experienced speed readers do not eliminate the inner voice completely; doing so often erodes comprehension on subtle arguments. Instead, they soften its dominance by expanding visual intake. Rather than reading one syllable at a time, they train their eyes to capture short meaning clusters such as "in the early morning" in a single fixation.

Tools like Rapid Serial Visual Presentation (RSVP) assist by reducing wasteful backward eye jumps, called regressions, while gently nudging reading speed above normal speech cadence. Combined with regular comprehension checks, paced drills teach the brain to extract meaning directly from visual patterns while keeping the inner voice available as a backup for tricky passages.
''',
    questions: [
      QuizQuestion(
        id: 'm1_q1',
        prompt: 'Around what speed does subvocalization typically cap reading?',
        options: ['120 WPM', '250 WPM', '450 WPM', '700 WPM'],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'm1_q2',
        prompt: 'In this passage, what are "regressions"?',
        options: [
          'Forgetting earlier chapters after sleeping',
          'Wasteful backward eye jumps while reading',
          'Reading aloud too quickly in class',
          'Skipping footnotes and diagrams',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'm1_q3',
        prompt: 'Why do experienced readers soften rather than erase their inner voice?',
        options: [
          'Deleting it completely can hurt comprehension on subtle text',
          'It is physically impossible to read silently faster than talking',
          'Subvocalization speeds up peripheral vision automatically',
          'Inner speech replaces the need for visual fixations',
        ],
        correctIndex: 0,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'med_local_first_software',
    title: 'The Rise of Local-First Software',
    category: 'Technology',
    difficulty: DifficultyLevel.medium,
    recommendedWpm: 300,
    summary: 'Apps that store data on-device stay fast, resilient, and private offline.',
    content: '''
Over the past decade, cloud applications transformed how teams share notes, spreadsheets, and tasks. However, storing every keystroke exclusively on distant servers introduced subtle friction: sluggish spinners on weak connections, locked documents during flights, and recurring privacy concerns over who truly owns a user's history.

Local-first software restores immediacy by treating the user's device as the primary source of truth. Reads and writes happen directly against local storage in microseconds, so scrolling, searching, and editing remain instantaneous whether you are underground on a subway or working in a quiet cabin.

When connectivity returns, optional sync layers reconcile changes in the background using conflict-free algorithms. For personal learning tools such as flashcard decks, reading trackers, and study logs, keeping data locally guarantees uninterrupted practice and removes the need for mandatory logins before a user can even begin.
''',
    questions: [
      QuizQuestion(
        id: 'm2_q1',
        prompt: 'What does local-first software treat as the primary source of truth?',
        options: [
          'A remote backup server',
          'The user device',
          'An email attachment',
          'A temporary browser cookie',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'm2_q2',
        prompt: 'What does "reconcile" mean in the context of syncing changes?',
        options: [
          'Delete duplicate notes permanently',
          'Encrypt passwords twice',
          'Bring differing copies into agreement',
          'Convert text into images',
        ],
        correctIndex: 2,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'm2_q3',
        prompt: 'Which combination of benefits makes local-first ideal for study apps?',
        options: [
          'Mandatory accounts and slower search',
          'Instant offline access, resilience, and privacy',
          'Higher battery usage and larger server bills',
          'Automatic social sharing and ads',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'med_mycorrhizal_networks',
    title: 'Underground Fungal Networks in Forests',
    category: 'Science',
    difficulty: DifficultyLevel.medium,
    recommendedWpm: 295,
    summary: 'Symbiotic fungi link tree roots to trade minerals, water, and defense signals.',
    content: '''
Beneath the quiet floor of an old-growth forest stretches a dense web of microscopic fungal threads called hyphae. These threads weave directly into the roots of neighboring trees, forming a symbiotic partnership known as a mycorrhizal network. Both sides gain something essential: trees supply energy-rich sugars produced through photosynthesis, while fungi harvest scarce phosphorus, nitrogen, and water from deep soil pores.

Because a single fungal mat can link dozens of individual trees across species, researchers began investigating whether nutrients travel between plants. Tracer experiments revealed that shaded seedlings sometimes receive carbon compounds originating from tall sunlit canopy trees nearby. Chemical stress signals can also move along these routes, prompting neighboring plants to strengthen leaf defenses before insect pests arrive.

While ecologists caution against describing forests as consciously altruistic, the evidence demonstrates that trees operate less like isolated competitors and more like connected nodes in a dynamic underground economy.
''',
    questions: [
      QuizQuestion(
        id: 'm3_q1',
        prompt:
            'What do trees provide to fungi inside a mycorrhizal partnership?',
        options: [
          'Phosphorus and clay',
          'Energy-rich sugars',
          'Insect larvae',
          'Fallen bark',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'm3_q2',
        prompt: 'What does "symbiotic" mean in this passage?',
        options: [
          'Harmful to the weaker organism',
          'Occurring only above ground',
          'Mutually beneficial between two species',
          'Temporary during winter storms',
        ],
        correctIndex: 2,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'm3_q3',
        prompt: 'What do ecologists caution against when interpreting these networks?',
        options: [
          'Measuring carbon compounds with tracers',
          'Assuming forests act with conscious altruism',
          'Studying shaded seedlings near tall trees',
          'Admitting fungi gather nitrogen from soil',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'med_peripheral_vision',
    title: 'Expanding Your Visual Span',
    category: 'Science',
    difficulty: DifficultyLevel.medium,
    recommendedWpm: 310,
    summary:
        'How foveal and parafoveal vision work together during rapid reading.',
    content: '''
Your eye does not glide smoothly across a sentence like a movie camera. Instead, it leaps forward in rapid jumps called saccades, pausing briefly on fixations to absorb information. Only the tiny central region of the retina—the fovea—captures razor-sharp detail, covering roughly two degrees of visual angle, or about four to five characters at normal reading distance.

Crucially, reading still benefits heavily from the surrounding parafoveal zone, which extends several words to either side of the fixation point. Though slightly blurrier, parafoveal vision recognizes word length, punctuation, and common letter shapes. That preview allows the brain to plan where the next saccade should land and skip tiny predictable words like "of" or "the."

Structured exercises such as Schulte tables train users to hold a steady center gaze while locating outer targets quickly. Over repeated sessions, learners reduce unnecessary stops per line and trust a wider span of visual cues, increasing speed without sacrificing accuracy.
''',
    questions: [
      QuizQuestion(
        id: 'm4_q1',
        prompt: 'What are the rapid jumping eye movements between fixations called?',
        options: ['Saccades', 'Retinas', 'Foveas', 'Reflections'],
        correctIndex: 0,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'm4_q2',
        prompt: 'What role does the "parafoveal" zone play while reading?',
        options: [
          'It blocks out punctuation completely',
          'It previews word length and shapes beside the fixation',
          'It replaces central vision in dark rooms',
          'It forces the eye to read backward',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'm4_q3',
        prompt: 'How do Schulte table drills support faster reading?',
        options: [
          'By teaching learners to pronounce every syllable twice',
          'By training a steady center gaze and wider peripheral pickup',
          'By shrinking font size until words blur',
          'By memorizing random poems in sequence',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
    ],
  ),
];
