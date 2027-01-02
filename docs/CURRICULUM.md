# Tutee curriculum plan

The single place that says **what Tutee teaches, how a lesson is built, and what is done**.
Keep it up to date as content is written: tick boxes, add drill types, drop new ideas into the inbox at the bottom.

- **Goal:** take a complete beginner from A1 to C2. A1 to B2 comes first.
- **How people learn here:** small sets of related words and phrases, met many times in many different drills, spoken out loud from day one, and brought back in review until they stick.
- **Related files:** `docs/PLAN.md` (build plan), `assets/content/syllabus.json` (unit list the app reads), `assets/content/<level>/unit_XX.json` (lesson content).

---

## 1. Drill catalogue

Every exercise in the app is one of these types. The `id` is the name used in the content JSON (`"type": "..."`).

**Status:** `model` = the data model supports it, no screen yet · `planned` = not in code yet · `built` = working in the app.

### Meet it (first exposure)

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `wordCard` | **Word card**: French, English, Pompon says it, example sentence | First exposure | *Pourquoi* = why. *Pourquoi tu ris ?* | model |
| `soundCard` | **Sound card**: what the mouth does for one sound. Only in sound stops | First exposure | *on*, as in *bon* | built |
| `shadowing` | **Shadowing**: repeat right after Pompon, copying rhythm and melody | Pronunciation, intonation | Questions go **up** at the end | model |

### Hear and recognise

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `listenAndChoose` | **Listen and pick**: hear French, choose the meaning or the words | Listening | Hear *quand*, pick "when" | model |
| `speedRound` | **Word flash**: words flash up, tap the meaning within 3 seconds. Streak bonus for fast correct answers | Fast recall, fun | *jamais* → "never" in under 3 s | model |
| `soundAlike` | **Sound-alikes**: two words that sound the same or close; hear one, pick which. Then each can be heard again | Fine listening | *bon* vs *beau*; *qui* vs *quoi* | built |
| `dictation` | **Dictation**: hear it, type it | Listening + spelling | *Pourquoi tu ris ?* | model |
| `oddOneOut` | **Odd one out**: which word doesn't belong? | Grouping, meaning | *comment, pourquoi, toujours, où* → *toujours* | model |

### Understand meaning

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `multipleChoice` | **Multiple choice**: read a prompt, pick the answer | Recognition | "Asking a stranger's name?" | model |
| `match` | **Match pairs**: tap French ↔ English, question ↔ answer, or opposites | Recall | *Où habites-tu ?* ↔ *À Lagos.* · *jamais* ↔ *toujours* | model |
| `questionForAnswer` | **Which question?**: see the answer, pick or type the question word | Meaning in context | "___ ? — À huit heures." → *Quand* | model |

### Grammar and structure

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `ruleCard` | **Rule card**: a guess, then the rule in plain words with an example for each part. Never scored | Grammar | *tu* goes before a verb, *toi* after *avec* | built |
| `fillGap` | **Fill the gap**: type or pick the missing word | Form + meaning | *___ tu t'appelles ?* → *Comment* | model |
| `buildSentence` | **Build it**: tap word tiles into the right order | Word order | *habites / où / tu / ?* → *Où tu habites ?* | model |
| `registerSort` | **Casual to formal**: sort versions of the same sentence | Register (tu/vous, spoken/written) | *Tu habites où ?* / *Où est-ce que tu habites ?* / *Où habites-tu ?* | model |
| `fixTheMistake` | **Fix it**: spot and correct the error | Common learner mistakes | *Qui est ton nom ?* → *Quel est ton nom ?* | model |
| `transform` | **Change it**: rewrite following a rule | Grammar patterns | *Je mange de la viande.* → *Je ne mange jamais de viande.* | model |
| `translate` | **Translate**: English → French (typed or tiles) | Production | "When does the train leave?" → *Quand est-ce que le train part ?* | model |

### Speak

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `repeatAfterMe` | **Say it back**: hear the phrase, record yourself, get word-by-word feedback | Pronunciation | *Enchanté* | model |
| `sayIt` | **Say it in French**: see English, say the French | Spoken recall | "Where do you live?" → *Où tu habites ?* | model |
| `intonation` | **Make it a question**: same words, rising voice | Intonation | *Tu parles français.* → *Tu parles français ?* | model |
| `answerPompon` | **Answer Pompon**: he asks, you answer out loud | Spontaneous speaking | *Pourquoi tu apprends le français ?* → *Parce que…* | model |
| `interviewPompon` | **Interview Pompon**: ask him N questions using given words | Asking questions | 5 questions, 5 different question words | model |

### Games and real life

| id | Drill | What it trains | Example | Status |
|---|---|---|---|---|
| `chatFill` | **Text chat**: a WhatsApp-style thread with gaps | Reading, informal French | *Salut ! Tu arrives ___ ?* → *quand* | model |
| `guessGame` | **Guess what Pompon is thinking of**: ask questions until you guess | Free questioning | *C'est quoi ? Où est-ce qu'on le trouve ?* | model |
| `detective` | **Mini mystery**: question suspects to solve a small case | Questions in a story | Who stole Pompon's croissant? *qui, où, quand, pourquoi* | model |
| `roleplay` | **Role-play**: live voice scene with Pompon at the end of a unit | Real conversation | At the café, meeting someone at a party | model |

