// Acts of John 92–105: reading text with vocabulary.
// Compile with: typst compile acts-of-john-92-105-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Greek: ° after a corrected word, ⟨ ⟩ added words, † † words that cannot be restored.
// The hymn (chs. 94–95) is set out with #hymn, one line per paragraph; #amen is the disciples' answer.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Acts of John 92–105", author: ())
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

// The hymn: one line per paragraph, set in a little.
#let hymn(body) = block(inset: (left: 5mm), above: 0.7em, below: 0.2em, {
  set par(spacing: 0.4em, leading: 0.7em, hanging-indent: 1.5em)
  body
})
#let amen = text(fill: luma(40%))[Ἀμήν.]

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
  #text(size: 17pt)[Acts of John 92–105] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    The Lord’s hymn and dance, and the cross of light. Greek text after Bonnet, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[197] show where a new page of Bonnet’s edition starts. The hymn is set out line by line; the disciples’ answer, #amen, is in grey.

  *The story so far.* This follows directly on chs. 87–91 (`acts-of-john-87-91-greek.pdf`). John is at Ephesus, telling the brethren how the Lord appeared to the apostles in many forms. He goes on: the Lord’s body was sometimes solid and sometimes not there at all (chs. 92–93). Before his arrest he sang a hymn while the disciples danced round him in a ring and answered “Amen” (94–96). While he was being crucified, he appeared to John in a cave on the Mount of Olives and showed him a cross of light (97–101). Then he was taken up (102), and John ends his speech with an exhortation (103–104).

  *The text.* Maximilian Bonnet, _Acta apostolorum apocrypha_ II.1 (Leipzig, 1898), pp. 196–203. Claude transcribed it and proofread it twice against the page images. The transcription, with all of Bonnet’s notes, is in `acts-of-john-92-105-greek.md`; the scan pages are in `source-pages/acts-of-john-92-105-greek-scans.pdf`. Claude also wrote the vocabulary and notes.

  *The witnesses.* Most of this survives in one manuscript (Vienna, hist. gr. 63, written in 1324), which Bonnet calls C. Parts of chs. 93–95 and 97–98 were read out at the Second Council of Nicaea (787), which condemned the book; the manuscripts of the council acts preserve them. Augustine quotes some lines of the hymn in Latin, in a letter (letter 237, to Ceretius: my identification).

  #colbreak()
  *A damaged text.* Bonnet prints the text with the mistakes of the manuscripts. Here the mistakes are corrected, so that the Greek can be read:
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a corrected word: ἐρῶ#text(size: 12pt)[°]. Bonnet’s reading is in the notes. The corrections are those that both Bonnet and the first editor, M. R. James (1897), make, that one of them makes and the other approves or adopts, or that Bonnet calls right. In two places they differ and Claude chose, and one misprint in Bonnet is corrected; the notes say so.
  - In the notes “James” is this editor, not the apostle. Robinson copied the manuscript for him; Thilo and Zahn edited the council’s quotations; Hilgenfeld wrote on James’s edition.
  - ⟨ ⟩ enclose words that the editors add.
  - † † enclose words that nobody has corrected with certainty. The notes give the best guesses.
  - Quotation marks, and capitals at the start of a sentence, are added. Some commas are too.

  *What to expect from this Greek.* The story (chs. 92–93, 97, 102–105) is simple Greek, close to that of the New Testament. The hymn is made of short paradoxes: “I want to be saved, and I want to save.” The speech at the cross (98–101) is the hardest part. The Lord there says that he did not suffer as people think (101: “you hear that I suffered, and I did not suffer”), and in chs. 100–101 the Greek is so damaged that some sentences cannot be construed.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀγαπητός _-ή, -όν_: beloved; ἀγαπητοί, “dear friends”
  / ἀμήν: amen, “so be it”
  / Δρουσιανή _-ῆς, ἡ_: Drusiana, a Christian woman of Ephesus
  / θέλω: want (= ἐθέλω)
  / Ἰησοῦς _-οῦ, ὁ_: Jesus; voc. Ἰησοῦ
  / Ἰωάννης _-ου, ὁ_: John; voc. Ἰωάννη
  / κύριος _-ου, ὁ_: lord, the Lord
  ], glosses[
  / λόγος _-ου, ὁ_: word; the Word (John 1:1)
  / μορφή _-ῆς, ἡ_: form, shape
  / ὄχλος _-ου, ὁ_: crowd
  / πάθος _-ους, τό_: suffering; the Passion
  / πάσχω _aor. ἔπαθον (also ἔπαθα), perf. πέπονθα_: suffer
  / σταυρός _-οῦ, ὁ_: cross; σταυρόω: crucify
  / χορεύω: dance (in a ring); χορεία _-ας, ἡ_: dance
  ])
]
#v(3mm)

// 1
#passage(head: [Chapter 92])[
  #fol[196] Πάλιν ποτὲ ἡμῶν πάντων τῶν μαθητῶν αὐτοῦ εἰς Γεννησαρὲτ ἐν ἑνὶ καθευδόντων° οἴκῳ, ἐγὼ μόνος ὑπὸ° τὸ ἱμάτιον ἐντυλιξάμενος ἐπετήρουν τί πράσσει, καὶ ἤκουσα τὸ πρῶτον λέγοντος αὐτοῦ· «Ἰωάννη, κάθευδε».
][
  / Γεννησαρέτ _ἡ, indecl._: Gennesaret, by the Sea of Galilee
  / καθεύδω: sleep
  / ἱμάτιον _-ου, τό_: cloak
  / ἐντυλίσσομαι _aor. ἐνετυλιξάμην_: wrap oneself up
  / ἐπιτηρέω: watch closely
  / τὸ πρῶτον: first
][
  - #ms[καθευδῶν τῷ οἴκῳ; ἀπὸ τὸ ἱμάτιον. καθευδόντων is James’s, which Bonnet calls right; both editors suggest ὑπό, with doubt. James also suggests τῷ ἱματίῳ.]
  - ἡμῶν … καθευδόντων is a genitive absolute: “when we were all asleep”. εἰς Γεννησαρέτ: εἰς for ἐν, as often in later Greek.
  - τί πράσσει: an indirect question keeps the tense of direct speech, “what he was doing”.
]

// 2
#passage()[
  Κἀγὼ τότε προσποιησάμενος τὸν καθεύδοντα εἶδον ἄλλον ὅμοιον αὐτὸν καθεύδοντά τινα, οὗ κἠκροασάμην λέγοντος τῷ κυρίῳ μου· «Ἰησοῦ, οὓς ἐξελέξω ἔτι σοι ἀπιστοῦσιν». Καὶ ὁ κύριός μου εἶπεν αὐτῷ· «Καλῶς λέγεις· ἄνθρωποι° γάρ εἰσιν».
][
  / προσποιέομαι: pretend (to be)
  / ὅμοιος _-α, -ον + dat._: like
  / κἠκροασάμην: καὶ ἠκροασάμην, aor. of ἀκροάομαι _+ gen._, listen to
  / ἐκλέγομαι _aor. ἐξελεξάμην_: choose
  / ἀπιστέω _+ dat._: not believe, not trust
][
  - #ms[ἄνθρωπος. ἄνθρωποι is James’s: “rightly, it seems” (Bonnet).]
  - ἄλλον ὅμοιον αὐτόν: “another, like him”. Bonnet suggests αὐτοῦ or αὐτῷ, with doubt; Hilgenfeld also reads αὐτῷ. The second καθεύδοντα may be written twice by mistake (Bonnet); James reads κατελθόντα, “come down”.
  - The manuscript has οὐκηκροασάμην; οὗ καὶ ἠκροασάμην (James) is the same as Bonnet’s οὗ κἠκροασάμην.
  - James prints ἀπιστοῦσιν; as a question.
]

