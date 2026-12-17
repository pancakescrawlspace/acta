// Acts of Thomas 108–113, the Hymn of the Pearl: reading text with vocabulary.
// Compile with: typst compile acts-of-thomas-108-113-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Greek: ° after a corrected word, ⟨ ⟩ added words, † † words that cannot be restored.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Acts of Thomas 108–113: the Hymn of the Pearl", author: ())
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

// What Bonnet prints, where this text corrects it: first among the notes.
#let ms(it) = text(fill: quiet)[Bonnet’s text: #it]


#align(center)[
  #text(size: 17pt)[Acts of Thomas 108–113] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    The Hymn of the Pearl. Greek text after Bonnet, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[220] show where a new page of Bonnet’s edition starts.

  *The story so far.* In the _Acts of Thomas_ the apostle Thomas preaches in India. In the ninth Act, “About the wife of Charisius”, Mygdonia, the wife of Charisius, has become his follower. Thomas is bound and taken to prison, and the king and Charisius consider how to put him to death (ch. 106). On the way he thanks Jesus (107). In the prison he sings this hymn (108–113).

  *The hymn.* A king’s son tells how he was sent from the East to Egypt, to bring back a pearl that a serpent guards. In Egypt he forgets who he is. A letter from his parents wakes him; he takes the pearl and goes home, where his royal robe is given back to him. The hymn is thought, Bonnet says, to be “said allegorically of the human soul”. By the time he printed it, Bonnet accepted that the Greek _Acts of Thomas_ were translated from Syriac (preface, p. XXI).

  *The text.* Maximilian Bonnet, _Acta apostolorum apocrypha_ II.2 (Leipzig, 1903), pp. 219–224. Claude transcribed it and proofread it twice against the page images. The transcription, with all of Bonnet’s notes, is in `acts-of-thomas-108-113-greek.md`; the scan pages are in `source-pages/acts-of-thomas-108-113-greek-scans.pdf`. Claude also wrote the vocabulary and notes.

  *What to expect from this Greek.* The words are simple, close to those of the New Testament, but the sentences are often awkward: this is a translation, and the one manuscript has many mistakes. Long sentences are built from participles, and a genitive absolute often has the same subject as the main verb (κατελθόντος δέ μου … ὥρμων, “when I had gone down … I hurried”), which classical Greek avoids. Where the Greek is unclear the notes give the Syriac. Some places remain obscure in both languages.

  #colbreak()
  *The witnesses.* One Greek manuscript has the hymn: U, in Rome (Vallicelliana B 35), of the 11th century, which has kept it “not as badly as could have been feared, but not intact either” (Bonnet). The Syriac _Acts of Thomas_ have it too. Bonnet did not read Syriac: he used W. Wright’s English translation (London, 1871), and gives the Syriac in Latin. “The Syriac” in the notes here means the Syriac as Bonnet renders it; Wright, Noeldeke, Macke, Bevan and Lipsius translated it or wrote on it. Nicetas of Thessalonica retold the hymn freely in Greek; Bonnet quotes him where he helps.

  *A damaged text.* Bonnet prints U with very few changes and puts his corrections in the notes. Here the corrections are made, so that the Greek can be read:
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a corrected word: μοι#text(size: 12pt)[°]; Bonnet’s text is in the notes. Bonnet is the only editor of this Greek, so his own suggestions are used where he gives them with one question mark at most, or calls them right; where he offers two, the first. His other suggestions, deletions and changes of word order are in the notes only. Two printer’s slips are also put right.
  - ⟨ ⟩ enclose words that Bonnet adds.
  - † † enclose words that make no sense as printed and that nobody has corrected with certainty. The notes give the best guesses.
  - Quotation marks, and capitals at the start of a sentence, are added. The hymn is in « », the speeches within it in “ ”. Some commas are added too.

]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / Αἴγυπτος _-ου, ἡ_: Egypt; Αἰγύπτιος _-α, -ον_: Egyptian
  / Ἀνατολή _-ῆς, ἡ_: the East, where the sun rises
  / Βαβυλών _-ῶνος, ἡ_: Babylon; Βαβυλώνιος _-α, -ον_: Babylonian
  / βασίλεια _-ων, τά_: palace; but βασιλεία _-ας, ἡ_: kingdom
  / δράκων _-οντος, ὁ_: serpent, dragon
  / ἐσθής _-ῆτος, ἡ_: robe
  / Λαβύρινθος _-ου, ἡ_: Labyrinthus, a place on the way; Sarbug in the Syriac
  ], glosses[
  / μαργαρίτης _-ου, ὁ_: pearl
  / Μοσάνοι, Μέσον: for Μεσηνοί, Μεσήνη (Bonnet): Mesene, Maishan in the Syriac, at the head of the Persian Gulf (my addition)
  / πατέρες _-ων, οἱ_: parents
  / στολή _-ῆς, ἡ_: robe, toga
  / ὕπνος _-ου, ὁ_: sleep
  / ὑπομιμνήσκομαι _aor. ὑπεμνήσθην + gen._: remember; also μνημονεύω _+ gen._
  / χρῶμα _-ατος, τό_: colour
  ])
]
#v(3mm)

// 1
#passage(head: [Chapter 108])[
  #fol[219] Προσευχόμενον δὲ πάντες ἔβλεπον αὐτὸν οἱ δέσμιοι καὶ ἐδέοντο αὐτοῦ ὑπὲρ αὐτῶν εὔξασθαι. Προσευξάμενος δὲ καὶ καθεσθεὶς ἤρξατο λέγειν ψαλμὸν τοιοῦτον·
][
  / προσεύχομαι: pray
  / δέσμιος _-ου, ὁ_: prisoner
  / δέομαι _+ gen._: beg, ask
  / εὔχομαι _aor. ηὐξάμην_: pray
  / καθέζομαι _aor. ἐκαθέσθην_: sit down
  / ψαλμός _-οῦ, ὁ_: psalm, song
  / τοιοῦτος _-αύτη, -οῦτον_: such; here: as follows
][
  - πάντες goes with οἱ δέσμιοι: “all the prisoners saw him praying”.
  - ὑπὲρ αὐτῶν: Bonnet suggests ⟨καὶ⟩ ὑπὲρ αὐτῶν, “for them too”, after the Syriac, with two question marks.
  - From here to the end of the hymn only U has the Greek; the other manuscript, P, leaves it all out.
]

// 2
#passage()[
  «Ὅτε ἤμην βρέφος ἄλαλον ἐν τοῖς τοῦ πατρός μου βασιλείοις ἐν πλούτῳ καὶ τρυφῇ τῶν τροφέων ἀναπαυόμενος, ἐξ Ἀνατολῆς τῆς πατρίδος ἡμῶν ἐφοδιάσαντές με οἱ γονεῖς ἀπέστειλάν με·
][
  / βρέφος _-ους, τό_: baby, small child
  / ἄλαλος _-ον_: unable to speak
  / τρυφή _-ῆς, ἡ_: luxury
  / τροφεύς _-έως, ὁ_: one who brings up a child; pl.: those who brought me up
  / ἀναπαύομαι: rest; live at ease
  / πατρίς _-ίδος, ἡ_: homeland
  / ἐφοδιάζω: give supplies for a journey (ἐφόδια)
  / γονεῖς _-έων, οἱ_: parents
][
  - For ἄλαλον the Syriac has “small”.
  - ἐφοδιάσαντές με … ἀπέστειλάν με: με twice, as in everyday speech.
]