**Adding a drill type:** add a row here, add a constructor for it in `lib/data/models/exercise.dart`, run `dart run build_runner build`, then build its screen. The constructor name must match the `id`.

---

## 2. Lesson structure

A lesson is **12–15 minutes** and **30–60 exercises**. It teaches **6–10 new items** (words, phrases or one grammar point) and always mixes in older ones.

| Phase | Share | What happens | Typical drills |
|---|---|---|---|
| 1. Warm-up | ~10% | 3–5 items from earlier lessons that are due for review | `speedRound`, `listenAndChoose`, `match` |
| 2. Meet | ~15% | New items, each heard and seen with an example | `wordCard`, `shadowing` |
| 3. Recognise | ~20% | Pick and match before producing | `listenAndChoose`, `multipleChoice`, `match`, `soundAlike`, `oddOneOut` |
| 4. Use | ~25% | Produce in context | `fillGap`, `buildSentence`, `questionForAnswer`, `fixTheMistake`, `transform`, `translate` |
| 5. Speak | ~20% | Say it out loud | `repeatAfterMe`, `sayIt`, `intonation`, `answerPompon` |
| 6. Wrap-up | ~10% | Quick mixed check, then summary: new words, minutes spoken | `speedRound`, `dictation` |

**Rules**
- Every new item appears **at least 5 times** in the lesson, in at least **3 different drill types**.
- Recognise before produce: pick it before you have to type or say it.
- Never more than 3 of the same drill type in a row.
- `test/lesson_rules_test.dart` checks these rules for every lesson of the units in its list. Add a unit once it is written.
- `phaseSizes` in the lesson file says how many exercises each of the six phases has. The progress bar uses it.
- **A review lesson has no `items`.** It has six parts too, one per topic, and brings back every item of its unit.
- Only use drills that have a screen. The test fails on one that doesn't.
- `dictation` can't tell words apart that sound the same: *enchanté / enchantée*, *amis / amies*. Dictate something else.
- The first lesson has nothing to review yet, so its warm-up is easy guesses.
- **`topic` on a lesson** says what its words are about, in a word or two: "Greetings". Lessons can share one, as both number lessons do. It becomes a choice in Practice.
- **`verb` on an item** is the verb as in the dictionary: *être* for "Je suis". Every item that is a form of a verb, or is built around one, has it. Practising verbs uses only those.
- Everything taught becomes a review card when the lesson is done.
- Mistakes come back later in the same lesson, and again in review.
- A missing accent when typing counts as right, with a nudge. When tapping, accents count.

---

## 3. Unit structure

A unit is about **5 lessons + a role-play + a check**, roughly 1–1.5 hours of study.

| Part | What it is |
|---|---|
| Lessons 1–3 | New content: vocabulary, phrases, one grammar point per lesson at most |
| Lesson 4 | Mix and speak: everything from the unit combined, heavy on speaking |
| Lesson 5 | Review and games: `chatFill`, `guessGame`, `detective`, plus due review cards |
| Role-play | Live scene with Pompon using only what the unit taught |
| Unit check | ~15 mixed questions; pass to unlock the next unit, otherwise targeted practice |

### Grammar review

Grammar is taught inside the topic units. A review lesson starts with the unit's one grammar point, so it is also seen on its own: a guess, a `ruleCard`, then 4 drills that can show the rule again. Done for A1 to B1.

- Rules are in plain words, not grammar terms, and short enough to read on a phone.
- Every rule example is a line that already has a recording.
- The drills use only words taught by then.

| Unit | Grammar point |
|---|---|
| A1 1 | Tu or toi? |
| A1 2 | Être or avoir? |
| A1 3 | Man or woman? |
| A1 4 | Il est or c'est? |
| A1 5 | Saying what you will do |
| A1 6 | Verbs in -er, and saying “not” |
| A1 7 | A, the or some? |
| A1 8 | Where the describing word goes |
| A1 9 | Three ways to ask |
| A1 10 | Savoir or pouvoir? |
| A2 1 | Saying what you did |
| A2 2 | Which verbs take être? |
| A2 3 | The little word before the verb |
| A2 4 | Au, à la or aux? |
| A2 5 | Pendant or depuis? |
| A2 6 | Comparing |
| A2 7 | How things used to be |
| A2 8 | Le, la, les or lui? |
| A2 9 | What will happen |
| A2 10 | Giving advice |
| B1 1 | The scene or the event? |
| B1 2 | Giving a reason |
| B1 3 | Passing on what someone said |
| B1 4 | When “que” changes the verb |
| B1 5 | Saying how |
| B1 6 | Three kinds of “if” |
| B1 7 | Before and after |
| B1 8 | Going to and coming from |
| B1 9 | Qui, que, où or dont? |
| B1 10 | In spite of it |

At the end of each level: a **practice exam** in the style of DELF/DALF and a **checkpoint talk** with Pompon.

---

## 4. Levels and units

Tick boxes as content is finished. "Lessons written" counts lessons that follow the structure above.

### A1: Get by in simple everyday situations