// 3
#passage(head: [Chapter 93])[
  Ἑτέραν δὲ ὑμῖν δόξαν ἐρῶ°, ἀδελφοί· ποτὲ βουλόμενος αὐτὸν κρατῆσαι ἐν ὑλώδει καὶ παχεῖ σώματι προσέβαλλον· ἄλλοτε δέ ποτε πάλιν ψηλαφῶντός μου αὐτὸν ἄυλον ἦν καὶ ἀσώματον τὸ ὑποκείμενον καὶ ὡς μηδὲ ὅλως ὄν.
][
  / δόξα _-ης, ἡ_: glory; here: a glorious thing
  / κρατέω _+ acc._: take hold of
  / ὑλώδης _-ες_: material, made of matter (ὕλη)
  / παχύς _-εῖα, -ύ_: thick, solid
  / προσβάλλω _ἐν_: come upon, touch
  / ποτὲ … ἄλλοτε δέ ποτε: at one time … at another
  / ψηλαφάω: touch, feel
  / ἄυλος _-ον_: immaterial
  / ἀσώματος _-ον_: without a body
  / τὸ ὑποκείμενον: what lies beneath, the substance
  / μηδὲ ὅλως: not at all
][
  - #ms[ὁρῶ, “I see”. Bonnet and James read ἐρῶ, “I shall tell”.]
  - From ποτέ on, the council of Nicaea quotes the text (to ch. 95).
  - ψηλαφῶντός μου is a genitive absolute. ψηλαφάω recalls 1 John 1:1, αἱ χεῖρες ἡμῶν ἐψηλάφησαν.
]

// 4
#passage()[
  Εἰ δὲ ὑπό τινός ποτε τῶν φαρισαίων κληθεὶς εἰς κλῆσιν ἐπορεύετο, συναπῄειμεν αὐτῷ· καὶ ἑκάστῳ παρετίθετο ἄρτος εἷς ὑπὸ #fol[197] τῶν κεκληκότων, ἐν οἷς καὶ αὐτὸς ἐλάμβανεν ἕνα· τὸν δὲ αὐτοῦ εὐλογῶν διεμέριζεν ἡμῖν· καὶ ἐκ τοῦ βραχέος ἕκαστος ἐχορτάζετο, καὶ οἱ ἡμῶν ἄρτοι ὁλόκληροι ἐφυλάσσοντο, ὥστε ἐκπλήττεσθαι τοὺς καλοῦντας αὐτόν.
][
  / φαρισαῖος _-ου, ὁ_: Pharisee
  / κλῆσις _-εως, ἡ_: invitation; here: a dinner one is invited to
  / συνάπειμι _(εἶμι), impf. συναπῄειν_: go along with
  / παρατίθεμαι _pass._: be set before (+ dat.)
  / ὁ κεκληκώς: the host (perf. part. of καλέω)
  / εὐλογέω: bless
  / διαμερίζω: divide, share out
  / βραχύς _-εῖα, -ύ_: short, small
  / χορτάζομαι: eat one’s fill
  / ὁλόκληρος _-ον_: whole, untouched
  / ἐκπλήττομαι: be amazed
][
  - εἰ … ἐπορεύετο: “whenever he went”.
  - ἐν οἷς: “among whom”. τὸν δὲ αὐτοῦ: understand ἄρτον.
  - Meals in Pharisees’ houses: Luke 7:36; 14:1. Bonnet compares the feeding of the crowds, John 6:7 and Mark 8:8.
]

// 5
#passage()[
  Ἐβουλόμην δὲ πολλάκις σὺν αὐτῷ βαδίζων ἴχνος αὐτοῦ ἐπὶ τῆς γῆς ἰδεῖν εἰ φαίνεται· ἑώρων γὰρ αὐτὸν ἀπὸ τῆς γῆς ἑαυτὸν ἐπαίροντα· καὶ οὐδέποτε εἶδον.
][
  / βαδίζω: walk
  / ἴχνος _-ους, τό_: footprint
  / ἑώρων: impf. of ὁράω
  / ἐπαίρω: lift up
][
  - ἴχνος … ἰδεῖν εἰ φαίνεται: “to see whether a footprint showed”. The subject of the question is put first, as the object of ἰδεῖν; the council acts have ἰδεῖν εἰ before ἴχνος.
]

// 6
#passage()[
  Καὶ ταῦτα ὑμῖν ἔτι ὥσπερ προτροπῆς ἕνεκεν, ἀδελφοί, τῆς ἐπ’ αὐτὸν πίστεως ὁμιλῶ· τὰ γὰρ μεγαλεῖα αὐτοῦ καὶ θαυμάσια τὸ νῦν σεσιγήσθω, ἄρρητα ὄντα καὶ τάχα οὐ δυνάμενα οὔτε λέγεσθαι οὔτε ἀκούεσθαι.
][
  / προτροπή _-ῆς, ἡ_: encouragement
  / ἕνεκεν _+ gen., often after its noun_: for the sake of
  / ὁμιλέω: talk; here + acc.: speak of
  / μεγαλεῖα _-ων, τά_: great deeds
  / θαυμάσια _-ων, τά_: wonders
  / σιγάω: keep silent about; perf. pass. imper. σεσιγήσθω, “let it be kept silent”
  / τὸ νῦν: for now
  / ἄρρητος _-ον_: unspeakable
  / τάχα: perhaps
][
  - προτροπῆς … τῆς ἐπ’ αὐτὸν πίστεως: “to encourage your faith in him”.
  - τὰ μεγαλεῖα … σεσιγήσθω: a neuter plural subject with a singular verb.
]

// 7
#passage(head: [Chapter 94])[
  Πρὶν δὲ συλληφθῆναι αὐτὸν ὑπὸ τῶν ἀνόμων καὶ ὑπὸ ἀνόμου ὄφεως νομοθετουμένων Ἰουδαίων, συναγαγὼν πάντας ἡμᾶς ἔφη· «Πρίν με ἐκείνοις παραδοθῆναι, ὑμνήσωμεν τὸν πατέρα, καὶ οὕτως ἐξέλθωμεν ἐπὶ τὸ προκείμενον».
][
  / συλλαμβάνω _aor. pass. συνελήφθην_: arrest
  / ἄνομος _-ον_: lawless
  / ὄφις _-εως, ὁ_: snake
  / νομοθετέω: give laws to; pass.: be given laws
  / παραδίδωμι _aor. pass. παρεδόθην_: hand over
  / ὑμνέω: sing a hymn (to)
  / τὸ προκείμενον: what lies ahead
][
  - The hymn after the Last Supper: Mark 14:26, καὶ ὑμνήσαντες ἐξῆλθον εἰς τὸ ὄρος τῶν ἐλαιῶν.
  - ὑπὸ ἀνόμου ὄφεως νομοθετουμένων: “who take their law from a lawless serpent”, a play on ἄνομος and νόμος.
]

// 8
#passage()[
  Κελεύσας οὖν ἡμῖν ὥσπερ γῦρον ποιῆσαι, ἀποκρατούντων τὰς ἀλλήλων χεῖρας, ἐν μέσῳ δὲ αὐτὸς γενόμενος ἔλεγεν· «Τὸ ἀμὴν ἐπακούετέ μοι».
][
  / γῦρος _-ου, ὁ_: ring, circle
  / ἀποκρατέω: hold fast
  / ἐπακούω _+ dat._: answer, respond to
][
  - ἀποκρατούντων: a genitive absolute whose subject is understood: “(we) holding each other’s hands”. The manuscript has ἀπὸκρατόντας; James reads ἀποκρατοῦντας.
  - Τὸ ἀμὴν ἐπακούετέ μοι: “answer me with the Amen”. The manuscript has ὑπακοῦεται; Thilo hesitantly suggested ὑπακούετε, and James printed it.
]

// 9
#passage()[
  Ἤρξατο οὖν ὕμνον ὑμνεῖν καὶ λέγειν· «Δόξα σοι, πάτερ». Καὶ ἡμεῖς κυκλεύοντες ἐπηκούομεν αὐτῷ τὸ ἀμήν.
  #hymn[
    Δόξα σοι, λόγε· δόξα σοι, χάρις. #amen

    Δόξα σοι, τὸ πνεῦμα· δόξα σοι, ἅγιε· δόξα σου τῇ δόξῃ. #amen

    Αἰνοῦμέν σε, πάτερ· εὐχαριστοῦμέν σοι, φῶς, ἐν ᾧ σκότος οὐκ οἰκεῖ. #amen
  ]
][
  / κυκλεύω: go round in a ring
  / χάρις _-ιτος, ἡ_: grace
  / αἰνέω: praise
  / εὐχαριστέω _+ dat._: thank
  / σκότος _-ους, τό_: darkness
  / οἰκέω: dwell
][
  - Bonnet prints the hymn as prose; here it is set out line by line.
  - λόγε: the Word of John 1:1. φῶς ἐν ᾧ σκότος οὐκ οἰκεῖ recalls 1 John 1:5, ὁ θεὸς φῶς ἐστιν καὶ σκοτία ἐν αὐτῷ οὐκ ἔστιν οὐδεμία.
]