// 3
#passage()[
  ἀπὸ δὲ ⟨τοῦ⟩ πλούτου τῶν θησαυρῶν τούτων φόρτον συνέθηκαν μέγαν τε καὶ ἐλαφρόν, ὅπως αὐτὸν μόνος βαστάσαι δυνηθῶ· χρυσός ἐστιν ὁ φόρτος τῶν ἄνω, καὶ ἄσημος τῶν μεγάλων #fol[220] θησαυρῶν, καὶ λίθοι ἐξ Ἰνδῶν οἱ χαλκηδόνιοι°, καὶ μαργαρῖται ἐκ Κοσάνων·
][
  / θησαυρός _-οῦ, ὁ_: treasure; treasure-house
  / φόρτος _-ου, ὁ_: load
  / συντίθημι _aor. συνέθηκα_: put together
  / ἐλαφρός _-ά, -όν_: light
  / βαστάζω _aor. ἐβάστασα_: carry
  / δυνηθῶ: aor. subj. of δύναμαι
  / οἱ ἄνω: those above; see the notes
  / ἄσημος _-ον_: unmarked; here: unminted silver
  / Ἰνδοί _-ῶν, οἱ_: the Indians
  / χαλκηδόνιος (λίθος): chalcedony, a precious stone
  / Κοσάνοι _-ων, οἱ_: a people of the East, not explained by Bonnet; perhaps the Kushans (my guess)
][
  - #ms[ἀπὸ δὲ πλούτου; χαλκεδόνιοι. ⟨τοῦ⟩ and χαλκηδόνιοι are Bonnet’s suggestions, with one question mark. The line number of the first is badly printed; it can only be this line (my reading).]
  - ὅπως … δυνηθῶ: “so that I could carry it by myself”: great, and yet light enough for a child.
  - χρυσός ἐστιν ὁ φόρτος: “the load is gold”; the speaker lists what it was.
  - The Syriac has place names here: Beth Ellaie for τῶν ἄνω (Noeldeke reads Beth Gelaie), Gazzak for θησαυρῶν. For τούτων it has “our”, for the chalcedonies perhaps “carbuncles”, and for the pearls “agates”.
]

// 4
#passage()[
  καὶ ὥπλισάν με τῷ ἀδάμαντι· καὶ ἐνέδυσάν με ἐσθῆτα διάλιθον χρυσόπαστον, ἣν ἐποίησαν στέργοντές με, καὶ στολὴν τὸ χρῶμα ξανθὴν πρὸς τὴν ἐμὴν ἡλικίαν.
][
  / ὁπλίζω _aor. ὥπλισα_: arm
  / ἀδάμας _-αντος, ὁ_: adamant, the hardest of stones
  / ἐνδύω _aor. ἐνέδυσα (τινά τι)_: put clothes on someone
  / διάλιθος _-ον_: set with precious stones
  / χρυσόπαστος _-ον_: sprinkled with gold
  / στέργω: love
  / τὸ χρῶμα: in colour (acc. of respect)
  / ξανθός _-ή, -όν_: yellow, golden
  / ἡλικία _-ας, ἡ_: age; size, stature
][
  - ἐνέδυσάν με: “they dressed me in”. The Syriac has the opposite, “they took off me”. Bonnet suggests ἐξέδυσαν, but with three question marks; then, he says, τὴν ἐσθῆτα and τὴν στολήν, with the article, would also be needed. In ch. 112 the robe is given back to the speaker.
  - After ἀδάμαντι the Syriac adds “which can crush iron”, and Nicetas ᾧ πᾶς ἄλλος ὑπείκει καὶ διαπέφευγε σίδηρος, “to which every other (stone) yields, and from which iron flees”.
  - For διάλιθον χρυσόπαστον the Syriac has “shining”; for the toga, “purple, which had been measured and woven (for me)”.
  - πρὸς τὴν ἐμὴν ἡλικίαν: “made to my size”.
]

// 5
#passage()[
  Σύμφωνα δὲ πρὸς ἐμὲ πεποιήκασιν, ἐγκαταγράψαντες τῇ διανοίᾳ μου ⟨τοῦ μὴ⟩ ἐπιλαθέσθαι με, ἔφησάν τε·
][
  / σύμφωνα _-ων, τά_: an agreement
  / ἐγκαταγράφω: write in
  / διάνοια _-ας, ἡ_: mind
  / ἐπιλανθάνομαι _aor. ἐπελαθόμην_: forget
  / τοῦ μή _+ inf._: so that … not
  / ἔφησαν: aor. of φημί, = ἔφασαν
][
  - #ms[ἐπιλαθέσθαι, without τοῦ μή: “that I should forget”. ⟨τοῦ μὴ⟩ is Bonnet’s, with one question mark. The Syriac has “lest it be forgotten”, and Nicetas μὴ ἐπιλαθέσθαι τῶν δωρεῶν καὶ τοῦ φύσαντος, “not to forget the gifts and the one who begot him”.]
  - πεποιήκασιν: a perfect among aorists. In later Greek the perfect is often a plain past tense.
]

// 6
#passage()[
  “Ἐὰν κατελθὼν εἰς Αἴγυπτον κομίσῃς ἐκεῖθεν τὸν ἕνα μαργαρίτην τὸν ὄντα ἐκεῖ περὶ τὸν δράκοντα τὸν καταπότην, ὅπως ἐνδύσῃ τὴν διάλιθον ἐσθῆτα καὶ τὴν στολὴν ἐκείνην ἣν ἐπαναπαύεται· τοῦ εὐμνήστου καὶ γένῃ μετὰ τοῦ ἀδελφοῦ σου κῆρυξ ⟨ἐν⟩ τῇ ἡμετέρᾳ βασιλείᾳ.”
][
  / κατέρχομαι _aor. κατῆλθον_: go down
  / κομίζω _aor. subj. κομίσω_: bring, fetch
  / ἐκεῖθεν: from there
  / περί _+ acc._: around, near
  / καταπότης _-ου, ὁ_: swallower (καταπίνω)
  / ἐνδύσῃ: aor. subj. mid. of ἐνδύω, “you put on”
  / ἐπαναπαύομαι: rest upon
  / εὔμνηστος _-ον_: well remembered
  / γένῃ: aor. subj. of γίγνομαι
  / κῆρυξ _-υκος, ὁ_: herald
][
  - #ms[τῇ ἡμετέρᾳ, without ἐν. ⟨ἐν⟩ is Bonnet’s, after the Syriac, with one question mark.]
  - ἐὰν … κομίσῃς, ὅπως ἐνδύσῃ … καὶ γένῃ: the ὅπως clause stands for a main clause: “(then you will) put on … and be”. Bonnet suggests the future γενήσῃ, with two question marks.
  - In the Syriac the pearl is “in the middle of the sea”, and the serpent is “loud-breathing”. For περί Bonnet suggests παρά, for ὅπως “again” (αὖθις), both doubtfully.
  - ἣν ἐπαναπαύεται: the Syriac has “with which you are content” (Wright: “in which you rejoice”; Bevan: “which is laid over it”). Bonnet suggests ᾗ ἐπαναπαύεσαι, “in which you rest”, with three question marks.
  - τοῦ εὐμνήστου: perhaps to be moved after σου, “with your brother, the well-remembered” (Bonnet, with a question mark). The Syriac has “who is next to us in rank”, and “heir” for κῆρυξ.
]