About 60-100 guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| a1-u01 | Bonjour! | Greetings, names, être | [x] | 5 of 5, waiting for a French check. Lesson 5 still needs its games: `chatFill`, `guessGame`, `detective` | [ ] | [ ] |
| a1-u02 | Alphabet & numbers | Spelling, numbers 0-20, *avoir* and ages | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u03 | Countries & jobs | Nationalities, first -er verbs, *un / une* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u04 | Family & people | *mon / ma / mes*, adjectives, *aimer* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u05 | Time & dates | Numbers to 100, days, telling time, *je vais* + verb | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u06 | Daily routine | Everyday verbs, *ne… pas* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u07 | At the café | Articles, ordering politely, *avoir faim* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u08 | Shopping | Prices, *pouvoir*, *trop cher* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u09 | Home & town | *il y a*, directions, *in / on / under* | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u10 | Hobbies & plans | *faire du sport*, everything together | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a1-u11 | DELF A1 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each unit.** Verbs, adjectives and set phrases are what lets a beginner make sentences of their own, so every unit teaches some, early. Keep to this order when writing a unit: later ones count on it.

| Unit | Verbs | Tools and phrases | Adjectives |
|---|---|---|---|
| 1 | *être* | *Je m'appelle…*, *Je suis de…* | *fatigué, désolé* |
| 2 | *avoir, compter, répéter* | *J'ai vingt ans*, *J'ai une question*, *Comment ça s'écrit ?* | *facile, difficile, prêt* |
| 3 | *parler, habiter, travailler* | *un / une*, the endings of -er verbs with *je, tu, il* | nationalities |
| 4 | *aimer, chercher, regarder* | *mon / ma / mes, ton / ta / tes*, adjective agreement | *grand, petit, jeune* |
| 5 | *aller, commencer, arriver* | *je vais* + verb, to talk about plans | *prochain, dernier* |
| 6 | *faire, manger, écouter* | *ne… pas*, all six forms of -er verbs | *libre, occupé* |
| 7 | *vouloir, prendre, boire* | *je voudrais*, *avoir faim*, *avoir soif* | *chaud, froid, bon* |
| 8 | *pouvoir, acheter, payer* | *Ça coûte combien ?*, *trop cher* | *cher, nouveau* |
| 9 | *devoir, tourner, trouver* | *il y a*, *dans, sur, sous* | *beau, calme, vieux* |
| 10 | *jouer, savoir, sortir* | *faire du sport*, a mix of everything | *content, drôle* |

- **Adjectives before the noun:** not only *grand* and *petit*. *Bon, beau, jeune, vieux, nouveau* go there too.
- **Rhythm:** French pushes lightly on the last syllable of a group of words. Notes and sound guides say so from the start.
- **r and u:** taught with the alphabet in Unit 2, then practised in every speaking drill that has one.

### A2: Handle routine tasks, talk about past and future

About 160-200 guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| a2-u01 | Last weekend | Passé composé with avoir | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u02 | Trips | Passé composé with être | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u03 | Daily habits | Reflexive verbs | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u04 | Body & health | At the doctor | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u05 | Travel & bookings | Transport, hotels | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u06 | Weather | Seasons, comparisons | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u07 | Childhood | Imparfait introduction | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u08 | Clothes | le/la/lui pronouns | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u09 | Invitations | Futur simple | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u10 | Work & study | il faut, giving advice | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| a2-u11 | DELF A2 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each A2 unit.** As in A1, later units count on this order. A2 looks back first, then ahead, because the past is what learners need most.

| Unit | Verbs | Tools and phrases | Words around it |
|---|---|---|---|
| 1 | *manger, regarder, finir, voir, faire, prendre* in the past | *j'ai* + past form, *je n'ai pas…*, *il y a deux jours* | *hier, samedi dernier, génial, ennuyeux* |
| 2 | *aller, partir, arriver, rester, venir* in the past | *je suis allé(e)*, *pendant*, when to use être or avoir | *avion, valise, plage, hôtel* |
| 3 | *se lever, se coucher, se dépêcher, se reposer* | *je me, tu te, il se*, *d'habitude*, *je me suis levé(e)* | *tôt, tard, pressé* |
| 4 | *avoir mal, se sentir, tomber, tousser* | *j'ai mal à la tête*, giving orders, *depuis* | the body, *malade, une ordonnance* |
| 5 | *réserver, changer, perdre, attendre* | *je voudrais réserver*, *est-ce qu'il est possible de…* | *aller-retour, quai, complet, en retard* |
| 6 | *pleuvoir, neiger, il fait* | *plus… que, moins… que, aussi… que, le plus* | seasons, *meilleur* |
| 7 | *être, avoir, jouer, habiter* in the imparfait | *quand j'étais petit*, *avant… maintenant* | school, games, *timide, sage* |
| 8 | *porter, mettre, essayer, aller à quelqu'un* | *le, la, les, lui, leur* in front of the verb | clothes, sizes, *long, court, joli* |
| 9 | *être, avoir, aller, faire, voir* in the future | *si* + present, then future, *quand* + future | *invitation, apporter, fêter* |
| 10 | *falloir, devoir, réussir, conseiller* | *il faut*, *tu devrais*, *ne… plus*, *ne… rien* | studies, *un stage, un collègue, un conseil* |