// 10
#passage(head: [Chapter 95])[
  Ἐφ’ ᾧ δὲ εὐχαριστοῦμεν, λέγω·
  #hymn[
    Σωθῆναι θέλω καὶ σῶσαι θέλω. #amen

    Λυθῆναι θέλω καὶ λῦσαι θέλω. #amen

    Τρωθῆναι θέλω καὶ τρῶσαι θέλω. #amen

    Γεννᾶσθαι θέλω καὶ γεννᾶν θέλω. #amen

    Φαγεῖν θέλω καὶ βρωθῆναι θέλω. #fol[198] #amen

    Ἀκούειν θέλω καὶ ἀκούεσθαι θέλω. #amen
  ]
][
  / ἐφ’ ᾧ: for what, for which reason
  / σῴζω _aor. ἔσωσα, aor. pass. ἐσώθην_: save
  / λύω: loose, set free
  / τιτρώσκω _aor. ἔτρωσα, aor. pass. ἐτρώθην_: wound
  / γεννάω: beget; pass.: be born
  / βιβρώσκω _aor. pass. ἐβρώθην_: eat; pass.: be eaten
][
  - Ἐφ’ ᾧ δὲ εὐχαριστοῦμεν, λέγω: “and I say what we give thanks for”: the lines that follow. The manuscript has εὐχαριστοῦντες λόγῶ.
  - Each line pairs an active with a passive. Augustine has saluare uolo et saluari uolo, soluere uolo et solui uolo, generari uolo.
]

// 11
#passage()[
  #hymn[
    Νοηθῆναι θέλω νοῦς ὢν ὅλος. #amen

    Λούεσθαι° θέλω καὶ λούειν θέλω. #amen

    Ἡ χάρις χορεύει· αὐλῆσαι θέλω· ὀρχήσασθε πάντες. #amen

    Θρηνῆσαι θέλω· κόψασθε πάντες. #amen
  ]
][
  / νοέω: perceive, understand; pass.: be understood
  / νοῦς _νοῦ, ὁ_: mind
  / λούω: wash; mid.: wash oneself, bathe
  / αὐλέω: play the pipe
  / ὀρχέομαι: dance
  / θρηνέω: lament
  / κόπτομαι: beat one’s breast in mourning
][
  - #ms[Λούσασθαι. λούεσθαι, matching λούειν, is Thilo’s: “rightly, it seems” (Bonnet).]
  - Compare Matthew 11:17, ηὐλήσαμεν ὑμῖν καὶ οὐκ ὠρχήσασθε· ἐθρηνήσαμεν καὶ οὐκ ἐκόψασθε (my comparison). Augustine has cantare uolo et saltate cuncti and plangere uolo tundite uos omnes.
]

// 12
#passage()[
  #hymn[
    Ὀγδοὰς μία ἡμῖν συμψάλλει. #amen

    Ὁ δωδέκατος ἀριθμὸς ἄνω χορεύει. #amen

    Τῷ δὲ †ὅλων ὦ† χορεύειν ὑπάρχει. #amen

    Ὁ μὴ χορεύων τὸ γινόμενον ἀγνοεῖ. #amen
  ]
][
  / ὀγδοάς _-άδος, ἡ_: the number eight; a group of eight
  / συμψάλλω _+ dat._: sing (to the harp) together with
  / ὁ δωδέκατος ἀριθμός: the number twelve
  / ἄνω: above, on high
  / ὑπάρχει _+ dat. + inf._: it is someone’s part to
  / ἀγνοέω: not know
][
  - From Ὀγδοάς the council acts skip to ch. 97, saying only “and after other things”. For the rest of the hymn the manuscript and Augustine are the only witnesses.
  - Eight and twelve: in some teachings of the second century, numbers of heavenly powers (my explanation).
  - τῷ δὲ ὅλων ὦ is not understood. Bonnet guesses τῷ δὲ ὅλῳ ἄνω, “it is the part of the whole on high to dance” (compare ἄνω above); Hilgenfeld τῷ δὲ ὅλῳ ΑΩ, comparing Rev. 1:8, “I am the Alpha and the Omega”. James read τὸ δὲ ὅλον ᾧ χορεύειν ὑπάρχει.
]

// 13
#passage()[
  #hymn[
    Φεύγειν° θέλω καὶ μένειν θέλω. #amen

    Κοσμεῖν θέλω καὶ κοσμεῖσθαι° θέλω. #amen

    Ἑνωθῆναι θέλω καὶ ἑνῶσαι° θέλω. #amen

    Οἶκον οὐκ ἔχω καὶ οἴκους ἔχω. #amen

    Τόπον οὐκ ἔχω καὶ τόπους ἔχω. #amen

    Ναὸν οὐκ ἔχω καὶ ναοὺς ἔχω. #amen
  ]
][
  / κοσμέω: order; adorn
  / ἑνόω _aor. pass. ἡνώθην_: unite
  / ναός _-οῦ, ὁ_: temple
][
  - #ms[Φυγεῖν; κοσμὰς; νῶσαι. φεύγειν, matching μένειν, is Bonnet’s and James’s; κοσμεῖσθαι and ἑνῶσαι are James’s, which Bonnet calls right.]
  - Augustine has ornare uolo et ornari uolo.
]

// 14
#passage()[
  #hymn[
    Λύχνος εἰμί σοι τῷ βλέποντί με. #amen

    Ἔσοπτρόν εἰμί σοι τῷ νοοῦντί με. #amen

    Θύρα εἰμί σοι ⟨τῷ⟩ κρούοντί με. #amen

    Ὁδός εἰμί σοι παροδίτῃ.
  ]
][
  / λύχνος _-ου, ὁ_: lamp
  / ἔσοπτρον _-ου, τό_: mirror
  / θύρα _-ας, ἡ_: door
  / κρούω: knock
  / παροδίτης _-ου, ὁ_: passer-by, traveller
][
  - ⟨τῷ⟩ is added by Bonnet and James, as in the lines before. After παροδίτῃ Bonnet asks whether ⟨Ἀμήν⟩ has been lost.
  - The Lamb is the lamp of the heavenly city: Rev. 21:23. “I am the door”, “I am the way”: John 10:9; 14:6.
  - Augustine has lucerna sum tibi ille qui me uides; ianua sum tibi quicumque me pulsas.
]

// 15
#passage(head: [Chapter 96])[
  Ὑπακούων° δέ μου τῇ χορείᾳ ἴδε σεαυτὸν ἐν ἐμοὶ λαλοῦντι, καὶ ἰδὼν ὃ πράσσω° τὰ μυστήριά μου σίγα. Ὁ χορεύων, νόει ὃ πράσσω, ὅτι σόν ἐστιν τοῦτο ⟨τὸ⟩ τοῦ ἀνθρώπου πάθος ὃ μέλλω πάσχειν·
][
  / ὑπακούω _+ dat._: answer, respond to
  / λαλέω: speak
  / μυστήριον _-ου, τό_: secret, mystery; secret rite
  / σιγάω: be silent; + acc.: keep secret
][
  - #ms[ὑπακούω; πράσσων. Bonnet suggests ὑπακούων, “responding to my dance, see yourself …”; James reads ὑπάκουε, “respond to my dance”. Claude chose Bonnet’s. πράσσω is Bonnet’s and James’s. ⟨τὸ⟩ is added by both, with doubt.]
  - ἐν ἐμοὶ λαλοῦντι: “in me, who am speaking”. Bonnet asks whether λαλοῦντα is meant: “see yourself speaking in me”.
  - ὁ χορεύων: nominative for vocative, “you who dance”. σόν ἐστιν …: “this suffering of man that I am about to suffer is yours”.
]

// 16
#passage()[
  Οὐ γὰρ ἐδύνου ὅλως συνιδεῖν ὃ πάσχεις, εἰ μή σοι λόγος ὑπὸ πατρὸς ἐστάλην. Ὁ ἰδὼν ὃ πάσχω, ὡς πάσχοντα εἶδες, καὶ ἰδὼν οὐκ ἔστης, ἀλλ’ ἐκινήθης ὅλος. Κινηθεὶς σοφίζειν στρωμνὴν με° ἔχεις· ἐπαναπάηθί μοι.
][
  / ἐδύνου: impf. 2 sg. of δύναμαι (= ἐδύνω)
  / συνοράω _aor. συνεῖδον_: see clearly, understand
  / στέλλω _aor. pass. ἐστάλην_: send
  / ἔστην: aor. of ἵσταμαι, stand (still)
  / κινέω: move
  / σοφίζω: make wise
  / στρωμνή _-ῆς, ἡ_: bed
  / ἐπαναπαύομαι _aor. pass. imper. ἐπαναπάηθι + dat._: rest on
][
  - #ms[μὲν. με is James’s: “very well” (Bonnet).]
  - εἰ μή σοι λόγος ὑπὸ πατρὸς ἐστάλην: “had I, the Word, not been sent to you by the Father” (compare 1 John 4:14). Bonnet suggests ἐστάλη, “had the Word not been sent”, with great doubt; James suspects πάσχω for πάσχεις.
  - Ὁ ἰδὼν ὃ πάσχω: “you who saw what I suffer”. κινηθεὶς σοφίζειν: “moved to make wise”; Bonnet doubts whether the words are sound, Hilgenfeld defends them.
  - στρωμνήν με ἔχεις: “you have me as a bed”.
]

