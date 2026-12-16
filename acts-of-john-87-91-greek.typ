// Acts of John 87–91: reading text with vocabulary.
// Compile with: typst compile acts-of-john-87-91-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Greek: ° after a corrected word, ⟨ ⟩ added words, † † words that cannot be restored.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Acts of John 87–91", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number in Bonnet's edition, at the place where the new page starts.
#let fol(it) = text(size: 7.5pt, fill: quiet, baseline: -0.35em)[\[#it\]]

// Vocabulary: "/ word _forms_: meaning".
#let glosses(body) = {
  set text(size: gloss-size)
  set par(leading: 0.5em, spacing: 0.5em, hanging-indent: 0.9em)
  show terms: it => for entry in it.children {
    par[#text(weight: "bold", entry.term)#h(0.5em)#entry.description]
  }
  show emph: it => text(weight: "regular", fill: quiet, it.body)
  body
}

#let notes(body) = {
  set text(size: gloss-size)
  set par(leading: 0.5em)
  set list(marker: text(fill: quiet)[›], indent: 0pt, body-indent: 0.4em, spacing: 0.55em)
  body
}

#let counter-passage = counter("passage")
#let passage(new-paragraph: false, head: none, main, words, remarks) = {
  counter-passage.step()
  v(if new-paragraph or head != none { 9mm } else { 6mm }, weak: true)
  block(breakable: false, width: 100%, {
  if head != none {
    align(center, text(size: 11pt, fill: quiet, head))
    v(3mm)
  }
  grid(
    columns: (6mm, 1fr, 74mm),
    column-gutter: (1mm, 7mm),
    text(size: 8.5pt, fill: quiet, context counter-passage.display()),
    {
      set text(size: text-size, lang: "el", hyphenate: false)
      set par(leading: 0.78em)
      // ° after a word: the word is a correction.
      show "°": text(size: 12.5pt, fill: luma(25%))[°]
      main
    },
    {
      glosses(words)
      if remarks != [ ] and remarks != [] { v(1mm); notes(remarks) }
    },
  )
  })
}

// The manuscript's own readings, first among the notes.
#let ms(it) = text(fill: quiet)[Manuscript: #it]

#align(center)[
  #text(size: 17pt)[Acts of John 87–91] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    John tells how he and his brother James saw the Lord. Greek text after Bonnet, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[194] show where a new page of Bonnet’s edition starts.

  *The story so far.* John is at Ephesus. Drusiana has been raised from the dead, and says that the Lord appeared to her in the tomb. His form puzzles John’s hearers. From ch. 88 on John is speaking; his speech runs to ch. 105, far beyond this passage.

  *The text.* Maximilian Bonnet, _Acta apostolorum apocrypha_ II.1 (Leipzig, 1898), pp. 193–196. Claude transcribed it and proofread it twice against the page images. The transcription, with all of Bonnet’s notes, is in `acts-of-john-87-91-greek.md`. Claude also wrote the vocabulary and notes, and looked up the rarer words in Liddell–Scott–Jones (LSJ).

  #colbreak()
  *A damaged text.* These chapters survive in one manuscript (Vienna, hist. gr. 63, written in 1324), which Bonnet calls “very corrupt”. He prints it with its mistakes. Here the mistakes are corrected, so that the Greek can be read:
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a corrected word: ἕπεσθαι#text(size: 12pt)[°]. The manuscript’s reading is in the notes. The corrections are those that both Bonnet and the first editor, M. R. James, make, or that one of them makes and the other approves or adopts. In three places they differ and Claude chose; the notes say so.
  - In the notes “James” is this editor, not the apostle. “Robinson” is J. A. Robinson, who copied the manuscript for him.
  - ⟨ ⟩ enclose words that the editors add.
  - † † enclose words that nobody has corrected with certainty. The notes give the best guesses.
  - Quotation marks, and capitals at the start of a sentence, are added. Some commas are too.

  *What to expect from this Greek.* It is simple everyday Greek, close to that of the New Testament, with many historic presents (ἔρχεται, ὁρῶ).
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀμφότεροι _-αι, -α_: both
  / Ἀνδρέας _-ου, ὁ_: Andrew
  / ἀποβλέπω _εἰς_: look at, look towards
  / ἀπορέω, ἀπορέομαι: be at a loss, be puzzled
  / γένειον _-ου, τό_: chin, beard
  / ἐννοέομαι: think over
  / ἐξετάζω: examine, question
  ], glosses[
  / Ἰάκωβος _-ου, ὁ_: James
  / Ἰωάννης _-ου, ὁ_: John; voc. Ἰωάννη
  / κύριος _-ου, ὁ_: lord, the Lord
  / νεανίσκος _-ου, ὁ_: young man
  / παράδοξος _-ον_: strange, hard to believe
  / Πέτρος _-ου, ὁ_: Peter
  / ὤφθην: aor. pass. of ὁράω, “was seen, appeared”
  ])
]
#v(3mm)