### B1: Hold real conversations and give opinions

About 350-400 guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| b1-u01 | Telling stories | Passé composé vs imparfait | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u02 | Opinions | Agreeing, disagreeing, justifying | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u03 | Media & news | Understanding the news | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u04 | Feelings | Subjunctive introduction | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u05 | Environment | Cities and the planet | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u06 | What if | Conditional, si + imparfait | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u07 | Job interview | CV and interviews | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u08 | Francophone world | Culture across French-speaking countries | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u09 | Linking ideas | qui/que/dont, y, en | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u10 | Complaints | Formal emails | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b1-u11 | DELF B1 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each B1 unit.** Later units count on this order. B1 moves from single sentences to linked ones: telling, explaining, arguing.

| Unit | Verbs | Tools and phrases | Words around it |
|---|---|---|---|
| 1 | *se passer, décider, courir, se rendre compte* | *imparfait* for the scene, *passé composé* for the event, *pendant que*, *être en train de*, *venir de* | *soudain, la peur, un voleur, un accident* |
| 2 | *croire, trouver que, convaincre, douter* | *je suis d'accord*, *avoir raison*, *puisque, donc, d'un côté* | *un avis, évident, vrai, faux* |
| 3 | *annoncer, vérifier, partager, publier* | *il dit que*, *il demande si*, *il paraît que* | *une info, un article, une source, fiable* |
| 4 | *vouloir que, avoir peur que, regretter* | the subjunctive: *il faut que tu sois*, *je suis content que* | *déçu, inquiet, fier, jaloux* |
| 5 | *protéger, polluer, trier, gaspiller, réduire* | *en triant*, *de plus en plus*, *la plupart* | *la planète, les déchets, propre, durable* |
| 6 | *être, avoir, faire, pouvoir* in the conditional | *si j'étais…, je…*, *à ta place*, *au cas où* | dreams, choices, *le hasard* |
| 7 | *postuler, embaucher, gérer, s'adapter* | *avant de*, *après avoir*, *être capable de* | *un poste, une qualité, un défaut* |
| 8 | *découvrir, accueillir, appartenir, mélanger* | *en, au, aux* with countries, *chacun*, *partout* | *une langue, une coutume, une recette* |
| 9 | *se servir de, s'habituer à, avoir besoin de* | *qui, que, où, dont*, *y*, *en*, *ce qui, ce que*, *celui* | everyday things to describe |
| 10 | *se plaindre, rembourser, exiger, livrer* | *je vous écris pour*, *cependant*, *malgré*, how to open and close a formal email | *une facture, une commande, une pièce jointe* |

### B2: Work, study and debate in French

About 560-650 guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| b2-u01 | Debating | Full subjunctive | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u02 | Society | Current issues | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u03 | Reported speech | Plus-que-parfait | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u04 | Science & tech | Technology vocabulary | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u05 | Economy & work | The working world | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u06 | Formal style | Passive voice, nominalisation | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u07 | Education | Education systems | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u08 | Reviews | Film, books and art | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u09 | Regrets | Conditionnel passé | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u10 | Essays & talks | Essay and oral presentation | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| b2-u11 | DELF B2 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each B2 unit.** Later units count on this order. B2 is about arguing: a point, its limits, and what others say.

| Unit | Verbs | Tools and phrases | Words around it |
|---|---|---|---|
| 1 | *soutenir, admettre, nuancer, contredire* | the subjunctive after doubt and condition: *bien que, à condition que, à moins que, je ne pense pas que* | *un argument, un enjeu, un point commun* |
| 2 | *lutter, dénoncer, voter, manifester* | *faute de*, *d'autant plus que*, *tandis que* | *l'égalité, la pauvreté, le logement, un droit* |
| 3 | *avouer, nier, reprocher, prétendre* | the *plus-que-parfait*; *il a dit qu'il viendrait*; *la veille*, *ce jour-là* | quarrels, secrets, witnesses |
| 4 | *concevoir, tester, prouver, mettre au point* | *lequel, auquel*; *j'aurai fini*; *si bien que* | *un chercheur, une découverte, les données* |
| 5 | *investir, licencier, rapporter* | *par rapport à*, *en hausse*, fractions, *avoir beau* | *la croissance, une grève, un impôt, une dette* |
| 6 | *mettre en place, constater, procéder à* | the passive; nouns instead of verbs; *lors de, en raison de, toutefois* | *une mesure, un rapport, une décision* |
| 7 | *enseigner, redoubler, encourager, échouer* | *quel que soit*, *n'importe qui*, *plus…, plus…* | *un élève, l'autorité, une matière* |
| 8 | *décevoir, bouleverser, se dérouler, souligner* | *le plus beau film que j'aie vu*; *ce qui m'a frappé*; *ayant* | *une intrigue, un personnage, un chef-d'œuvre* |
| 9 | *regretter, rater, s'en vouloir* | the *conditionnel passé*: *j'aurais dû*, *si j'avais su* | what might have been |
| 10 | *aborder, illustrer, démontrer, conclure* | *dans un premier temps, d'une part, or, en somme* | the plan of an essay and of a talk |