// 17
#passage()[
  Τίς εἰμι ἐγὼ γνώσῃ° ὅταν ἀπέλθω. Ὃ νῦν ὁρῶμαι, τοῦτο οὐκ εἰμί· ⟨ὃ δέ εἰμι⟩ ὄψει ὅταν σὺ ἔλθῃς. Εἰ τὸ πάσχειν ᾔδεις, τὸ μὴ παθεῖν ἂν εἶχες. Τὸ παθεῖν σὺ γνῶθι°, καὶ τὸ μὴ παθεῖν ἕξεις. Ὃ σὺ μὴ οἶδας αὐτός σε διδάξω. Θεός εἰμι σοῦ, οὐ τοῦ προδότου.
][
  / γνώσομαι: fut. of γιγνώσκω
  / ὄψει: fut. 2 sg. of ὁράω (= ὄψῃ)
  / ᾔδεις: plpf. of οἶδα, “you knew”
  / οἶδας: later form of οἶσθα
  / προδότης _-ου, ὁ_: traitor
][
  - #ms[γνῶ, “I know”; σύγγνωθι, “forgive”. γνώσῃ is Bonnet’s and James’s; σὺ γνῶθι is James’s: “perhaps rightly” (Bonnet). ⟨ὃ δέ εἰμι⟩ is added by Bonnet, and James put it in his text.]
  - Bonnet compares John 13:7, ὃ ἐγὼ ποιῶ σὺ οὐκ οἶδας ἄρτι, γνώσῃ δὲ μετὰ ταῦτα.
  - Εἰ … ᾔδεις, … ἂν εἶχες: an unreal condition. θεός εἰμι σοῦ: “I am your God”. The traitor is Judas.
]

// 18
#passage()[
  Ῥυθμί#fol[199]ζεσθαι θέλω ψυχαῖς ἁγίαις ἐπ’ ἐμέ. Τὸν λόγον γνῶθι τῆς σοφίας. Πάλιν ⟨σὺν⟩ ἐμοὶ λέγε· «Δόξα σοι, πάτερ· δόξα σοι, λόγε· δόξα σοι, πνεῦμα ἅγιον».
][
  / ῥυθμίζω: bring into rhythm, set in order; pass.: keep time
  / σοφία _-ας, ἡ_: wisdom
][
  - ⟨σὺν⟩ is added by Bonnet, with doubt; James put it in his text.
  - ῥυθμίζεσθαι … ἐπ’ ἐμέ: “I want to be kept in time by holy souls”; ἐπ’ ἐμέ is hard. Bonnet guesses ψυχαῖς ἁγίαις ⟨ἐλπιζούσαις⟩ ἐπ’ ἐμέ, “that hope in me”, with doubt. James punctuates ἁγίαις· ἐπ’ ἐμοὶ τὸν λόγον γνῶθι τῆς σοφίας, “in me know the word of wisdom”.
]

// 19
#passage()[
  Τὸ δὲ ἐμὸν †ἠθελήσωμην† γνῶναι. Λόγῳ° ἅπαξ ἔπαιξα πάντα, καὶ οὐκ ἐπῃσχύνθην° ὅλως. Ἐγὼ ἐσκίρτησα· σὺ δὲ νόει τὸ πᾶν, καὶ νοήσας λέγε· «Δόξα σοι, πάτερ». #amen
][
  / ἅπαξ: once
  / παίζω _aor. ἔπαιξα_: play; also: mock
  / ἐπαισχύνομαι _aor. ἐπῃσχύνθην_: be ashamed
  / σκιρτάω: leap, dance for joy
][
  - #ms[ἠθελήσώμην (printed with two accents); λόγον; ἐπαισχύνθην. λόγῳ is Bonnet’s and James’s; ἐπῃσχύνθην is James’s: “perhaps rightly” (Bonnet).]
  - ἠθελήσωμην is not a form. Zahn tried τὴν δὲ ἐμὴν εἰ θέλεις γνώμην γνῶναι, “if you want to know my mind”; Bonnet suggests εἰ θέλεις ὃ ἤμην, “if you want (to know) what I was”, with doubt.
  - Augustine has uerbo illusi cuncta et non sum lusus in totum, “with a word I mocked all things, and was not mocked at all”. Bonnet suggests ἐπαίχθην, “I was mocked”, with doubt.
  - Here the hymn ends.
]

// 20
#passage(head: [Chapter 97])[
  Ταῦτα, ἀγαπητοί, χορεύσας μεθ’ ἡμῶν ὁ κύριος ἐξῆλθεν· καὶ ἡμεῖς ὥσπερ πλανηθέντες ἢ καὶ ἀποκοιμηθέντες ἄλλος ἀλλαχόσε πεφεύγειμεν. Ἐγὼ μὲν οὖν ἰδὼν αὐτὸν πάσχοντα οὐδὲ προσέμεινα αὐτοῦ τῷ πάθει, ἀλλ’ ἔφυγον εἰς τὸ ὄρος τῶν ἐλαιῶν κλαίων ἐπὶ τῷ συμβεβηκότι.
][
  / πλανάομαι _aor. ἐπλανήθην_: wander, go astray
  / ἀποκοιμάομαι _aor. ἀπεκοιμήθην_: fall asleep
  / ἄλλος ἀλλαχόσε: one this way, another that way
  / πεφεύγειμεν: plpf. of φεύγω (= ἐπεφεύγεμεν)
  / προσμένω _+ dat._: stay with, stay for
  / ἐλαία _-ας, ἡ_: olive tree
  / τὸ συμβεβηκός: what has happened
][
  - The council acts take up the text again here, to the end of the list in ch. 98. For πεφεύγειμεν the manuscript C has φεύγημεν, the council manuscripts ἐπεφεύγειμεν, πεφεύγομεν or πεφεύγαμεν; James reads πεφεύγαμεν.
  - The disciples scatter: Mark 14:50; John 16:32.
]

// 21
#passage()[
  Καὶ ὅτε τῷ ἀρουβάτῳ ἀπεκρεμάσθη, ὥρας ἕκτης ἡμερινῆς σκότος ἐφ’ ὅλης τῆς γῆς ἐγεγόνει. Καὶ στὰς ὁ κύριός μου ἐν μέσῳ τοῦ σπηλαίου καὶ φωτίσας αὐτὸ εἶπεν· «Ἰωάννη, τῷ κάτω ὄχλῳ ἐν Ἱεροσολύμοις σταυροῦμαι καὶ λόγχαις νύσσομαι καὶ καλάμοις, καὶ ὄξος τε καὶ χολὴν ποτίζομαι.
][
  / ἀποκρεμάννυμι _aor. pass. ἀπεκρεμάσθην_: hang up
  / ἡμερινός _-ή, -όν_: of the day; ὥρας ἕκτης ἡμερινῆς, at noon
  / ἐγεγόνει: plpf. of γίγνομαι
  / σπήλαιον _-ου, τό_: cave
  / φωτίζω: light up
  / κάτω: below
  / Ἱεροσόλυμα _-ων, τά_: Jerusalem
  / λόγχη _-ης, ἡ_: spear
  / νύσσω: pierce
  / κάλαμος _-ου, ὁ_: reed
  / ὄξος _-ους, τό_: sour wine
  / χολή _-ῆς, ἡ_: gall
  / ποτίζω: give to drink; pass. + acc.: be given to drink
][
  - τῷ ἀρουβάτῳ: printed so. The manuscript C has τῆ ἀροῦβα. Hilgenfeld defends the word, writing it in Hebrew letters (ערובתא, my reading of the small print): the Aramaic word for the eve of the Sabbath, that is Friday, “when he was hung up on the Friday” (my explanation). The council manuscripts change it: τῷ σταυρῷ, “on the cross” (O); τὸ ἆρον ἐβοῦτο, “‘Take him away!’ was shouted” (y, e; John 19:15), which Bonnet calls attractive but false. James reads τῇ σταυροῦ βάτῳ, “on the thorn bush of the cross”.
  - The darkness: Mark 15:33. The spear, the reed, the sour wine and the gall: John 19:34; Mark 15:19, 36; Matthew 27:34.
  - τῷ κάτω ὄχλῳ: “for the crowd below”, as they see it.
]