// 7
#passage(head: [Chapter 109])[
  Ἠρχόμην δὲ ἐξ Ἀνατολῆς ἐφ’ ὁδὸν δυσχερῆ τε καὶ φοβερὰν μεθ’ ἡγεμόνων δύο, ἄπειρος δὲ ἤμην τοῦ ταύτην ὁδεῦσαι. Παρελθὼν δὲ καὶ τὰ τῶν Μοσάνων μεθόρια, ἔνθα ἐστὶν τὸ καταγώγιον τῶν ἀνατολικῶν ἐμπόρων, ἀφικόμην εἰς τὴν τῶν Βαβυλωνίων χώραν.
][
  / ἠρχόμην: impf. of ἔρχομαι
  / δυσχερής _-ές_: hard, difficult
  / φοβερός _-ά, -όν_: fearful
  / ἡγεμών _-όνος, ὁ_: guide
  / ἄπειρος _-ον + gen._: without experience of
  / ὁδεύω: travel
  / παρέρχομαι _aor. παρῆλθον_: pass by
  / μεθόρια _-ων, τά_: borders
  / καταγώγιον _-ου, τό_: inn, lodging
  / ἀνατολικός _-ή, -όν_: eastern
  / ἔμπορος _-ου, ὁ_: merchant
  / ἀφικνέομαι _aor. ἀφικόμην_: arrive
][
  - After Ἀνατολῆς the Syriac adds “and I went down”. For ἄπειρος it has “young”.
  - Μοσάνων: Bonnet suggests Μεσηνῶν, with two question marks; see the list of names.
  - After χώραν the Syriac adds “and I entered the walls of Sarbug”, and Nicetas καὶ Λαβυρίνθου: the place that comes back in ch. 111.
]

// 8
#passage()[
  Κατελθόντος° δέ μου εἰς Αἴγυπτον ἀπέστησαν οἱ συνοδεύσαντές μοι ἡγεμόνες, ὥρμων δὲ ἐπὶ τὸν δράκοντα τὴν ταχίστην καὶ περὶ τὸν τούτου φωλεὸν κατέλυον, ἐπιτηρῶν νυστάξαι καὶ κοιμηθῆναι τοῦτον, ὅπως μου τὸν μαργαρίτην ὑφέλωμαι.
][
  / ἀφίσταμαι _aor. ἀπέστην_: go away
  / συνοδεύω _+ dat._: travel with
  / ὁρμάω _impf. ὥρμων_: hasten
  / τὴν ταχίστην (ὁδόν): as fast as possible
  / φωλεός _-οῦ, ὁ_: den, lair
  / καταλύω: lodge, take up quarters
  / ἐπιτηρέω: watch for
  / νυστάζω _aor. ἐνύσταξα_: nod off
  / κοιμάομαι _aor. ἐκοιμήθην_: fall asleep
  / ὑφαιρέομαι _aor. ὑφειλόμην_: take away secretly, steal
][
  - #ms[εἰσελθόντος. κατελθόντος is Bonnet’s, with one question mark, as in the Syriac and in the parents’ words (κατελθών).]
  - κατελθόντος δέ μου … ὥρμων: genitive absolute, though the subject is the same, as often in later Greek.
  - ἐπιτηρῶν νυστάξαι … τοῦτον: “watching for it to doze off”. μου … τὸν μαργαρίτην: “my pearl” (my reading).
  - For περί the Syriac has “around” (Bevan: “near”); Bonnet suggests παρά, with two question marks. For κατέλυον it has “I dwelt”.
]

// 9
#passage()[
  Μόνος δὲ ὢν ἐξενιζόμην τὸ σχῆμα καὶ τοῖς ἐμοῖς ἀλλότριος ἐφαινόμην. Ἐκεῖ δὲ εἶδον ἐμὸν συγγενῆ τὸν ἐξ Ἀνατολῆς, τὸν ἐλεύθερον, παῖδα εὐχαρῆ, καὶ ὡραῖον, υἱὸν μεγιστάνων.
][
  / ξενίζομαι: be, or seem, a stranger
  / τὸ σχῆμα: in appearance (acc. of respect)
  / ἀλλότριος _-α, -ον_: belonging to others, foreign
  / συγγενής _-οῦς, ὁ_: kinsman
  / ἐλεύθερος _-α, -ον_: free, free-born
  / εὐχαρής _-ές_: graceful
  / ὡραῖος _-α, -ον_: handsome, in the bloom of youth
  / μεγιστᾶνες _-ων, οἱ_: great men, nobles
][
  - Bonnet prints a full stop after εὐχαρῆ; a comma is meant (my reading).
  - τοῖς ἐμοῖς: literally “to mine”; probably “to those about me” (my reading).
  - The Syriac leaves out both τόν. For μεγιστάνων it has “of an oil merchant” (Wright; Lipsius: “of anointing”).
]

// 10
#passage()[
  Οὗτός μοι προσελθὼν συγγέγονεν, #fol[221] καὶ συνόμιλον αὐτὸν ἔσχον, καὶ φίλον καὶ κοινωνὸν τῆς ἐμπορείας° ποιησάμενος. Παρεκελευσάμην δὲ αὐτῷ τοὺς Αἰγυπτίους φυλάσσεσθαι καὶ τῶν ἀκαθάρτων τούτων τὴν κοινωνίαν.
][
  / συγγίγνομαι _perf. συγγέγονα + dat._: keep company with
  / συνόμιλος _-ου, ὁ_: companion
  / ἔσχον: aor. of ἔχω
  / κοινωνός _-οῦ, ὁ_: partner
  / ἐμπορεία _-ας, ἡ_: trade, business
  / παρακελεύομαι _+ dat._: urge, advise
  / φυλάσσομαι _+ acc._: be on one’s guard against
  / ἀκάθαρτος _-ον_: unclean
  / κοινωνία _-ας, ἡ_: company
][
  - #ms[τῆς ἐμης πορείας, “of my journey”, with ἐμης unaccented. Bonnet suggests ἐμπορείας? or ἐμῆς ἐμπορείας?; the first is used here. The Syriac has “of my trade”.]
  - συγγέγονεν: perfect as a past tense, like πεποιήκασιν in ch. 108.
  - For παρεκελευσάμην δὲ αὐτῷ Nicetas has ὅς μοι ἀεὶ συμπαρῆν καὶ συνεβούλευεν, “who was always at my side and advised me”: “certainly more fitting”, says Bonnet. The Syriac leaves out τούτων.
]

// 11
#passage()[
  Ἐνεδυσάμην δὲ αὐτῶν τὰ φορήματα, ἵνα μὴ ξενίζωμαι ὥσπερ ἔξωθεν ⟨ἐλθὼν⟩ ἐπὶ τὴν τοῦ μαργαρίτου ἀνάληψιν, καὶ τὸν δράκοντα διυπνίσωσιν κατ’ ἐμοῦ οἱ Αἰγύπτιοι.
][
  / ἐνδύομαι _aor. ἐνεδυσάμην_: put on
  / φόρημα _-ατος, τό_: garment
  / ἔξωθεν: from outside
  / ἀνάληψις _-εως, ἡ_: taking up, fetching
  / διυπνίζω: wake up (someone)
  / κατά _+ gen._: against
][
  - #ms[ἐπί, without ἐλθών. ⟨ἐλθὼν⟩ is Bonnet’s, after the Syriac, with one question mark.]
  - ἵνα μὴ ξενίζωμαι … καὶ … διυπνίσωσιν: “so that I should not seem a stranger … and the Egyptians should (not) wake the serpent against me”.
  - For ξενίζωμαι the translators of the Syriac differ: “that they should not turn from me” (Wright, doubtfully), “suspect me” (Macke), “recognise me” (Noeldeke), “speak ill of me” (Bevan).
]