### C1: Speak fluently with nuance, in academic and work settings

About 700-800 guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| c1-u01 | Register | Formal and familiar French | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u02 | Idioms | Expressions | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u03 | Academic reading | Summaries | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u04 | Abstract topics | Ethics and ideas | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u05 | Nuance | Advanced connectors | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u06 | Native speed | Radio and podcasts | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u07 | Speeches & meetings | Formal speaking | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u08 | Long writing | Argumentative texts | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c1-u09 | DALF C1 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each C1 unit.** Later units count on this order. C1 is about choosing the right words for the person, the place and the shade of meaning.

| Unit | Verbs | Tools and phrases | Words around it |
|---|---|---|---|
| 1 | *bosser, piger, se marrer, solliciter* | *t'inquiète*, dropped *ne*, *verlan*; *auriez-vous l'obligeance de*, *je vous saurais gré de* | the same thing said three ways |
| 2 | *poser un lapin, avoir le cafard, couper les cheveux en quatre* | fixed phrases with animals, food, the body and money | when an idiom fits, and when it doesn't |
| 3 | *mettre en évidence, étayer, réfuter, synthétiser* | *selon l'auteur*, *il en ressort que*, *à l'inverse* | *une thèse, un ouvrage, un échantillon, un biais* |
| 4 | *éprouver, incarner un idéal, transgresser, relever de* | *en soi*, *au détriment de*, *dans quelle mesure* | *la conscience, la dignité, le bien et le mal* |
| 5 | *concéder, en convenir, sous-entendre* | *quoique, quand bien même, étant donné que, si tant est que, ne serait-ce que, de sorte que* | degrees of certainty |
| 6 | *diffuser, décrocher, zapper* | *du coup, en gros, genre, carrément*; swallowed sounds: *chais pas, t'as, y a* | *un auditeur, une chronique, un reportage* |
| 7 | *convoquer, trancher, déléguer, rendre hommage* | *je cède la parole à*, *permettez-moi de*, *à l'unanimité* | *l'ordre du jour, un compte rendu, un vœu* |
| 8 | *plaider, déplorer, inciter, remédier à* | *force est de constater*, *n'en déplaise à*, *il n'en demeure pas moins que* | *une lettre ouverte, une tribune, un paragraphe* |

### C2: Near-native precision

About varies guided hours in total to reach this level.

| Unit | Title | Main focus | Outline | Lessons written | Audio | Tested |
|---|---|---|---|---|---|---|
| c2-u01 | Literary French | Passé simple | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u02 | Style & rhetoric | Rhetorical devices | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u03 | Accents | Regional and African French | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u04 | Specialised fields | Law, medicine, tech | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u05 | Humour | Wordplay and cultural references | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u06 | Near-native writing | Precision and style | [x] | 5 of 5, waiting for a French check. Lesson 5 is a review without games | [ ] | [ ] |
| c2-u07 | DALF C2 practice exam | Mock exam + final role-play | [x] | 0 | [ ] | [ ] |

**The verbs and sentence tools of each C2 unit.** C2 is about reading and hearing everything, and sounding like yourself in French.

| Unit | Verbs | Tools and phrases | Words around it |
|---|---|---|---|
| 1 | *il fut, il eut, il fit, il vint*, to read and not to say | the *passé simple*, *fût-ce*, *ne… point* | how a novel or a tale is told |
| 2 | *évoquer, suggérer, filer une métaphore* | irony, understatement, repetition, a question that wants no answer | *une litote, un euphémisme, une hyperbole* |
| 3 | *magasiner, jaser, s'enjailler* | *septante, nonante*, *à tantôt* | words from Quebec, Belgium, Switzerland, the south of France, West and Central Africa |
| 4 | *plaider coupable, diagnostiquer, prescrire, déployer* | *en vertu de*, *sous réserve de* | law, medicine, technology |
| 5 | *se moquer, taquiner, charrier* | *au second degré*, *pince-sans-rire* | puns, famous lines, what everyone in France has read or seen |
| 6 | *peaufiner, élaguer, étoffer* | the exact word instead of *faire, dire, chose, il y a* | rhythm, tone, a voice of your own |

---

## 5. Side tracks

These run alongside the units and feed the review deck.

| Track | Levels | Size | Format | Status |
|---|---|---|---|---|
| **Top 1,000 words** | A1–B1 | 1,000 words in 20 packs of 50 | ~10 new words a day, `speedRound` + `match` + `listenAndChoose`, then review | planned |
| **Question words** | A1 | ~12 items: *comment, pourquoi, qui, où, que/quoi/qu'est-ce que, quand, quel(le)(s), combien*, plus *jamais, toujours* | One mini-lesson, then woven into A1 units | planned |
| **Slang and informal French** | A2–B2 | ~150 expressions | Each card: slang, meaning, formal version, when it's OK to use | planned |
| **Themed word packs** | A1–B2 | ~30 words each | Food, travel, work, tech, emotions, body and health, money | planned |
| **False friends** | A2–B1 | ~40 pairs | *librairie* = bookshop, *actuellement* = currently | planned |
| **Pronunciation** | A1–A2 | ~10 short lessons | French "r", nasal vowels, silent letters, liaison, question intonation | 10 stops written: nasal *on* and *in*, and eight below. Nasal stops 3 to 5 are on hold |
| **Conversation fillers** | A2–B1 | ~25 items | *euh, bon, du coup, en fait, bref, genre* | planned |
| **Texting and registers** | A2–B1 | ~30 items | *mdr, slt, stp, jsp*; tu vs vous; formal emails | planned |
| **French around the world** | B1–C2 | ~8 lessons | France, Canada, West and Central Africa: accents and local words | planned |
| **Exam prep (DELF/DALF)** | A1–C1 | One mock per level | Listening, reading, writing, speaking, timed | planned |