// 1
#passage(head: [Chapter 87])[
  #fol[193] Ἐξήτασαν οὖν οἱ παρόντες τὴν αἰτίαν, καὶ μάλιστα ἠπόρουν εἰρηκυίας τῆς Δρουσιανῆς° ὅτι «Μοι ὁ κύριος ὡς Ἰωάννης° ὤφθη ἐν τῷ μνήματι καὶ ὡς νεανίσκος». Ἠπορημένων οὖν αὐτῶν καὶ τρόπον τινὰ μηδέπω ἐστηριγμένων τῇ πίστει, βεβαίως φέρων ὁ Ἰωάννης εἶπεν·
][
  / αἰτία _-ας, ἡ_: cause, reason
  / εἴρηκα: perf. of λέγω
  / Δρουσιανή _-ῆς, ἡ_: Drusiana
  / μνῆμα _-ατος, τό_: tomb
  / τρόπον τινά: in a way
  / μηδέπω: not yet
  / στηρίζω _perf. pass. ἐστήριγμαι_: make firm
  / βεβαίως: firmly, steadily
][
  - #ms[Δρουσίνης; ὡς Ἰωάννῃ (“as to John”).]
  - εἰρηκυίας τῆς Δρουσιανῆς and ἠπορημένων αὐτῶν are genitive absolutes. ὅτι before direct speech works like a colon.
  - βεβαίως φέρων: “bearing it calmly”. The words may be damaged. Bonnet suggests βαρέως φέρων, “taking it badly”. James reads φέρειν: the hearers are not yet firm enough in faith “to bear it steadily”.
]

// 2
#passage(head: [Chapter 88])[
  #fol[194] Ἄνδρες ἀδελφοί, οὐδὲν ξένον πεπόνθατε οὐδὲ παράδοξον περὶ τῆς εἰς τὸν ⟨κύριον⟩ ἐκδοχῆς, ὅπου γε καὶ ἡμεῖς, οὓς ἐξελέξατο ἑαυτῷ ἀποστόλους, πολλὰ ἐπειράσθημεν°.
][
  / ξένος _-η, -ον_: foreign; strange
  / πέπονθα: perf. of πάσχω
  / ἐκδοχή _-ῆς, ἡ_: way of understanding something
  / ὅπου γε: seeing that
  / ἐκλέγομαι: choose
  / πειράζω: test, tempt
][
  - #ms[ἐπειράσθησαν, “they were tested”.]
  - περὶ τῆς εἰς τὸν κύριον ἐκδοχῆς: “in how you perceive the Lord”.
  - πολλά is used as an adverb: “often”, “in many ways”.
]