// 12
#passage()[
  Οὐκ οἶδα δὲ ἐξ οἵας ἔμαθον προφάσεως ὡς οὐκ εἰμὶ τῆς χώρας αὐτῶν, δόλῳ δὲ συνέμειξάν μοι τέχνην, καὶ ἐγευσάμην τῆς αὐτῶν τροφῆς. ⟨Καὶ⟩ ἠγνόησα ἐμαυτὸν υἱὸν ὄντα βασιλέων°, τῷ δὲ αὐτῶν ἐδούλευσα βασιλεῖ.
][
  / οἷος _-α, -ον_: of what kind
  / πρόφασις _-εως, ἡ_: cause, occasion
  / δόλος _-ου, ὁ_: trick, guile
  / συμμείγνυμι _aor. συνέμειξα_: mix together
  / τέχνη _-ης, ἡ_: craft, cunning
  / γεύομαι _+ gen._: taste
  / τροφή _-ῆς, ἡ_: food
  / ἀγνοέω _aor. ἠγνόησα_: not know; forget
  / δουλεύω _+ dat._: serve as a slave
][
  - #ms[ἠγνόησα, without καί; βασιλέως. ⟨Καὶ⟩ and βασιλέων are Bonnet’s, with one question mark each; βασιλέων, “of kings”, is in the Syriac and in the letter (υἱὸς βασιλέων).]
  - οὐκ οἶδα … ἐξ οἵας ἔμαθον προφάσεως: “from what cause they learned, I do not know”. The subject of ἔμαθον is the Egyptians.
  - δόλῳ … τέχνην: unclear: “by a trick they mixed (it) for me”? Nicetas has καὶ τέχνῃ παρέκλιναν, “and turned (me) aside by craft”; Bonnet suggests ⟨καὶ⟩ τέχνῃ, with two question marks. For ἐγευσάμην the Syriac has “they gave me (to taste)”, Nicetas ἀπογεύσασθαι ὑπηγάγοντο, “they led me on to taste”.
]

// 13
#passage()[
  Ἦλθον δὲ καὶ ἐπὶ τὸν μαργαρίτην, ἐφ’ ὃν οἱ πατέρες μου ἀπεστάλκασίν με, τῷ δὲ τῆς τροφῆς αὐτῶν βάρει εἰς ὕπνον κατηνέχθην βαθύν.
][
  / ἐπί _+ acc._: to, for (aim)
  / ἀποστέλλω _perf. ἀπέσταλκα_: send
  / βάρος _-ους, τό_: weight, heaviness
  / καταφέρομαι _aor. κατηνέχθην_: be borne down, sink
  / βαθύς _-εῖα, -ύ_: deep
][
  - ἦλθον … ἐπὶ τὸν μαργαρίτην, “I came to the pearl too”, does not fit the story. The Syriac has “I forgot (the pearl)”, and Nicetas μακρὰ χαίρειν εἰπὼν τῇ φροντίδι τοῦ μαργαρίτου, “bidding a long farewell to the care of the pearl”. Bonnet suggests ἐπελαθόμην δὲ καὶ τοῦ μαργαρίτου, “I forgot the pearl as well”, with two question marks.
  - For τροφῆς the Syriac has “oppression” in Wright’s rendering; Noeldeke suggests “food”.
]

// 14
#passage(head: [Chapter 110])[
  Ταῦτα δ’ ἐμοῦ° παθόντος καὶ οἱ πατέρες μου ᾔσθοντο καὶ ἔπαθον ὑπὲρ ἐμοῦ. Ἐκηρύχθη δὲ κήρυγμα ἐν τῇ βασιλείᾳ ἡμῶν ἵνα πάντες ἐπὶ τὰς ἡμετέρας ἀπαντῶσιν θύρας.
][
  / αἰσθάνομαι _aor. ᾐσθόμην_: perceive, notice
  / πάσχω ὑπέρ _+ gen._: suffer for, grieve for
  / κηρύσσω _aor. pass. ἐκηρύχθην_: proclaim
  / κήρυγμα _-ατος, τό_: proclamation
  / ἀπαντάω: come, present oneself
  / θύρα _-ας, ἡ_: door; pl.: the gates of a court
][
  - #ms[ταῦτα δέ μου. δ’ ἐμοῦ is Bonnet’s, with one question mark.]
  - The Syriac has “all this” for ταῦτα.
  - ἵνα … ἀπαντῶσιν: subjunctive after a past tense, as usual in later Greek.
]

// 15
#passage()[
  Καὶ τότε οἱ βασιλεῖς τῆς Παρθίας° καὶ οἱ ἐν τέλει καὶ οἱ Ἀνατολῆς πρωτεύοντες γνώμης ἐκράτησαν περὶ ἐμοῦ ἵνα μὴ ἔλθω ἐν Αἰγύπτῳ.
][
  / Παρθία _-ας, ἡ_: Parthia
  / οἱ ἐν τέλει: those in office, the authorities
  / πρωτεύω: be first; οἱ πρωτεύοντες: the leading men
  / γνώμη _-ης, ἡ_: resolution, decision
  / κρατέω _+ gen._: take hold of; γνώμης ἐκράτησαν: they took a decision (my reading)
][
  - #ms[Παρθενίας, “of virginity”. Παρθίας is in the Syriac and in Nicetas, and Bonnet calls it right. The same slip is in Bonnet’s text of the _Acts of Philip_: ἐν ὁρίοις Παρθενίας.]
  - ἵνα μὴ ἔλθω ἐν Αἰγύπτῳ, “that I should not go in Egypt”, does not fit: the prince is in Egypt already. The Syriac has “that I should not be left (in Egypt)”; Bonnet suggests λειφθῶ, with two question marks.
  - The Syriac leaves out καὶ τότε and has a stop before γνώμης, so that the kings and the leading men are among those who come to the gates (my reading). After πρωτεύοντες it adds “all”.
]

// 16
#passage()[
  Ἔγραψαν δέ μοι° καὶ οἱ δυνάσται σημαίνοντες οὕτως· “Παρὰ τοῦ πατρὸς βασιλέων βασιλέως° καὶ μητρὸς τὴν Ἀνατολὴν κατεχούσης καὶ ἀδελφοὺς αὐτῶν δευτέρους ἀφ’ ἡμῶν τῷ ἐν Αἰγύπτῳ υἱῷ ἡμῶν εἰρήνη.
][
  / γράφω _+ dat._: write to
  / δυνάστης _-ου, ὁ_: lord, ruler
  / σημαίνω: indicate; here: write as follows
  / βασιλεὺς βασιλέων: king of kings
  / κατέχω: hold, rule
  / δεύτερος _-α, -ον_: second
  / εἰρήνη _-ης, ἡ_: peace; the greeting of a letter
][
  - #ms[ἔγραψαν δέ με; βασιλεύς. μοι and βασιλέως are Bonnet’s, without a question mark, as in the Syriac.]
  - The Syriac has “and they wrote me a letter”, and for σημαίνοντες οὕτως “and sealed it”.
  - The letter begins as ancient letters do: “From A to B, greeting (εἰρήνη)”. ἀδελφοὺς αὐτῶν δευτέρους does not fit after παρά. Nicetas has ἀδελφοὶ ἐξ αὐτῶν τὴν γένεσιν ἔχοντες, “brothers who have their birth from them”. Bonnet suggests, after the Syriac, ἀδελφοῦ σου τοῦ δευτέρου, “your brother, the second (in rank) after us”, with two question marks.
  - After υἱῷ ἡμῶν Nicetas adds καὶ ἀδελφῷ, “and brother”.
]