// 22
#passage()[
  Σοὶ δὲ λαλῶ, καὶ ὃ λαλῶ ἄκουσον. Ἐγώ σοι ὑπέβαλον ἀνελθεῖν εἰς τοῦτο τὸ ὄρος, ὅπως ἀκούσῃς ἃ δεῖ μαθητὴν παρὰ διδασκάλου μανθάνειν καὶ ἄνθρωπον παρὰ θεοῦ».
][
  / ὑποβάλλω _+ dat. + inf._: put it into someone’s mind to
  / ἀνέρχομαι _aor. ἀνῆλθον_: go up
][
  - ἃ δεῖ μαθητὴν … μανθάνειν: “what a disciple must learn from a teacher, and a man from God”.
]

// 23
#passage(head: [Chapter 98])[
  Καὶ εἰπὼν ταῦτα ἔδειξέν μοι σταυρὸν φωτὸς πεπηγμένον, καὶ περὶ τὸν σταυρὸν ὄχλον πολύν, μίαν μορφὴν μὴ ἔχοντα· καὶ ἐν αὐτῷ ἦν μορφὴ μία καὶ ἰδέα ὁμοία.
][
  / πήγνυμι _perf. pass. πέπηγμαι_: fix, set up firmly
  / ἰδέα _-ας, ἡ_: look, appearance
][
  - ἐν αὐτῷ: “in the cross”. The crowd round it has many forms; in ch. 100, though, it is “of one form”, and those in the cross have many (my explanation). James therefore reorders: καὶ ἐν αὐτῷ ἦν μορφὴ μία καὶ ἰδέα μία· καὶ ἐν τῷ σταυρῷ ἄλλον τινὰ ὄχλον μίαν μορφὴν μὴ ἔχοντα. Bonnet: “cleverly; but see Hilgenfeld”.
  - For ὁμοία C has μία; Zahn found ὁμοία strange.
]

// 24
#passage()[
  Αὐτὸν #fol[200] δὲ τὸν κύριον ἐπάνω τοῦ σταυροῦ ἑώρων, σχῆμα μὴ ἔχοντα ἀλλά τινα φωνὴν μόνον, φωνὴν δὲ οὐ ταύτην τὴν ἡμῖν συνήθη, ἀλλά τινα ἡδεῖαν καὶ χρηστὴν καὶ ἀληθῶς θεοῦ, λέγουσαν πρός με· «Ἰωάννη, ἕνα δεῖ παρ’ ἐμοῦ ταῦτα ἀκοῦσαι· ἑνὸς γὰρ χρῄζω τοῦ μέλλοντος ἀκούειν.
][
  / ἐπάνω _+ gen._: above
  / σχῆμα _-ατος, τό_: shape, outward form
  / συνήθης _-ες + dat._: familiar, usual
  / ἡδύς _-εῖα, -ύ_: sweet
  / χρηστός _-ή, -όν_: good, kind
  / χρῄζω _+ gen._: need
][
  - σχῆμα μὴ ἔχοντα ἀλλά τινα φωνὴν μόνον: “having no shape, only a voice”.
  - ἕνα δεῖ … ἀκοῦσαι: “one man must hear this from me; for I need one who will hear”.
]

// 25
#passage()[
  Ὁ σταυρὸς οὗτος ὁ τοῦ φωτὸς ποτὲ μὲν λόγος καλεῖται ὑπ’ ἐμοῦ δι’ ὑμᾶς, ποτὲ δὲ νοῦς, ποτὲ δὲ Ἰησοῦς, ποτὲ Χριστός, ποτὲ θύρα, ποτὲ ὁδός, ποτὲ ἄρτος, ποτὲ σπόρος, ποτὲ ἀνάστασις, ποτὲ υἱός, ποτὲ πατήρ, ποτὲ πνεῦμα, ποτὲ ζωή, ποτὲ ἀλήθεια, ποτὲ πίστις, ποτὲ χάρις.
][
  / ποτὲ μὲν … ποτὲ δέ: at one time … at another; sometimes … sometimes
  / σπόρος _-ου, ὁ_: seed
  / ἀνάστασις _-εως, ἡ_: resurrection
][
  - Many of these are names that Christ gives himself in John: the door (10:9), the way, the truth and the life (14:6), bread (6:35, 48), the resurrection (11:25).
  - The council acts stop after χάρις. For υἱός they have Ἰησοῦς.
]

// 26
#passage()[
  Καὶ ταῦτα° μὲν ὡς πρὸς ἀνθρώπους· ὃ δὲ ὄντως ἐστίν, αὐτὸς πρὸς αὐτὸν νοούμενος καὶ εἰς ὑμᾶς° λεγόμενος, διορισμὸς πάντων ἐστίν· καὶ τὸν πεπηγμένον ἐξ ἀνεδράστων †ἀνάγγη βιάβα† καὶ ἁρμονία σοφίας·
][
  / ὄντως: really
  / αὐτὸς πρὸς αὐτόν: by itself, in itself
  / διορισμός _-οῦ, ὁ_: boundary, marking off
  / ἀνέδραστος _-ον_: without a firm seat, unstable
  / ἁρμονία _-ας, ἡ_: joining, harmony
][
  - #ms[ται; ἡμᾶς. καὶ ταῦτα is James’s: “probably” (Bonnet). ὑμᾶς is James’s: “rightly, it seems”.]
  - From here to the end only the manuscript C has the text.
  - ὃ δὲ ὄντως ἐστίν: “but what it really is”. διορισμὸς πάντων: the cross marks the boundary of all things.
  - ἀνάγγη βιάβα are not words. Suggestions: ἀνάγκη (Robinson, Zahn) or ἀναγωγή, “raising up” (Robinson, James, Hilgenfeld); βιαία (Robinson), βεβαία, “firm” (Zahn), καὶ βάσις, “and foundation” (James), βιασμοῦ (Hilgenfeld). With ἀναγωγὴ βεβαία: “and the firm raising up of what is fixed out of what is unstable” (my reading). James reads τῶν πεπηγμένων.
]

// 27
#passage()[
  σοφία δὲ οὖσα ἐν ἁρμονίᾳ ὑπάρχουσιν δεξιοὶ καὶ ἀριστεροί, δυνάμεις, ἐξουσίαι, ἀρχαὶ καὶ δαίμονες, ἐνέργειαι, ἀπειλαί, θυμοί, διάβολοι, Σατανᾶς καὶ ἡ κατωτικὴ ῥίζα, ἀφ’ ἧς° τῶν γινομένων προῆλθεν φύσις.
][
  / ὑπάρχω: be, exist
  / δεξιός _-ά, -όν_: on the right
  / ἀριστερός _-ά, -όν_: on the left
  / ἐξουσία _-ας, ἡ_: authority, power
  / ἐνέργεια _-ας, ἡ_: working, active force
  / ἀπειλή _-ῆς, ἡ_: threat
  / θυμός _-οῦ, ὁ_: anger
  / διάβολος _-ου, ὁ_: slanderer, devil
  / Σατανᾶς _-ᾶ, ὁ_: Satan
  / κατωτικός _-ή, -όν_: of below, lower
  / ῥίζα _-ης, ἡ_: root
  / προέρχομαι _aor. προῆλθον_: come forth
][
  - #ms[ἄφες, “let go”. ἀφ’ ἧς is James’s: “perhaps rightly” (Bonnet). James also reads ἡ τῶν γινομένων.]
  - σοφία δὲ οὖσα ἐν ἁρμονίᾳ does not fit what follows. Hilgenfeld puts a stop after ἐν ἁρμονίᾳ; Bonnet thinks a word may be lost before ὑπάρχουσιν, such as τόποι: “there are (places) on the right and on the left”.
  - Powers, authorities and rulers are spirits, as in Eph. 1:21 and Col. 1:16 (my comparison).
  - τῶν γινομένων … φύσις: “the nature of the things that come into being”.
]