// 3
#passage()[
  Ἐγὼ μὲν ὑμῖν προσομιλῶν οὔτε γράψαι χωρῶ ἅ τε εἶδον ἅ τε ἤκουσα. Καὶ νῦν μὲν° δεῖ με πρὸς τὰς ἀκοὰς ὑμῶν ἁρμόσασθαι, καὶ καθ’ ἃ χωρεῖ ἕκαστος, ἐκείνων° ὑμῖν κοινωνήσω, ὧν ἀκροαταὶ δύνασθε γενέσθαι, ὅπως ἴδητε τὴν περὶ αὐτὸν δόξαν, ἥτις ἦν καὶ ἔστιν καὶ νῦν καὶ εἰς ἀεί.
][
  / προσομιλέω _+ dat._: talk with
  / χωρέω: have room for, be able to take in; be able
  / ἀκοή _-ῆς, ἡ_: hearing, ear
  / ἁρμόζομαι _πρός_: adapt oneself to
  / καθ’ ἅ: according to what, as far as
  / κοινωνέω _+ gen. + dat._: share something with someone
  / ἀκροατής _-οῦ, ὁ_: hearer
][
  - #ms[μὴ δεῖ, “I must not”; ἐκείνω. Bonnet suggests ἐκείνων, used here; James reads ἐκεῖνα.]
  - οὔτε stands alone, so something is missing. James reads οὔτε προσομιλεῖν οὔτε γράψαι χωρῶ, “I am not able to tell you or to write”.
  - ἅ τε εἶδον ἅ τε ἤκουσα recalls 1 John 1:1, ὃ ἀκηκόαμεν, ὃ ἑωράκαμεν.
]

// 4
#passage(new-paragraph: true)[
  Ὅτε γὰρ ἐξελέξατο Πέτρον καὶ Ἀνδρέαν ἀδελφοὺς ὄντας, ἔρχεται πρός με καὶ τὸν ἀδελφόν μου Ἰάκωβον εἰπών· «Χρῄζω ὑμῶν, ἔλθατε πρός με». Καὶ ὁ ἀδελφός μου τοῦτο εἶπεν· «Ἰωάννη, τὸ παιδίον τοῦτο ⟨τὸ⟩ ἐπὶ τοῦ αἰγιαλοῦ καλέσαν ἡμᾶς τί βούλεται;» Κἀγὼ εἶπον· «Ποῖον παιδίον;» Ὁ δέ μοι πάλιν· «Τὸ νεῦον ἡμῖν».
][
  / χρῄζω _+ gen._: need
  / παιδίον _-ου, τό_: child
  / αἰγιαλός _-οῦ, ὁ_: shore, beach
  / κἀγώ: καὶ ἐγώ
  / ποῖος _-α, -ον_: what kind of, what
  / νεύω _+ dat._: nod, beckon
][
  - The calling of the brothers from their boat: Mark 1:16–20.
  - ἔλθατε is ἔλθετε, with the endings of the first aorist, as often in later Greek.
  - Ὁ δέ μοι πάλιν: understand εἶπεν.
]

// 5
#passage()[
  Κἀγὼ ἀπεκρινάμην· «Διὰ τὴν πολλὴν ἡμῶν ἀγρυπνίαν τὴν κατὰ θάλασσαν γεγονυῖαν †οὐ σὺ† ὁρᾷς, ἀδελφέ μου Ἰάκωβε; Οὐχ ὁρᾷς δὲ τὸν ἑστῶτα ἄνδρα εὔμορφον, καλόν, ἱλαροπρόσωπον;» Ὁ δέ μοι εἶπεν· «Τοῦτον° οὐχ ὁρῶ, ἀδελφέ· ἀλλ’ ἐξέλθωμεν° καὶ ὀψόμεθα τὸ τί βούλεται».
][
  / ἀγρυπνία _-ας, ἡ_: sleeplessness, long watch
  / ἑστώς _-ῶτος_: standing; perf. part. of ἵσταμαι
  / εὔμορφος _-ον_: shapely, handsome
  / ἱλαροπρόσωπος _-ον_: with a cheerful face (not in LSJ; from ἱλαρός + πρόσωπον)
  / ὄψομαι: fut. of ὁράω
][
  - #ms[Τούτου; ἐξέλθωμε.]
  - οὐ σὺ ὁρᾷς would be “do you not see?”, which does not fit “because of our long watch at sea”. Bonnet guesses ὄψιν ὁρᾷς, “you are seeing a vision”.
  - τὸ τί βούλεται: the article turns the whole question into a noun.
]