### Nasal vowels: five sound stops

> **Stops 1 and 2 are written.** They have no recordings yet, and a French speaker must check every pair. Stops 3 to 5, the warm-up drills and the new way to write the sounds are on hold until Oyindamola says yes to them.

**The problem.** *Bon* is not "bonn", and it is not *beau*. An English speaker tends to hear and say a vowel plus an n. Before the stops, Units 1 and 2 only mentioned the nose in a few word notes.

**The idea.** A **sound stop** is a short lesson on one sound: about 5 minutes and 15-20 drills (`"kind": "sound"`, id `a1-u01-s1`). It sits on the unit page between two normal lessons, one per unit from Unit 1 to Unit 5, and uses words the learner just met.

| Stop | Where | Sound | Pairs to tell apart | Words they know by then |
|---|---|---|---|---|
| 1 | Unit 1, after Lesson 4 | **on**, against *o* | *beau / bon*, *pot / pont*, *l'eau / long*, *dos / don* | *bonjour, bonsoir, ils sont* |
| 2 | Unit 2, after Lesson 3 | **in**, against *è* | *mais / main*, *paix / pain*, *lait / lin*, *trait / train* | *bien, à bientôt, un, cinq, quinze, vingt* |
| 3 | Unit 3, with nationalities and *un / une* | **When you do hear the n** | *bon / bonne*, *un / une*, *américain / américaine*, *ivoirien / ivoirienne* | *bonne nuit, bonne journée, prénom* |
| 4 | Unit 4, with family and adjectives | **an**, against *a*, then against *on* | *chat / champ*, *gras / grand*, then *blanc / blond*, *vent / vont* | *enchanté, comment, étudiant, vingt ans, grand, enfant* |
| 5 | Unit 5, with numbers to 100 | **All three together** | *cent / saint / sont*, *vent / vin / vont*, *banc / bain / bon* | *trente, cinquante, cent, onze, quinze* |

**Why this order**
- *On* comes first because *bonjour* is the first word of the course.
- *An* against *on* is easy to mix up, so *an* waits until *on* is firm.
- *Bon / bonne* comes with nationalities, because there the n is grammar: it tells a man from a woman.

**What each stop teaches about the mouth.** The nose is only half of it. The lips and jaw tell the three apart.

| Sound | Mouth | Usual spellings |
|---|---|---|
| **on** | Lips small and round, as for *beau* | *on, om* |
| **an** | Jaw open, lips loose | *an, am, en, em* |
| **in** | Lips spread a little, as if starting to smile | *in, im, ain, ein, un*, and *en* after i: *bien* |

- **Two checks anyone can do.** Hold the vowel and pinch your nose: a nasal vowel changes, a plain one doesn't. Then feel your tongue: if its tip touches behind your teeth, you have added an n.
- **When is it nasal?** When the n or m ends the word, or a consonant follows: *bon, bonjour*. Before a vowel, or when doubled, you hear the n and the vowel is plain: *une, bonne*. There are exceptions, so say "usually".
- **Three sounds, not four.** Many speakers in Paris say *un* with the *in* sound. Others keep it apart, so both are right.

**How a stop runs**

| Part | Drills | What happens |
|---|---|---|
| 1. Hear | 7 | One card about the mouth (`soundCard`), then `soundAlike`: hear *C'est bon*, pick *bon* or *beau* |
| 2. See | 4 | Sound and spelling: `fillGap` (*b___jour*: *on, an, in*), `oddOneOut` (*pont, bonne, mon*) |
| 3. Say | 4 | `shadowing`, then `repeatAfterMe`: the plain word, the nasal one, then several |
| 4. Use | 3 | The sound inside phrases they know: `soundAlike`, `dictation`, `repeatAfterMe` |

- **Listening comes first, and is really checked.** The app knows which word it played, so right and wrong are certain. This works without the backend.
- **Pairs live in short sentences** where they can: *C'est beau / C'est bon*. It is more natural, and very short words often come out badly when recorded.
- **After an answer, both words can be played** one after the other.
- **Pair words are not vocabulary.** *Don* and *lin* show their meaning but don't become review cards.
- **It has no number** and doesn't count in "4 of 5 lessons". A learner who was past it when it was added isn't sent back, but can open it.
- **Each speaking drill has a `hint`,** a question to listen for in your own voice: "Does yours stop before the n?"
- **It comes back** *(on hold).* After a stop, each normal lesson has two `soundAlike` drills on that sound in its warm-up. Five short stops are not enough by themselves.
- **Speaking can be skipped,** as everywhere else.

