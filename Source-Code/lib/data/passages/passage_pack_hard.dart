import '../models/passage.dart';
import '../models/question.dart';

const List<Passage> hardPassages = [
  Passage(
    id: 'hard_spaced_retrieval',
    title: 'Memory Consolidation and Retrieval Practice',
    category: 'Psychology',
    difficulty: DifficultyLevel.hard,
    recommendedWpm: 340,
    summary: 'Why active recall beats passive rereading for durable long-term retention.',
    content: '''
Cognitive psychologists have long documented a deceptive mismatch between fluency and mastery. When a student rereads a highlighted chapter several times, the phrasing becomes familiar, creating a comforting illusion of competence. Yet familiarity primarily reflects recognition—knowing that text looks right when displayed—rather than robust recall, which demands reconstructing an argument independently without cues.

Testing oneself immediately after reading reverses that bias. Each effortful retrieval strengthens neural pathways connecting the concept to surrounding context, a phenomenon termed the testing effect. When those retrieval attempts are spaced across expanding intervals—minutes, then days, then weeks—the brain repeatedly encounters desirable difficulty. Slightly forgetting a detail before reconstructing it forces deeper semantic encoding than massed repetition ever achieves.

In speed-reading practice, pairing brisk exposure with brief comprehension quizzes directly operationalizes this research. Readers calibrate whether an aggressive tempo truly preserves causal relationships and nuanced vocabulary, or merely accelerates the sensation of turning pages. Effective reading speed is therefore defined not by raw words elapsed per minute, but by speed weighted by durable comprehension.
''',
    questions: [
      QuizQuestion(
        id: 'h1_q1',
        prompt: 'Why can rereading highlighted chapters mislead students?',
        options: [
          'Highlighting permanently damages visual acuity',
          'Familiarity creates an illusion of competence rather than recall',
          'It slows down silent pronunciation permanently',
          'It eliminates all semantic encoding',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'h1_q2',
        prompt: 'What does "desirable difficulty" refer to in spaced practice?',
        options: [
          'Reading in noisy environments to build stress resistance',
          'Choosing texts written in foreign alphabets',
          'Effortful reconstruction after slight forgetting that deepens memory',
          'Studying only right before midnight deadlines',
        ],
        correctIndex: 2,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'h1_q3',
        prompt: 'How does the passage define effective reading speed?',
        options: [
          'Maximum words flashed per minute regardless of quiz score',
          'Reading speed weighted by durable comprehension',
          'Total number of pages opened per week',
          'Number of times a passage is reread in one sitting',
        ],
        correctIndex: 1,
        skillTag: SkillTag.density,
      ),
      QuizQuestion(
        id: 'h1_q4',
        prompt: 'Which mechanism explains why immediate quizzes outperform passive review?',
        options: [
          'The testing effect strengthens pathways through active retrieval',
          'Passive review skips the hippocampus altogether',
          'Quizzes eliminate the need for expanding intervals',
          'Multiple choice options erase incorrect memories',
        ],
        correctIndex: 0,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'hard_decision_architecture',
    title: 'Cognitive Load and Interface Clarity',
    category: 'Technology',
    difficulty: DifficultyLevel.hard,
    recommendedWpm: 350,
    summary:
        'Separating intrinsic task difficulty from extraneous visual clutter.',
    content: '''
Human working memory operates under severe bandwidth constraints, typically sustaining only a handful of novel interacting elements simultaneously. In instructional design and software engineering alike, cognitive load theory distinguishes between intrinsic load—the inherent complexity of the material itself—and extraneous load, which arises solely from poor presentation.

When a reading interface packs blinking badges, competing sidebars, and dense promotional banners beside an essay, readers expend scarce executive attention filtering out irrelevant signals. That tax leaves less mental capacity for germane load, the productive effort devoted to integrating ideas into coherent mental models.

Consequently, distraction-free reading modes are not mere aesthetic minimalism; they are deliberate ergonomic interventions. By collapsing navigation bars, muting non-essential chrome, and establishing consistent typographic rhythm, an application reduces extraneous friction. The reader's finite working memory shifts cleanly toward syntactic structure, inference, and retention—the cognitive operations that actually drive comprehension at elevated speeds.
''',
    questions: [
      QuizQuestion(
        id: 'h2_q1',
        prompt: 'Which type of cognitive load arises from poor visual presentation?',
        options: [
          'Intrinsic load',
          'Extraneous load',
          'Germane load',
          'Acoustic load',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'h2_q2',
        prompt: 'What is "germane load" in this passage?',
        options: [
          'Stress caused by pop-up notifications',
          'The physical brightness of a mobile display',
          'Productive mental effort integrating ideas into mental models',
          'Inherent mathematical difficulty of an equation',
        ],
        correctIndex: 2,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'h2_q3',
        prompt: 'Why does the author call distraction-free mode an ergonomic intervention?',
        options: [
          'It frees working memory from filtering noise so it can focus on meaning',
          'It automatically increases screen resolution',
          'It replaces difficult vocabulary with simpler synonyms',
          'It eliminates the need for comprehension quizzes',
        ],
        correctIndex: 0,
        skillTag: SkillTag.density,
      ),
      QuizQuestion(
        id: 'h2_q4',
        prompt: 'How do intrinsic and extraneous load differ?',
        options: [
          'Intrinsic comes from the topic itself; extraneous comes from presentation clutter',
          'Intrinsic applies to adults; extraneous applies to children',
          'Intrinsic is measured in WPM; extraneous is measured in pixels',
          'They describe identical memory processes',
        ],
        correctIndex: 0,
        skillTag: SkillTag.memory,
      ),
    ],
  ),
  Passage(
    id: 'hard_stoic_attention',
    title: 'Deliberate Attention in an Accelerated Era',
    category: 'Philosophy',
    difficulty: DifficultyLevel.hard,
    recommendedWpm: 335,
    summary: 'Classical perspectives on selective focus meet modern digital reading habits.',
    content: '''
Long before algorithmic feeds competed for every spare second, classical philosophers worried about the scattering of attention. Seneca observed that attempting to be everywhere simultaneously leaves the mind nowhere firmly anchored; consuming fragments from countless sources without reflection produces agitation rather than wisdom.

In contemporary work, professionals face an analogous paradox. Access to information has grown essentially infinite, yet deep comprehension remains stubbornly sequential and bounded by time. Speed reading offers a tempting remedy, but speed untethered from discernment simply magnifies superficiality. Scanning ten articles rapidly without synthesizing a single claim yields less lasting value than examining two rigorously.

The disciplined reader therefore alternates between distinct gears: brisk skimming to filter relevance and map structure, deliberate high-speed traversal for familiar exposition, and unhurried analytical pause whenever evidence grows dense or contested. Mastery lies not in maintaining maximum velocity everywhere, but in matching cognitive tempo to the intellectual weight of the text.
''',
    questions: [
      QuizQuestion(
        id: 'h3_q1',
        prompt: 'Which classical philosopher warned against consuming fragments without reflection?',
        options: ['Aristotle', 'Seneca', 'Plato', 'Socrates'],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'h3_q2',
        prompt: 'What does "untethered" mean in "speed untethered from discernment"?',
        options: [
          'Strengthened',
          'Disconnected or unconstrained',
          'Measured carefully',
          'Repeated daily',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'h3_q3',
        prompt:
            'What defines reading mastery according to the final paragraph?',
        options: [
          'Always sustaining the highest possible WPM',
          'Avoiding analytical pauses completely',
          'Matching reading tempo to the intellectual weight of the text',
          'Reading exclusively classical philosophy',
        ],
        correctIndex: 2,
        skillTag: SkillTag.density,
      ),
    ],
  ),
  Passage(
    id: 'hard_circadian_architecture',
    title: 'Precision Timing in Biological Clocks',
    category: 'Science',
    difficulty: DifficultyLevel.hard,
    recommendedWpm: 345,
    summary: 'How transcription-translation feedback loops keep human cells synchronized.',
    content: '''
Nearly every cell in the human body houses a molecular timekeeper operating on an approximate twenty-four-hour oscillation. Rather than relying on a single mechanical spring, these circadian oscillators emerge from interlocking transcription-translation feedback loops. Over the course of a day, specialized clock proteins accumulate gradually inside the cell nucleus until they reach a threshold that suppresses the very genes responsible for producing them.

As those inhibitory proteins slowly degrade overnight, gene expression resumes, initiating a fresh cycle the following morning. Although each peripheral organ maintains its own local rhythm—coordinating liver metabolism, hormone release, and body temperature—a master pacemaker in the brain's suprachiasmatic nucleus keeps the orchestra aligned.

Light detected by specialized retinal cells resets that central pacemaker each dawn, preventing biological drift. Consequently, irregular late-night screen exposure blurs circadian amplitude, impairing alertness, memory consolidation, and executive precision long after the screen goes dark.
''',
    questions: [
      QuizQuestion(
        id: 'h4_q1',
        prompt: 'Where is the brain’s master circadian pacemaker located?',
        options: [
          'Cerebellar cortex',
          'Suprachiasmatic nucleus',
          'Occipital lobe',
          'Spinal thalamus',
        ],
        correctIndex: 1,
        skillTag: SkillTag.memory,
      ),
      QuizQuestion(
        id: 'h4_q2',
        prompt: 'What does "oscillation" describe in the first sentence?',
        options: [
          'A random irreversible mutation',
          'A repeating rhythmic back-and-forth cycle',
          'A permanent drop in body temperature',
          'A sudden burst of electrical noise',
        ],
        correctIndex: 1,
        skillTag: SkillTag.vocabulary,
      ),
      QuizQuestion(
        id: 'h4_q3',
        prompt: 'How does the molecular feedback loop reset itself each cycle?',
        options: [
          'Clock proteins accumulate to suppress their own genes, then degrade so expression restarts',
          'Peripheral organs stop operating entirely at dusk',
          'Light permanently halts protein synthesis in the liver',
          'Neurons replace the cell nucleus every twelve hours',
        ],
        correctIndex: 0,
        skillTag: SkillTag.density,
      ),
    ],
  ),
];