// 6
#passage(head: [Chapter 89])[
  Καὶ οὕτως σιγῇ τὸ πλοῖον ἀγαγόντες εἴδομεν καὶ αὐτὸν ἅμα ἡμῖν βοηθοῦντα, ὅπως τὸ πλοῖον ἑδράσωμεν. Ὡς δὲ ἀπέστημεν τοῦ τόπου αὐτῷ βουληθέντες ἕπεσθαι°,
][
  / σιγῇ: in silence
  / βοηθέω: help
  / ἑδράζω: set firmly, make fast
  / ἀφίσταμαι _aor. ἀπέστην + gen._: go away from
][
  - #ms[ὅπεσθαι.]
  - For σιγῇ James reads εἰς γῆν, “to land”.
]

// 7
#passage()[
  πάλιν ὤφθη ἐμοὶ ⟨τὴν μὲν κεφαλὴν⟩ ὑπόψιλον ἔχων, τὸ δὲ γένειον δασὺ° καταγόμενον, τῷ δὲ Ἰακώβῳ ἀρχιγένειος νεανίσκος. Ἠποροῦμεν° οὖν ἀμφότεροι ὅ τι βούλεται τὸ ὁραθὲν ἡμῖν. Εἶτα ἑπόμενοι αὐτῷ ἀμφότεροι κατ’ ὀλίγον ἠποροῦμεν ἐννοούμενοι τὸ πρᾶγμα.
][
  / ὑπόψιλος _-ον_: rather bald
  / δασύς _-εῖα, -ύ_: thick, shaggy
  / κατάγω: bring down; here pass.: hang down
  / ἀρχιγένειος _-ον_: with a beard just beginning (not in LSJ; from ἄρχω + γένειον)
  / κατ’ ὀλίγον: little by little
][
  - #ms[δασὶν; ὑποροῦν μὲν.]
  - ὅ τι βούλεται τὸ ὁραθὲν ἡμῖν: “what our vision meant”. βούλεται here is “means”. ὁραθέν is a late form for ὀφθέν, and ἡμῖν is the agent: “by us”.
]

// 8
#passage()[
  Ἐμοὶ μέντοι καὶ τὸ παραδοξότερον τόδε° ἐφαίνετο· ἐπειρώμην γὰρ αὐτὸν κατ’ ἰδίαν ὁρᾶν, καὶ οὐδεπώποτε εἶδον τοὺς ὀφθαλμοὺς αὐτοῦ †ἐπονεύοντας†, ἀλλὰ μόνον ἀνεῳγότας. Πολλάκις #fol[195] δέ μοι καὶ μικρὸς ἄνθρωπος ἐμφαίνεται δύσμορφος καὶ τὸ πᾶν εἰς οὐρανὸν ἀποβλέπων.
][
  / μέντοι: however
  / πειράομαι: try
  / κατ’ ἰδίαν: privately, alone
  / οὐδεπώποτε: never yet
  / ἀνέῳγα: stand open; perf. of ἀνοίγω
  / ἐμφαίνομαι: appear
  / δύσμορφος _-ον_: misshapen, ugly
  / τὸ πᾶν: here as an adverb: wholly
][
  - #ms[τότε.]
  - ἐπονεύοντας is not a word. The sense is probably “closing”, the opposite of ἀνεῳγότας: Bonnet suggests ἐπιμύοντας. James reads ἐπινεύοντας, “nodding”.
  - For τὸ πᾶν James guesses τότε πάλιν, “and then again”: now small and ugly, now looking up to heaven.
]