// 28
#passage(head: [Chapter 99])[
  Οὗτος οὖν ὁ σταυρὸς ὁ διαπηξάμενος τὰ πάντα λόγῳ καὶ διορίσας τὰ ἀπὸ γενέσεως καὶ κατωτέρω, εἶτα καὶ εἰς πάντα πηγάσας· οὐχ οὗτος δέ ἐστιν ὁ σταυρὸς ὃν μέλλεις ὁρᾶν ξύλινον κατελθὼν ἐντεῦθεν·
][
  / διαπήγνυμαι _aor. διεπηξάμην_: fix firmly, fasten together
  / διορίζω: mark off, divide
  / γένεσις _-εως, ἡ_: coming into being, creation
  / κατωτέρω: lower down
  / πηγάζω: gush out like a spring (πηγή)
  / ξύλινος _-η, -ον_: wooden
  / κατέρχομαι _aor. κατῆλθον_: go down
  / ἐντεῦθεν: from here
][
  - The first sentence has no main verb. Bonnet suggests, with great doubt, οὗτος οὖν ⟨ἐστιν⟩ ὁ σταυρός, “this then is the cross that …”. James reads πήξας, “having fixed”, for πηγάσας.
  - τὰ ἀπὸ γενέσεως καὶ κατωτέρω: “the things from creation downwards”.
]

// 29
#passage()[
  οὔτε ἐγώ εἰμι ὁ ἐπὶ τοῦ σταυροῦ, ὃν νῦν οὐχ ὁρᾷς ἀλλὰ μόνον φωνῆς ἀκούεις. Ὃ οὐκ εἰμὶ ἐνομίσθην, μὴ ὢν ὃ ἤμην ἄλλοις πολλοῖς· ἀλλ’ ἄλλο° τι με ἐροῦσιν, ταπεινὸν καὶ οὐκ ἐμοῦ ἄξιον. Ὡς οὖν ὁ τόπος τῆς ἀναπαύσεως οὔτε ὁρᾶται οὔτε λέγεται, πολλῷ μᾶλλον ὁ τούτου κύριος οὔτε ὀφθήσομαι ⟨οὔτε λεχθήσομαι⟩.
][
  / νομίζομαι _aor. ἐνομίσθην_: be thought (to be)
  / ἤμην: later form of ἦν, “I was”
  / ἐρῶ: fut. of λέγω
  / ταπεινός _-ή, -όν_: low, mean
  / ἀνάπαυσις _-εως, ἡ_: rest
  / πολλῷ μᾶλλον: much more
  / ὀφθήσομαι: fut. pass. of ὁράω
  / λεχθήσομαι: fut. pass. of λέγω
][
  - #ms[ἀλλ’ ὅ τι. Bonnet suggests ἄλλο τι; James’s ἀλλ’ ἄλλο τι is “more probable” (Bonnet). ⟨οὔτε λεχθήσομαι⟩, answering οὔτε λέγεται, is added by both.]
  - Ὃ οὐκ εἰμὶ ἐνομίσθην: “I was taken for what I am not”. μὴ ὢν ὃ ἤμην ἄλλοις πολλοῖς: “not being, for many others, what I was”. Bonnet suggests, with doubt, ἐνομιζόμην or εἰμί for ἤμην, and τοῖς for ἄλλοις.
]

// 30
#passage(head: [Chapter 100])[
  #fol[201] Ὁ δὲ περὶ τὸν σταυρὸν μονοειδὴς ὄχλος ἡ κατωτικὴ φύσις ὑπάρχει. Καὶ οὓς ὁρᾷς ἐν τῷ σταυρῷ, εἰ καὶ μίαν μορφὴν οὐκ ἔχουσιν, οὐδέπω τὸ πᾶν τοῦ κατελθόντος συνελήφθη μέλος.
][
  / μονοειδής _-ές_: of one form
  / εἰ καί: even if
  / οὐδέπω: not yet
  / συλλαμβάνω _aor. pass. συνελήφθην_: gather together
  / μέλος _-ους, τό_: limb
][
  - μονοειδής: see the note on ch. 98.
  - In Bonnet’s lines 201, 3–9, from about here to ὅταν σὲ ὡς ἐγώ in passage 32, “much seems corrupt” (Bonnet).
  - οὐδέπω τὸ πᾶν … συνελήφθη μέλος: “not yet has every limb of him who came down been gathered in”. Bonnet suggests ἀνελήφθη, “taken up”, as in the next sentence; for μέλος, with doubt, γένος or μέρος.
]

// 31
#passage()[
  Ὅταν δὲ ἀναληφθῇ †ἄνθρωποι† φύσις καὶ γένος προσχωροῦν ἐπ’ ἐμὲ φωνῇ τῇ ἐμῇ πειθόμενον, †ὃν νῦν ἀκούω με σὺ† τοῦτο γενήσεται, καὶ οὐκέτι ἔσται ὃ νῦν ἔστιν.
][
  / ἀναλαμβάνω _aor. pass. ἀνελήφθην_: take up
  / γένος _-ους, τό_: race, kind
  / προσχωρέω: come over (to)
  / πείθομαι _+ dat._: obey
][
  - ἄνθρωποι is written in shortened form in the manuscript. Bonnet suggests ἀνθρώπου, “the nature of man”, with doubt; James reads ἢ ἄνω, comparing ἡ κατωτικὴ φύσις above.
  - ὃν νῦν ἀκούω με σύ is not understood. Bonnet guesses ὃ νῦν ἀκούομεν, “what we now hear”, or ὃ νῦν οὔπω ἔστιν, “what is not yet now”; James οὐ νῦν ἀκοῦόν με, ὡς σύ, “(the race) that does not now hear me as you do”.
  - ὅταν δὲ ἀναληφθῇ … γένος …, τοῦτο γενήσεται: “when the race that comes over to me is taken up, this will happen”.
]

// 32
#passage()[
  Ἀλλ’ ὑπὲρ αὐτῶν° ὡς κἀγὼ νῦν· μέχρι γὰρ μήπω ἴδιόν μου λέγεις ἑαυτόν, τοῦτο οὐκ εἰμὶ ὅ εἰμι· ἐὰν δέ με ἀκούσῃς, ἀκούων καὶ σὺ μὲν ἔσῃ° ὡς κἀγώ, ἐγὼ δὲ ὃ ἤμην ἔσομαι, ὅταν σὲ ὡς ἐγὼ παρ’ ἐμαυτῷ· παρὰ γὰρ †τοῦ τοῦτο† εἶ.
][
  / ὑπέρ _+ gen._: above
  / μέχρι: as long as; μέχρι μήπω, as long as … not yet
  / ἴδιος _-α, -ον_: one’s own
  / ἔσῃ: fut. 2 sg. of εἰμί
][
  - #ms[αἰτῶν, a misprint for αὐτῶν (my reading); μένε. μὲν ἔσῃ is James’s: “probably” (Bonnet).]
  - Ἀλλ’ ὑπὲρ αὐτῶν ὡς κἀγὼ νῦν: “but (you will be) above them, as I (am) now” (my reading). Bonnet thinks words are lost before ἀλλ’.
  - μέχρι γὰρ … ὅ εἰμι: “as long as you do not call yourself mine, I am not what I am”. Bonnet suggests σεαυτόν for ἑαυτόν and ὃ ἤμην for ὅ εἰμι, both with doubt. Of ἀκούων καί he asks: “corrupt? cut short?”
  - ὅταν σὲ ὡς ἐγὼ παρ’ ἐμαυτῷ has no verb. James reads σὲ ἔχω, “when I have you with me”; Bonnet guesses εἰσαγάγω, “bring in”, for ὡς ἐγώ. For τοῦ τοῦτο James reads τούτου, “for you are from him”; Bonnet thinks something is missing.
]

// 33
#passage()[
  Τῶν οὖν πολλῶν, ἀμέλει καὶ τῶν ἔξω τοῦ μυστηρίου, καταφρόνει· γίνωσκε γάρ με ὅλον παρὰ τῷ πατρὶ καὶ τὸν πατέρα παρ’ ἐμοί.
][
  / ἀμέλει: of course, certainly
  / καταφρονέω _+ gen._: despise
  / γίνωσκε: imper. of γινώσκω, later spelling of γιγνώσκω
][
  - The manuscript has τὸν νοῦν for τῶν οὖν (James’s correction, in Bonnet’s text).
  - Compare John 14:10, ἐγὼ ἐν τῷ πατρὶ καὶ ὁ πατὴρ ἐν ἐμοί.
]