// 17
#passage()[
  Ἀνάστηθι καὶ ἀνάνηψον ἐξ ὕπνου, καὶ τῶν ἐπιστολιμαίων ῥημάτων ἄκουσον, καὶ ὑπομνήσθητι υἱὸς βασιλέων ὑπάρχων. Δουλικὸν ὑπεισῆλθες ζυγόν· #fol[222] μνημόνευσον τῆς ἐσθῆτός σου τῆς χρυσοπάστου· μνημόνευσον τοῦ μαργαρίτου δι’ ὃν εἰς Αἴγυπτον ἀπεστάλης.
][
  / ἀνάστηθι: aor. imper. of ἀνίσταμαι, get up
  / ἀνανήφω _aor. ἀνένηψα_: become sober again
  / ἐπιστολιμαῖος _-α, -ον_: of a letter
  / ῥῆμα _-ατος, τό_: word
  / ὑπομνήσθητι: aor. imper. of ὑπομιμνήσκομαι
  / ὑπάρχω: be
  / δουλικός _-ή, -όν_: of a slave
  / ὑπεισέρχομαι _aor. ὑπεισῆλθον_: come under
  / ζυγός _-οῦ, ὁ_: yoke
  / ἀπεστάλην: aor. pass. of ἀποστέλλω
][
  - For ἐξ ὕπνου the Syriac has “from your sleep”. For δουλικὸν ὑπεισῆλθες ζυγόν it has “see the slavery: whom you serve!” (Wright, Bevan).
  - In the Syriac the two “remember” sentences come the other way round. For χρυσοπάστου it has “shining”, and it adds “and remember the glorious toga which you will put on and be adorned with”. Nicetas adds καὶ τὴν εἰδεχθῆ ταύτην καὶ ἄμορφον τῶν Αἰγυπτίων ἀπόρριψον, “and throw off this ugly, shapeless (garment) of the Egyptians”.
  - Compare Ephesians 5:14, “Awake, sleeper, and rise from the dead” (my comparison; Bonnet gives no references here).
]

// 18
#passage()[
  Ἐκλήθη δὲ τὸ ὄνομά σου ⟨ἐν⟩ βιβλίῳ° ζωῆς καὶ ⟨μετὰ⟩ τοῦ ἀδελφοῦ σου οὗ παρείληφας ἐν τῇ βασιλείᾳ ἡμῶν.”
][
  / ἐκλήθην: aor. pass. of καλέω; here: be called out, be read
  / βιβλίον _-ου, τό_: book
  / ζωή _-ῆς, ἡ_: life
  / παραλαμβάνω _perf. παρείληφα_: receive, take to oneself
][
  - #ms[τὸ ὄνομά σου βιβλίον ζωῆς καὶ τοῦ ἀδελφοῦ. ⟨ἐν⟩ βιβλίῳ and ⟨μετὰ⟩ are Bonnet’s, after the Syriac, with one question mark each.]
  - οὗ: genitive by attraction to ἀδελφοῦ (for ὅν), “whom you have received”.
  - For ἐκλήθη δέ the Syriac has “when it is called” (Macke: “it will be called”), for ζωῆς “of heroes”, and for οὗ παρείληφας perhaps “you will be”.
  - The book of life: Philippians 4:3; Revelation 3:5 (my references).
]

// 19
#passage(head: [Chapter 111])[
  Ὁ δὲ βασιλεὺς ὡς πρεσβευτὴς κατεσφραγίσατο διὰ τοὺς πονηροὺς τοὺς Βαβυλωνίων° παῖδας καὶ δαίμονας τυραννικοὺς Λαβυρίνθου°.
][
  / πρεσβευτής _-οῦ, ὁ_: ambassador
  / κατασφραγίζομαι: seal up
  / πονηρός _-ά, -όν_: wicked
  / δαίμων _-ονος, ὁ_: demon
  / τυραννικός _-ή, -όν_: tyrannical
][
  - #ms[τοὺς Βαβυλωνίους παῖδας; Λαβυρίνθους. Βαβυλωνίων and Λαβυρίνθου are Bonnet’s, with one question mark each.]
  - The object of κατεσφραγίσατο, the letter, is understood. The Syriac begins “my letter is a letter which the king (sealed)”, and has “with his right hand” for ὡς πρεσβευτής. It calls the place Sarbug.
  - After this the Syriac has: “it flew like an eagle, the queen of all birds; it flew and settled beside me, and became all speech”. Nicetas: αὕτη ἡ ἐπιστολὴ φῶς γέγονεν ἐμοὶ καὶ πῦρ καὶ τὸ ἐνόν μοι ζώπυρον ἀνάψασα εἰς ὕψος ἦρεν καὶ ἀετοῦ δίκην ἀνῇξεν ὥσπερ ὑπόπτερον, “this letter became light and fire for me; it kindled the spark in me and raised it on high, and like an eagle it sprang up, as if on wings”.
]

// 20
#passage()[
  Ἐγὼ δὲ πρὸς τὴν ταύτης φωνήν τε καὶ αἴσθησιν ἐξ ὕπνου †ἀνερμησάμην†, ἀναλαβὼν δὲ καὶ καταφιλήσας ἀνεγίνωσκον. Ἐγέγραπτο δὲ περὶ ἐκείνου τοῦ ἐν τῇ καρδίᾳ μου ἀναγεγραμμένου· καὶ ὑπεμνήσθην παραχρῆμα ὅτι βασιλέων εἰμὶ υἱὸς καὶ ἡ ἐλευθερία μου τὸ γένος μου ἐπεζήτει°.
][
  / ταύτης: of it, the letter
  / αἴσθησις _-εως, ἡ_: perception; here perhaps: its sound
  / ἀναλαμβάνω _aor. ἀνέλαβον_: take up
  / καταφιλέω: kiss
  / ἀναγινώσκω (= ἀναγιγνώσκω): read
  / ἐγέγραπτο: plpf. pass. of γράφω
  / ἀναγράφω _perf. pass. ἀναγέγραμμαι_: inscribe, record
  / παραχρῆμα: at once
  / ἐλευθερία _-ας, ἡ_: freedom; free birth
  / γένος _-ους, τό_: race, kin
  / ἐπιζητέω: seek after, long for
][
  - #ms[ἐπιζητεῖ. The imperfect ἐπεζήτει is Bonnet’s, with one question mark.]
  - ἀνερμησάμην is not a Greek word. The sense must be “I started up”; the Syriac has “I rose”. Bonnet guesses ἀνωρμησάμην (from ὁρμάω), with two question marks.
  - For αἴσθησιν the Syriac has “noise”. Before καταφιλήσας it seems to add “I loosed (it) and”.
  - περὶ ἐκείνου … ἀναγεγραμμένου: “about what was written in my heart”; the Syriac has “according to what …”.
  - ἡ ἐλευθερία μου τὸ γένος μου ἐπεζήτει: “my freedom longed for my own kind” (my reading). For τὸ γένος μου the Syriac has “its nature”.
]