// 9
#passage()[
  Εἶχεν δὲ καὶ ἕτερον θαυμαστόν· ἀνακείμενον ἐμὲ ἐπὶ τὰ ἴδια στήθη ἐδέχετο°, κἀγὼ συνεῖχον ἑαυτῷ· καὶ ποτὲ μέν μοι λεῖα καὶ ἁπαλὰ τὰ στήθη αὐτοῦ ἐψηλαφᾶτο, ποτὲ δὲ σκληρὰ° ὥσπερ πέτραις ὅμοια, ὡς διαπορεῖν με ἐν ἐμαυτῷ καὶ λέγειν°· «Τί ἐστιν τοῦτο; †οὗτός μοι†.» Καὶ ἐννοοῦντός μου ταῦτα αὐτὸς . . . .
][
  / θαυμαστός _-ή, -όν_: wonderful
  / ἀνάκειμαι: recline at table
  / στῆθος _-ους, τό_: breast; also pl. στήθη
  / συνέχω: hold together, hold close
  / ποτὲ μέν … ποτὲ δέ: at one time … at another
  / λεῖος _-α, -ον_: smooth
  / ἁπαλός _-ή, -όν_: soft
  / ψηλαφάω: touch, feel
  / σκληρός _-ά, -όν_: hard
  / διαπορέω: be quite at a loss
][
  - #ms[ἐδέχεται; σκληραὶ; λέγει.]
  - John leans on Jesus’s breast at the Last Supper: John 13:23–25. ψηλαφάω recalls 1 John 1:1, αἱ χεῖρες ἡμῶν ἐψηλάφησαν.
  - συνεῖχον ἑαυτῷ: “I held him close to me”. In later Greek ἑαυτῷ can stand for ἐμαυτῷ.
  - ὡς διαπορεῖν με: ὡς with an infinitive, as ὥστε.
  - Words are lost after αὐτὸς, and perhaps before: James reads οὕτως for οὗτος.
]

// 10
#passage(head: [Chapter 90])[
  Ἄλλοτε δέ ποτε παραλαμβάνει με ⟨καὶ⟩ Ἰάκωβον καὶ Πέτρον εἰς τὸ ὄρος, ὅπου ἦν αὐτῷ ἔθος εὔχεσθαι, καὶ εἴδομεν ⟨ἐν⟩ αὐτῷ φῶς τοιοῦτον, ὁποῖον οὐκ ἔστιν δυνατὸν ἀνθρώπῳ χρωμένῳ° λόγῳ φθαρτῷ ἐκφέρειν οἷον ἦν.
][
  / ἄλλοτε: at another time
  / παραλαμβάνω: take along
  / ἔθος _-ους, τό_: habit, custom
  / φθαρτός _-ή, -όν_: perishable, mortal
  / ἐκφέρω: bring out; express
][
  - #ms[χρώμενον.]
  - The Transfiguration: Mark 9:2–8.
  - οἷον ἦν, “what it was like”, repeats the idea of ὁποῖον.
]

// 11
#passage()[
  Πάλιν ὁμοίως ἀνάγει ἡμᾶς τοὺς τρεῖς εἰς τὸ ὄρος λέγων· «Ἔλθατε σὺν ἐμοί». Ἡμεῖς δὲ πάλιν ἐπορεύθημεν· καὶ ὁρῶμεν αὐτὸν ἀπὸ διαστήματος εὐχόμενον. Ἐγὼ δὲ οὖν, ἐπειδὴ ἐφίλει με, ἠρέμα, ὡς μὴ ὁρῶντος° αὐτοῦ, ἐγγίζω αὐτῷ καὶ ἵσταμαι ἀφορῶν αὐτὸν εἰς τὰ ὀπίσθια αὐτοῦ·
][
  / ἀνάγω: lead up
  / διάστημα _-ατος, τό_: distance
  / ἠρέμα: quietly
  / ἐγγίζω _+ dat._: come near
  / ἀφοράω: look (from a distance)
  / ὀπίσθια _-ων, τά_: back, hind parts
][
  - #ms[ὡς μὴ ὁρῶντες αὐτὸς αὐτοῦ.]
  - ὡς μὴ ὁρῶντος αὐτοῦ: genitive absolute, “as though he did not see”.
  - ἀφορῶν αὐτὸν εἰς τὰ ὀπίσθια αὐτοῦ: “looking at him from behind”. Bonnet wonders whether αὐτόν should go.
]