**Checking what the learner says**
1. **Until there is a checker:** they hear Pompon, themselves, then Pompon again, with one thing to listen for: "Does yours end in an n?" The app never calls it right or wrong.
2. **With a checker (PLAN 5.4):** say what was heard, not only that something was off: "That sounded like *beau*. Let it come through your nose." Only once it passes the test in PLAN 5.7b.

**One way to write the sounds** *(on hold).* The guides now use *an* for *in* (*van*, *byan*), which an English reader says with an n, and both *on* and *ohn* for *on*. Suggested everywhere, also in Units 1 and 2: **oh(n)**, **ah(n)**, **a(n)**, where (n) means "through your nose, don't say the n". So *bonjour* is *boh(n)-ZHOOR* and *bien* is *bya(n)*.

**What this rests on**
- [A study of 14 English-speaking learners](https://kuppl.ku.edu/sites/kuppl/files/documents/publications/Robertson%26Jongman%202024%20L2%20French%20perception%20of%20nasal%20vowels.pdf): beginners tend to take a nasal vowel for a vowel plus n. Advanced learners may tell them apart by the vowel itself. Hence stop 3 and the mouth table.
- [A review of listening training](https://www.cambridge.org/core/product/6ABB8C1F32D88D53EA8D05A4565E76F6/core-reader): picking between similar words clearly improves hearing.
- [A review of its effect on speaking](https://www.cambridge.org/core/product/E38D8F5CE65DC708137B0E95F97C6BC7/core-reader): speaking improves too, but less, and more when the sound is explained first. New words gain little, hence the card first and the warm-ups later.
- The order, the lengths and the number of drills are our own judgement. Step 3.8, with a real beginner, should test them.

### Eight more sound stops

Added 2027-01-02, from the spelling-to-sound idea of a study guide (ideas only). Same shape as the nasal stops, placed before each unit's review. No French speaker has checked the pairs or clips.

| Stop | Unit | Sound or spelling | Pairs to tell apart |
|---|---|---|---|
| Silent endings | A1 3 | the last consonant and e | *sénégalais / sénégalaise*, *petit / petite* |
| *ou* and *u* | A1 4 | *ou*, *u*, and *où / ou* | *tout / tu*, *vous / vu*, *dessous / dessus* |
| *oi* | A1 5 | "wa" | *moi / mais*, *trois / très*, *loi / lait* |
| *é* and the quiet *e* | A1 6 | one or several | *le / les*, *je dis / j'ai dit* |
| *r* | A1 7 | the French r | *riz / lit*, *roi / loi*, *pour / poule* |
| *eu* | A1 8 | *eu* against *é* and *ou* | *deux / des*, *peu / pou* |
| Linking words | A1 10 | liaison, silent and blocking *h* | *ils ont / ils sont*, *vous avez / vous savez* |
| *ill* | A2 4 | the y sound, and *ville* | *fille / file*, *paille / paix*, *rail / raie* |

Their source is `lessons/source/sounds/` in the project files. *français / française*, *vert / verte*, *roue / rue*, *ce / ces*, *de / des*, *deux / doux* and *bille / bile* were left out, because the recordings couldn't be told apart reliably.

### Top 1,000 words: packs

| Pack | Words | Written | Audio |
|---|---|---|---|
| 1–4 | 1–200 | [ ] | [ ] |
| 5–8 | 201–400 | [ ] | [ ] |
| 9–12 | 401–600 | [ ] | [ ] |
| 13–16 | 601–800 | [ ] | [ ] |
| 17–20 | 801–1,000 | [ ] | [ ] |

---

## 6. Content ideas inbox

Ideas from reels, apps, books and friends. When an idea is used, move it into a unit or track above and note where it went.

| Date | Source | Idea | Where it could go | Used? |
|---|---|---|---|---|
| 2026-12-29 | Oyindamola | A lesson for nasal pronunciation, with something that checks what you said | Five sound stops, section 5 | Two of five |
| 2026-12-28 | Oyindamola | Learn through verbs, adjectives and set phrases early | The A1 order in section 4 | Yes, from Unit 2 |
| 2026-12-23 | Instagram, @lesfritesfolles, "Useful French words" | Question words + *jamais/toujours*, shown as an English/French list, ending with a challenge to answer in the comments | Question words mini-lesson (A1). Teach the full picture: "what" is also *quoi* and *qu'est-ce que*; *quel* changes to *quelle, quels, quelles*. In-app version of "answer in comments" = `interviewPompon` | not yet |

---

## 7. Content rules

- **French is checked.** Every sentence is natural, correct French. When unsure, ask a native speaker before it ships.
- **Teach the full picture gently.** Simplify at first, but never teach something that's wrong ("what" is not always *que*).
- **Register is labelled.** Every phrase is marked casual, neutral or formal when it matters.
- **Male and female forms** are shown when they differ (*étudiant / étudiante*).
- **Sample names and places** reflect learners' lives: Lagos, Abidjan, Montréal and Paris, not only Paris.
- **Ready for other languages.** Learners will one day read the meanings in their own language, starting from the same lessons. A translation will replace the English texts by id, so:
  - **Ids never change** once learners have the lesson.
  - **Comparisons with English stay in `note` and `pronunciation`.** Every language needs its own.
  - **No exercise depends on how English is spelled or sounds.** The letter-sound drills of Unit 2 do; a translator rewrites those.
- **Pronunciation** guides are written for English readers, with the stressed part in capitals: *bon-ZHOOR*.
- **Parts of a word** (`syllables`) are for "Break it down". Give them to every word or short phrase with 2 to 5 parts.
  - **`letters`** together spell the French. Silent letters go in brackets: `vou(s)`. A letter that links to the next word goes with that word: `s êt(es)` in *vous êtes*.
  - **`guide`** is the same part of `pronunciation`.
  - **`french`** is what Pompon reads for the recording: a spelling that sounds right alone, such as `si` for the *ci* of *merci*. The same sound shares one recording, `part_<name>.mp3`.
- **Ids:** units `a1-u01`, lessons `a1-u01-l1`, exercises `a1-u01-l1-e1`. Audio: `assets/audio/<level>/<unit>/<name>.mp3`.

---

## 8. Change log

| Date | Change |
|---|---|
| 2026-12-23 | Created: drill catalogue (25 types), lesson and unit structure, all levels and units, side tracks, ideas inbox. Noted that A1 Unit 1 is a thin sample and must be rewritten to the new lesson structure. |
| 2026-12-27 | All 25 drill types now have a data model (24 in `exercise.dart`, role-play in `roleplay_scenario.dart`). Screens still to build. |
| 2026-12-27 | Lesson 1 of A1 Unit 1 rewritten to the full structure: 9 items, 46 exercises. |
| 2026-12-28 | Lessons 2-4 of A1 Unit 1 rewritten to the full structure: 28 items, 138 exercises. Lesson 5 added as a review: 37 exercises, without its games. In Unit 1, Lesson 4 teaches *être*, so Lesson 5 is the one that mixes everything. |
| 2026-12-28 | New A1 order: each unit has its own verbs, sentence tools and adjectives. *Avoir* moves from Unit 4 to 2, *ne… pas* from 8 to 6, *je vais* + verb from 10 to 5, *aimer* from 10 to 4, and *mon / ma / mes* is new in Unit 4. |
| 2026-12-28 | A1 Unit 2 written: 40 items, 236 exercises. Like Unit 1, Lesson 4 teaches a verb and Lesson 5 is the review. 17, 18 and 19 are one item, because they follow one pattern. |
| 2026-12-28 | Lessons have a `topic` and items a `verb`, for practising by choice. Units 1 and 2 are labelled. |
| 2026-12-29 | Proposed, not approved: five short sound stops for the nasal vowels, one in each of A1 Units 1 to 5 (section 5). |
| 2026-12-29 | A1 Units 3 to 5 written: 120 items and 720 exercises. No French speaker has checked them. *Son, sa, ses* joins *mon* and *ton* in Unit 4, because the family needs it. *Oui* and *non* are taught in Unit 3. |
| 2026-12-29 | Rules for adding other languages later, in section 7. |
| 2026-12-29 | A1 Units 6 to 10 written: 200 items and 1198 exercises. No French speaker has checked them. Every teaching lesson of A1 is now written; the practice exam, unit checks, games and role-plays wait for their screens. |
| 2026-12-29 | A2 written: 400 items and 2419 exercises. No French speaker has checked them. Not in the outline before: health words with *au, à la, aux*, and *ne… plus* with *personne* in Unit 10. |
| 2026-12-29 | Order of verbs, grammar and vocabulary settled for B1 (section 4). |
| 2026-12-29 | B1 written: 400 items and 2438 exercises. No French speaker has checked them. Two words of the order moved: *améliorer* and *un quartier* are taught in Unit 5, not in Units 7 and 8. |
| 2026-12-29 | Order of verbs, grammar and vocabulary settled for B2 (section 4). |
| 2026-12-29 | B2 written: 400 items and 2430 exercises. No French speaker has checked them. Three words of the order changed: *si bien que* is taught in place of *de sorte que*, *souligner* in place of *interpréter*, and *emprunter* is left out (*un prêt* is taught). |
| 2026-12-29 | C1 written: 320 items and 1944 exercises. No French speaker has checked them. It teaches a few familiar words on purpose, and says when not to use them. |
| 2026-12-30 | C2 written: 240 items and 1458 exercises. No French speaker has checked them. The whole course, A1 to C2, now has its teaching lessons. |
| 2026-12-30 | Sound stops 1 (*on*, Unit 1) and 2 (*in*, Unit 2) written: 18 drills each. *Mot / mon* and *fait / faim* were left out, because they don't fit the same short sentence. |
| 2027-01-02 | Eight more sound stops (section 5). A1 Unit 8 has a sixth lesson, "More colours" (id `a1-u08-l6`, shown as Lesson 5): yellow, pink, grey, brown, purple, orange. Notes on *a / à* and *ou / où*. |
| 2026-12-31 | 316 words and phrases of A1 split into parts for "Break it down". No French speaker has checked them. |