// 21
#passage()[
  Ὑπεμνήσθην δὲ καὶ τοῦ μαργαρίτου ἐφ’ ὃν κατεπέμφθην εἰς Αἴγυπτον· ἠρχόμην δὲ ἐπάσμασι° κηλεῖν° τὸν δράκοντα τὸν φοβερόν, καὶ κατεπόνησα° τοῦτον ἐπονομάσας τὸ τοῦ πατρός μου ὄνομα.
][
  / καταπέμπω _aor. pass. κατεπέμφθην_: send down
  / ἄρχομαι _impf. ἠρχόμην + inf._: begin
  / ἔπασμα _-ατος, τό_: spell, charm (ἐπᾴδω, sing over)
  / κηλέω: charm, enchant
  / καταπονέω: wear down, overpower
  / ἐπονομάζω: name (over someone)
][
  - #ms[ἠρχόμην δὲ ἐφ’ ἅρμασιν ἐπὶ τὸν δράκοντα τον φοβερόν, “I went on chariots against the fearful serpent”; κατεπόνεσα. ἐπάσμασι κηλεῖν and κατεπόνησα are Bonnet’s, with one question mark each. The τον of Bonnet’s text has no accent; the type is broken.]
  - ἐπάσμασι κηλεῖν follows the Syriac, “I began to charm”, and Nicetas, ἐπῳδαῖς τε καὶ θείοις κατακηλήσας ἐπάσμασι, “having charmed (it) with incantations and divine spells”. As printed, Bonnet says, ἠρχόμην seems to have been taken from ἔρχομαι, “go”, instead of ἄρχομαι, “begin”.
  - For κατεπόνεσα Bonnet also suggests κατεκοίμισα, “I lulled it to sleep”, after the Syriac. The Syriac again calls the serpent “loud-breathing”, and after ὄνομα adds “and the name of the one next (to us in rank) and of my mother, the queen of the East”.
]

// 22
#passage()[
  Ἁρπάσας δὲ τὸν μαργαρίτην ἀπέστρεφον πρὸς τοὺς ἐμοὺς ἀποκομίσας πατέρας. Καὶ ἀποδυσάμενος τὸ ῥυπαρὸν ἔνδυμα ἐν τῇ αὐτῶν κατέλειψα χώρᾳ, ηὔθυνον δὲ αὐτίκα° τὴν ὁδὸν πρὸς τὸ φῶς τῆς κατὰ ἀνατολὴν πατρίδος.
][
  / ἁρπάζω _aor. ἥρπασα_: snatch, seize
  / ἀποστρέφω: turn back
  / ἀποκομίζω: carry home
  / ἀποδύομαι _aor. ἀπεδυσάμην_: take off
  / ῥυπαρός _-ά, -όν_: dirty
  / ἔνδυμα _-ατος, τό_: garment
  / κατέλειψα: later aor. of καταλείπω (= κατέλιπον), leave behind
  / εὐθύνω _impf. ηὔθυνον_: direct, steer
  / αὐτίκα: at once
  / κατὰ ἀνατολήν: in the East
][
  - #ms[ηὔθυνον δὲ αὐτὸ καὶ τὴν ὁδόν. αὐτίκα is Bonnet’s, after the Syriac, with one question mark.]
  - ἀποκομίσας: aorist participle where one expects a future, “to take it”. Bonnet suggests ⟨αὐτὸν⟩ ἀποκομίσαι, or moving ⟨καὶ⟩ ἀποκομίσας after μαργαρίτην, both with two question marks. For τοὺς ἐμοὺς πατέρας the Syriac has “my father’s house”.
  - The Syriac adds “their” after ἔνδυμα, and “to come” after ὁδόν.
]

// 23
#passage()[
  Καὶ εὗρον καθ’ ὁδὸν †διαιροῦσάν† με· αὐτὴ δέ, ὥσπερ φωνῇ #fol[223] χρησαμένη, ἀνέστησεν ὑπνωθέντα με, καὶ ὡδήγησέν με τῷ παρ’ αὐτῆς φωτί. Ἔστιν γὰρ ὅτε ἡ ἀπὸ σηρικῶν ἐσθὴς βασιλικὴ πρὸ τῶν ἐμῶν ὀφθαλμῶν.
][
  / καθ’ ὁδόν: on the way
  / διαιρέω: divide
  / χράομαι _aor. ἐχρησάμην + dat._: use
  / ἀνίστημι _aor. ἀνέστησα_: raise, rouse
  / ὑπνόω _aor. pass. ὑπνώθην_: fall asleep
  / ὁδηγέω _aor. ὡδήγησα_: guide
  / ἔστιν ὅτε: sometimes, at times
  / σηρικός _-ή, -όν_: silken; τὰ σηρικά: silks
  / βασιλικός _-ή, -όν_: royal
][
  - διαιροῦσάν με, “dividing me”, makes no sense. αὐτὴ δέ must be the letter (ἡ ἐπιστολή). Bonnet guesses ⟨τὴν ἐπιστολὴν τὴν⟩ διεγείρουσάν με, “the letter that roused me”, after the Syriac, with two question marks.
  - ἔστιν γὰρ ὅτε … ὀφθαλμῶν: “for at times the royal robe of silk (was) before my eyes” (my reading); the verb is left out. Wright, Macke and Bevan were unsure of the Syriac here, Bonnet says. Instead of τῶν ἐμῶν ὀφθαλμῶν the Syriac has “me”, and goes on: “and with its form, its voice and its guidance it urged me to hurry”. From this, Bonnet thinks, the Greek should be filled out.
]

// 24
#passage()[
  Ἀγούσης δέ με καὶ ἑλκούσης τῇ° στοργῇ° τὴν Λαβύρινθον° παρῆλθον· καὶ καταλείψας ἐπ’ ἀριστερὰ τὴν Βαβυλῶνα εἰς τὴν Μέσον ἀφικόμην τὴν μεγάλην οὖσαν παραλίαν.
][
  / ἄγω: lead
  / ἕλκω: draw, drag
  / στοργή _-ῆς, ἡ_: love, affection
  / ἐπ’ ἀριστερά: on the left
  / παραλία _-ας, ἡ_: sea-coast
][
  - #ms[τῆς στοργῆς; Βαβύρινθον. τῇ στοργῇ, after the Syriac, and Λαβύρινθον are Bonnet’s, with one question mark each.]
  - ἀγούσης … ἑλκούσης: genitive absolute; the subject, the letter, is understood: “as it led me and drew me with love”.
  - For Λαβύρινθον the Syriac has Sarbug, for Μέσον Maishan (see the list of names); after μεγάλην it adds “harbour of the merchants”.
  - Then the Syriac has a passage that the Greek lacks: “and my bright robe, which I had taken off, and the toga in which I had been wrapped, my parents had sent there from Ramtha and Reken by their treasurers, who could be trusted with them for their faithfulness”.
]

// 25
#passage(head: [Chapter 112])[
  Οὐκ ἐμνημόνευον δὲ τῆς λαμπρότητός μου· παῖς γὰρ ὢν ἔτι καὶ κομιδῇ νέος κατελελοίπειν αὐτὴν ἐν τοῖς τοῦ πατρὸς βασιλείοις·
][
  / λαμπρότης _-ητος, ἡ_: brightness, splendour
  / κομιδῇ: quite, altogether
  / κατελελοίπειν: plpf. of καταλείπω
][
  - τῆς λαμπρότητός μου, “my splendour”, is the robe; αὐτήν refers to it. The Syriac has “its form”: “I did not remember what it looked like”.
]