// 12
#passage()[
  καὶ ὁρῶ αὐτὸν ἱμάτια μὲν μηδὲ ὅλως ἠμφιεσμένον, γυμνὸν δὲ τούτων° ὁρώμενον ὑφ’ ἡμῶν, ἄνθρωπον δὲ οὐδὲ ὅλως· καὶ τοὺς μὲν πόδας πάσης° χιόνος λευκοτέρους, ὡς καὶ τὴν γῆν ἐκείνην καταλάμπεσθαι ὑπὸ τῶν ποδῶν· τὴν δὲ κεφαλὴν εἰς τὸν οὐρανὸν ἐρειδομένην,
][
  / ἱμάτιον _-ου, τό_: cloak; pl. clothes
  / οὐδὲ (μηδὲ) ὅλως: not at all
  / ἀμφιέννυμι _perf. pass. ἠμφίεσμαι_: clothe in
  / γυμνός _-ή, -όν + gen._: naked, bare of
  / χιών _-όνος, ἡ_: snow
  / λευκός _-ή, -όν_: white
  / καταλάμπω: shine on, light up
  / ἐρείδω: prop; pass. lean, rest
][
  - #ms[τοῦτον; ποίας. For ποίας Robinson and James read πάσης, used here; Bonnet suggests deleting the word.]
  - ἄνθρωπον δὲ οὐδὲ ὅλως: “and not a man at all”.
]

// 13
#passage()[
  ὡς φοβηθέντα με κραυγάσαι, αὐτὸν δὲ ἐπιστραφέντα μικρὸν ἄνθρωπον ὀφθῆναι καὶ κρατήσαντά° μου τὸ γένειον ἀνασπάσαι καὶ εἰπεῖν μοι· «Ἰωάννη, μὴ γίνου ἄπιστος ἀλλὰ πιστὸς καὶ μὴ περίεργος». Καὶ εἶπον αὐτῷ· «Τί γὰρ ἐποίησα, κύριε;»
][
  / κραυγάζω: cry out
  / ἐπιστρέφομαι _aor. ἐπεστράφην_: turn round
  / κρατέω: take hold of
  / ἀνασπάω: pull up
  / ἄπιστος _-ον_: unbelieving
  / πιστός _-ή, -όν_: faithful, believing
  / περίεργος _-ον_: meddling, over-curious
][
  - #ms[κρατήσαντός.]
  - All the infinitives depend on ὡς, “so that”: first με κραυγάσαι, then αὐτὸν … ὀφθῆναι … ἀνασπάσαι … εἰπεῖν.
  - μὴ γίνου ἄπιστος ἀλλὰ πιστός: said to Thomas in John 20:27.
]