// 34
#passage(head: [Chapter 101])[
  Οὐδὲν οὖν ὧν μέλλουσιν λέγειν περὶ ἐμοῦ ἔπαθα· ἀλλὰ καὶ τὸ πάθος ἐκεῖνο ὃ ἔδειξά σοι καὶ τοῖς λοιποῖς χορεύων μυστήριον βούλομαι καλεῖσθαι. Ὃ γὰρ σὺ° ὁρᾷς, τοῦτο ἐγώ σοι ἔδειξα· ὃ δέ εἰμι, τοῦτο ἐγὼ μόνος οἶδα, ἄλλος οὐδείς.
][
  / ἔπαθα: later form of ἔπαθον
  / οἱ λοιποί: the others
][
  - #ms[εἰ σὺ. σύ is James’s: “perhaps rightly” (Bonnet), who explains εἰ σύ as a corruption of σύ through ἐσύ.]
  - οὐδὲν ὧν …: “none of the things that they will say about me”: ὧν for ἅ, attracted into the case of the word before.
  - τὸ πάθος … μυστήριον βούλομαι καλεῖσθαι: “I want the suffering that I showed you and the others in the dance to be called a mystery”.
]

// 35
#passage()[
  Τὸ οὖν ἐμὸν ἔα° με ἔχειν, τὸ δὲ σὸν δι’ ἐμοῦ ὁρᾶν, ἐμὲ δὲ ὄντως ὁρᾶν, οὐχ ὃ° ἔφην ὑπάρχειν ἀλλ’ ὃ σὺ δύνῃ° γνωρίζειν συγγενὴς ὤν.
][
  / ἐάω _imper. ἔα_: let, allow
  / γνωρίζω: make known; come to know
  / συγγενής _-ές_: akin; a kinsman
][
  - #ms[ἐαΐμε; οὐ; σὺ δέ νυ. ἔα με is James’s: “probably” (Bonnet). οὐχ ὃ and σὺ δύνῃ are Bonnet’s guesses, with doubt, and James put them in his text.]
  - “Let me keep what is mine, and (let you) see what is yours through me, and see me truly: not what I said I am, but what you, being akin, can know.” James suggests ὅρα, “see!”, for ὁρᾶν.
]

// 36
#passage()[
  Ἀκούεις με παθόντα, καὶ οὐκ ἔπαθον· μὴ παθόντα, καὶ ἔπαθον· νυγέντα, καὶ οὐκ ἐπλήγην· κρεμασθέντα, καὶ οὐκ ἐκρεμάσθην· αἷμα ἐξ ἐμοῦ ῥεύσαντα, καὶ οὐκ ἔρευσεν· καὶ ἁπλῶς ἃ ἐκεῖνοι λέγουσιν περὶ ἐμοῦ, ταῦτα μὴ ἐσχηκέναι, ἃ δὲ μὴ λέγουσιν, ἐκεῖνα πεπονθέναι.
][
  / νύσσω _aor. pass. ἐνύγην_: pierce
  / πλήσσω _aor. pass. ἐπλήγην_: strike, wound
  / κρεμάννυμι _aor. pass. ἐκρεμάσθην_: hang
  / ῥέω _aor. ἔρρευσα (here ἔρευσεν)_: flow
  / ἁπλῶς: simply, in short
  / ἐσχηκέναι: perf. inf. of ἔχω
][
  - ἀκούεις με παθόντα: “you hear that I suffered”. The infinitives ἐσχηκέναι and πεπονθέναι also depend on ἀκούεις (my reading); Bonnet asks whether ⟨γίνωσκέ με⟩, “know that I”, has been lost after ταῦτα.
  - ῥεύσαντα agrees with με, not with αἷμα; Bonnet suggests ῥεῦσαν. The blood: John 19:34.
]

// 37
#passage()[
  Τίνα δὲ ἔστιν, αἰνίσσομαί σοι°· οἶδα γὰρ ὅτι συνήσεις. Νόησον οὖν με λόγου αἴνεσιν, λόγου νύξι, λόγου αἷμα, λόγου τραῦμα, λόγου ἐξάρτησιν, λόγου πάθος, λόγου πῆξιν, λόγου θάνατον· καὶ οὕτως χωρίσας ἄν#fol[202]θρωπον λέγω. Τὸν μὲν οὖν πρῶτον λόγον νόησον, εἶτα κύριον νοήσεις, τὸν δὲ ἄνθρωπον τρίτον καὶ τὸ τί πέπονθεν.
][
  / αἰνίσσομαι: speak in riddles
  / συνίημι _fut. συνήσω_: understand
  / αἴνεσις _-εως, ἡ_: praise
  / νύξις _-εως, ἡ_: piercing; acc. νύξιν (printed νύξι)
  / τραῦμα _-ατος, τό_: wound
  / ἐξάρτησις _-εως, ἡ_: hanging up
  / πῆξις _-εως, ἡ_: fixing, fastening
  / χωρίζω: separate
][
  - #ms[σην. σοι is James’s: “probably” (Bonnet). The manuscript has ἐν ὕσσω. μεσην for αἰνίσσομαί σην.]
  - Τίνα δὲ ἔστιν: “what these things are”.
  - Νόησον οὖν με …: “understand me (to speak of) the praise of the Word, the piercing of the Word …”. James suggests μοι for με. For αἴνεσιν Bonnet guesses αἴκισιν, “maltreatment”, or ἀναίρεσιν, “killing”, both with great doubt.
  - καὶ οὕτως χωρίσας ἄνθρωπον λέγω: “and so, keeping them apart, I speak of the man”. τὸ τί πέπονθεν: the article makes the question a noun. Bonnet suggests λέγε, “speak of”, for λέγω, with great doubt, and τό for τόν, “first”, with doubt.
]

// 38
#passage(head: [Chapter 102])[
  Ταῦτα εἰρηκότος πρός με καὶ ἕτερα ἃ οὐκ οἶδα εἰπεῖν ὡς αὐτὸς θέλει, ἀνελήφθη, μηδενὸς αὐτὸν θεασαμένου τῶν ὄχλων. Καὶ κατελθόντος° μου κατεγέλων ἐκείνων ἁπάντων, εἰρηκότος πρός με ἅπερ εἰρήκασιν περὶ αὐτοῦ, τοῦτο μόνον κρατύνων ἐν ἑαυτῷ, ὅτι συμβολικῶς πάντα ὁ κύριος ἐπραγματεύσατο° καὶ οἰκονομικῶς εἰς ἀνθρώπων° ἐπιστροφὴν καὶ σωτηρίαν.
][
  / εἰρηκώς: perf. part. of λέγω
  / θεάομαι: watch, see
  / καταγελάω _+ gen._: laugh at
  / κρατύνω: strengthen, hold firmly
  / συμβολικῶς: as a symbol
  / πραγματεύομαι: carry out, do
  / οἰκονομικῶς: according to (God’s) plan
  / ἐπιστροφή _-ῆς, ἡ_: turning back (to God)
  / σωτηρία _-ας, ἡ_: salvation
][
  - #ms[ἐλθόντος; ἐπραματεύσατο; ἀνθρώπους. κατελθόντος is James’s: “probably” (Bonnet). ἐπραγματεύσατο is Bonnet’s and James’s. For ἀνθρώπους James reads ἀνθρώπους πρός; his earlier ἀνθρώπων is “better” (Bonnet).]
  - ἃ οὐκ οἶδα εἰπεῖν ὡς αὐτὸς θέλει: “which I cannot tell as he would wish”.
  - εἰρηκότος πρός με: a genitive absolute without a subject: “since he had told me what they have said about him”. Bonnet suggests ⟨αὐτοῦ⟩ εἰρηκότος, with doubt.
  - ἐν ἑαυτῷ for ἐν ἐμαυτῷ. John laughs at the crowds below, who think that the Lord is suffering.
]