// 26
#passage()[
  ἐξαίφνης δὲ ἰδόντος μου τὴν ἐσθῆτα ὡσεὶ° ἐσόπτρῳ ὁμοιωθεῖσαν, καὶ ὅλον ἐμαυτὸν ἐπ’ αὐτῇ° ἐθεασάμην, καὶ ἔγνων καὶ εἶδον δι’ αὐτῆς ἐμαυτόν, ὅτι κατὰ μέρος διηρήμεθα ἐκ τοῦ αὐτοῦ ὄντες, καὶ πάλιν ἓν ἐσμεν διὰ μορφῆς μιᾶς.
][
  / ἐξαίφνης: suddenly
  / ὡσεί: as if, like
  / ἔσοπτρον _-ου, τό_: mirror
  / ὁμοιόω _aor. pass. ὡμοιώθην_: make like
  / θεάομαι _aor. ἐθεασάμην_: look at, behold
  / ἔγνων: aor. of γιγνώσκω
  / κατὰ μέρος: in part
  / διαιρέω _perf. pass. διῄρημαι_: divide
  / ἕν: one (neuter)
  / μορφή _-ῆς, ἡ_: form, shape
][
  - #ms[ὡς ἐν ἐσόπτρῳ; ἐπ’ αὐτήν. ὡσεί, after the Syriac, and αὐτῇ are Bonnet’s, with one question mark each.]
  - ἰδόντος μου … ἐθεασάμην: the genitive absolute again has the subject of the main verb. The καί before ὅλον then has nothing to join; Bonnet suggests deleting it, with a question mark.
  - The Syriac adds “I saw it all in my whole self”, and leaves out καὶ ἔγνων … ἐμαυτόν.
  - διηρήμεθα: so printed, for διῃρήμεθα. ὅτι … μιᾶς: “that we (the robe and I) were divided in part, though we come from the same, and are again one, in one form”.
]

// 27
#passage()[
  Οὐ μὴν ἀλλὰ καὶ αὐτοὺς τοὺς ταμειούχους τοὺς τὴν ἐσθῆτα κομίσαντας ἑώρων δύο, μορφὴ δὲ μία ἐπ’ ἀμφοτέρων, ἓν σύμβολον βασιλικὸν ἐν ἀμφοτέροις ἔκειτο· τὸ δὲ χρῆμα καὶ τὸν πλοῦτον ἐν χερσὶν εἶχον, καὶ ἀπεδίδουν μοι τιμήν·
][
  / οὐ μὴν ἀλλά: and what is more
  / ταμειοῦχος _-ου, ὁ_: treasurer (ταμεῖον, storeroom)
  / ἑώρων: impf. of ὁράω
  / ἀμφότεροι _-αι, -α_: both
  / σύμβολον _-ου, τό_: token, seal
  / κεῖμαι: lie, be set
  / χρῆμα _-ατος, τό_: thing; here: the treasure
  / πλοῦτος _-ου, ὁ_: wealth
  / ἀποδίδωμι _impf. ἀπεδίδουν_: give back; pay
  / τιμή _-ῆς, ἡ_: honour; value
][
  - The treasurers are those who, in the Syriac, brought the robe (end of ch. 111).
  - ἓν σύμβολον … ἔκειτο: the two bore one royal seal.
  - For τὸ δὲ χρῆμα … τιμήν the Syriac has “by the hands of him who gave back to me my deposit, and my wealth through them” (Macke: “my ornament”, Bevan: “my treasure”, for “my deposit”).
  - ἀπεδίδουν μοι τιμήν: “they paid me honour”, or “they handed me the precious (robe)” (my reading).
]

// 28
#passage()[
  Καὶ τὴν ἐσθῆτα τὴν εὐπρεπεστάτην, ἥτις ἐν φαιδροῖς χρώμασιν χρυσῷ πεποίκιλτο καὶ λίθοις τιμίοις καὶ μαργαρίταις χροιᾷ πρεπούσῃ· ἵδρυτο° ἐν ὕψει· καὶ ἡ εἰκὼν τοῦ τῶν βασιλέων βασιλέως° ὅλη δι’ ὅλης ⟨ἐπεποίκιλτο⟩· λίθοις σαμπφειρίνοις ἐν ὕψει ἐπεπήγεισαν ἁρμοδίως.
][
  / εὐπρεπής _-ές_: comely; superl. εὐπρεπέστατος
  / φαιδρός _-ά, -όν_: bright
  / ποικίλλω _plpf. pass. (ἐ)πεποίκιλτο_: embroider, work in many colours
  / τίμιος _-α, -ον_: precious
  / χροιά _-ᾶς, ἡ_: colour
  / πρέπω: suit; πρέπουσα, fitting
  / ἱδρύω _plpf. pass. ἵδρυτο_: set up, place
  / ὕψος _-ους, τό_: height; ἐν ὕψει: on high
  / εἰκών _-όνος, ἡ_: image
  / ὅλη δι’ ὅλης: all over
  / σαπφείρινος _-η, -ον_: of sapphire; printed σαμπφειρίνοις
  / πήγνυμι _plpf. ἐπεπήγειν_: fix; plpf.: be fixed
  / ἁρμοδίως: fittingly
][
  - #ms[ἵδρυντο; βασιλεύς; ὅλη δι’ ὅλης without ἐπεποίκιλτο. βασιλέως is Bonnet’s, without a question mark, after the Syriac (as in the letter, ch. 110). ἵδρυτο and ⟨ἐπεποίκιλτο⟩, after the Syriac, have one.]
  - τὴν ἐσθῆτα: another object of ἀπεδίδουν (my reading).
  - Bonnet also suggests, after the Syriac and with a question mark, the order πεποίκιλτο, χρυσῷ: “was embroidered in bright colours, with gold and precious stones and pearls”; and he would perhaps delete τῶν.
  - The Syriac has “beryls” for λίθοις τιμίοις, and names of stones for the pearls. For ἵδρυτο it has “was prepared”; it adds “and all its seams were fastened with adamant stones”, and has “like sapphire stones were its many colours” for the last words. Bonnet suggests λίθοι σαπφείρινοι, with two question marks.
]

// 29
#passage(head: [Chapter 113])[
  #fol[224] Ἑώρων δὲ αὖθις ὅτι δι’ ὅλων κινήσεις ἐξεπέμποντο γνώσεως, καὶ ἦν ἑτοίμη ἀφεῖναι λόγον· ἤκουον δὲ αὐτῆς ὁμιλούσης· “Ἐγώ εἰμι ἐκείνου τοῦ° πάντων ἀνθρώπων ἀνδρειοτάτου οὗ ἕνεκεν παρ’ αὐτῷ τῷ πατρὶ ἐνεγράφην· καὶ αὐτὸς δὲ ᾐσθόμην αὐτοῦ τῆς ἡλικίας.”
][
  / αὖθις: again; then
  / δι’ ὅλων: all through it
  / κίνησις _-εως, ἡ_: movement, stirring
  / ἐκπέμπω: send out
  / γνῶσις _-εως, ἡ_: knowledge
  / ἕτοιμος _-η, -ον_: ready
  / ἀφίημι _aor. inf. ἀφεῖναι_: let go; λόγον ἀφεῖναι, speak
  / ὁμιλέω: talk
  / ἀνδρεῖος _-α, -ον_: brave; superl. ἀνδρειότατος
  / οὗ ἕνεκεν: for whose sake
  / ἐγγράφω _aor. pass. ἐνεγράφην_: write in, enrol
][
  - #ms[τῶν πάντων. τοῦ is Bonnet’s, with one question mark.]
  - The robe is the subject: ἑτοίμη, αὐτῆς ὁμιλούσης. For ἐξεπέμποντο the Syriac has “were working”; Bonnet suggests ἐξεπονοῦντο, with two question marks. For ὁμιλούσης it has “the sound of its songs”, and it seems to add “which it uttered towards those who had brought it down”.
  - Of the robe’s words Bonnet says that the Greek is “obscure and uncertain”, and the Syriac “no less obscure”: “I am the one active in deeds, whom they brought up before my father, and I too noticed that my stature grew according to his labour”. He suggests αὐτή for αὐτός and ἐμαυτοῦ for αὐτοῦ, with two question marks each.
  - Where the robe’s words end is not clear; here they end with ἡλικίας (my reading).
]