// 14
#passage()[
  Λέγω δὲ ὑμῖν, ἀδελφοί, οὕτως πεπόνηκα° τὸν τόπον ἐκεῖνον, ὅθεν μου τοῦ γενείου ἐλάβετο, ἡμέρας τριάκοντα°, ὥστε με εἰπεῖν αὐτῷ· «Κύριε, εἰ τὸ τίλμα° σου παίζοντος τοιαύτην ἀλγηδόνα πεποίηκεν, τί εἰ ῥα#fol[196]πίσμασίν με° ἔλαβες;» Καὶ αὐτός μοι εἶπεν· «Σὸν λοιπὸν †εἰ τὸν† μὴ πειράζειν τὸν ἀπείραστον».
][
  / πονέω: toil; suffer, have pain
  / ὅθεν: from where; here: where
  / λαμβάνομαι _+ gen._: take hold of
  / τίλμα _-ατος, τό_: something plucked; here: a tug
  / παίζω: play, joke
  / ἀλγηδών _-όνος, ἡ_: pain
  / ῥάπισμα _-ατος, τό_: slap in the face
  / λοιπόν: from now on
  / ἀπείραστος _-ον_: who cannot be tempted (James 1:13)
][
  - #ms[πεπόνεκα; τριάκον; τοτί· άμα for τὸ τίλμα; μοι.]
  - τὸ τίλμα σου παίζοντος: “the tug that you gave in play”. τί εἰ: “what if”.
  - ῥαπίσμασίν με ἔλαβες: “you had struck me”, as in Mark 14:65, ῥαπίσμασιν αὐτὸν ἔλαβον.
  - For εἰ τὸν James reads ἔστω: “let it be yours from now on not to tempt him who cannot be tempted”.
]

// 15
#passage(head: [Chapter 91])[
  Ὁ δὲ Πέτρος° καὶ Ἰάκωβος° ἐμοῦ ὁμιλοῦντος τῷ κυρίῳ ἠγανάκτουν° διανευόμενοί μοι, ὅπως παραγένωμαι πρὸς αὐτοὺς ἀπολιπὼν μόνον° τὸν° κύριον°. Καὶ ἐπορεύθην, καὶ εἶπόν μοι ἀμφότεροι· «Ὁ τῷ κυρίῳ προσομιλῶν †γένον† ἐπὶ τοῦ ὕψους τίς ἦν°; Καὶ γὰρ ἠκροώμεθα° ἀμφοτέρων λαλούντων».
][
  / ὁμιλέω _+ dat._: be with, talk with
  / ἀγανακτέω: be annoyed
  / διανεύω _also mid., + dat._: make signs to
  / παραγίγνομαι: come to
  / ὕψος _-ους, τό_: height
  / ἀκροάομαι _+ gen._: listen to
  / λαλέω: talk, speak
][
  - #ms[Πέτρου καὶ Ἰακώβου; ἠγανάκτων; μόνῳ τῷ κυρίῳ; τίς εἶ (“who are you?”); ἠκροούμεθα.]
  - ἐπορεύθην is “I went”; εἶπον is third person plural.
  - γένον is not a word. Suggestions: μένων, “staying” (Bonnet); μένοντι (James) and γενομένῳ (Robinson), which go with τῷ κυρίῳ, “when he was on the height”.
]

// 16
#passage()[
  Καὶ συννοήσας° τὴν πολλὴν χάριν αὐτοῦ καὶ πολυπρόσωπον ἑνότητα καὶ σοφίαν ἄληκτον εἰς ἡμᾶς ἀποβλέπουσαν° εἶπον· «Μαθήσεσθε αὐτὸ° τοῦτο αὐτὸν ἐξετάσαντες».
][
  / συννοέω: think about; understand
  / χάρις _-ιτος, ἡ_: grace
  / πολυπρόσωπος _-ον_: with many faces
  / ἑνότης _-ητος, ἡ_: unity, oneness
  / ἄληκτος _-ον_: unceasing
][
  - #ms[Καὶ σὺ νοήσας; ἀποβλέπουσα; αὐτῷ. For αὐτῷ James reads αὐτό, used here; Bonnet suggests αὐτοῦ.]
  - εἶπον is here “I said”. αὐτὸ τοῦτο: “this very thing”.
  - πολυπρόσωπον ἑνότητα sums up the whole passage: he is one, with many faces.
]