// 39
#passage(head: [Chapter 103])[
  Θεασάμενοι οὖν, ἀδελφοί, τὴν τοῦ κυρίου χάριν καὶ στοργὴν τὴν πρὸς ἡμᾶς, προσκυνῶμεν° αὐτῷ° ἐλεηθέντες ὑπ’ αὐτοῦ, μὴ δακτύλοις, μηδὲ στόμασιν, μηδὲ γλώσσῃ, ⟨μηδὲ⟩ μηδενὶ° ὅλως σωματικῷ ὀργάνῳ, ἀλλὰ τῆς ψυχῆς° τῇ διαθέσει, †αὐτῷ τοῦ ἀνθρώπου γινομένου τούτου τοῦ σώματος†·
][
  / στοργή _-ῆς, ἡ_: love, affection
  / προσκυνέω _+ dat. or acc._: worship
  / ἐλεέω _aor. pass. ἠλεήθην_: have mercy on
  / δάκτυλος _-ου, ὁ_: finger
  / στόμα _-ατος, τό_: mouth
  / σωματικός _-ή, -όν_: of the body
  / ὄργανον _-ου, τό_: tool, organ
  / διάθεσις _-εως, ἡ_: disposition, state of mind
][
  - #ms[προσκυνοῦμεν αὐτοῦ; μηδ’ ἑνὶ; τῇ ψυχῇ. προσκυνῶμεν and ⟨μηδὲ⟩ μηδενὶ are Bonnet’s and James’s; τῆς ψυχῆς is James’s: “rightly, it seems” (Bonnet). For αὐτοῦ Bonnet suggests αὐτόν, James αὐτῷ; Claude chose αὐτῷ, a common construction in the New Testament.]
  - Bonnet compares 1 John 3:18, μὴ ἀγαπῶμεν λόγῳ μηδὲ τῇ γλώσσῃ.
  - The last words are not understood. James suggests τῷ ἀνθρώπῳ γενομένῳ ἐκτὸς τούτου τοῦ σώματος, “to him who became man outside this body”: “cleverly” (Bonnet). Bonnet thinks something is lost before αὐτῷ.
]

// 40
#passage()[
  καὶ γρηγορήσωμεν, ὅτι καὶ νῦν φυλακαῖς παρεδρεύει δι’ ἡμᾶς καὶ μνημείοις, δεσμοῖς καὶ δεσμωτηρίοις, ὀνείδεσι καὶ ὕβρεσι, θαλάσσῃ καὶ ξηρᾷ, μάστιξι, καταδίκαις°, ἐπιβουλαῖς, δόλοις, τιμωρίαις·
][
  / γρηγορέω: keep awake, be watchful
  / φυλακή _-ῆς, ἡ_: prison
  / παρεδρεύω _+ dat._: sit beside, be present at
  / μνημεῖον _-ου, τό_: tomb
  / δεσμός _-οῦ, ὁ_: bond, chain
  / δεσμωτήριον _-ου, τό_: prison
  / ὄνειδος _-ους, τό_: insult
  / ὕβρις _-εως, ἡ_: outrage
  / ξηρά _-ᾶς, ἡ_: dry land
  / μάστιξ _-ιγος, ἡ_: whip
  / καταδίκη _-ης, ἡ_: condemnation
  / ἐπιβουλή _-ῆς, ἡ_: plot
  / δόλος _-ου, ὁ_: trick, deceit
  / τιμωρία _-ας, ἡ_: punishment
][
  - #ms[καταδίκοις. καταδίκαις is Bonnet’s and James’s.]
  - The manuscript has γρηγορίσωμεν, and in the margin a word whose first part has been cut off (…ορήσωμεν or …υρήσωμεν); James thinks it was εὑρήσομεν.
  - The list recalls Paul’s hardships in 2 Cor. 11:23–27 (my comparison).
]

// 41
#passage()[
  καὶ ἁπλῶς ἅπασιν ἡμῶν συνὼν πάσχουσι συμπάσχει καὶ αὐτός, ἀδελφοί· ὑφ’ ἑκάστου ἡμῶν καλούμενος οὐχ ὑπομένει παρακοῦσαι ἡμῶν, ἀλλ’ ὡς πάντῃ ὢν πάντων ἡμῶν ἀκούει°, καὶ νῦν ἐμοῦ τε° καὶ τῆς Δρουσιανῆς°, ἐγκεκλεισμένων θεὸς ὤν, βοήθειαν ἡμῖν προσάγων τῇ ἰδίᾳ εὐσπλαγχνίᾳ.
][
  / σύνειμι _+ dat._: be with
  / συμπάσχω: suffer with
  / ὑπομένω _+ inf._: bear to
  / παρακούω _+ gen._: refuse to hear
  / πάντῃ: everywhere
  / ἐγκλείω _perf. pass. ἐγκέκλεισμαι_: shut in
  / βοήθεια _-ας, ἡ_: help
  / προσάγω: bring
  / εὐσπλαγχνία _-ας, ἡ_: compassion
][
  - #ms[ἀκούειν; δὲ; Δρουσίνης. ἀκούει is James’s, which Bonnet calls right; τε is Bonnet’s and James’s. Δρουσιανῆς is Bonnet’s guess; he compares p. 182, l. 20, and both editors read the name so in ch. 87 (193, 24) and ch. 105.]
  - ἅπασιν ἡμῶν … πάσχουσι: “with all of us who suffer”. Bonnet suggests ἡμῖν.
  - ἐγκεκλεισμένων: with Bonnet’s comma it goes with θεὸς ὤν, “being the God of those who are shut in”. It may also go with ἐμοῦ τε καὶ τῆς Δρουσιανῆς. In ch. 63 Andronicus shut Drusiana in a tomb (κατέκλεισεν αὐτὴν εἴς τι μνημεῖον, p. 182); perhaps that is meant (my guess).
]

// 42
#passage(head: [Chapter 104])[
  Πείσθητε οὖν καὶ ὑμεῖς, ἀγαπητοί, ὅτι οὐκ ἄνθρωπον ὑμῖν καταγγέλλω° σέβειν°, ἀλλὰ θεὸν ἀμετάτρεπτον, θεὸν ἀκράτητον°, θεὸν πάσης ἐξουσίας ἀνώτερον καὶ πάσης δυνάμεως καὶ ἀγγέλων πάντων καὶ κτίσεων λεγομένων καὶ αἰώνων ὅλων πρεσβύτερον καὶ ἰσχυρότερον. Εἰς τοῦτον° οὖν #fol[203] ἐμμείναντες καὶ εἰς τοῦτον° οἰκοδομούμενοι ἀκαθαίρετον ὑμῶν τὴν ψυχὴν ἕξετε.
][
  / πείθομαι _aor. ἐπείσθην_: be persuaded, believe
  / καταγγέλλω: proclaim
  / σέβω: worship
  / ἀμετάτρεπτος _-ον_: unchangeable
  / ἀκράτητος _-ον_: not to be held or mastered
  / ἀνώτερος _-α, -ον + gen._: higher than
  / κτίσις _-εως, ἡ_: creation; created being
  / αἰών _-ῶνος, ὁ_: age, eternity
  / πρεσβύτερος _-α, -ον_: older
  / ἐμμένω _εἰς_: stand firm in
  / οἰκοδομέομαι: be built up
  / ἀκαθαίρετος _-ον_: that cannot be pulled down
][
  - #ms[καταγγέλων; σέβει; ἀκράτειστον; εἰς τοῦτο (twice). καταγγέλλω is James’s earlier reading, which Bonnet prefers to his later καταγγέλλομεν; σέβειν is James’s, which Bonnet calls right; ἀκράτητον is Bonnet’s and James’s; εἰς τοῦτον is Bonnet’s and James’s, both with doubt.]
  - ἄνθρωπον … σέβειν: “that you should worship a man”.
]

// 43
#passage(head: [Chapter 105])[
  Καὶ παραδοὺς ταῦτα τοῖς ἀδελφοῖς ὁ Ἰωάννης ἀνεχώρησεν ἅμα τῷ Ἀνδρονίκῳ εἰς περίπατον. Καὶ ἡ Δρουσιανὴ° δὲ ἀπὸ μακρόθεν ἠκολούθει ἅμα ⟨τοῖς ἀδελφοῖς⟩ πᾶσιν°, ἵνα τὰς ὑπ’ αὐτοῦ πράξεις γινομένας° θεωρῶσιν° καὶ τὸν αὐτοῦ λόγον ἀκούωσιν° πάντοτε ἐν κυρίῳ.
][
  / παραδίδωμι: hand on, entrust
  / ἀναχωρέω: go away
  / Ἀνδρόνικος _-ου, ὁ_: Andronicus, Drusiana’s husband
  / περίπατος _-ου, ὁ_: walk
  / ἀπὸ μακρόθεν: from afar
  / ἀκολουθέω: follow
  / πρᾶξις _-εως, ἡ_: deed
  / θεωρέω: watch
][
  - #ms[Δρουσίνη; ποσίν; γενομένας; θεωροῦσιν … ἀκούουσιν. Δρουσιανή, θεωρῶσιν and ἀκούωσιν are Bonnet’s and James’s. ⟨τοῖς ἀδελφοῖς⟩ πᾶσιν is Bonnet’s guess, with doubt, which James approves; γινομένας is Bonnet’s, and James put it in his text.]
  - Here the manuscript adds “now and always and to the ages of ages, amen”, and ends. In Bonnet three stars follow; ch. 106 begins the story of John’s death.
]