// 30
#passage()[
  Αἱ δὲ κινήσεις αἱ βασιλικαὶ πᾶσαι ἐπανεπαύοντό μοι αὐξανούσης πρὸς ταύτης ὁρμάς· ἔσπευδεν ἐκ χειρὸς αὐτῶν° ὀρεγομένη ἐπὶ τὸν δεχόμενον αὐτήν. Κἀμὲ ὁ πόθος διήγειρεν ὁρμῆσαι εἰς ὑπάντησιν αὐτοῦ καὶ δέξασθαι αὐτήν.
][
  / ἐπαναπαύομαι _+ dat._: rest upon
  / αὐξάνω: grow
  / ὁρμή _-ῆς, ἡ_: impulse, urge
  / σπεύδω: hurry
  / ὀρέγομαι: stretch out, reach
  / κἀμέ: καὶ ἐμέ, “me too”
  / πόθος _-ου, ὁ_: longing
  / διεγείρω _aor. διήγειρα_: rouse
  / ὁρμάω _aor. inf. ὁρμῆσαι_: rush, set out
  / ὑπάντησις _-εως, ἡ_: meeting; εἰς ὑπάντησιν _+ gen._: to meet
][
  - #ms[ἐκ χειρὸς αὐτοῦ. αὐτῶν is Bonnet’s, with one question mark, after the Syriac, which has “and in the hands of those who gave it, it hurried so that I should take it”.]
  - αὐξανούσης πρὸς ταύτης ὁρμάς: Bonnet would move these words, with ⟨τὰς⟩ added, before αἱ δέ and join them with ἡλικίας, after the Syriac, where the stature grows “according to his labour”.
  - εἰς ὑπάντησιν αὐτοῦ: Bonnet suggests αὐτῆς, “to meet it”, with two question marks.
]

// 31
#passage()[
  †Ἐκταθεῖσαν† δὲ χρωμάτων ἐκοσμήθην°, καὶ τὴν στολήν μου τὴν βασιλικὴν ὑπερέχουσαν ἐστολισάμην δι’ ὅλου· ἐνδυσάμενος δὲ ἤρθην εἰς χώραν εἰρήνης ⟨καὶ⟩ σεβάσματος·
][
  / ἐκτείνω _aor. pass. part. ἐκταθείς_: stretch out
  / κοσμέω _aor. pass. ἐκοσμήθην_: adorn
  / ὑπερέχω: surpass
  / στολίζομαι _aor. ἐστολισάμην_: put on (a robe)
  / δι’ ὅλου: wholly
  / αἴρω _aor. pass. ἤρθην_: lift; pass.: rise, go up
  / σέβασμα _-ατος, τό_: object of worship; reverence
][
  - #ms[ἐκομίσθην, “I was brought”; εἰρήνης σεβάσματος. ἐκοσμήθην (or ἐκοσμίσθην) and ⟨καὶ⟩ are Bonnet’s, after the Syriac; the second has one question mark.]
  - ἐκταθεῖσαν, “stretched out”, fits nothing in the sentence. The Syriac has “I stretched out my hand and took it”, and “I was adorned with its beauty” before χρωμάτων.
  - For βασιλικὴν ὑπερέχουσαν the Syriac has “shining with colours”; Bonnet suggests βασιλικῆς, with two question marks.
]

// 32
#passage()[
  Καὶ τὴν κεφαλὴν κλίνας προσεκύνησα τοῦ πατρὸς τὸ φέγγος τοῦ ἀποστείλαντός μοι ταύτην, ὅτι ἐγὼ μὲν ἐποίησα τὰ προσταχθέντα, καὶ αὐτὸς ὁμοίως ὅπερ κατεπηγγείλατο· καὶ ἐν ταῖς θύραις τοῦ βασιλικοῦ τοῖς° ἐξ ἀρχῆς αὐτοῦ κατεμειγνύμην.
][
  / κλίνω _aor. ἔκλινα_: bend, bow
  / προσκυνέω _+ acc._: bow down to, worship
  / φέγγος _-ους, τό_: light, splendour
  / ταύτην: the robe
  / προστάσσω _aor. pass. προσετάχθην_: command
  / κατεπαγγέλλομαι: promise
  / τὸ βασιλικόν: the palace
  / ἐξ ἀρχῆς: from the beginning
  / καταμείγνυμαι _+ dat._: mingle with
][
  - #ms[τοῦ ἐξ ἀρχῆς. τοῖς is Bonnet’s, after the Syriac, with one question mark: “I mingled with those who had been his from the beginning” (my translation).]
  - ὅτι: “because”. καὶ αὐτὸς ὁμοίως: understand ἐποίησεν.
]

// 33
#passage()[
  Ἥσθη δὲ ἐπ’ ἐμοὶ καὶ εἰσεδέξατό με μετ’ αὐτοῦ ἐν τοῖς βασιλείοις· πάντες δὲ οἱ ὑπήκοοι αὐτοῦ εὐφήμοις φωναῖς ⟨αὐτὸν⟩ ὑμνοῦσιν· ὑπέσχετο δέ μοι καὶ εἰς τὰς τοῦ ⟨βασιλέων⟩ βασιλέως θύρας σὺν αὐτῷ ἀποσταλήσεσθαι°, ἵνα μετὰ τῶν ἐμῶν δώρων καὶ τοῦ μαργαρίτου ἅμα αὐτῷ φαινώμεθα τῷ βασιλεῖ.»
][
  / ἥδομαι _aor. ἥσθην_ (_ἐπί + dat._): be pleased (with)
  / εἰσδέχομαι: receive, admit
  / ὑπήκοος _-ου, ὁ_: subject
  / εὔφημος _-ον_: of good omen; of praise
  / ὑμνέω: sing the praise of
  / ὑπισχνέομαι _aor. ὑπεσχόμην_: promise
  / ἀποσταλήσεσθαι: fut. inf. pass. of ἀποστέλλω
  / δῶρον _-ου, τό_: gift
  / ἅμα _+ dat._: together with
  / φαίνομαι: appear
][
  - #ms[ὑμνοῦσιν, without αὐτόν; τοῦ βασιλέως; ἀποσταλεῖσθαι. ⟨αὐτὸν⟩, ⟨βασιλέων⟩ and ἀποσταλήσεσθαι are Bonnet’s, with one question mark each; the first two after the Syriac.]
  - ὑμνοῦσιν: present, “they sing”, among past tenses. For εὐφήμοις the Syriac is uncertain (Macke guesses “of lights”, Bevan “of praise”).
  - Here the hymn ends. In ch. 114 the story of Thomas in prison goes on.
]
