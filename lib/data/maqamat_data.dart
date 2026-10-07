// lib/data/maqamat_data.dart
//
// The Arabic text is the original; the other languages are translations
// of it. Quran recitation itself is never translated.

class MaqamLesson {
  final String title;
  final String body;

  const MaqamLesson({
    required this.title,
    required this.body,
  });
}

/// Lessons in the app language, falling back to English.
List<MaqamLesson> maqamLessonsFor(String languageCode) =>
    _lessons[languageCode] ?? _lessons['en']!;

const Map<String, List<MaqamLesson>> _lessons = {
  'ar': [
    MaqamLesson(
      title: "ما هي المقامات الصوتية؟",
      body:
          "المقامات الصوتية هي أنماط لحنيّة تُستعمل لتنظيم ارتفاع الصوت وانخفاضه أثناء التلاوة أو الغناء، بحيث تعطي كلّ مقام إحساسًا معيّنًا في نفس السامع.\n"
          "في تلاوة القرآن، لا تُستخدم المقامات للزينة فقط، بل لمساعدة القارئ على التعبير عن معاني الآيات بخشوع ووقار، دون مبالغة أو تشبّه بأهل الغناء.\n"
          "أكثر القرّاء يتنقّلون بين عدّة مقامات داخل التلاوة الواحدة بشكل طبيعي، حتى لو لم يدرسوا أسماء هذه المقامات أو قواعدها نظريًّا.",
    ),
    MaqamLesson(
      title: "ضوابط شرعية وذوقية",
      body:
          "الأصل في تلاوة القرآن أن تُقرأ على وجه الخشوع والوقار، وألّا تؤدّي المقامات إلى إخراج الحروف عن مخارجها أو تغيير أحكام التجويد.\n"
          "ينبغي للقارئ أن يتجنّب الإيقاعات المبالغ فيها، أو التطريب الذي يُشبه الغناء الدنيوي، وأن يجعل المقام تابعًا للمعنى لا العكس.\n"
          "أفضل طريقة لتعلّم المقامات هي الاستماع لكبار القرّاء المتقنين، وتقليدهم بهدوء مع مراعاة أحكام التجويد والوقف والابتداء.",
    ),
    MaqamLesson(
      title: "مقام البيات – الجو والشعور",
      body:
          "مقام البيات يُعطي إحساسًا بالهدوء والأنس، وغالبًا ما يُستعمل في بدايات التلاوة، وفي الآيات التي تتحدّث عن الرحمة، أو الدعاء، أو مناجاة الله تعالى.\n"
          "يتميّز البيات بدرجات صوت متقاربة، وانتقالات ناعمة لا تحتاج إلى ارتفاع كبير في الطبقة، لذلك يناسب أغلب الأصوات المبتدئة.\n"
          "من نصائح التدريب على البيات أن يبدأ القارئ بقراءة مقاطع قصيرة بعد الفاتحة بصوت منخفض نسبيًّا، مع التركيز على استقرار النغمة وعدم كثرة الزخارف.",
    ),
    MaqamLesson(
      title: "مقام البيات – كيف تتدرّب عمليًّا؟",
      body:
          "اختر آيات دعاء قصيرة، واقرأها بصوت منخفض مستقر، وحاول أن تجعل كل جملة تنتهي بهبوط خفيف يترك إحساس الراحة عند السامع.\n"
          "سجّل لنفسك مقطعًا واحدًا يوميًّا في مقام البيات فقط، ثم استمع إليه ولاحِظ: هل هناك مبالغة في الارتفاع؟ هل الجملة تنتهي بهدوء؟\n"
          "جرّب أن تقرأ نفس المقطع بطبقة أعلى قليلًا ثم بطبقة أدنى، حتى تجد المنطقة التي يكون فيها صوتك أكثر ثباتًا وراحة.",
    ),
    MaqamLesson(
      title: "مقام الحجاز – الجو والشعور",
      body:
          "مقام الحجاز يعطي إحساسًا قويًّا بالخضوع والخشية، وكثيرًا ما يُستخدم في الآيات التي تتحدّث عن الآخرة، أو مشاهد العذاب، أو عظمة الله تعالى.\n"
          "يتميّز الحجاز بفواصل لحنيّة واسعة نسبيًّا، وفيه مساحات صوتيّة أعلى من البيات، لذلك يحتاج القارئ إلى دعم نفسٍ جيد وتحكّم في مخارج الحروف.\n"
          "من الأفضل استعمال الحجاز في المقاطع القصيرة التي تحتاج إلى تركيز وتأمّل، مع تجنّب المبالغة في الصعود الصوتي الذي قد يُخرج التلاوة عن حدّ الخشوع.",
    ),
    MaqamLesson(
      title: "مقام الحجاز – كيف تتدرّب عمليًّا؟",
      body:
          "اختر آيات فيها ذكر للجنة والنار، أو تعظيم لله، واقرأها بعد أن تستقر على طبقة مريحة؛ لا تبدأ من طبقة عالية مباشرة حتى لا يتعب صوتك.\n"
          "حاول أن تجعل في كل جملة صعودًا واحدًا واضحًا ثم عودةً هادئة، بدل صعود ونزول متكرر يربك الأذن.\n"
          "احرص على أن تظل مخارج الحروف واضحة عند الصعود؛ إذا شعرت أن بعض الحروف يختلّ نطقها، اخفض الطبقة درجة واحدة.",
    ),
    MaqamLesson(
      title: "مقام الصبا – الجو والشعور",
      body:
          "مقام الصبا يُشعر السامع بالحزن والخشوع العميق، وغالبًا ما يُقرأ به في الآيات التي تتناول التوبة، أو ذكر الذنوب، أو حال العصاة.\n"
          "هذا المقام حساس جدًّا؛ فالقليل منه يكفي لإيصال المعنى، أمّا الإكثار من الزخارف فيه فقد يحوّله إلى أداء عاطفي مبالغ.\n"
          "للتدرّب على الصبا، يُنصح بقراءة آيات قصيرة بصوت هادئ، مع الحفاظ على وضوح الحروف، وعدم مدّ الأصوات أكثر من اللازم بدعوى التأثّر.",
    ),
    MaqamLesson(
      title: "مقام الصبا – كيف تتدرّب عمليًّا؟",
      body:
          "اقرأ آيات التوبة أو الاستغفار بصوت منخفض، وركّز على المعنى؛ دع إحساس الحزن يأتي من تدبّرك لا من حركات مبالغ فيها للصوت.\n"
          "جرّب أن تقرأ نفس المقطع في البيات ثم في الصبا، ولاحِظ كيف تغيّر الإحساس، حتى تتكوّن عندك أذن تفرّق بين جوّ المقامين.\n"
          "اجعل تمرين الصبا قصيرًا، لأن كثرة التلاوة به قد تُتعب النفس والصوت معًا؛ استخدمه كلمسة خفيفة في مقاطع محدّدة.",
    ),
    MaqamLesson(
      title: "مقام الرست – الجو والشعور",
      body:
          "مقام الرست يُعطي إحساسًا بالثبات والقوّة المتوازنة، ويصلح لآيات الأحكام، وقصص الأنبياء، والمقاطع التي تحتاج إلى وضوح في المعنى دون تركيز على الحزن أو الفرح.\n"
          "تدرّجات الرست متوسطة، فلا هو منخفض جدًّا ولا مرتفع بشكل متعب، ولذلك يستعمله بعض القرّاء كمقام أساسي يُنقلون منه إلى غيره.\n"
          "عند التدريب على الرست، ينبغي الحفاظ على طبقة مريحة للصوت، والتركيز على ضبط المقامات القصيرة داخل الآية بدل الإطالة في الجمل اللحنية.",
    ),
    MaqamLesson(
      title: "مقام الرست – كيف تتدرّب عمليًّا؟",
      body:
          "اقرأ مقاطع من قصص الأنبياء أو آيات الأحكام بصوتك العادي كما لو كنت تقرأ بلا قصد لحن، ثم حاول أن تضيف ارتفاعًا خفيفًا في منتصف كل آية.\n"
          "ركّز على وضوح الكلمات أكثر من التركيز على اللحن، لأن جمال الرست يظهر في بساطته ووضوحه.\n"
          "استخدم الرست كمقام افتراضي في تلاوتك اليومية، ثم انقل منه إلى البيات أو الحجاز عند الحاجة مع بقاء الإحساس بالتوازن.",
    ),
    MaqamLesson(
      title: "خطوات بسيطة للتدرّب اليومي",
      body:
          "يمكن للقارئ أن يختار مقطعًا قصيرًا من القرآن، ويقرأه يوميًّا بمقام واحد فقط، مثل البيات، حتى يعتاد أذنه هذا اللون من النغم.\n"
          "بعد إتقان مقطع معيّن بمقام واحد، ينتقل إلى نفس المقطع بمقام آخر، مع مقارنة الإحساس الذي يوصله كل مقام للسامع.\n"
          "الأهم من حفظ الأسماء أن يربط القارئ بين معاني الآيات وبين الجوّ النفسي للمقام، فيجعل صوته خادمًا للمعنى، لا العكس.",
    ),
    MaqamLesson(
      title: "تنبيه مهم",
      body:
          "هذا الشرح للمقامات الصوتية يهدف إلى مساعدة الطالب على فهم جوّ التلاوة وكيفية توظيف صوته لخدمة معاني الآيات، ولا يغني عن ملازمة شيخ متقن في التجويد والقراءة.\n"
          "ميزة التدريب الصوتي العملي على المقامات ستُضاف لاحقًا في وضع خاص داخل التطبيق، بإذن الله، لذلك ننصح بقراءة هذه الدروس كتهيئة نظرية مع الالتزام بضوابط التلاوة الشرعية.",
    ),
    MaqamLesson(
      title: "وضع التدريب الصوتي",
      body:
          "وضع التدريب الصوتي على المقامات قادم قريبًا، بإذن الله.\n"
          "سيتمكّن المستخدم من سماع أمثلة لكل مقام، ثم تسجيل صوته ومقارنة أدائه بالنموذج بطريقة بسيطة وآمنة دون رفع أي ملفات إلى الإنترنت.",
    ),
  ],
  'en': [
    MaqamLesson(
      title: "What are the vocal maqamat?",
      body:
          "Maqamat are melodic modes used to shape the rise and fall of the voice in recitation or song, each giving the listener a particular feeling.\n"
          "In Qur'an recitation, maqamat are not mere ornament: they help the reciter express the meanings of the ayat with humility and dignity, without exaggeration or imitating singers.\n"
          "Most reciters move naturally between several maqamat within one recitation, even if they never studied the names or theory of these maqamat.",
    ),
    MaqamLesson(
      title: "Religious and aesthetic guidelines",
      body:
          "The Qur'an is meant to be recited with humility and reverence, and the maqamat must never pull letters away from their correct articulation or change the rules of tajweed.\n"
          "The reciter should avoid exaggerated rhythms or melodic flourishes that resemble worldly singing, and let the maqam follow the meaning — not the other way round.\n"
          "The best way to learn the maqamat is to listen to accomplished master reciters and calmly imitate them, while observing the rules of tajweed, stopping and starting.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – mood and feeling",
      body:
          "Bayati brings a sense of calm and comfort. It is often used at the start of a recitation and in ayat about mercy, supplication, or intimately calling upon Allah.\n"
          "Bayati uses closely spaced notes and smooth transitions that don't require a high pitch, so it suits most beginner voices.\n"
          "A good way to practise Bayati is to recite short passages after Al-Fatiha in a relatively low voice, focusing on a steady tone and few embellishments.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – how to practise",
      body:
          "Choose short ayat of supplication and recite them in a low, steady voice, letting each phrase end with a gentle descent that leaves a sense of calm.\n"
          "Record yourself once a day in Bayati only, then listen and notice: is the pitch too high? Does each phrase end calmly?\n"
          "Try reciting the same passage slightly higher, then slightly lower, until you find the range where your voice is most steady and comfortable.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – mood and feeling",
      body:
          "Hijaz gives a strong sense of submission and awe. It is often used in ayat about the Hereafter, scenes of punishment, or the greatness of Allah.\n"
          "Hijaz has relatively wide melodic intervals and reaches higher than Bayati, so the reciter needs good breath support and control over the articulation of letters.\n"
          "It is best used in short passages that call for focus and reflection, avoiding excessive climbs in pitch that could take the recitation beyond humility.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – how to practise",
      body:
          "Choose ayat that mention Paradise and the Fire, or the majesty of Allah, and recite them once you have settled on a comfortable pitch; don't start high, or your voice will tire.\n"
          "Give each phrase one clear rise followed by a calm return, rather than repeated ups and downs that confuse the ear.\n"
          "Keep the articulation of the letters clear as you rise; if some letters start to lose their correct sound, lower the pitch by one step.",
    ),
    MaqamLesson(
      title: "Maqam Saba – mood and feeling",
      body:
          "Saba evokes sorrow and deep humility. It is often used in ayat about repentance, remembering sins, or the state of the disobedient.\n"
          "This maqam is very delicate: a little is enough to convey the meaning, while too many embellishments can turn it into an overly emotional performance.\n"
          "To practise Saba, recite short ayat in a calm voice, keep the letters clear, and don't stretch sounds more than needed in the name of emotion.",
    ),
    MaqamLesson(
      title: "Maqam Saba – how to practise",
      body:
          "Recite ayat of repentance or seeking forgiveness in a low voice and focus on the meaning; let the sorrow come from your reflection, not from exaggerated vocal movements.\n"
          "Try reciting the same passage in Bayati and then in Saba, and notice how the feeling changes, until your ear can tell the two moods apart.\n"
          "Keep Saba practice short, as reciting in it for long can tire both the heart and the voice; use it as a light touch in specific passages.",
    ),
    MaqamLesson(
      title: "Maqam Rast – mood and feeling",
      body:
          "Rast gives a feeling of steadiness and balanced strength. It suits ayat of rulings, the stories of the prophets, and passages that need clarity of meaning rather than sorrow or joy.\n"
          "Rast moves in a middle range — neither very low nor tiringly high — so some reciters use it as a base maqam from which they move to others.\n"
          "When practising Rast, keep a comfortable pitch and focus on controlling the short melodic phrases within each ayah instead of drawing out long melodic lines.",
    ),
    MaqamLesson(
      title: "Maqam Rast – how to practise",
      body:
          "Recite passages from the stories of the prophets or ayat of rulings in your normal voice, as if reading without any melody, then try adding a slight rise in the middle of each ayah.\n"
          "Focus on the clarity of the words more than the melody, because the beauty of Rast lies in its simplicity and clarity.\n"
          "Use Rast as your default maqam in daily recitation, then move from it to Bayati or Hijaz when needed while keeping the sense of balance.",
    ),
    MaqamLesson(
      title: "Simple steps for daily practice",
      body:
          "Choose a short passage of the Qur'an and recite it daily in one maqam only, such as Bayati, until your ear grows used to that colour of melody.\n"
          "Once you have mastered a passage in one maqam, recite the same passage in another, comparing the feeling each maqam conveys to the listener.\n"
          "More important than memorizing names is linking the meanings of the ayat to the mood of the maqam, so that your voice serves the meaning, not the other way round.",
    ),
    MaqamLesson(
      title: "Important note",
      body:
          "This explanation of the vocal maqamat aims to help students understand the mood of recitation and how to use their voice to serve the meanings of the ayat. It is no substitute for learning from a qualified teacher of tajweed and recitation.\n"
          "Practical voice training for the maqamat will be added later, God willing, as a special mode in the app. Until then, read these lessons as theoretical preparation while observing the religious guidelines of recitation.",
    ),
    MaqamLesson(
      title: "Voice training mode",
      body:
          "A voice training mode for the maqamat is coming soon, God willing.\n"
          "You'll be able to hear examples of each maqam, then record your voice and compare it with the model in a simple, private way — without uploading any files to the internet.",
    ),
  ],
  'fr': [
    MaqamLesson(
      title: "Que sont les maqâmât vocaux ?",
      body:
          "Les maqâmât sont des modes mélodiques qui organisent la montée et la descente de la voix lors de la récitation ou du chant ; chacun procure à l'auditeur un sentiment particulier.\n"
          "Dans la récitation du Coran, les maqâmât ne sont pas un simple ornement : ils aident le récitant à exprimer le sens des versets avec humilité et dignité, sans exagération ni imitation des chanteurs.\n"
          "La plupart des récitants passent naturellement d'un maqâm à l'autre au cours d'une même récitation, même sans en avoir étudié les noms ni la théorie.",
    ),
    MaqamLesson(
      title: "Règles religieuses et de bon goût",
      body:
          "Le Coran se récite avec humilité et révérence ; les maqâmât ne doivent jamais déformer la prononciation des lettres ni modifier les règles du tajwîd.\n"
          "Le récitant doit éviter les rythmes exagérés et les ornements qui rappellent le chant profane, et faire en sorte que le maqâm suive le sens, et non l'inverse.\n"
          "La meilleure façon d'apprendre les maqâmât est d'écouter les grands récitants accomplis et de les imiter calmement, en respectant les règles du tajwîd, de l'arrêt et de la reprise.",
    ),
    MaqamLesson(
      title: "Maqâm Bayâtî – ambiance et sentiment",
      body:
          "Le Bayâtî apporte calme et sérénité. On l'utilise souvent au début de la récitation et dans les versets qui parlent de miséricorde, d'invocation ou de confidence avec Allah.\n"
          "Le Bayâtî procède par notes rapprochées et transitions douces qui ne demandent pas une voix aiguë ; il convient donc à la plupart des débutants.\n"
          "Pour s'exercer au Bayâtî, on peut réciter de courts passages après Al-Fâtiha d'une voix assez basse, en visant une tonalité stable et peu d'ornements.",
    ),
    MaqamLesson(
      title: "Maqâm Bayâtî – exercices pratiques",
      body:
          "Choisissez de courts versets d'invocation et récitez-les d'une voix basse et stable, en terminant chaque phrase par une légère descente qui laisse une impression de calme.\n"
          "Enregistrez-vous une fois par jour uniquement en Bayâtî, puis écoutez : la voix monte-t-elle trop ? Chaque phrase se termine-t-elle calmement ?\n"
          "Essayez de réciter le même passage un peu plus haut, puis un peu plus bas, jusqu'à trouver la zone où votre voix est la plus stable et la plus à l'aise.",
    ),
    MaqamLesson(
      title: "Maqâm Hijâz – ambiance et sentiment",
      body:
          "Le Hijâz donne un fort sentiment de soumission et de crainte révérencielle. On l'emploie souvent dans les versets sur l'au-delà, les scènes de châtiment ou la grandeur d'Allah.\n"
          "Le Hijâz comporte des intervalles assez larges et monte plus haut que le Bayâtî ; le récitant a donc besoin d'un bon souffle et d'une articulation maîtrisée.\n"
          "Il convient mieux aux passages courts qui demandent concentration et méditation, en évitant les montées excessives qui feraient sortir la récitation de l'humilité.",
    ),
    MaqamLesson(
      title: "Maqâm Hijâz – exercices pratiques",
      body:
          "Choisissez des versets évoquant le Paradis et l'Enfer, ou la majesté d'Allah, et récitez-les après vous être installé sur une hauteur confortable ; ne commencez pas trop haut pour ne pas fatiguer votre voix.\n"
          "Donnez à chaque phrase une seule montée nette suivie d'un retour calme, plutôt que des montées et descentes répétées qui troublent l'oreille.\n"
          "Gardez une articulation claire en montant ; si certaines lettres perdent leur prononciation correcte, baissez la hauteur d'un degré.",
    ),
    MaqamLesson(
      title: "Maqâm Sabâ – ambiance et sentiment",
      body:
          "Le Sabâ évoque la tristesse et une profonde humilité. On le récite souvent dans les versets sur le repentir, le rappel des péchés ou l'état des désobéissants.\n"
          "Ce maqâm est très délicat : un peu suffit pour transmettre le sens, alors que trop d'ornements peut le transformer en une interprétation excessivement émotive.\n"
          "Pour s'exercer au Sabâ, récitez de courts versets d'une voix calme, gardez les lettres claires et n'allongez pas les sons plus que nécessaire sous prétexte d'émotion.",
    ),
    MaqamLesson(
      title: "Maqâm Sabâ – exercices pratiques",
      body:
          "Récitez des versets de repentir ou de demande de pardon d'une voix basse en vous concentrant sur le sens ; que la tristesse vienne de votre méditation et non de mouvements vocaux exagérés.\n"
          "Récitez le même passage en Bayâtî puis en Sabâ et observez comment le sentiment change, jusqu'à ce que votre oreille distingue les deux ambiances.\n"
          "Gardez l'exercice du Sabâ court, car une longue récitation dans ce maqâm fatigue le cœur comme la voix ; utilisez-le comme une touche légère dans certains passages.",
    ),
    MaqamLesson(
      title: "Maqâm Rast – ambiance et sentiment",
      body:
          "Le Rast donne une impression de stabilité et de force équilibrée. Il convient aux versets de prescriptions, aux récits des prophètes et aux passages qui demandent de la clarté plutôt que de la tristesse ou de la joie.\n"
          "Le Rast évolue dans un registre moyen, ni très bas ni fatigant en hauteur ; certains récitants l'utilisent donc comme maqâm de base à partir duquel ils passent aux autres.\n"
          "En vous exerçant au Rast, gardez une hauteur confortable et concentrez-vous sur la maîtrise des courtes phrases mélodiques à l'intérieur du verset plutôt que sur de longues lignes mélodiques.",
    ),
    MaqamLesson(
      title: "Maqâm Rast – exercices pratiques",
      body:
          "Récitez des passages des récits des prophètes ou des versets de prescriptions avec votre voix habituelle, comme sans intention mélodique, puis ajoutez une légère montée au milieu de chaque verset.\n"
          "Concentrez-vous sur la clarté des mots plus que sur la mélodie, car la beauté du Rast réside dans sa simplicité et sa clarté.\n"
          "Faites du Rast votre maqâm par défaut dans la récitation quotidienne, puis passez au Bayâtî ou au Hijâz si besoin, en gardant le sentiment d'équilibre.",
    ),
    MaqamLesson(
      title: "Étapes simples pour un entraînement quotidien",
      body:
          "Choisissez un court passage du Coran et récitez-le chaque jour dans un seul maqâm, comme le Bayâtî, jusqu'à ce que votre oreille s'habitue à cette couleur mélodique.\n"
          "Une fois un passage maîtrisé dans un maqâm, récitez-le dans un autre et comparez le sentiment que chaque maqâm transmet à l'auditeur.\n"
          "Plus important que de retenir les noms : relier le sens des versets à l'ambiance du maqâm, afin que votre voix serve le sens, et non l'inverse.",
    ),
    MaqamLesson(
      title: "Remarque importante",
      body:
          "Cette présentation des maqâmât vocaux vise à aider l'étudiant à comprendre l'ambiance de la récitation et à mettre sa voix au service du sens des versets. Elle ne remplace pas l'enseignement d'un maître qualifié en tajwîd et en récitation.\n"
          "Un entraînement vocal pratique aux maqâmât sera ajouté plus tard, si Dieu le veut, dans un mode spécial de l'application. En attendant, lisez ces leçons comme une préparation théorique en respectant les règles religieuses de la récitation.",
    ),
    MaqamLesson(
      title: "Mode d'entraînement vocal",
      body:
          "Un mode d'entraînement vocal aux maqâmât arrive bientôt, si Dieu le veut.\n"
          "Vous pourrez écouter des exemples de chaque maqâm, puis enregistrer votre voix et la comparer au modèle de façon simple et privée, sans envoyer aucun fichier sur Internet.",
    ),
  ],
  'es': [
    MaqamLesson(
      title: "¿Qué son los maqamat vocales?",
      body:
          "Los maqamat son modos melódicos que organizan la subida y bajada de la voz en la recitación o el canto; cada uno transmite al oyente una sensación particular.\n"
          "En la recitación del Corán, los maqamat no son simple adorno: ayudan al recitador a expresar el sentido de las aleyas con humildad y dignidad, sin exagerar ni imitar a los cantantes.\n"
          "La mayoría de los recitadores pasan con naturalidad de un maqam a otro dentro de una misma recitación, aunque nunca hayan estudiado sus nombres ni su teoría.",
    ),
    MaqamLesson(
      title: "Normas religiosas y de buen gusto",
      body:
          "El Corán se recita con humildad y reverencia, y los maqamat nunca deben sacar las letras de su articulación correcta ni alterar las reglas del tayuid.\n"
          "El recitador debe evitar los ritmos exagerados y los adornos que se parezcan al canto mundano, y hacer que el maqam siga al sentido, no al revés.\n"
          "La mejor manera de aprender los maqamat es escuchar a los grandes recitadores y imitarlos con calma, respetando las reglas del tayuid, de la pausa y del reinicio.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – ambiente y sentimiento",
      body:
          "El Bayati transmite calma y sosiego. Se usa a menudo al comienzo de la recitación y en aleyas sobre la misericordia, la súplica o la intimidad con Allah.\n"
          "El Bayati usa notas cercanas y transiciones suaves que no exigen una voz aguda, por lo que se adapta a la mayoría de los principiantes.\n"
          "Para practicar el Bayati, recita pasajes cortos después de Al-Fátiha con una voz relativamente baja, cuidando un tono estable y pocos adornos.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – cómo practicar",
      body:
          "Elige aleyas cortas de súplica y recítalas con voz baja y estable, terminando cada frase con un descenso suave que deje sensación de calma.\n"
          "Grábate una vez al día solo en Bayati y luego escucha: ¿sube demasiado la voz? ¿Termina cada frase con calma?\n"
          "Prueba a recitar el mismo pasaje un poco más alto y luego un poco más bajo, hasta encontrar la zona donde tu voz está más estable y cómoda.",
    ),
    MaqamLesson(
      title: "Maqam Hiyaz – ambiente y sentimiento",
      body:
          "El Hiyaz transmite un fuerte sentimiento de sumisión y temor reverencial. Se usa a menudo en aleyas sobre la otra vida, escenas de castigo o la grandeza de Allah.\n"
          "El Hiyaz tiene intervalos melódicos amplios y sube más que el Bayati, por lo que el recitador necesita buen apoyo de respiración y control de la articulación.\n"
          "Conviene usarlo en pasajes cortos que piden concentración y reflexión, evitando subidas excesivas que saquen la recitación de la humildad.",
    ),
    MaqamLesson(
      title: "Maqam Hiyaz – cómo practicar",
      body:
          "Elige aleyas que mencionen el Paraíso y el Fuego, o la majestad de Allah, y recítalas tras asentarte en un tono cómodo; no empieces alto para no cansar la voz.\n"
          "Da a cada frase una sola subida clara seguida de un regreso tranquilo, en lugar de subidas y bajadas repetidas que confunden el oído.\n"
          "Mantén clara la articulación de las letras al subir; si alguna letra pierde su sonido correcto, baja el tono un grado.",
    ),
    MaqamLesson(
      title: "Maqam Saba – ambiente y sentimiento",
      body:
          "El Saba evoca tristeza y profunda humildad. Se recita a menudo en aleyas sobre el arrepentimiento, el recuerdo de los pecados o el estado de los desobedientes.\n"
          "Este maqam es muy delicado: un poco basta para transmitir el sentido, mientras que demasiados adornos pueden convertirlo en una interpretación excesivamente emotiva.\n"
          "Para practicar el Saba, recita aleyas cortas con voz tranquila, mantén las letras claras y no alargues los sonidos más de lo necesario en nombre de la emoción.",
    ),
    MaqamLesson(
      title: "Maqam Saba – cómo practicar",
      body:
          "Recita aleyas de arrepentimiento o de petición de perdón en voz baja y céntrate en el sentido; que la tristeza venga de tu reflexión y no de movimientos vocales exagerados.\n"
          "Recita el mismo pasaje en Bayati y luego en Saba, y observa cómo cambia el sentimiento, hasta que tu oído distinga ambos ambientes.\n"
          "Haz breve la práctica del Saba, porque recitar mucho en él cansa el corazón y la voz; úsalo como un toque ligero en pasajes concretos.",
    ),
    MaqamLesson(
      title: "Maqam Rast – ambiente y sentimiento",
      body:
          "El Rast transmite estabilidad y fuerza equilibrada. Se adapta a las aleyas de normas, a las historias de los profetas y a pasajes que piden claridad más que tristeza o alegría.\n"
          "El Rast se mueve en un registro medio, ni muy bajo ni cansadamente alto; por eso algunos recitadores lo usan como maqam base desde el que pasan a otros.\n"
          "Al practicar el Rast, mantén un tono cómodo y céntrate en controlar las frases melódicas cortas dentro de la aleya en lugar de alargar líneas melódicas.",
    ),
    MaqamLesson(
      title: "Maqam Rast – cómo practicar",
      body:
          "Recita pasajes de las historias de los profetas o aleyas de normas con tu voz habitual, como si leyeras sin melodía, y luego añade una ligera subida en medio de cada aleya.\n"
          "Céntrate en la claridad de las palabras más que en la melodía, porque la belleza del Rast está en su sencillez y claridad.\n"
          "Usa el Rast como maqam por defecto en tu recitación diaria y pasa de él al Bayati o al Hiyaz cuando haga falta, manteniendo la sensación de equilibrio.",
    ),
    MaqamLesson(
      title: "Pasos sencillos para la práctica diaria",
      body:
          "Elige un pasaje corto del Corán y recítalo cada día en un solo maqam, como el Bayati, hasta que tu oído se acostumbre a ese color melódico.\n"
          "Cuando domines un pasaje en un maqam, recita el mismo pasaje en otro y compara el sentimiento que cada maqam transmite al oyente.\n"
          "Más importante que memorizar nombres es unir el sentido de las aleyas con el ambiente del maqam, para que tu voz sirva al sentido y no al revés.",
    ),
    MaqamLesson(
      title: "Aviso importante",
      body:
          "Esta explicación de los maqamat vocales busca ayudar al estudiante a comprender el ambiente de la recitación y a usar su voz al servicio del sentido de las aleyas. No sustituye el aprendizaje con un maestro cualificado de tayuid y recitación.\n"
          "La práctica vocal de los maqamat se añadirá más adelante, si Dios quiere, como un modo especial en la aplicación. Mientras tanto, lee estas lecciones como preparación teórica respetando las normas religiosas de la recitación.",
    ),
    MaqamLesson(
      title: "Modo de práctica vocal",
      body:
          "Pronto llegará, si Dios quiere, un modo de práctica vocal de los maqamat.\n"
          "Podrás escuchar ejemplos de cada maqam, grabar tu voz y compararla con el modelo de forma sencilla y privada, sin subir ningún archivo a Internet.",
    ),
  ],
  'ur': [
    MaqamLesson(
      title: "صوتی مقامات کیا ہیں؟",
      body:
          "مقامات لحن کے وہ انداز ہیں جن سے تلاوت یا نغمے میں آواز کے اتار چڑھاؤ کو منظم کیا جاتا ہے، اور ہر مقام سننے والے کے دل میں ایک خاص کیفیت پیدا کرتا ہے۔\n"
          "قرآن کی تلاوت میں مقامات صرف زینت کے لیے نہیں، بلکہ قاری کو آیات کے معانی خشوع اور وقار کے ساتھ ادا کرنے میں مدد دیتے ہیں، بغیر مبالغے اور گانے والوں کی نقل کے۔\n"
          "اکثر قاری ایک ہی تلاوت میں فطری طور پر کئی مقامات کے درمیان منتقل ہوتے رہتے ہیں، چاہے انہوں نے ان مقامات کے نام یا اصول نظری طور پر نہ پڑھے ہوں۔",
    ),
    MaqamLesson(
      title: "شرعی اور ذوقی آداب",
      body:
          "قرآن کی تلاوت میں اصل یہ ہے کہ اسے خشوع اور وقار سے پڑھا جائے، اور مقامات حروف کو ان کے مخارج سے نہ نکالیں اور نہ تجوید کے احکام بدلیں۔\n"
          "قاری کو مبالغہ آمیز تال یا دنیاوی گانے جیسی طرب سے بچنا چاہیے، اور مقام کو معنی کے تابع رکھنا چاہیے، نہ کہ اس کے برعکس۔\n"
          "مقامات سیکھنے کا بہترین طریقہ ماہر بڑے قراء کو سننا اور سکون سے ان کی پیروی کرنا ہے، تجوید اور وقف و ابتدا کے احکام کا لحاظ رکھتے ہوئے۔",
    ),
    MaqamLesson(
      title: "مقامِ بیات – ماحول اور احساس",
      body:
          "مقامِ بیات سکون اور انس کا احساس دیتا ہے، اور اکثر تلاوت کے آغاز میں اور رحمت، دعا یا اللہ تعالیٰ سے مناجات والی آیات میں استعمال ہوتا ہے۔\n"
          "بیات میں سُر قریب قریب ہوتے ہیں اور منتقلی نرم ہوتی ہے جس کے لیے اونچی آواز کی ضرورت نہیں، اس لیے یہ اکثر نئے سیکھنے والوں کے لیے موزوں ہے۔\n"
          "بیات کی مشق کے لیے فاتحہ کے بعد چھوٹے حصے نسبتاً دھیمی آواز میں پڑھیں، اور سُر کے ٹھہراؤ پر توجہ دیں اور زیادہ آرائش سے بچیں۔",
    ),
    MaqamLesson(
      title: "مقامِ بیات – عملی مشق کیسے کریں؟",
      body:
          "دعا کی چھوٹی آیات چنیں اور انہیں دھیمی، مستحکم آواز میں پڑھیں، اور ہر جملے کو ہلکی سی اترائی پر ختم کریں جو سننے والے کو سکون دے۔\n"
          "روزانہ صرف بیات میں اپنا ایک حصہ ریکارڈ کریں، پھر سنیں اور غور کریں: کیا آواز ضرورت سے زیادہ اونچی ہے؟ کیا جملہ سکون سے ختم ہوتا ہے؟\n"
          "وہی حصہ تھوڑا اونچا اور پھر تھوڑا نیچا پڑھ کر دیکھیں، یہاں تک کہ وہ حد مل جائے جہاں آپ کی آواز سب سے زیادہ مستحکم اور آرام دہ ہو۔",
    ),
    MaqamLesson(
      title: "مقامِ حجاز – ماحول اور احساس",
      body:
          "مقامِ حجاز عاجزی اور خشیت کا گہرا احساس دیتا ہے، اور اکثر آخرت، عذاب کے مناظر یا اللہ تعالیٰ کی عظمت والی آیات میں استعمال ہوتا ہے۔\n"
          "حجاز میں لحن کے فاصلے نسبتاً وسیع اور آواز بیات سے اونچی ہوتی ہے، اس لیے قاری کو اچھی سانس اور حروف کے مخارج پر قابو کی ضرورت ہوتی ہے۔\n"
          "بہتر ہے کہ حجاز کو ایسے مختصر حصوں میں استعمال کیا جائے جن میں توجہ اور تدبر چاہیے، اور آواز کو اتنا نہ اٹھایا جائے کہ تلاوت خشوع سے نکل جائے۔",
    ),
    MaqamLesson(
      title: "مقامِ حجاز – عملی مشق کیسے کریں؟",
      body:
          "جنت و جہنم کے ذکر یا اللہ کی تعظیم والی آیات چنیں، اور آرام دہ سُر پر ٹھہرنے کے بعد پڑھیں؛ شروع ہی سے اونچا نہ پڑھیں تاکہ آواز نہ تھکے۔\n"
          "ہر جملے میں ایک واضح اٹھان اور پھر پُرسکون واپسی رکھیں، بار بار اوپر نیچے جانے کے بجائے جو کان کو الجھا دیتا ہے۔\n"
          "اٹھان کے وقت حروف کے مخارج واضح رکھیں؛ اگر کچھ حروف کی ادائیگی بگڑنے لگے تو سُر ایک درجہ نیچے کر لیں۔",
    ),
    MaqamLesson(
      title: "مقامِ صبا – ماحول اور احساس",
      body:
          "مقامِ صبا سننے والے کو غم اور گہرے خشوع کا احساس دلاتا ہے، اور اکثر توبہ، گناہوں کے ذکر یا نافرمانوں کے حال والی آیات میں پڑھا جاتا ہے۔\n"
          "یہ مقام بہت نازک ہے؛ تھوڑا سا ہی معنی پہنچانے کے لیے کافی ہے، جبکہ زیادہ آرائش اسے مبالغہ آمیز جذباتی ادا میں بدل سکتی ہے۔\n"
          "صبا کی مشق کے لیے چھوٹی آیات پُرسکون آواز میں پڑھیں، حروف واضح رکھیں، اور تاثر کے نام پر آوازوں کو ضرورت سے زیادہ نہ کھینچیں۔",
    ),
    MaqamLesson(
      title: "مقامِ صبا – عملی مشق کیسے کریں؟",
      body:
          "توبہ یا استغفار کی آیات دھیمی آواز میں پڑھیں اور معنی پر توجہ دیں؛ غم کا احساس آپ کے تدبر سے آئے، آواز کی مبالغہ آمیز حرکتوں سے نہیں۔\n"
          "وہی حصہ پہلے بیات میں اور پھر صبا میں پڑھیں اور دیکھیں کہ احساس کیسے بدلتا ہے، یہاں تک کہ آپ کا کان دونوں مقامات کے ماحول میں فرق کر سکے۔\n"
          "صبا کی مشق مختصر رکھیں، کیونکہ اس میں زیادہ تلاوت دل اور آواز دونوں کو تھکا سکتی ہے؛ اسے مخصوص حصوں میں ہلکے لمس کے طور پر استعمال کریں۔",
    ),
    MaqamLesson(
      title: "مقامِ رست – ماحول اور احساس",
      body:
          "مقامِ رست ثبات اور متوازن قوت کا احساس دیتا ہے، اور احکام کی آیات، انبیاء کے قصوں اور ان حصوں کے لیے موزوں ہے جن میں غم یا خوشی کے بجائے معنی کی وضاحت چاہیے۔\n"
          "رست کے درجے درمیانے ہیں، نہ بہت نیچے اور نہ تھکا دینے والے اونچے، اس لیے بعض قاری اسے بنیادی مقام بناتے ہیں جس سے دوسرے مقامات کی طرف جاتے ہیں۔\n"
          "رست کی مشق میں آواز کے لیے آرام دہ سُر رکھیں، اور لمبے لحنی جملوں کے بجائے آیت کے اندر چھوٹے لحنی ٹکڑوں کو قابو میں رکھنے پر توجہ دیں۔",
    ),
    MaqamLesson(
      title: "مقامِ رست – عملی مشق کیسے کریں؟",
      body:
          "انبیاء کے قصوں یا احکام کی آیات کے حصے اپنی عام آواز میں پڑھیں جیسے بغیر لحن کے پڑھ رہے ہوں، پھر ہر آیت کے درمیان ہلکی سی اٹھان شامل کریں۔\n"
          "لحن سے زیادہ الفاظ کی وضاحت پر توجہ دیں، کیونکہ رست کی خوبصورتی اس کی سادگی اور وضاحت میں ہے۔\n"
          "روزانہ کی تلاوت میں رست کو بنیادی مقام بنائیں، پھر ضرورت پڑنے پر توازن کا احساس برقرار رکھتے ہوئے بیات یا حجاز کی طرف جائیں۔",
    ),
    MaqamLesson(
      title: "روزانہ مشق کے آسان مراحل",
      body:
          "قرآن کا ایک مختصر حصہ چنیں اور روزانہ صرف ایک مقام میں پڑھیں، جیسے بیات، یہاں تک کہ آپ کا کان اس لحن سے مانوس ہو جائے۔\n"
          "کسی حصے کو ایک مقام میں پختہ کرنے کے بعد وہی حصہ دوسرے مقام میں پڑھیں، اور موازنہ کریں کہ ہر مقام سننے والے تک کیا احساس پہنچاتا ہے۔\n"
          "ناموں کو یاد کرنے سے زیادہ اہم یہ ہے کہ آیات کے معانی کو مقام کے ماحول سے جوڑیں، تاکہ آپ کی آواز معنی کی خادم بنے، نہ کہ اس کے برعکس۔",
    ),
    MaqamLesson(
      title: "اہم تنبیہ",
      body:
          "صوتی مقامات کی یہ وضاحت طالب علم کو تلاوت کا ماحول سمجھنے اور اپنی آواز کو آیات کے معانی کی خدمت میں لگانے میں مدد کے لیے ہے، اور یہ تجوید و قراءت کے ماہر استاد کی صحبت کا بدل نہیں۔\n"
          "مقامات پر عملی صوتی مشق کی سہولت ان شاء اللہ بعد میں ایپ کے ایک خاص موڈ میں شامل کی جائے گی، اس لیے ان اسباق کو تلاوت کے شرعی آداب کی پابندی کے ساتھ نظری تیاری کے طور پر پڑھیں۔",
    ),
    MaqamLesson(
      title: "صوتی مشق کا موڈ",
      body:
          "مقامات پر صوتی مشق کا موڈ ان شاء اللہ جلد آ رہا ہے۔\n"
          "آپ ہر مقام کی مثالیں سن سکیں گے، پھر اپنی آواز ریکارڈ کر کے نمونے سے آسان اور محفوظ طریقے سے موازنہ کر سکیں گے، انٹرنیٹ پر کوئی فائل اپ لوڈ کیے بغیر۔",
    ),
  ],
  'fa': [
    MaqamLesson(
      title: "مقام‌های آوازی چیست؟",
      body:
          "مقام‌ها الگوهای لحنی‌اند که برای تنظیم اوج و فرود صدا در تلاوت یا آواز به کار می‌روند و هر مقام حس خاصی در دل شنونده پدید می‌آورد.\n"
          "در تلاوت قرآن، مقام‌ها فقط برای زینت نیستند، بلکه به قاری کمک می‌کنند معانی آیات را با خشوع و وقار بیان کند، بی‌آنکه زیاده‌روی کند یا به اهل غنا شبیه شود.\n"
          "بیشتر قاریان در یک تلاوت به‌طور طبیعی میان چند مقام جابه‌جا می‌شوند، حتی اگر نام‌ها یا قواعد این مقام‌ها را به‌صورت نظری نخوانده باشند.",
    ),
    MaqamLesson(
      title: "ضوابط شرعی و ذوقی",
      body:
          "اصل در تلاوت قرآن این است که با خشوع و وقار خوانده شود و مقام‌ها حروف را از مخارجشان خارج نکنند یا احکام تجوید را تغییر ندهند.\n"
          "قاری باید از ریتم‌های اغراق‌آمیز و تحریرهایی که به آواز دنیوی شبیه است بپرهیزد و مقام را تابع معنا قرار دهد، نه برعکس.\n"
          "بهترین راه یادگیری مقام‌ها، گوش دادن به قاریان بزرگ و متقن و تقلید آرام از آنان است، با رعایت احکام تجوید و وقف و ابتدا.",
    ),
    MaqamLesson(
      title: "مقام بیات – فضا و حس",
      body:
          "مقام بیات حس آرامش و انس می‌دهد و معمولاً در آغاز تلاوت و در آیات رحمت، دعا یا مناجات با خداوند به کار می‌رود.\n"
          "بیات درجات صوتی نزدیک به هم و انتقال‌های نرمی دارد که به صدای بلند نیاز ندارد؛ از این رو برای بیشتر صداهای مبتدی مناسب است.\n"
          "برای تمرین بیات، قطعه‌های کوتاهی را پس از فاتحه با صدای نسبتاً آهسته بخوانید و بر ثبات لحن و پرهیز از تحریر زیاد تمرکز کنید.",
    ),
    MaqamLesson(
      title: "مقام بیات – چگونه عملاً تمرین کنیم؟",
      body:
          "آیات کوتاه دعا را انتخاب کنید و با صدای آهسته و پایدار بخوانید و بکوشید هر جمله با فرودی ملایم تمام شود که حس آرامش به شنونده بدهد.\n"
          "روزانه یک قطعه فقط در مقام بیات از خود ضبط کنید، سپس گوش دهید و دقت کنید: آیا صدا بیش از حد بالا رفته؟ آیا جمله آرام تمام می‌شود؟\n"
          "همان قطعه را کمی بالاتر و سپس کمی پایین‌تر بخوانید تا محدوده‌ای را بیابید که صدایتان در آن پایدارتر و راحت‌تر است.",
    ),
    MaqamLesson(
      title: "مقام حجاز – فضا و حس",
      body:
          "مقام حجاز حس قوی خضوع و خشیت می‌دهد و اغلب در آیات مربوط به آخرت، صحنه‌های عذاب یا عظمت خداوند به کار می‌رود.\n"
          "حجاز فواصل لحنی نسبتاً گسترده و محدوده‌ای بالاتر از بیات دارد؛ از این رو قاری به نفس خوب و تسلط بر مخارج حروف نیاز دارد.\n"
          "بهتر است حجاز در قطعه‌های کوتاهی به کار رود که تمرکز و تأمل می‌طلبند، و از اوج‌گیری افراطی که تلاوت را از خشوع بیرون می‌برد پرهیز شود.",
    ),
    MaqamLesson(
      title: "مقام حجاز – چگونه عملاً تمرین کنیم؟",
      body:
          "آیاتی را که در آن‌ها ذکر بهشت و دوزخ یا تعظیم خداوند است انتخاب کنید و پس از قرار گرفتن روی طبقه‌ای راحت بخوانید؛ از ابتدا بلند شروع نکنید تا صدایتان خسته نشود.\n"
          "بکوشید در هر جمله یک اوج روشن و سپس بازگشتی آرام باشد، به‌جای بالا و پایین رفتن‌های مکرر که گوش را آشفته می‌کند.\n"
          "هنگام اوج گرفتن، مخارج حروف را واضح نگه دارید؛ اگر احساس کردید تلفظ برخی حروف به هم می‌ریزد، طبقه را یک درجه پایین بیاورید.",
    ),
    MaqamLesson(
      title: "مقام صبا – فضا و حس",
      body:
          "مقام صبا حس اندوه و خشوع عمیق به شنونده می‌دهد و اغلب در آیات توبه، یاد گناهان یا حال گنهکاران خوانده می‌شود.\n"
          "این مقام بسیار حساس است؛ اندکی از آن برای رساندن معنا کافی است و زیاده‌روی در تحریرهایش ممکن است آن را به اجرایی احساساتی و اغراق‌آمیز تبدیل کند.\n"
          "برای تمرین صبا، آیات کوتاه را با صدای آرام بخوانید، حروف را واضح نگه دارید و به بهانهٔ تأثر، صداها را بیش از اندازه نکشید.",
    ),
    MaqamLesson(
      title: "مقام صبا – چگونه عملاً تمرین کنیم؟",
      body:
          "آیات توبه یا استغفار را با صدای آهسته بخوانید و بر معنا تمرکز کنید؛ بگذارید حس اندوه از تدبر شما بیاید، نه از حرکات اغراق‌آمیز صدا.\n"
          "همان قطعه را یک بار در بیات و سپس در صبا بخوانید و ببینید حس چگونه تغییر می‌کند تا گوشتان فضای دو مقام را از هم تشخیص دهد.\n"
          "تمرین صبا را کوتاه نگه دارید، زیرا تلاوت طولانی در آن ممکن است جان و صدا را با هم خسته کند؛ آن را چون لمسی سبک در قطعه‌های مشخص به کار ببرید.",
    ),
    MaqamLesson(
      title: "مقام رست – فضا و حس",
      body:
          "مقام رست حس ثبات و قدرتی متعادل می‌دهد و برای آیات احکام، قصه‌های پیامبران و قطعه‌هایی که به وضوح معنا بیش از اندوه یا شادی نیاز دارند مناسب است.\n"
          "درجات رست متوسط است؛ نه خیلی پایین و نه به‌طرزی خسته‌کننده بالا؛ از این رو برخی قاریان آن را مقام پایه‌ای قرار می‌دهند که از آن به مقام‌های دیگر می‌روند.\n"
          "در تمرین رست، طبقه‌ای راحت برای صدا حفظ کنید و به‌جای طولانی کردن جمله‌های لحنی، بر کنترل جمله‌های کوتاه لحنی درون آیه تمرکز کنید.",
    ),
    MaqamLesson(
      title: "مقام رست – چگونه عملاً تمرین کنیم؟",
      body:
          "قطعه‌هایی از قصه‌های پیامبران یا آیات احکام را با صدای معمولی خود بخوانید، گویی بی‌قصد لحن می‌خوانید، سپس بکوشید در میانهٔ هر آیه اوجی ملایم بیفزایید.\n"
          "بیش از لحن بر وضوح کلمات تمرکز کنید، زیرا زیبایی رست در سادگی و وضوح آن است.\n"
          "رست را مقام پیش‌فرض تلاوت روزانهٔ خود قرار دهید و در صورت نیاز با حفظ حس تعادل از آن به بیات یا حجاز بروید.",
    ),
    MaqamLesson(
      title: "گام‌های ساده برای تمرین روزانه",
      body:
          "قطعه‌ای کوتاه از قرآن انتخاب کنید و هر روز فقط در یک مقام، مانند بیات، بخوانید تا گوشتان به این رنگ لحن عادت کند.\n"
          "پس از تسلط بر یک قطعه در یک مقام، همان قطعه را در مقامی دیگر بخوانید و حسی را که هر مقام به شنونده می‌رساند مقایسه کنید.\n"
          "مهم‌تر از حفظ نام‌ها این است که معانی آیات را با فضای روحی مقام پیوند دهید تا صدایتان خادم معنا باشد، نه برعکس.",
    ),
    MaqamLesson(
      title: "تذکر مهم",
      body:
          "این توضیح دربارهٔ مقام‌های آوازی برای کمک به دانشجو در فهم فضای تلاوت و به‌کارگیری صدایش در خدمت معانی آیات است و جای همراهی با استادی متقن در تجوید و قرائت را نمی‌گیرد.\n"
          "امکان تمرین عملی صوتی مقام‌ها ان‌شاءالله بعداً در حالتی ویژه در برنامه افزوده می‌شود؛ تا آن زمان این درس‌ها را به‌عنوان آمادگی نظری و با رعایت ضوابط شرعی تلاوت بخوانید.",
    ),
    MaqamLesson(
      title: "حالت تمرین صوتی",
      body:
          "حالت تمرین صوتی مقام‌ها ان‌شاءالله به‌زودی می‌آید.\n"
          "می‌توانید نمونه‌هایی از هر مقام را بشنوید، سپس صدای خود را ضبط کنید و به روشی ساده و امن با نمونه مقایسه کنید، بی‌آنکه فایلی در اینترنت بارگذاری شود.",
    ),
  ],
  'id': [
    MaqamLesson(
      title: "Apa itu maqamat suara?",
      body:
          "Maqamat adalah pola nada yang digunakan untuk mengatur naik-turunnya suara saat membaca atau bersenandung; setiap maqam memberi perasaan tertentu kepada pendengar.\n"
          "Dalam tilawah Al-Qur'an, maqamat bukan sekadar hiasan, tetapi membantu qari mengungkapkan makna ayat dengan khusyuk dan tenang, tanpa berlebihan atau meniru para penyanyi.\n"
          "Kebanyakan qari berpindah secara alami di antara beberapa maqam dalam satu tilawah, meskipun mereka tidak pernah mempelajari nama atau teori maqam tersebut.",
    ),
    MaqamLesson(
      title: "Adab syar'i dan estetika",
      body:
          "Pada dasarnya Al-Qur'an dibaca dengan khusyuk dan penuh hormat, dan maqamat tidak boleh mengeluarkan huruf dari makhrajnya atau mengubah hukum tajwid.\n"
          "Qari hendaknya menghindari irama berlebihan atau lantunan yang menyerupai nyanyian duniawi, dan menjadikan maqam mengikuti makna, bukan sebaliknya.\n"
          "Cara terbaik belajar maqamat adalah mendengarkan para qari besar yang mutqin lalu menirunya dengan tenang, sambil menjaga hukum tajwid serta waqaf dan ibtida'.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – suasana dan rasa",
      body:
          "Maqam Bayati memberi rasa tenang dan akrab, dan sering dipakai di awal tilawah serta pada ayat tentang rahmat, doa, atau munajat kepada Allah.\n"
          "Bayati memiliki nada yang berdekatan dan perpindahan yang lembut tanpa perlu nada tinggi, sehingga cocok untuk kebanyakan pemula.\n"
          "Untuk berlatih Bayati, bacalah potongan pendek setelah Al-Fatihah dengan suara agak rendah, fokus pada kestabilan nada dan sedikit hiasan.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – cara berlatih",
      body:
          "Pilih ayat doa yang pendek dan bacalah dengan suara rendah yang stabil, akhiri setiap kalimat dengan turunan ringan yang meninggalkan rasa tenang.\n"
          "Rekam dirimu sekali sehari hanya dalam Bayati, lalu dengarkan: apakah suaramu terlalu tinggi? Apakah kalimat berakhir dengan tenang?\n"
          "Coba baca potongan yang sama sedikit lebih tinggi lalu sedikit lebih rendah, sampai kamu menemukan wilayah di mana suaramu paling stabil dan nyaman.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – suasana dan rasa",
      body:
          "Maqam Hijaz memberi rasa tunduk dan takut yang kuat, dan sering dipakai pada ayat tentang akhirat, gambaran azab, atau keagungan Allah.\n"
          "Hijaz memiliki jarak nada yang cukup lebar dan wilayah suara lebih tinggi dari Bayati, sehingga qari membutuhkan napas yang baik dan kontrol makhraj huruf.\n"
          "Sebaiknya Hijaz dipakai pada potongan pendek yang memerlukan fokus dan perenungan, dengan menghindari naik nada berlebihan yang bisa mengeluarkan tilawah dari kekhusyukan.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – cara berlatih",
      body:
          "Pilih ayat yang menyebut surga dan neraka atau pengagungan Allah, lalu baca setelah kamu mantap di nada yang nyaman; jangan langsung mulai tinggi agar suaramu tidak lelah.\n"
          "Usahakan setiap kalimat memiliki satu kenaikan yang jelas lalu kembali dengan tenang, bukan naik-turun berulang yang membingungkan telinga.\n"
          "Jaga makhraj huruf tetap jelas saat naik; jika ada huruf yang pengucapannya mulai berubah, turunkan nada satu tingkat.",
    ),
    MaqamLesson(
      title: "Maqam Shoba – suasana dan rasa",
      body:
          "Maqam Shoba membuat pendengar merasakan kesedihan dan kekhusyukan yang dalam, dan sering dibaca pada ayat tentang taubat, dosa-dosa, atau keadaan para pendosa.\n"
          "Maqam ini sangat halus; sedikit saja sudah cukup untuk menyampaikan makna, sedangkan terlalu banyak hiasan bisa mengubahnya menjadi penampilan yang terlalu emosional.\n"
          "Untuk berlatih Shoba, bacalah ayat pendek dengan suara tenang, jaga kejelasan huruf, dan jangan memanjangkan suara melebihi kebutuhan atas nama penghayatan.",
    ),
    MaqamLesson(
      title: "Maqam Shoba – cara berlatih",
      body:
          "Bacalah ayat taubat atau istighfar dengan suara rendah dan fokus pada maknanya; biarkan rasa sedih datang dari tadabburmu, bukan dari gerakan suara yang berlebihan.\n"
          "Coba baca potongan yang sama dalam Bayati lalu dalam Shoba, dan perhatikan bagaimana rasanya berubah, hingga telingamu bisa membedakan suasana kedua maqam.\n"
          "Buat latihan Shoba singkat, karena terlalu lama membaca dengannya bisa melelahkan hati dan suara; gunakan sebagai sentuhan ringan pada potongan tertentu.",
    ),
    MaqamLesson(
      title: "Maqam Rast – suasana dan rasa",
      body:
          "Maqam Rast memberi rasa mantap dan kekuatan yang seimbang, cocok untuk ayat hukum, kisah para nabi, dan potongan yang membutuhkan kejelasan makna tanpa menonjolkan sedih atau gembira.\n"
          "Tingkatan Rast berada di tengah, tidak terlalu rendah dan tidak melelahkan tingginya, sehingga sebagian qari memakainya sebagai maqam dasar untuk berpindah ke maqam lain.\n"
          "Saat berlatih Rast, jaga nada yang nyaman bagi suara dan fokus mengendalikan frasa nada pendek di dalam ayat, bukan memanjangkan kalimat nada.",
    ),
    MaqamLesson(
      title: "Maqam Rast – cara berlatih",
      body:
          "Bacalah potongan kisah para nabi atau ayat hukum dengan suara biasamu seolah tanpa maksud berlagu, lalu coba tambahkan sedikit kenaikan di tengah setiap ayat.\n"
          "Fokuslah pada kejelasan kata lebih dari lagunya, karena keindahan Rast terletak pada kesederhanaan dan kejelasannya.\n"
          "Jadikan Rast maqam bawaan dalam tilawah harianmu, lalu pindah ke Bayati atau Hijaz bila perlu sambil tetap menjaga rasa seimbang.",
    ),
    MaqamLesson(
      title: "Langkah sederhana untuk latihan harian",
      body:
          "Pilih potongan pendek dari Al-Qur'an dan baca setiap hari dengan satu maqam saja, seperti Bayati, hingga telingamu terbiasa dengan warna nada itu.\n"
          "Setelah menguasai satu potongan dengan satu maqam, baca potongan yang sama dengan maqam lain, sambil membandingkan rasa yang disampaikan tiap maqam kepada pendengar.\n"
          "Yang lebih penting dari menghafal nama adalah menghubungkan makna ayat dengan suasana maqam, agar suaramu melayani makna, bukan sebaliknya.",
    ),
    MaqamLesson(
      title: "Catatan penting",
      body:
          "Penjelasan maqamat suara ini bertujuan membantu pelajar memahami suasana tilawah dan cara menggunakan suaranya untuk melayani makna ayat; ini tidak menggantikan belajar langsung kepada guru tajwid dan qira'ah yang mutqin.\n"
          "Fitur latihan suara praktis untuk maqamat akan ditambahkan kemudian dalam mode khusus di aplikasi, insya Allah. Karena itu, bacalah pelajaran ini sebagai persiapan teori sambil tetap menjaga adab syar'i tilawah.",
    ),
    MaqamLesson(
      title: "Mode latihan suara",
      body:
          "Mode latihan suara untuk maqamat segera hadir, insya Allah.\n"
          "Kamu akan bisa mendengarkan contoh setiap maqam, lalu merekam suaramu dan membandingkannya dengan contoh secara sederhana dan aman, tanpa mengunggah file apa pun ke internet.",
    ),
  ],
  'ms': [
    MaqamLesson(
      title: "Apakah maqamat suara?",
      body:
          "Maqamat ialah corak lagu yang digunakan untuk mengatur naik turun suara ketika membaca atau berlagu; setiap maqam memberi perasaan tertentu kepada pendengar.\n"
          "Dalam tilawah al-Quran, maqamat bukan sekadar hiasan, malah membantu qari menyampaikan makna ayat dengan khusyuk dan tenang, tanpa berlebihan atau meniru penyanyi.\n"
          "Kebanyakan qari berpindah secara semula jadi antara beberapa maqam dalam satu bacaan, walaupun mereka tidak pernah mempelajari nama atau teori maqam tersebut.",
    ),
    MaqamLesson(
      title: "Garis panduan syarak dan estetika",
      body:
          "Asasnya al-Quran dibaca dengan khusyuk dan penuh hormat, dan maqamat tidak boleh mengeluarkan huruf daripada makhrajnya atau mengubah hukum tajwid.\n"
          "Qari hendaklah mengelakkan rentak berlebihan atau alunan yang menyerupai nyanyian duniawi, dan menjadikan maqam mengikut makna, bukan sebaliknya.\n"
          "Cara terbaik mempelajari maqamat ialah mendengar qari-qari besar yang mahir dan menirunya dengan tenang, sambil menjaga hukum tajwid serta waqaf dan ibtida'.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – suasana dan rasa",
      body:
          "Maqam Bayati memberi rasa tenang dan mesra, dan sering digunakan pada awal bacaan serta pada ayat tentang rahmat, doa, atau munajat kepada Allah.\n"
          "Bayati mempunyai nada yang berdekatan dan peralihan yang lembut tanpa memerlukan nada tinggi, maka ia sesuai untuk kebanyakan pemula.\n"
          "Untuk berlatih Bayati, bacalah petikan pendek selepas al-Fatihah dengan suara agak rendah, dengan tumpuan pada kestabilan nada dan kurang hiasan.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – cara berlatih",
      body:
          "Pilih ayat doa yang pendek dan bacalah dengan suara rendah yang stabil, akhiri setiap ayat dengan turunan lembut yang meninggalkan rasa tenang.\n"
          "Rakam diri anda sekali sehari dalam Bayati sahaja, kemudian dengar dan perhatikan: adakah suara terlalu tinggi? Adakah ayat berakhir dengan tenang?\n"
          "Cuba baca petikan yang sama sedikit lebih tinggi kemudian sedikit lebih rendah, sehingga anda menemui julat di mana suara anda paling stabil dan selesa.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – suasana dan rasa",
      body:
          "Maqam Hijaz memberi rasa tunduk dan gerun yang kuat, dan sering digunakan pada ayat tentang akhirat, gambaran azab, atau keagungan Allah.\n"
          "Hijaz mempunyai jarak nada yang agak luas dan julat suara lebih tinggi daripada Bayati, maka qari memerlukan sokongan nafas yang baik dan kawalan makhraj huruf.\n"
          "Sebaiknya Hijaz digunakan pada petikan pendek yang memerlukan tumpuan dan renungan, sambil mengelakkan naik nada berlebihan yang boleh mengeluarkan bacaan daripada khusyuk.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – cara berlatih",
      body:
          "Pilih ayat yang menyebut syurga dan neraka atau mengagungkan Allah, dan bacalah selepas anda stabil pada nada yang selesa; jangan terus mula tinggi supaya suara tidak letih.\n"
          "Cuba jadikan setiap ayat mempunyai satu kenaikan yang jelas diikuti kepulangan yang tenang, bukan naik turun berulang yang mengelirukan telinga.\n"
          "Pastikan makhraj huruf kekal jelas ketika naik; jika sebutan sesetengah huruf mula terganggu, turunkan nada satu tingkat.",
    ),
    MaqamLesson(
      title: "Maqam Saba – suasana dan rasa",
      body:
          "Maqam Saba membuatkan pendengar merasa sedih dan khusyuk yang mendalam, dan sering dibaca pada ayat tentang taubat, dosa, atau keadaan orang yang derhaka.\n"
          "Maqam ini sangat halus; sedikit sahaja sudah cukup untuk menyampaikan makna, manakala terlalu banyak hiasan boleh menjadikannya persembahan yang terlalu emosi.\n"
          "Untuk berlatih Saba, bacalah ayat pendek dengan suara tenang, jaga kejelasan huruf, dan jangan memanjangkan bunyi melebihi keperluan atas nama penghayatan.",
    ),
    MaqamLesson(
      title: "Maqam Saba – cara berlatih",
      body:
          "Bacalah ayat taubat atau istighfar dengan suara rendah dan tumpukan pada makna; biarkan rasa sedih datang daripada tadabbur anda, bukan daripada gerakan suara yang berlebihan.\n"
          "Cuba baca petikan yang sama dalam Bayati kemudian dalam Saba, dan perhatikan bagaimana rasanya berubah, sehingga telinga anda dapat membezakan suasana kedua-dua maqam.\n"
          "Jadikan latihan Saba ringkas, kerana terlalu lama membaca dengannya boleh meletihkan jiwa dan suara; gunakannya sebagai sentuhan ringan pada petikan tertentu.",
    ),
    MaqamLesson(
      title: "Maqam Rast – suasana dan rasa",
      body:
          "Maqam Rast memberi rasa teguh dan kekuatan yang seimbang, sesuai untuk ayat hukum, kisah para nabi, dan petikan yang memerlukan kejelasan makna tanpa menonjolkan sedih atau gembira.\n"
          "Tingkatan Rast sederhana, tidak terlalu rendah dan tidak tinggi sehingga meletihkan, maka sesetengah qari menggunakannya sebagai maqam asas untuk berpindah ke maqam lain.\n"
          "Ketika berlatih Rast, kekalkan nada yang selesa dan tumpukan pada mengawal frasa lagu yang pendek dalam ayat, bukan memanjangkan ayat lagu.",
    ),
    MaqamLesson(
      title: "Maqam Rast – cara berlatih",
      body:
          "Bacalah petikan kisah para nabi atau ayat hukum dengan suara biasa seolah-olah tanpa niat berlagu, kemudian cuba tambah sedikit kenaikan di tengah setiap ayat.\n"
          "Tumpukan pada kejelasan perkataan lebih daripada lagu, kerana keindahan Rast terletak pada kesederhanaan dan kejelasannya.\n"
          "Jadikan Rast maqam asas dalam bacaan harian anda, kemudian berpindah ke Bayati atau Hijaz apabila perlu sambil mengekalkan rasa seimbang.",
    ),
    MaqamLesson(
      title: "Langkah mudah untuk latihan harian",
      body:
          "Pilih petikan pendek daripada al-Quran dan bacalah setiap hari dengan satu maqam sahaja, seperti Bayati, sehingga telinga anda biasa dengan warna lagu itu.\n"
          "Selepas menguasai satu petikan dengan satu maqam, baca petikan yang sama dengan maqam lain, sambil membandingkan rasa yang disampaikan setiap maqam kepada pendengar.\n"
          "Lebih penting daripada menghafal nama ialah mengaitkan makna ayat dengan suasana maqam, supaya suara anda berkhidmat kepada makna, bukan sebaliknya.",
    ),
    MaqamLesson(
      title: "Peringatan penting",
      body:
          "Penerangan maqamat suara ini bertujuan membantu pelajar memahami suasana tilawah dan cara menggunakan suaranya untuk berkhidmat kepada makna ayat; ia bukan pengganti berguru dengan guru tajwid dan qiraat yang mahir.\n"
          "Ciri latihan suara praktikal untuk maqamat akan ditambah kemudian dalam mod khas aplikasi, insya-Allah. Oleh itu, bacalah pelajaran ini sebagai persediaan teori sambil mematuhi garis panduan syarak dalam tilawah.",
    ),
    MaqamLesson(
      title: "Mod latihan suara",
      body:
          "Mod latihan suara untuk maqamat akan tiba tidak lama lagi, insya-Allah.\n"
          "Anda akan dapat mendengar contoh setiap maqam, kemudian merakam suara anda dan membandingkannya dengan contoh secara mudah dan selamat, tanpa memuat naik sebarang fail ke internet.",
    ),
  ],
  'tr': [
    MaqamLesson(
      title: "Ses makamları nedir?",
      body:
          "Makamlar, okuma veya ezgi sırasında sesin yükselip alçalmasını düzenleyen ezgi kalıplarıdır; her makam dinleyende belirli bir duygu uyandırır.\n"
          "Kur'an tilavetinde makamlar yalnızca süs için değildir; okuyucunun ayetlerin anlamlarını huşu ve vakarla, abartıya kaçmadan ve şarkıcıları taklit etmeden ifade etmesine yardım eder.\n"
          "Kurraların çoğu, bu makamların adlarını veya kurallarını teorik olarak öğrenmemiş olsalar bile, tek bir tilavet içinde birkaç makam arasında doğal olarak geçiş yapar.",
    ),
    MaqamLesson(
      title: "Dinî ve estetik ölçüler",
      body:
          "Kur'an aslen huşu ve vakarla okunur; makamlar harfleri mahreçlerinden çıkarmamalı ve tecvid kurallarını değiştirmemelidir.\n"
          "Okuyucu, abartılı ritimlerden ve dünyevi şarkıya benzeyen nağmelerden kaçınmalı, makamı anlamın hizmetine vermeli, tersini değil.\n"
          "Makamları öğrenmenin en iyi yolu, usta büyük kurraları dinlemek ve tecvid ile vakf ve ibtidâ kurallarına uyarak onları sakince taklit etmektir.",
    ),
    MaqamLesson(
      title: "Beyati makamı – atmosfer ve duygu",
      body:
          "Beyati makamı huzur ve ünsiyet duygusu verir; genellikle tilavetin başında ve rahmet, dua veya Allah'a münacat ayetlerinde kullanılır.\n"
          "Beyati birbirine yakın perdeler ve yüksek ses gerektirmeyen yumuşak geçişlerle ilerler; bu yüzden yeni başlayanların çoğuna uygundur.\n"
          "Beyati çalışmak için Fatiha'dan sonra kısa bölümleri nispeten alçak bir sesle okuyun; sesin sabitliğine odaklanın ve fazla süslemeden kaçının.",
    ),
    MaqamLesson(
      title: "Beyati makamı – nasıl çalışılır?",
      body:
          "Kısa dua ayetleri seçin ve onları alçak, dengeli bir sesle okuyun; her cümleyi dinleyende huzur bırakan hafif bir inişle bitirmeye çalışın.\n"
          "Her gün yalnızca Beyati'de kendinizi bir kez kaydedin, sonra dinleyip dikkat edin: Ses gereğinden fazla mı yükseliyor? Cümle sakin mi bitiyor?\n"
          "Aynı bölümü biraz daha tiz, sonra biraz daha pes okuyarak sesinizin en dengeli ve rahat olduğu aralığı bulun.",
    ),
    MaqamLesson(
      title: "Hicaz makamı – atmosfer ve duygu",
      body:
          "Hicaz makamı güçlü bir boyun eğiş ve haşyet duygusu verir; çoğu zaman ahiret, azap sahneleri veya Allah'ın azameti ile ilgili ayetlerde kullanılır.\n"
          "Hicaz nispeten geniş ezgi aralıklarına ve Beyati'den daha yüksek ses alanlarına sahiptir; bu yüzden okuyucunun iyi nefes desteğine ve harf mahreçlerine hâkimiyete ihtiyacı vardır.\n"
          "Hicaz'ı odaklanma ve tefekkür gerektiren kısa bölümlerde kullanmak, tilaveti huşudan çıkarabilecek aşırı yükselişlerden kaçınmak en iyisidir.",
    ),
    MaqamLesson(
      title: "Hicaz makamı – nasıl çalışılır?",
      body:
          "Cennet ve cehennemden ya da Allah'ın yüceliğinden söz eden ayetleri seçin ve rahat bir perdeye yerleştikten sonra okuyun; sesiniz yorulmasın diye doğrudan yüksekten başlamayın.\n"
          "Kulağı karıştıran tekrar tekrar iniş çıkışlar yerine, her cümlede tek bir belirgin yükseliş ve ardından sakin bir dönüş olsun.\n"
          "Yükselirken harflerin mahreçlerini net tutun; bazı harflerin telaffuzunun bozulduğunu hissederseniz perdeyi bir derece düşürün.",
    ),
    MaqamLesson(
      title: "Saba makamı – atmosfer ve duygu",
      body:
          "Saba makamı dinleyende hüzün ve derin bir huşu hissi uyandırır; çoğunlukla tövbe, günahların anılması veya isyankârların hâli ile ilgili ayetlerde okunur.\n"
          "Bu makam çok hassastır; anlamı iletmek için azı yeterlidir, süslemeyi çoğaltmak ise onu aşırı duygusal bir icraya dönüştürebilir.\n"
          "Saba çalışmak için kısa ayetleri sakin bir sesle okuyun, harflerin netliğini koruyun ve duygulanma bahanesiyle sesleri gereğinden fazla uzatmayın.",
    ),
    MaqamLesson(
      title: "Saba makamı – nasıl çalışılır?",
      body:
          "Tövbe veya istiğfar ayetlerini alçak sesle okuyun ve anlama odaklanın; hüzün duygusu abartılı ses hareketlerinden değil, tefekkürünüzden gelsin.\n"
          "Aynı bölümü önce Beyati sonra Saba'da okuyun ve duygunun nasıl değiştiğine dikkat edin; ta ki kulağınız iki makamın havasını ayırt edebilsin.\n"
          "Saba çalışmasını kısa tutun, çünkü onunla uzun okumak hem gönlü hem sesi yorabilir; onu belirli bölümlerde hafif bir dokunuş olarak kullanın.",
    ),
    MaqamLesson(
      title: "Rast makamı – atmosfer ve duygu",
      body:
          "Rast makamı sağlamlık ve dengeli bir güç hissi verir; ahkâm ayetlerine, peygamber kıssalarına ve hüzün ya da sevinçten çok anlam açıklığı gerektiren bölümlere uygundur.\n"
          "Rast'ın perdeleri orta düzeydedir, ne çok pes ne de yorucu derecede tizdir; bu yüzden bazı kurralar onu diğer makamlara geçtikleri temel makam olarak kullanır.\n"
          "Rast çalışırken ses için rahat bir perde koruyun ve uzun ezgi cümleleri yerine ayet içindeki kısa ezgi parçalarını kontrol etmeye odaklanın.",
    ),
    MaqamLesson(
      title: "Rast makamı – nasıl çalışılır?",
      body:
          "Peygamber kıssalarından veya ahkâm ayetlerinden bölümleri sanki ezgi kastetmeden okuyormuş gibi normal sesinizle okuyun, sonra her ayetin ortasına hafif bir yükseliş eklemeye çalışın.\n"
          "Ezgiden çok kelimelerin netliğine odaklanın, çünkü Rast'ın güzelliği sadeliğinde ve açıklığındadır.\n"
          "Rast'ı günlük tilavetinizde varsayılan makam yapın, gerektiğinde denge hissini koruyarak ondan Beyati veya Hicaz'a geçin.",
    ),
    MaqamLesson(
      title: "Günlük çalışma için basit adımlar",
      body:
          "Kur'an'dan kısa bir bölüm seçin ve kulağınız bu ezgi rengine alışana kadar onu her gün yalnızca bir makamla, örneğin Beyati ile okuyun.\n"
          "Bir bölümü bir makamda iyice öğrendikten sonra aynı bölümü başka bir makamla okuyun ve her makamın dinleyene ilettiği duyguyu karşılaştırın.\n"
          "İsimleri ezberlemekten daha önemlisi, ayetlerin anlamlarını makamın havasıyla ilişkilendirmektir; böylece sesiniz anlama hizmet eder, tersi değil.",
    ),
    MaqamLesson(
      title: "Önemli uyarı",
      body:
          "Ses makamlarına dair bu açıklama, öğrencinin tilavetin havasını ve sesini ayetlerin anlamlarına hizmet edecek şekilde kullanmayı anlamasına yardım etmeyi amaçlar; tecvid ve kıraatte usta bir hocadan ders almanın yerini tutmaz.\n"
          "Makamlar üzerine uygulamalı ses çalışması özelliği, inşallah ileride uygulamada özel bir modda eklenecektir. O zamana kadar bu dersleri, tilavetin dinî ölçülerine bağlı kalarak teorik bir hazırlık olarak okuyun.",
    ),
    MaqamLesson(
      title: "Ses çalışma modu",
      body:
          "Makamlar için ses çalışma modu inşallah yakında geliyor.\n"
          "Her makamın örneklerini dinleyebilecek, ardından sesinizi kaydedip internete hiçbir dosya yüklemeden, basit ve güvenli bir şekilde örnekle karşılaştırabileceksiniz.",
    ),
  ],
  'ru': [
    MaqamLesson(
      title: "Что такое вокальные макамы?",
      body:
          "Макамы — это мелодические лады, которые упорядочивают повышение и понижение голоса при чтении или пении; каждый макам вызывает у слушателя особое чувство.\n"
          "В чтении Корана макамы — не просто украшение: они помогают чтецу передать смысл аятов со смирением и достоинством, без излишеств и подражания певцам.\n"
          "Большинство чтецов естественно переходят между несколькими макамами в одном чтении, даже если никогда не изучали их названия и теорию.",
    ),
    MaqamLesson(
      title: "Религиозные и эстетические правила",
      body:
          "Коран читают со смирением и благоговением, и макамы не должны искажать произношение букв или нарушать правила таджвида.\n"
          "Чтецу следует избегать чрезмерных ритмов и распевов, похожих на мирское пение, и подчинять макам смыслу, а не наоборот.\n"
          "Лучший способ изучить макамы — слушать великих искусных чтецов и спокойно подражать им, соблюдая правила таджвида, остановок и начала чтения.",
    ),
    MaqamLesson(
      title: "Макам Баяти — настроение и чувство",
      body:
          "Макам Баяти дарит спокойствие и умиротворение. Его часто используют в начале чтения и в аятах о милости, мольбе или обращении к Аллаху.\n"
          "Баяти строится на близких звуках и мягких переходах, не требующих высокого голоса, поэтому он подходит большинству начинающих.\n"
          "Для упражнения в Баяти читайте короткие отрывки после аль-Фатихи довольно низким голосом, следя за ровностью тона и избегая лишних украшений.",
    ),
    MaqamLesson(
      title: "Макам Баяти — как упражняться",
      body:
          "Выберите короткие аяты-мольбы и читайте их низким ровным голосом, завершая каждую фразу лёгким спуском, оставляющим ощущение покоя.\n"
          "Раз в день записывайте себя только в Баяти, затем слушайте и отмечайте: не слишком ли высоко звучит голос? Спокойно ли заканчивается фраза?\n"
          "Попробуйте прочитать тот же отрывок чуть выше, затем чуть ниже, пока не найдёте диапазон, где ваш голос наиболее устойчив и свободен.",
    ),
    MaqamLesson(
      title: "Макам Хиджаз — настроение и чувство",
      body:
          "Макам Хиджаз передаёт сильное чувство покорности и благоговейного страха. Его часто используют в аятах о Последней жизни, сценах наказания или величии Аллаха.\n"
          "У Хиджаза довольно широкие мелодические интервалы и более высокий диапазон, чем у Баяти, поэтому чтецу нужны хорошее дыхание и контроль над произношением букв.\n"
          "Лучше использовать Хиджаз в коротких отрывках, требующих сосредоточенности и размышления, избегая чрезмерного подъёма голоса, выводящего чтение за пределы смирения.",
    ),
    MaqamLesson(
      title: "Макам Хиджаз — как упражняться",
      body:
          "Выберите аяты о Рае и Аде или о величии Аллаха и читайте их, утвердившись на удобной высоте; не начинайте сразу высоко, чтобы не утомить голос.\n"
          "Старайтесь, чтобы в каждой фразе был один ясный подъём и спокойное возвращение, а не многократные подъёмы и спуски, сбивающие слух.\n"
          "Сохраняйте чёткость произношения букв при подъёме; если какие-то буквы начинают искажаться, опустите тон на одну ступень.",
    ),
    MaqamLesson(
      title: "Макам Саба — настроение и чувство",
      body:
          "Макам Саба вызывает у слушателя печаль и глубокое смирение. Им часто читают аяты о покаянии, упоминании грехов или положении ослушников.\n"
          "Этот макам очень тонкий: немногого достаточно, чтобы передать смысл, а избыток украшений может превратить его в чрезмерно эмоциональное исполнение.\n"
          "Для упражнения в Саба читайте короткие аяты спокойным голосом, сохраняйте чёткость букв и не растягивайте звуки сверх необходимого ради эмоций.",
    ),
    MaqamLesson(
      title: "Макам Саба — как упражняться",
      body:
          "Читайте аяты о покаянии или прошении прощения низким голосом, сосредоточившись на смысле; пусть печаль идёт от размышления, а не от преувеличенных движений голоса.\n"
          "Прочитайте один и тот же отрывок сначала в Баяти, затем в Саба и заметьте, как меняется чувство, пока ваш слух не научится различать настроение двух макамов.\n"
          "Делайте упражнения в Саба короткими, так как долгое чтение в нём утомляет и душу, и голос; используйте его как лёгкое прикосновение в отдельных отрывках.",
    ),
    MaqamLesson(
      title: "Макам Раст — настроение и чувство",
      body:
          "Макам Раст даёт ощущение устойчивости и уравновешенной силы. Он подходит для аятов о предписаниях, историй пророков и отрывков, где важна ясность смысла, а не печаль или радость.\n"
          "Раст движется в среднем диапазоне — ни слишком низко, ни утомительно высоко, — поэтому некоторые чтецы используют его как базовый макам для перехода к другим.\n"
          "Упражняясь в Расте, сохраняйте удобную высоту голоса и сосредоточьтесь на контроле коротких мелодических фраз внутри аята, а не на длинных распевах.",
    ),
    MaqamLesson(
      title: "Макам Раст — как упражняться",
      body:
          "Читайте отрывки из историй пророков или аяты о предписаниях обычным голосом, словно без намерения напева, а затем добавьте лёгкий подъём в середине каждого аята.\n"
          "Сосредоточьтесь на ясности слов больше, чем на мелодии, ведь красота Раста — в его простоте и ясности.\n"
          "Сделайте Раст основным макамом ежедневного чтения и при необходимости переходите от него к Баяти или Хиджазу, сохраняя ощущение равновесия.",
    ),
    MaqamLesson(
      title: "Простые шаги для ежедневной практики",
      body:
          "Выберите короткий отрывок Корана и читайте его каждый день только в одном макаме, например Баяти, пока слух не привыкнет к этому мелодическому оттенку.\n"
          "Освоив отрывок в одном макаме, прочитайте тот же отрывок в другом и сравните, какое чувство каждый макам передаёт слушателю.\n"
          "Важнее запоминания названий — связать смысл аятов с настроением макама, чтобы голос служил смыслу, а не наоборот.",
    ),
    MaqamLesson(
      title: "Важное примечание",
      body:
          "Это объяснение вокальных макамов призвано помочь ученику понять настроение чтения и использовать голос для передачи смысла аятов. Оно не заменяет обучения у знающего учителя таджвида и чтения.\n"
          "Практические голосовые упражнения по макамам будут добавлены позже, иншаАллах, в особом режиме приложения. А пока читайте эти уроки как теоретическую подготовку, соблюдая религиозные правила чтения.",
    ),
    MaqamLesson(
      title: "Режим голосовой практики",
      body:
          "Режим голосовой практики по макамам скоро появится, иншаАллах.\n"
          "Вы сможете прослушать примеры каждого макама, затем записать свой голос и сравнить его с образцом — просто и конфиденциально, без загрузки каких-либо файлов в интернет.",
    ),
  ],
  'bn': [
    MaqamLesson(
      title: "কণ্ঠের মাকামাত কী?",
      body:
          "মাকামাত হলো সুরের কিছু ধরন, যা তিলাওয়াত বা সুর করে পড়ার সময় কণ্ঠের ওঠানামাকে সাজায়; প্রতিটি মাকাম শ্রোতার মনে একটি বিশেষ অনুভূতি জাগায়।\n"
          "কুরআন তিলাওয়াতে মাকামাত কেবল সৌন্দর্যের জন্য নয়; এগুলো কারীকে বিনয় ও গাম্ভীর্যের সাথে আয়াতের অর্থ প্রকাশে সাহায্য করে, বাড়াবাড়ি বা গায়কদের অনুকরণ ছাড়াই।\n"
          "অধিকাংশ কারী একই তিলাওয়াতে স্বাভাবিকভাবে কয়েকটি মাকামের মধ্যে আসা-যাওয়া করেন, যদিও তারা এসব মাকামের নাম বা নিয়ম তাত্ত্বিকভাবে শেখেননি।",
    ),
    MaqamLesson(
      title: "শরয়ি ও রুচিগত নীতিমালা",
      body:
          "কুরআন মূলত বিনয় ও শ্রদ্ধার সাথে পড়া হয়; মাকামাত যেন হরফকে তার মাখরাজ থেকে সরিয়ে না দেয় বা তাজবিদের বিধান পরিবর্তন না করে।\n"
          "কারীর উচিত অতিরিক্ত ছন্দ বা দুনিয়াবি গানের মতো সুরেলা টান এড়িয়ে চলা এবং মাকামকে অর্থের অনুগামী করা, উল্টোটা নয়।\n"
          "মাকামাত শেখার সর্বোত্তম উপায় হলো দক্ষ বড় কারীদের তিলাওয়াত শোনা এবং তাজবিদ ও ওয়াকফ-ইবতিদার নিয়ম মেনে শান্তভাবে তাদের অনুসরণ করা।",
    ),
    MaqamLesson(
      title: "মাকাম বায়াতি – পরিবেশ ও অনুভূতি",
      body:
          "মাকাম বায়াতি প্রশান্তি ও অন্তরঙ্গতার অনুভূতি দেয়; সাধারণত তিলাওয়াতের শুরুতে এবং রহমত, দোয়া বা আল্লাহর কাছে মুনাজাতের আয়াতে ব্যবহৃত হয়।\n"
          "বায়াতির সুরগুলো কাছাকাছি এবং পরিবর্তনগুলো কোমল, উঁচু স্বরের প্রয়োজন হয় না; তাই এটি বেশিরভাগ নতুন শিক্ষার্থীর জন্য উপযুক্ত।\n"
          "বায়াতি অনুশীলনে সূরা ফাতিহার পর ছোট অংশগুলো তুলনামূলক নিচু স্বরে পড়ুন, সুরের স্থিরতায় মনোযোগ দিন এবং অলংকরণ কম রাখুন।",
    ),
    MaqamLesson(
      title: "মাকাম বায়াতি – কীভাবে অনুশীলন করবেন?",
      body:
          "দোয়ার ছোট আয়াত বেছে নিন এবং নিচু, স্থির স্বরে পড়ুন; প্রতিটি বাক্য হালকা নামা দিয়ে শেষ করুন যা শ্রোতার মনে প্রশান্তি রেখে যায়।\n"
          "প্রতিদিন একবার শুধু বায়াতিতে নিজের তিলাওয়াত রেকর্ড করুন, তারপর শুনে লক্ষ করুন: স্বর কি অতিরিক্ত উঁচু? বাক্য কি শান্তভাবে শেষ হচ্ছে?\n"
          "একই অংশ একটু উঁচুতে, তারপর একটু নিচুতে পড়ে দেখুন, যতক্ষণ না এমন পরিসর পান যেখানে আপনার কণ্ঠ সবচেয়ে স্থির ও স্বচ্ছন্দ।",
    ),
    MaqamLesson(
      title: "মাকাম হিজাজ – পরিবেশ ও অনুভূতি",
      body:
          "মাকাম হিজাজ বিনয় ও আল্লাহভীতির গভীর অনুভূতি দেয়; প্রায়ই আখিরাত, শাস্তির দৃশ্য বা আল্লাহর মহত্ত্ব সম্পর্কিত আয়াতে ব্যবহৃত হয়।\n"
          "হিজাজে সুরের ব্যবধান তুলনামূলক প্রশস্ত এবং পরিসর বায়াতির চেয়ে উঁচু; তাই কারীর ভালো শ্বাস নিয়ন্ত্রণ ও হরফের মাখরাজে দক্ষতা প্রয়োজন।\n"
          "হিজাজ এমন ছোট অংশে ব্যবহার করা ভালো যেখানে মনোযোগ ও চিন্তা দরকার, এবং অতিরিক্ত উঁচুতে ওঠা এড়িয়ে চলুন যা তিলাওয়াতকে বিনয়ের সীমা থেকে বের করে দিতে পারে।",
    ),
    MaqamLesson(
      title: "মাকাম হিজাজ – কীভাবে অনুশীলন করবেন?",
      body:
          "জান্নাত-জাহান্নামের উল্লেখ বা আল্লাহর মহিমা সম্পর্কিত আয়াত বেছে নিন এবং আরামদায়ক স্বরে স্থির হয়ে পড়ুন; শুরুতেই উঁচু থেকে শুরু করবেন না, যাতে কণ্ঠ ক্লান্ত না হয়।\n"
          "প্রতিটি বাক্যে একটি স্পষ্ট ওঠা ও তারপর শান্ত ফেরা রাখার চেষ্টা করুন, বারবার ওঠানামার বদলে যা কানকে বিভ্রান্ত করে।\n"
          "ওঠার সময় হরফের মাখরাজ স্পষ্ট রাখুন; কিছু হরফের উচ্চারণ বিগড়ে যাচ্ছে মনে হলে স্বর এক ধাপ নামিয়ে দিন।",
    ),
    MaqamLesson(
      title: "মাকাম সাবা – পরিবেশ ও অনুভূতি",
      body:
          "মাকাম সাবা শ্রোতার মনে দুঃখ ও গভীর বিনয়ের অনুভূতি জাগায়; প্রায়ই তাওবা, গুনাহের উল্লেখ বা অবাধ্যদের অবস্থা সম্পর্কিত আয়াতে পড়া হয়।\n"
          "এই মাকাম খুবই সূক্ষ্ম; অর্থ পৌঁছাতে অল্পই যথেষ্ট, আর অতিরিক্ত অলংকরণ একে অতিমাত্রায় আবেগপ্রবণ পরিবেশনায় পরিণত করতে পারে।\n"
          "সাবা অনুশীলনে ছোট আয়াত শান্ত স্বরে পড়ুন, হরফ স্পষ্ট রাখুন এবং আবেগের অজুহাতে প্রয়োজনের বেশি টান দেবেন না।",
    ),
    MaqamLesson(
      title: "মাকাম সাবা – কীভাবে অনুশীলন করবেন?",
      body:
          "তাওবা বা ইস্তিগফারের আয়াত নিচু স্বরে পড়ুন এবং অর্থে মনোযোগ দিন; দুঃখের অনুভূতি যেন আপনার চিন্তা থেকে আসে, কণ্ঠের অতিরঞ্জিত কারুকাজ থেকে নয়।\n"
          "একই অংশ প্রথমে বায়াতিতে, তারপর সাবায় পড়ুন এবং অনুভূতি কীভাবে বদলায় লক্ষ করুন, যতক্ষণ না আপনার কান দুই মাকামের পরিবেশ আলাদা করতে পারে।\n"
          "সাবার অনুশীলন সংক্ষিপ্ত রাখুন, কারণ দীর্ঘক্ষণ এতে পড়লে মন ও কণ্ঠ দুটোই ক্লান্ত হতে পারে; নির্দিষ্ট অংশে হালকা ছোঁয়া হিসেবে ব্যবহার করুন।",
    ),
    MaqamLesson(
      title: "মাকাম রাস্ত – পরিবেশ ও অনুভূতি",
      body:
          "মাকাম রাস্ত স্থিরতা ও ভারসাম্যপূর্ণ শক্তির অনুভূতি দেয়; বিধানের আয়াত, নবীদের কাহিনি এবং যেসব অংশে দুঃখ বা আনন্দের চেয়ে অর্থের স্পষ্টতা জরুরি সেগুলোর জন্য উপযুক্ত।\n"
          "রাস্তের সুরের ধাপ মাঝারি, খুব নিচুও নয়, ক্লান্তিকর উঁচুও নয়; তাই কিছু কারী একে মূল মাকাম হিসেবে ব্যবহার করে সেখান থেকে অন্য মাকামে যান।\n"
          "রাস্ত অনুশীলনে কণ্ঠের জন্য আরামদায়ক স্বর বজায় রাখুন এবং দীর্ঘ সুরেলা বাক্যের বদলে আয়াতের ভেতরের ছোট সুরের অংশ নিয়ন্ত্রণে মনোযোগ দিন।",
    ),
    MaqamLesson(
      title: "মাকাম রাস্ত – কীভাবে অনুশীলন করবেন?",
      body:
          "নবীদের কাহিনি বা বিধানের আয়াতের অংশ নিজের স্বাভাবিক স্বরে পড়ুন, যেন সুরের উদ্দেশ্য ছাড়াই পড়ছেন; তারপর প্রতিটি আয়াতের মাঝখানে হালকা ওঠা যোগ করার চেষ্টা করুন।\n"
          "সুরের চেয়ে শব্দের স্পষ্টতায় বেশি মনোযোগ দিন, কারণ রাস্তের সৌন্দর্য তার সরলতা ও স্পষ্টতায়।\n"
          "দৈনন্দিন তিলাওয়াতে রাস্তকে মূল মাকাম বানান, তারপর প্রয়োজনে ভারসাম্যের অনুভূতি বজায় রেখে বায়াতি বা হিজাজে যান।",
    ),
    MaqamLesson(
      title: "দৈনিক অনুশীলনের সহজ ধাপ",
      body:
          "কুরআনের একটি ছোট অংশ বেছে নিন এবং প্রতিদিন কেবল একটি মাকামে, যেমন বায়াতিতে, পড়ুন, যতক্ষণ না আপনার কান এই সুরের রঙে অভ্যস্ত হয়।\n"
          "একটি অংশ এক মাকামে আয়ত্ত করার পর একই অংশ অন্য মাকামে পড়ুন এবং প্রতিটি মাকাম শ্রোতার কাছে কী অনুভূতি পৌঁছায় তা তুলনা করুন।\n"
          "নাম মুখস্থ করার চেয়ে গুরুত্বপূর্ণ হলো আয়াতের অর্থকে মাকামের পরিবেশের সাথে যুক্ত করা, যাতে আপনার কণ্ঠ অর্থের সেবক হয়, উল্টোটা নয়।",
    ),
    MaqamLesson(
      title: "গুরুত্বপূর্ণ সতর্কতা",
      body:
          "কণ্ঠের মাকামাতের এই ব্যাখ্যা শিক্ষার্থীকে তিলাওয়াতের পরিবেশ বুঝতে এবং আয়াতের অর্থের সেবায় কণ্ঠ ব্যবহার করতে সাহায্য করার জন্য; এটি তাজবিদ ও কিরাআতে দক্ষ উস্তাদের সান্নিধ্যের বিকল্প নয়।\n"
          "মাকামাতের ব্যবহারিক কণ্ঠ অনুশীলনের সুবিধা ইনশাআল্লাহ পরে অ্যাপের একটি বিশেষ মোডে যোগ করা হবে; ততদিন এই পাঠগুলো তিলাওয়াতের শরয়ি নীতিমালা মেনে তাত্ত্বিক প্রস্তুতি হিসেবে পড়ুন।",
    ),
    MaqamLesson(
      title: "কণ্ঠ অনুশীলন মোড",
      body:
          "মাকামাতের কণ্ঠ অনুশীলন মোড ইনশাআল্লাহ শীঘ্রই আসছে।\n"
          "আপনি প্রতিটি মাকামের উদাহরণ শুনতে পারবেন, তারপর নিজের কণ্ঠ রেকর্ড করে সহজ ও নিরাপদভাবে নমুনার সাথে তুলনা করতে পারবেন, ইন্টারনেটে কোনো ফাইল আপলোড না করেই।",
    ),
  ],
  'sw': [
    MaqamLesson(
      title: "Maqamat za sauti ni nini?",
      body:
          "Maqamat ni mitindo ya sauti inayotumika kupanga kupanda na kushuka kwa sauti wakati wa kusoma au kughani; kila maqam humpa msikilizaji hisia maalum.\n"
          "Katika kusoma Qur'ani, maqamat si pambo tu, bali humsaidia msomaji kueleza maana za aya kwa unyenyekevu na heshima, bila kupita kiasi wala kuiga waimbaji.\n"
          "Wasomaji wengi huhama kwa kawaida kati ya maqamat kadhaa ndani ya usomaji mmoja, hata kama hawajawahi kujifunza majina au kanuni zake kinadharia.",
    ),
    MaqamLesson(
      title: "Miongozo ya kisheria na ya ladha",
      body:
          "Msingi ni kwamba Qur'ani isomwe kwa unyenyekevu na heshima, na maqamat zisitoe herufi kutoka makhraji zake wala kubadilisha hukumu za tajwidi.\n"
          "Msomaji anapaswa kuepuka midundo iliyopitiliza au mapambo yanayofanana na nyimbo za kidunia, na kuifanya maqam ifuate maana, si kinyume chake.\n"
          "Njia bora ya kujifunza maqamat ni kuwasikiliza wasomaji wakubwa mahiri na kuwaiga kwa utulivu, huku ukizingatia hukumu za tajwidi, kusimama na kuanza.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – hali na hisia",
      body:
          "Maqam Bayati huleta hisia ya utulivu na faraja, na mara nyingi hutumika mwanzoni mwa usomaji na katika aya za rehema, dua, au kunong'ona na Allah.\n"
          "Bayati ina noti zilizo karibu na mabadiliko laini yasiyohitaji sauti ya juu, hivyo inafaa sauti nyingi za wanaoanza.\n"
          "Ili kufanya mazoezi ya Bayati, soma vipande vifupi baada ya Al-Fatiha kwa sauti ya chini kiasi, ukizingatia uthabiti wa sauti na mapambo machache.",
    ),
    MaqamLesson(
      title: "Maqam Bayati – jinsi ya kufanya mazoezi",
      body:
          "Chagua aya fupi za dua na uzisome kwa sauti ya chini iliyotulia, ukimaliza kila sentensi kwa kushuka kidogo kunakoacha hisia ya utulivu.\n"
          "Jirekodi mara moja kwa siku kwa Bayati pekee, kisha usikilize na uangalie: je, sauti inapanda kupita kiasi? Je, sentensi inaisha kwa utulivu?\n"
          "Jaribu kusoma kipande hicho hicho juu kidogo kisha chini kidogo, mpaka upate eneo ambalo sauti yako iko thabiti na huru zaidi.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – hali na hisia",
      body:
          "Maqam Hijaz huleta hisia kali ya unyenyekevu na khofu, na mara nyingi hutumika katika aya za Akhera, matukio ya adhabu, au utukufu wa Allah.\n"
          "Hijaz ina nafasi pana kiasi kati ya noti na sauti za juu kuliko Bayati, hivyo msomaji anahitaji pumzi nzuri na udhibiti wa makhraji za herufi.\n"
          "Ni bora kutumia Hijaz katika vipande vifupi vinavyohitaji umakini na tafakari, huku ukiepuka kupandisha sauti kupita kiasi kunakoweza kuutoa usomaji katika unyenyekevu.",
    ),
    MaqamLesson(
      title: "Maqam Hijaz – jinsi ya kufanya mazoezi",
      body:
          "Chagua aya zinazotaja Pepo na Moto au utukufu wa Allah, na uzisome baada ya kutulia kwenye kiwango cha sauti kinachokufaa; usianze juu moja kwa moja ili sauti yako isichoke.\n"
          "Jaribu kila sentensi iwe na mpando mmoja ulio wazi kisha kurudi kwa utulivu, badala ya kupanda na kushuka mara kwa mara kunakochanganya sikio.\n"
          "Hakikisha makhraji za herufi zinabaki wazi unapopanda; ukihisi baadhi ya herufi zinaanza kupotoka, shusha sauti daraja moja.",
    ),
    MaqamLesson(
      title: "Maqam Saba – hali na hisia",
      body:
          "Maqam Saba humfanya msikilizaji ahisi huzuni na unyenyekevu mkubwa, na mara nyingi husomwa katika aya za toba, kukumbuka dhambi, au hali ya waasi.\n"
          "Maqam hii ni nyeti sana; kidogo chake kinatosha kufikisha maana, ilhali mapambo mengi yanaweza kuigeuza kuwa uimbaji wa hisia uliopitiliza.\n"
          "Ili kufanya mazoezi ya Saba, soma aya fupi kwa sauti tulivu, dumisha uwazi wa herufi, na usirefushe sauti kuliko inavyohitajika kwa kisingizio cha kuguswa.",
    ),
    MaqamLesson(
      title: "Maqam Saba – jinsi ya kufanya mazoezi",
      body:
          "Soma aya za toba au istighfari kwa sauti ya chini na uzingatie maana; acha hisia ya huzuni itokane na tafakari yako, si miondoko ya sauti iliyopitiliza.\n"
          "Jaribu kusoma kipande hicho hicho kwa Bayati kisha kwa Saba, na uone jinsi hisia inavyobadilika, mpaka sikio lako liweze kutofautisha hali ya maqam hizo mbili.\n"
          "Fanya mazoezi ya Saba yawe mafupi, kwa sababu kusoma kwayo kwa muda mrefu kunaweza kuchosha moyo na sauti pamoja; itumie kama mguso mwepesi katika vipande maalum.",
    ),
    MaqamLesson(
      title: "Maqam Rast – hali na hisia",
      body:
          "Maqam Rast huleta hisia ya uthabiti na nguvu iliyosawazika, na inafaa aya za hukumu, visa vya manabii, na vipande vinavyohitaji uwazi wa maana kuliko huzuni au furaha.\n"
          "Viwango vya Rast ni vya kati, si chini sana wala juu kwa kuchosha, hivyo baadhi ya wasomaji huitumia kama maqam ya msingi ambayo huhamia kutoka kwayo kwenda nyingine.\n"
          "Unapofanya mazoezi ya Rast, dumisha kiwango cha sauti kinachokufaa na uzingatie kudhibiti vifungu vifupi vya sauti ndani ya aya badala ya kurefusha sentensi za sauti.",
    ),
    MaqamLesson(
      title: "Maqam Rast – jinsi ya kufanya mazoezi",
      body:
          "Soma vipande vya visa vya manabii au aya za hukumu kwa sauti yako ya kawaida kana kwamba unasoma bila kukusudia mahadhi, kisha jaribu kuongeza mpando mdogo katikati ya kila aya.\n"
          "Zingatia uwazi wa maneno kuliko mahadhi, kwa sababu uzuri wa Rast uko katika usahili na uwazi wake.\n"
          "Tumia Rast kama maqam ya kawaida katika usomaji wako wa kila siku, kisha uhamie Bayati au Hijaz inapohitajika huku ukidumisha hisia ya usawa.",
    ),
    MaqamLesson(
      title: "Hatua rahisi za mazoezi ya kila siku",
      body:
          "Chagua kipande kifupi cha Qur'ani na ukisome kila siku kwa maqam moja tu, kama Bayati, mpaka sikio lako lizoee rangi hiyo ya mahadhi.\n"
          "Baada ya kumudu kipande kimoja kwa maqam moja, soma kipande hicho hicho kwa maqam nyingine, ukilinganisha hisia ambayo kila maqam humfikishia msikilizaji.\n"
          "Muhimu zaidi kuliko kukariri majina ni kuunganisha maana za aya na hali ya maqam, ili sauti yako itumikie maana, si kinyume chake.",
    ),
    MaqamLesson(
      title: "Tanbihi muhimu",
      body:
          "Maelezo haya ya maqamat za sauti yanalenga kumsaidia mwanafunzi kuelewa hali ya usomaji na jinsi ya kutumia sauti yake kutumikia maana za aya; hayachukui nafasi ya kusoma kwa mwalimu mahiri wa tajwidi na kiraa.\n"
          "Kipengele cha mazoezi ya sauti kwa vitendo kwa maqamat kitaongezwa baadaye katika hali maalum ndani ya programu, In shaa Allah. Kwa hiyo, soma masomo haya kama maandalizi ya kinadharia huku ukizingatia miongozo ya kisheria ya usomaji.",
    ),
    MaqamLesson(
      title: "Hali ya mazoezi ya sauti",
      body:
          "Hali ya mazoezi ya sauti kwa maqamat inakuja hivi karibuni, In shaa Allah.\n"
          "Utaweza kusikiliza mifano ya kila maqam, kisha urekodi sauti yako na kuilinganisha na kielelezo kwa njia rahisi na salama, bila kupakia faili lolote kwenye intaneti.",
    ),
  ],
};
