// Acts of Peter 30–41, the Martyrdom of Peter: reading text with vocabulary.
// Compile with: typst compile acts-of-peter-30-41-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Greek: ° after a corrected word, ⟨ ⟩ added words.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Acts of Peter 30–41: the Martyrdom of Peter", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number in Lipsius's edition, at the place where the new page starts.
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

// What Lipsius prints, where this text corrects it: first among the notes.
#let ms(it) = text(fill: quiet)[Lipsius’s text: #it]


#align(center)[
  #text(size: 17pt)[Acts of Peter 30–41] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    The Martyrdom of Peter. Greek text after Lipsius, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[80] show where a new page of Lipsius’s edition starts; the Greek is on the even pages only. Where a word is divided between two pages, the number follows the word.

  *The story so far.* In the _Acts of Peter_, Paul has left Rome for Spain, and Simon the magician comes to the city and leads most of the Christians astray. Peter is sent to Rome and overcomes Simon in a series of miracles; the senator Marcellus, who had taken Simon into his house, comes back to Peter. At last Peter and Simon contend in the Forum before the people and the prefect Agrippa, and Peter raises the dead where Simon fails (chs. 23–29). The last part of the book, chs. 30–41, is the Martyrdom of Peter: Simon’s flight and fall, the chastity that Peter preaches and the anger of Agrippa and Albinus, the meeting with the Lord at the gate of Rome, and Peter’s death on the cross, head downwards.

  *The text.* Richard Adelbert Lipsius, _Acta apostolorum apocrypha_ I (Leipzig, 1891), pp. 78–102, the even pages; the odd pages have the Latin. Claude transcribed it; the transcription has not yet been proofread. It is in `acts-of-peter-30-41-greek.md`, with all of Lipsius’s notes, partly put into English; the scan pages are in `source-pages/acts-of-peter-30-41-greek-scans.pdf`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *The witnesses.* The whole Acts of Peter survives only in a Latin translation, in one manuscript at Vercelli (V). The Martyrdom also survives on its own, because it was read on the feast of Peter and Paul, 29 June. Lipsius had two Greek manuscripts: A, of the 10th or 11th century, from the monastery of Vatopedi on Mount Athos, which has the whole of chs. 30–41; and P, from Patmos, of the 9th century, which begins only at ch. 33, and whose spelling is very careless. He also used the Slavonic, Coptic and Ethiopic translations, and a longer Latin Martyrdom ascribed to Linus (L). From all of these he makes one text. The notes name the witnesses: A, P, the Slavonic, the Coptic, V and L.

  *Corrections.* Lipsius corrects his text seldom. Here a few corrections are made:
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a corrected word: ὅτε#text(size: 12pt)[°]. Lipsius’s text is in the notes. The corrections are those that Lipsius calls right or perhaps right. His deletions are in the notes only.
  - ⟨ ⟩ enclose words that Lipsius (once Usener) adds; one addition he only suggests, ⟨εὔχομαι ἵνα⟩ in ch. 32, is made here too. Where the manuscript is damaged and Lipsius supplies letters inside a word, the word is printed whole, and the notes say so.
  - Quotation marks, and capitals at the start of a sentence, are added. Speeches are in « », words quoted within them in “ ”. A few commas are added too.

  *What to expect from this Greek.* The narrative is simple Greek, close to that of the New Testament, with Latin words such as πραίφεκτος, _praefectus_, and σάκρα βία, _sacra via_. Sentences often begin with a genitive absolute and then change their construction. Peter’s speech from the cross (chs. 37–39) is another matter: it speaks of the mystery of the cross in short, dense phrases, and some sentences are hard to construe; Lipsius calls one of them “very difficult”.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀδελφοί _-ῶν, οἱ_: brethren, the Christians
  / Ἀγρίππας _-α, ὁ_: Agrippa, the prefect of Rome
  / Ἀλβῖνος _-ου, ὁ_: Albinus, a friend of the emperor
  / Ἰησοῦς _-οῦ, ὁ_: Jesus; voc. Ἰησοῦ
  / κύριος _-ου, ὁ_: lord, the Lord
  / Μάρκελλος _-ου, ὁ_: Marcellus, a Roman senator
  / Νέρων _-ωνος, ὁ_: Nero, the emperor
  ], glosses[
  / Ξαντίππη _-ης, ἡ_: Xanthippe, wife of Albinus
  / Πέτρος _-ου, ὁ_: Peter; voc. Πέτρε
  / Ῥώμη _-ης, ἡ_: Rome; Ῥωμαῖοι, the Romans
  / Σίμων _-ωνος, ὁ_: Simon the magician (ὁ μάγος)
  / σταυρός _-οῦ, ὁ_: cross; σταυρόω, crucify
  / Χριστός _-οῦ, ὁ_: Christ
  / μυστήριον _-ου, τό_: mystery, secret
  ])
]
#v(3mm)

// 1
#passage(head: [Chapter 30])[
  Κυριακῆς οὔσης, ὁμιλοῦντος τοῦ Πέτρου τοῖς ἀδελφοῖς καὶ προτρέποντος εἰς τὴν τοῦ Χριστοῦ πίστιν, παρόντων πολλῶν συγκλητικῶν καὶ ἱππικῶν πλειόνων καὶ γυναικῶν πλουσίων ⟨καὶ⟩ ματρωνῶν καὶ στηριζομένων τῇ πίστει, μία τις ἔνθα οὖσα γυνὴ πάνυ πλουσία, ἥτις τὴν ἐπίκλησιν τοὔνομα Χρυσὴ εἶχεν, διὰ τὸ πᾶν αὐτῆς σκεῦος χρύσεον ὑπάρχειν — ἥτις γεννηθεῖσα οὔτε ἀργυρέῳ ποτὲ σκεύει ἐχρήσατο οὔτε ὑελῷ, εἰ μὴ μόνοις χρυσέοις — εἶπεν τῷ Πέτρῳ· «Πέτρε, θεοῦ δοῦλε· εἰς ὄναρ ἐμοὶ παραστὰς ὃν λέγεις θεὸν εἶπεν· “Χρυσή, Πέτρῳ τῷ διακόνῳ μου ἀποκόμισον #fol[80] μυρίους χρυσίνους· ὀφείλεις γὰρ αὐτῷ.”
][
  / κυριακή _-ῆς, ἡ_ (ἡμέρα): the Lord’s day, Sunday
  / ὁμιλέω _+ dat._: talk to
  / προτρέπω: urge on, exhort
  / πάρειμι _part. παρών_: be present
  / συγκλητικός _-οῦ, ὁ_: senator
  / ἱππικός _-οῦ, ὁ_: knight, of the equestrian order
  / ματρῶνα _-ης, ἡ_: Latin _matrona_, married lady
  / στηρίζω: make firm, strengthen
  / ἔνθα: there
  / ἐπίκλησις _-εως, ἡ_: surname, by-name
  / σκεῦος _-ους, τό_: vessel, dish
  / χρύσεος _-α, -ον_: of gold
  / ὑπάρχω: be
  / ἀργύρεος _-α, -ον_: of silver
  / χράομαι _aor. ἐχρησάμην + dat._: use
  / ὑελοῦς _-ῆ, -οῦν_: of glass
  / ὄναρ, τό: dream; εἰς ὄναρ, in a dream
  / παρίστημι _aor. part. παραστάς + dat._: stand by, appear to
  / διάκονος _-ου, ὁ_: servant
  / ἀποκομίζω: carry off, take
  / μύριοι _-αι, -α_: ten thousand
  / χρυσίνος _-ου, ὁ_: gold coin
  / ὀφείλω _+ dat._: owe
][
  - κυριακῆς οὔσης and the participles that follow, to στηριζομένων, are genitives absolute. The subject is μία τις … γυνή, and its verb comes only after the dashes: εἶπεν.
  - ⟨καὶ⟩ is Lipsius’s addition: A has γυναικῶν πλουσίων ματρωνῶν.
  - τὴν ἐπίκλησιν τοὔνομα Χρυσὴ εἶχεν: “had the by-name, the name Chryse”, two words for one thing. Gundermann suspected that τοὔνομα was a note in the margin that got into the text. Χρυσή means “golden”.
  - γεννηθεῖσα: “since she was born”, all her life.
  - ὃν λέγεις θεόν: “the God of whom you speak”, the relative clause before its noun.
]

// 2
#passage()[
  Ἐκόμισα οὖν φοβουμένη, μή τι κακὸν πάθω ὑπὸ τοῦ ὀφθέντος μοι, εἰς οὐρανὸν ἀπερχομένου.» Καὶ ταῦτα εἰποῦσα καὶ θεῖσα τὸ χρῆμα ἀπηλλάγη. Ὁ δὲ Πέτρος ἰδὼν ἐδόξασεν τὸν κύριον, ὅτι ἤμελλον οἱ θλιβόμενοι ἀναψύχειν.
][
  / κομίζω: bring
  / φοβέομαι μή _+ subj._: fear that
  / πάσχω _aor. ἔπαθον_: suffer; κακόν τι πάσχω ὑπό, come to harm at the hands of
  / ὁ ὀφθείς: aor. pass. part. of ὁράω, he who appeared
  / ἀπέρχομαι: go away
  / τίθημι _aor. part. θείς, θεῖσα_: put down
  / χρῆμα _-ατος, τό_: money
  / ἀπαλλάσσομαι _aor. ἀπηλλάγην_: depart
  / δοξάζω: glorify, praise
  / μέλλω _impf. ἤμελλον_: be about to
  / θλίβομαι: be in distress; οἱ θλιβόμενοι, the needy
  / ἀναψύχω: get relief
][
  - εἰς οὐρανὸν ἀπερχομένου goes with τοῦ ὀφθέντος: “who appeared to me, going away into heaven”.
  - ἤμελλον: the imperfect of μέλλω with the augment ἠ-, common in later Greek.
]

// 3
#passage()[
  Τινὲς οὖν τῶν παρόντων ἔλεγον αὐτῷ· «Πέτρε, οὐ κακῶς ἐδέξω τὸ χρῆμα τοῦτο παρ’ αὐτῆς; Διαβέβληται γὰρ ἐν ὅλῃ ⟨τῇ⟩ Ῥώμῃ ἐπὶ πορνείᾳ, καὶ ὅτι οὐ προσέχει ἑνὶ ἀνδρί· μέχρι γὰρ καὶ τῶν ἰδίων νεανίσκων πρόσεισι. Μὴ κοινώνει οὖν τῇ Χρυσῇ τραπέζῃ, ἀλλὰ πεμφθῇ ἐπ’ αὐτὴν τὸ παρ’ αὐτῆς.»
][
  / δέχομαι _aor. ἐδεξάμην, 2 sg. ἐδέξω_: accept
  / διαβάλλω _perf. pass. διαβέβλημαι_: slander; pass. have a bad name
  / πορνεία _-ας, ἡ_: unchastity
  / προσέχω _+ dat._: keep to
  / μέχρι _+ gen._: as far as, even to
  / νεανίσκος _-ου, ὁ_: young man; here, young slave
  / πρόσειμι (εἶμι): go to
  / κοινωνέω _+ dat._: share in
  / τράπεζα _-ης, ἡ_: table
  / πέμπω _aor. pass. subj. πεμφθῶ_: send
][
  - οὐ κακῶς ἐδέξω …; “did you not do wrong to accept …?”
  - ⟨τῇ⟩ is Lipsius’s addition.
  - καὶ ὅτι: “and (they say) that …”.
  - πρόσεισι: Usener would rather read πρόεισι, “she goes so far as”.
  - τῇ Χρυσῇ τραπέζῃ: “Chryse’s table”, the name used like an adjective; it also means “the golden table”.
  - πεμφθῇ: the aorist subjunctive as a command, “let … be sent back”. τὸ παρ’ αὐτῆς: “what came from her”.
]

// 4
#passage()[
  Ὁ δὲ Πέτρος ἀκούσας καὶ γελάσας εἶπεν τοῖς ἀδελφοῖς· «Αὕτη τίς μὲν ἔστιν τὸν ἄλλον βίον, οὐκ οἶδα. Ὅτι δὲ τὸ χρῆμα τοῦτο ἐδεξάμην, οὐ μάτην ἐδεξάμην· παρεῖχεν γὰρ ὡς χρεώστρια τοῦ Χριστοῦ, καὶ δίδωσιν αὐτὸ τοῖς τοῦ Χριστοῦ δούλοις· αὐτὸς γὰρ αὐτῶν προενόησεν.»
][
  / γελάω _aor. ἐγέλασα_: laugh
  / τὸν ἄλλον βίον: as to the rest of her life
  / μάτην: in vain, for nothing
  / παρέχω: provide, give
  / χρεώστρια _-ας, ἡ_: debtor (a woman)
  / προνοέω _aor. προενόησα + gen._: provide for
][
  - Αὕτη τίς μέν ἐστιν …, οὐκ οἶδα: “who she is …, I do not know”; the subject of the indirect question is put first.
  - ὡς χρεώστρια τοῦ Χριστοῦ: as one who owed it to Christ; so the dream had said, ὀφείλεις γὰρ αὐτῷ.
  - αὐτὸς … αὐτῶν: Christ himself has provided for them, his servants.
]

// 5
#passage(head: [Chapter 31])[
  Ἔφερον δὲ καὶ τοὺς κάμνοντας πρὸς αὐτὸν ἐν τῷ σαββάτῳ, δεόμενοι ὅπως ἀνασφάλωσιν τῶν νόσων. Καὶ ἰῶντο πολλοὶ παραλυτικοὶ καὶ ποδαγρικοὶ καὶ ἡμιτριταῖοι καὶ τεταρτίζοντες, καὶ πάσης νόσου σωματικῆς ἰῶντο ἐν ὀνόματι Ἰησοῦ Χριστοῦ πιστεύοντες, καὶ πάμπολλοι εἰς τὴν τοῦ κυρίου χάριν καθ’ ἑκάστην ἡμέραν προσετίθεντο.
][
  / κάμνω: be ill; οἱ κάμνοντες, the sick
  / σάββατον _-ου, τό_: the sabbath, Saturday
  / δέομαι: ask, beg
  / ἀνασφάλλω _+ gen._: recover from
  / νόσος _-ου, ἡ_: illness
  / ἰάομαι: heal; here pass., be healed
  / παραλυτικός _-οῦ, ὁ_: paralysed man
  / ποδαγρικός _-οῦ, ὁ_: man with gout
  / ἡμιτριταῖος _-ου, ὁ_: man with a semitertian fever
  / τεταρτίζω: have a quartan fever, which comes back every fourth day
  / σωματικός _-ή, -όν_: of the body
  / πάμπολλοι _-αι, -α_: very many
  / προστίθεμαι _impf. προσετιθέμην_: be added
][
  - ὅπως ἀνασφάλωσιν: ὅπως with the subjunctive, after a verb of asking.
  - πάσης νόσου … ἰῶντο: “were healed of every illness of the body”.
  - προσετίθεντο: “were added”, joined the believers, as in Acts 5:14 (προσετίθεντο πιστεύοντες τῷ κυρίῳ).
]

// 6
#passage()[
  Σίμων δὲ ὁ μάγος τῷ ὄχλῳ ἡμερῶν ὀλίγων διελθουσῶν ὑπισχνεῖτο τὸν Πέτρον ἀπελέγξαι, μὴ πεπιστευκότα θεῷ ἀληθινῷ, ἀλλ’ ἠπατημένῳ. Πολλὰς οὖν φαντασίας ποιοῦντος αὐτοῦ οἱ ἤδη ἑδραῖοι τῶν μαθητῶν κατεγέλων αὐτοῦ. Ἐν τρικλίνοις γὰρ ἐποίει πνεύματά τινα πρὸς αὐτοὺς εἰσάγεσθαι, φαινόμενα μόνον, οὐκ ὄντα δὲ ἀληθῶς.
][
  / μάγος _-ου, ὁ_: magician
  / διέρχομαι _aor. part. διελθών_: pass (of time)
  / ὑπισχνέομαι: promise
  / ἀπελέγχω _aor. inf. ἀπελέγξαι_: show up, expose
  / πιστεύω _perf. πεπίστευκα + dat._: believe in
  / ἀληθινός _-ή, -όν_: true
  / ἀπατάω _perf. pass. part. ἠπατημένος_: deceive
  / φαντασία _-ας, ἡ_: apparition, illusion
  / ἑδραῖος _-α, -ον_: firm, steadfast
  / καταγελάω _+ gen._: laugh at
  / τρίκλινον _-ου, τό_: dining room (Latin _triclinium_)
  / εἰσάγω: bring in
][
  - τῷ ὄχλῳ goes with ὑπισχνεῖτο: “he promised the crowd”. ἡμερῶν ὀλίγων διελθουσῶν and πολλὰς … ποιοῦντος αὐτοῦ are genitives absolute.
  - μὴ πεπιστευκότα …: “(to show him up as one) who had not believed in a true God, but in a deceived one”. The Latin has “not believing in the living God, but in a vain persuasion”.
  - ἐποίει … εἰσάγεσθαι: “he made spirits come in”.
]

// 7
#passage()[
  Καὶ τί γὰρ λέγειν; Διεληλεγμένου αὐτοῦ διὰ πολλῶν ἐπὶ μαγίᾳ, καὶ χωλοὺς ἐποίησεν φαίνεσθαι ὑγιεῖς πρὸς βραχὺ καὶ τυφλοὺς ὁμοίως, καὶ νεκροὺς ἅπαξ πολλοὺς ἔδοξε ζωοποιεῖν καὶ κινεῖσθαι, ὥσπερ καὶ τὸν Στρατόνικον. Ταῦτα δὲ πάντα ὁ Πέτρος ἀκολουθῶν διήλεγχεν αὐτὸν πρὸς τοὺς ὁρῶντας.
][
  / τί λέγειν;: what is one to say?
  / διελέγχω _perf. pass. part. διεληλεγμένος, impf. διήλεγχον_: refute, convict
  / μαγία _-ας, ἡ_ (μαγεία): magic
  / χωλός _-ή, -όν_: lame
  / ὑγιής _-ές_: healthy
  / πρὸς βραχύ: for a short time
  / τυφλός _-ή, -όν_: blind
  / ἅπαξ: once
  / ζωοποιέω: bring to life
  / κινέομαι: move
  / ἀκολουθέω: follow
][
  - διεληλεγμένου αὐτοῦ: genitive absolute, “though he had been convicted of magic by many”.
  - ἔδοξε ζωοποιεῖν καὶ κινεῖσθαι: “he seemed to bring the dead to life, and (to make them) move”.
  - Στρατόνικος is not mentioned before in the Greek. In ch. 28 of the Latin, Simon makes a dead young man, the senator Nicostratus, seem to raise and move his head and open his eyes, and then Peter raises him. Probably the same man, with the parts of his name the other way round (my guess).
]

// 8
#passage()[
  Καὶ δὴ ἀεὶ ἀσχημονοῦντος καὶ ἐγγελωμένου ὑπὸ τοῦ Ῥωμαίων ὄχλου καὶ ἀπιστουμένου ἐφ’ οἷς ὑπισχνεῖτο ποιεῖν μὴ ἐπιτυγχάνοντος, ἐν τούτῳ τοῦτον πάντα εἰπεῖν αὐτοῖς· «Ἄνδρες Ῥωμαῖοι, νῦν δοκεῖτέ μου κατισχῦσαι τὸν Πέτρον ὡς δυνατώτερον καὶ μᾶλλον αὐτῷ προσέχετε; Ἠπάτησθε.
][
  / ἀσχημονέω: behave disgracefully, be put to shame
  / ἐγγελάω _+ dat._: laugh at; pass. be laughed at
  / ἀπιστέω: disbelieve; pass. be disbelieved
  / ἐφ’ οἷς = ἐπὶ τούτοις ἅ: in the things that
  / ἐπιτυγχάνω: succeed
  / ἐν τούτῳ: at this point, then
  / κατισχύω _+ gen._: get the better of
  / δυνατώτερος _-α, -ον_: more powerful
  / ἀπατάω _perf. pass. ἠπάτημαι_: deceive
][
  - The participles from ἀσχημονοῦντος to ἐπιτυγχάνοντος are genitives absolute, with αὐτοῦ, Simon, understood.
  - ἐν τούτῳ τοῦτον πάντα εἰπεῖν αὐτοῖς: an accusative and infinitive in place of a main verb, “then he said to them”; perhaps συνέβη, “it happened that”, is understood (my reading). Lipsius thinks that πάντα should be deleted.
  - νῦν δοκεῖτέ μου κατισχῦσαι τὸν Πέτρον: “do you now think that Peter has got the better of me?”
  - Ἠπάτησθε: perfect, “you have been deceived”, you are wrong.
]

// 9
#passage()[
  Αὔριον γὰρ ἐγὼ καταλιπὼν ὑμᾶς ἀθεοτάτους καὶ ἀσεβεστάτους, ἀναπτήξομαι πρὸς τὸν θεόν, οὗ ἡ δύναμις ἐγώ εἰμι ἀσθενήσασα. Εἰ οὖν ὑμεῖς πεπτώκατε, ἰδὲ ἐγώ εἰμι ὁ Ἑστώς· καὶ ἀνέρχομαι #fol[82] πρὸς τὸν πατέρα καὶ ἐρῶ αὐτῷ· “Κἀμὲ τὸν Ἑστῶτα υἱόν σου κατακλῖναι ἠθέλησαν· ἀλλὰ μὴ συνθέμενος αὐτοῖς εἰς ἐμαυτὸν ἀνέδραμον.”»
][
  / αὔριον: tomorrow
  / καταλείπω _aor. part. καταλιπών_: leave behind
  / ἄθεος _-ον_: godless
  / ἀσεβής _-ές_: impious
  / ἀναπέτομαι: fly up
  / ἀσθενέω _aor. part. ἀσθενήσας_: be weak
  / πίπτω _perf. πέπτωκα_: fall
  / ἰδέ: look! (= ἰδού)
  / ὁ Ἑστώς _-ῶτος_: perf. part. of ἵστημι, the Standing One
  / ἀνέρχομαι: go up
  / κατακλίνω _aor. inf. κατακλῖναι_: lay down, bring down
  / συντίθεμαι _aor. part. συνθέμενος + dat._: agree with
  / ἀνατρέχω _aor. ἀνέδραμον_: run back
][
  - ἀθεοτάτους: so printed; the superlative is usually ἀθεώτατος.
  - ἀναπτήξομαι: so printed; the usual future of ἀναπέτομαι is ἀναπτήσομαι.
  - οὗ ἡ δύναμις ἐγώ εἰμι: “whose power I am”: Simon is “the power of God”, as in Acts 8:10. ἀσθενήσασα: “that has become weak” in your eyes.
  - ὁ Ἑστώς, “the Standing One”: a name Simon gives himself, here and in other early Christian writings about him. It is set against πεπτώκατε, “you have fallen”.
  - εἰς ἐμαυτὸν ἀνέδραμον: “I have run back to myself”.
]

// 10
#passage(head: [Chapter 32])[
  Καὶ ἤδη τῇ ἐπιούσῃ ὁ ὄχλος πλείων συνήρχετο εἰς σάκραν βίαν, ὅπως ἴδωσιν αὐτὸν πετώμενον. Ὁ δὲ Πέτρος ὅραμα θεασάμενος ἧκεν ἐπὶ τὸν τόπον, ὅπως αὐτὸν καὶ ἐν τούτῳ ἐλέγξῃ· ὅτε γὰρ εἰσίει εἰς τὴν Ῥώμην, ἐξέστησεν τοὺς ὄχλους πετώμενος. Ἀλλ’ οὔπω Πέτρος ὁ ἐλέγχων αὐτὸν ἦν ἐνδημῶν τῇ Ῥώμῃ, ἥνπερ οὗτος° πλανῶν ἐφάντασεν, ὡς ἐκστῆναί τινας ἐπ’ αὐτῷ.
][
  / ἡ ἐπιοῦσα (ἡμέρα): the next day
  / πλείων _-ον_: more, larger
  / συνέρχομαι: come together
  / σάκρα βία: Latin _sacra via_, the Sacred Way in Rome
  / πέτομαι: fly
  / ὅραμα _-ατος, τό_: vision
  / ἥκω _impf. ἧκον_: come
  / ἐλέγχω: expose, refute
  / εἰσίει: impf. of εἴσειμι, come in
  / ἐξίστημι _aor. ἐξέστησα_: amaze; ἐκστῆναι, be amazed
  / ἐνδημέω _+ dat._: be at home in, live in
  / πλανάω: lead astray
  / φαντάζω: dazzle with illusions
][
  - #ms[ἥνπερ οὕτως πλανῶν, “which he thus led astray”. Lipsius suggests οὗτος, “which this man (Simon), leading it astray, deluded”.]
  - εἰς σάκραν βίαν: Lipsius wrote it with the Latin; A has εἰς ἀκρίβειαν, “to exactness”, perhaps a scribe’s attempt at words he did not know (my guess).
  - ὅτε γὰρ εἰσίει …: in ch. 4 of the Latin, before Peter came to Rome, Simon promised to come flying over the city gate, and was seen coming as a cloud of dust that shone like smoke with rays.
]

// 11
#passage()[
  Στὰς οὖν οὗτος ἐν τόπῳ ὑψηλῷ καὶ θεασάμενος τὸν Πέτρον, ἤρξατο λέγειν· «Πέτρε, νῦν μάλιστα ὅταν ἀνέρχομαι κατέναντι τούτων πάντων θεωρουμένων λέγω σοι· Εἰ σοῦ ὁ θεὸς δύναται, ὃν Ἰουδαῖοι ἀνεῖλον καὶ ὑμᾶς ἐλιθοβόλησαν τοὺς ὑπ’ ἐκείνου ἐκλελεγμένους, δειξάτω ὅτι θεοῦ ἐστιν ἡ πίστις αὐτοῦ, φανήτω ἐπὶ τούτῳ, εἰ ἀξία θεοῦ ἐστιν. Ἐγὼ γὰρ ἀνελθὼν ἑαυτὸν ἐπιδείξω τῷ ὄχλῳ τούτῳ παντὶ ὅστις εἰμί.»
][
  / ὑψηλός _-ή, -όν_: high
  / κατέναντι _+ gen._: in front of
  / θεωρέω: watch, look on
  / ἀναιρέω _aor. ἀνεῖλον_: kill
  / λιθοβολέω: stone
  / ἐκλέγομαι _perf. pass. part. ἐκλελεγμένος_: choose
  / δεικνύω _aor. impt. 3 sg. δειξάτω_: show
  / φαίνομαι _aor. pass. impt. 3 sg. φανήτω_: appear, show himself
  / ἄξιος _-α, -ον + gen._: worthy of
  / ἐπιδείκνυμι: show, display
][
  - ὅταν ἀνέρχομαι: ὅταν with the indicative, “now that I am going up”. Usener thinks ὅτ’ ἀνέρχομαι was written, and AN was written twice by mistake.
  - θεωρουμένων: Usener’s correction; A has θεωρούμενος, “I, being watched”.
  - Εἰ σοῦ ὁ θεὸς δύναται: “if your God has power”; δειξάτω and φανήτω are imperatives of the third person, “let him show”, “let him appear”.
  - ἐπὶ τούτῳ: “in this”, in this matter.
]

// 12
#passage()[
  Καὶ ἰδοὺ ἀρθέντος αὐτοῦ εἰς τὸ ὕψος καὶ πάντων ὁρώντων αὐτὸν εἰς ὅλην ⟨τὴν⟩ Ῥώμην, καὶ ὑπὲρ τοὺς ναοὺς αὐτῆς καὶ τὰ ὄρη ἠρμένον, ἀφεώρων οἱ πιστοὶ εἰς τὸν Πέτρον.
][
  / αἴρω _aor. pass. ἤρθην, perf. pass. part. ἠρμένος_: lift, raise
  / ὕψος _-ους, τό_: height
  / ναός _-οῦ, ὁ_: temple
  / ἀφοράω _impf. ἀφεώρων_: look away to, fix one’s eyes on
  / πιστός _-ή, -όν_: faithful; οἱ πιστοί, the believers
][
  - ἀρθέντος αὐτοῦ … ὁρώντων: genitives absolute; ἠρμένον agrees with αὐτόν.
  - εἰς ὅλην ⟨τὴν⟩ Ῥώμην: “over all Rome”; τήν is Lipsius’s addition.
]

// 13
#passage()[
  Καὶ ὁ Πέτρος ἰδὼν τὸ παράδοξον τοῦ θεάματος ἐβόησεν πρὸς τὸν κύριον Ἰησοῦν Χριστόν· «Ἐὰν ἀφῇς τοῦτον ποιῆσαι ὃ ἐπεχείρησεν, νῦν πάντες οἱ εἰς σὲ πιστεύσαντες σκανδαλισθήσονται καὶ ἔσται ἃ δι’ ἐμοῦ ἔδωκας αὐτοῖς σημεῖα καὶ τέρατα ἄπιστα· τάχυνον κύριε τὴν χάριν σου, καὶ καταπεσόντος αὐτοῦ ἄνωθεν, ⟨εὔχομαι ἵνα⟩ ἐκλυθεὶς συστῇ καὶ μὴ ἀποθάνῃ, ἀλλὰ κενωθῇ καὶ τὸ σκέλος κατεάξῃ ἐκ τριῶν τόπων.»
][
  / παράδοξος _-ον_: unexpected, astonishing
  / θέαμα _-ατος, τό_: sight
  / βοάω _aor. ἐβόησα_: cry out
  / ἀφίημι _aor. subj. ἀφῶ_: let, allow
  / ἐπιχειρέω: attempt
  / σκανδαλίζω _fut. pass. σκανδαλισθήσομαι_: cause to stumble; pass. lose faith
  / τέρας _-ατος, τό_: wonder
  / ἄπιστος _-ον_: not to be believed
  / ταχύνω: hasten
  / καταπίπτω _aor. part. καταπεσών_: fall down
  / ἄνωθεν: from above
  / ἐκλύομαι _aor. pass. part. ἐκλυθείς_: be weakened, lose strength
  / συνίσταμαι _aor. subj. συστῶ_: hold together, survive
  / κενόω _aor. pass. subj. κενωθῶ_: empty; pass. be brought to nothing
  / σκέλος _-ους, τό_: leg
  / κατάγνυμι _aor. subj. κατεάξω_: break
][
  - ⟨εὔχομαι ἵνα⟩: Lipsius thinks that words such as these, “I pray that”, are missing after ἄνωθεν; without them the clauses ἐκλυθεὶς συστῇ … have no verb to depend on.
  - ἐκλυθεὶς and κενωθῇ: A, the only manuscript here, is damaged; Lipsius prints ἐκλ⟨υθ⟩εὶς and ⟨κε⟩νωθῇ, because the letters υθ are on an erasure and κε have faded.
  - καταπεσόντος αὐτοῦ ἄνωθεν: genitive absolute although αὐτοῦ is the subject of what follows: “when he falls from above, may he …”.
  - ἐκ τριῶν τόπων: “in three places”.
]

// 14
#passage()[
  Καὶ καταπεσόντος αὐτοῦ ἄνωθεν τὸ σκέλος κατέαξεν ἐκ τριῶν τόπων. Τότε αὐτὸν λιθοβολήσαντες ἕκαστος εἰς τὰ ἴδια ἀνεχώρησαν, Πέτρῳ τὸ λοιπὸν πάντες πειθόμενοι.
][
  / κατάγνυμι _aor. κατέαξα_: break
  / ἀναχωρέω: go back
  / τὸ λοιπόν: from then on
  / πείθομαι _+ dat._: obey, follow
][
  - αὐτὸν λιθοβολήσαντες ἕκαστος … ἀνεχώρησαν: a plural verb with ἕκαστος, “they stoned him and went home, each to his own”.
]

// 15
#passage()[
  Εἷς δέ τις ἐλθὼν διὰ τάχους ἐξ ὁδοῦ τῶν φίλων τοῦ Σίμωνος, Γέμελλος ὀνόματι, παρ’ οὗ πολλὰ ἔλαβεν ὁ Σίμων, Ἑλληνίδα τινὰ γυναῖκα ἐσχηκώς, ἰδὼν αὐτὸν κατεάξαντα τὸ σκέλος εἶπεν· #fol[84] «Σίμων, εἰ ἡ δύναμις τοῦ θεοῦ κατάσσεται, μὴ καὶ αὐτὸς ὁ θεός, οὗ δύναμις εἶ, τυφλωθήσεται;» Δραμὼν οὖν καὶ ὁ Γέμελος ἠκολούθει τῷ Πέτρῳ λέγων αὐτῷ· «Κἀγὼ τῶν ἐπὶ Χριστὸν πιστευόντων εὔχομαι εἶναι.» Ὁ δὲ Πέτρος· «Τίς οὖν ὁ φθόνος», ἔφη, «ἀδελφέ μου; Ἐλθὲ καὶ παρέδρευε.»
][
  / διὰ τάχους: in haste
  / Ἑλληνίς _-ίδος_: Greek (of a woman)
  / ἔχω _perf. part. ἐσχηκώς_: have; γυναῖκα ἔχω, have as wife
  / κατάγνυμι _aor. part. κατεάξας_: break
  / κατάσσω: later form of κατάγνυμι, break; A has κατεάσσεται
  / μή …;: surely not …?
  / τυφλόω _fut. pass. τυφλωθήσομαι_: blind
  / τρέχω _aor. part. δραμών_: run
  / εὔχομαι: pray; here, wish
  / φθόνος _-ου, ὁ_: envy, grudge
  / παρεδρεύω: sit beside, stay with
][
  - Γέμελλος here, Γέμελος in the next sentence: so Lipsius prints. A has γέμελος both times.
  - παρ’ οὗ πολλὰ ἔλαβεν ὁ Σίμων: Gemellus had given Simon much. ἐσχηκώς, nominative, also goes with him: he had a Greek wife.
  - Τίς οὖν ὁ φθόνος …; “why should anyone grudge it?”: you are welcome.
]

// 16
#passage()[
  Ὁ δὲ Σίμων ἐν τῇ συμφορᾷ γενόμενος εὗρέν τινας τοὺς διακομίσαντας αὐτὸν νυκτὸς κραββάτῳ ἀπὸ Ῥώμης εἰς Ἀρικίαν· κἀκεῖ ἐπιμείνας ἀπηνέχθη πρός τινα Ῥώμης ἐξορισθέντα Κάστωρα εἰς Ταρακίναν ἐπ’ αἰτίᾳ μαγικῇ· κἀκεῖ κατατεμνόμενος, τὸ πέρας τοῦ βίου ὁ τοῦ διαβόλου ἄγγελος ἔδωκεν Σίμων.
][
  / συμφορά _-ᾶς, ἡ_: misfortune
  / διακομίζω: carry across, carry
  / κράβαττος _-ου, ὁ_ (κράββατος): mattress, stretcher
  / Ἀρικία _-ας, ἡ_: Aricia, a town about 25 km south-east of Rome
  / ἐπιμένω _aor. part. ἐπιμείνας_: stay
  / ἀποφέρω _aor. pass. ἀπηνέχθην_: carry off
  / ἐξορίζω _aor. pass. part. ἐξορισθείς_: banish
  / Ταρακίνα _-ης, ἡ_: Terracina, a town on the coast south-east of Rome
  / ἐπ’ αἰτίᾳ _+ gen. or adj._: on a charge of
  / μαγικός _-ή, -όν_: magical
  / κατατέμνω: cut up; pass. be cut, be operated on
  / πέρας _-ατος, τό_: end
  / διάβολος _-ου, ὁ_: the devil
  / ἄγγελος _-ου, ὁ_: messenger
][
  - εὗρέν τινας τοὺς διακομίσαντας αὐτόν: “he found some people to carry him”.
  - Ἀρικίαν: Lipsius restored it from the Latin; A has τραχηναν, that is Ταρακίναν, here too. In ch. 4 of the Latin, Simon is at Aricia when the Christians of Rome first hear of him.
  - Ταρακίναν: A has Ταρακίνα; Lipsius adds the ν, printed Ταρακίνα⟨ν⟩.
  - ἐπ’ αἰτίᾳ μαγικῇ goes with ἐξορισθέντα: Castor had been banished for magic.
  - κατατεμνόμενος: probably a surgeon operating on the broken leg (my reading); A has κατατεννόμενος.
  - τὸ πέρας τοῦ βίου … ἔδωκεν: “came to the end of his life”.
]

// 17
#passage(head: [Chapter 33])[
  Ὁ δὲ Πέτρος ἦν ἐν τῇ Ῥώμῃ ἀγαλλιώμενος μετὰ τῶν ἀδελφῶν ἐν τῷ κυρίῳ καὶ εὐχαριστῶν νυκτὸς καὶ ἡμέρας ἐπὶ τῷ ὄχλῳ τῷ καθημερινῷ τῷ προσαγομένῳ τῷ ὀνόματι τῷ ἁγίῳ τῇ τοῦ κυρίου χάριτι.
][
  / ἀγαλλιάομαι: rejoice greatly
  / εὐχαριστέω _ἐπί + dat._: give thanks for
  / καθημερινός _-ή, -όν_: daily
  / προσάγω: bring to; pass. be brought to, join
][
  - Here the manuscript P begins, with the title “Martyrdom of the holy apostle Peter in Rome”, and so do the Slavonic and Coptic translations, though the first lines of the Coptic are lost.
  - ἐπὶ τῷ ὄχλῳ τῷ καθημερινῷ τῷ προσαγομένῳ τῷ ὀνόματι τῷ ἁγίῳ: “for the crowd that was brought every day to the holy name”, the name of Christ.
]

// 18
#passage()[
  Συνήγοντο δὲ καὶ αἱ παλλακίδες τοῦ πραιφέκτου Ἀγρίππα πρὸς τὸν Πέτρον, τέσσαρες οὖσαι, Ἀγριππῖνα καὶ Νικαρία καὶ Εὐφημία καὶ Δῶρις. Ἀκούουσαι τὸν τῆς ἁγνείας λόγον καὶ πάντα τὰ τοῦ κυρίου λόγια, ἐπλήγησαν τὰς ψυχάς, καὶ συνθέμεναι ἀλλήλαις ἁγναὶ τῆς Ἀγρίππα κοίτης διαμεῖναι ἠνοχλοῦντο ὑπ’ αὐτοῦ.
][
  / συνάγομαι: come together, gather
  / παλλακίς _-ίδος, ἡ_: concubine
  / πραίφεκτος _-ου, ὁ_: Latin _praefectus_, prefect
  / ἁγνεία _-ας, ἡ_: chastity
  / λόγιον _-ου, τό_: saying
  / πλήσσω _aor. pass. ἐπλήγην_: strike; ἐπλήγησαν τὰς ψυχάς, they were struck to the heart
  / συντίθεμαι _aor. part. συνθέμενος_: agree
  / ἀλλήλων: one another
  / ἁγνός _-ή, -όν_: pure, chaste
  / κοίτη _-ης, ἡ_: bed
  / διαμένω _aor. inf. διαμεῖναι_: remain
  / ἐνοχλέω _impf. pass. ἠνοχλούμην_: trouble, harass
][
  - Ἀγρίππα: genitive of Ἀγρίππας. P calls him ἔπαρχος, the Greek word for prefect. In ch. 26 of the Latin, the prefect Agrippa sits in the Forum when Peter and Simon contend before the people.
  - A and the Latin do not have the four names.
  - ἁγναὶ τῆς Ἀγρίππα κοίτης διαμεῖναι: “to remain chaste, (away) from Agrippa’s bed”.
]

// 19
#passage()[
  Ἀποροῦντος οὖν τοῦ Ἀγρίππα καὶ λυπουμένου περὶ αὐτῶν — καὶ μάλιστα τούτων ἤρα — ἐπετηρεῖτο οὖν καὶ ὑποπέμψας ὅπου ἀπήρχοντο, μανθάνει ὅτι πρὸς τὸν Πέτρον. Ἔλεγεν οὖν αὐταῖς ἐλθούσαις· «Μὴ κοινωνεῖν ἐμοὶ ὁ Χριστιανὸς ἐκεῖνος ἐδίδαξεν ὑμᾶς· γινώσκετε ὅτι καὶ ὑμᾶς ἀπολέσω κἀκεῖνον ζῶντα καύσω.»
][
  / ἀπορέω: be at a loss
  / λυπέομαι: be grieved
  / ἐράω _impf. ἤρων + gen._: love, desire
  / ἐπιτηρέω: watch closely
  / ὑποπέμπω _aor. part. ὑποπέμψας_: send secretly
  / ἀπέρχομαι _impf. ἀπηρχόμην_: go off
  / κοινωνέω _+ dat._: have to do with
  / Χριστιανός _-οῦ, ὁ_: Christian
  / ἀπόλλυμι _fut. ἀπολέσω_: destroy
  / κἀκεῖνος: for καὶ ἐκεῖνος
  / καίω _fut. καύσω_: burn
][
  - The sentence begins with a genitive absolute about Agrippa, and goes on with Agrippa as the subject: ἐπετηρεῖτο …, μανθάνει. In this text that is common.
  - καὶ μάλιστα τούτων ἤρα: “and he loved them very much”, put in between; then οὖν takes up the sentence again.
  - μανθάνει ὅτι πρὸς τὸν Πέτρον: “he learns that (they went) to Peter”; μανθάνει is a historical present.
]

// 20
#passage()[
  Αὗται μὲν οὖν ὑπέμειναν πάντα τὰ κακὰ παθεῖν ὑπὸ τοῦ Ἀγρίππα, μόνον ἵνα μηκέτι οἰστρηλατῶνται, ἐνδυναμούμεναι τῷ κράτει τοῦ Ἰησοῦ.
][
  / ὑπομένω _aor. ὑπέμεινα_: endure; be willing
  / οἰστρηλατέω: drive mad, as a gadfly (οἶστρος) drives cattle; pass. be goaded, be tormented
  / ἐνδυναμόω: strengthen; pass. be strong
  / κράτος _-ους, τό_: might
][
  - μόνον ἵνα μηκέτι οἰστρηλατῶνται: “if only they were no longer tormented” by Agrippa. Lipsius wrote μόνον ἵνα μηκέτι with A; P has μόνοννυστριλατουντε, A ἱστρηλατοῦνται.
]

// 21
#passage(head: [Chapter 34])[
  #fol[86] Μία δέ τις γυνὴ καὶ μάλιστα εὐμορφοτάτη, γαμετὴ Ἀλβίνου τοῦ Καίσαρος φίλου, Ξαντίππη ὀνόματι, ἅμα ταῖς λοιπαῖς ματρώναις καὶ αὐτὴ συνήρχετο πρὸς τὸν Πέτρον καὶ αὐτὴ τοῦ Ἀλβίνου ἀπέστη. Ἐκεῖνος οὖν μαινόμενος καὶ ἐρῶν τῆς Ξαντίππης καὶ θαυμάζων ὅτι οὐδὲ ἐπ’ αὐτῆς τῆς κλίνης καθεύδει ἅμα αὐτῷ, ὡς θηρίον ἠγριαίνετο, βουλόμενος τὸν Πέτρον διαχειρίσασθαι· ἔγνω γὰρ αὐτὸν παραίτιον γεγονότα τοῦ χωρισμοῦ τῆς κοίτης.
][
  / εὔμορφος _-ον, sup. εὐμορφότατος_: beautiful
  / γαμετή _-ῆς, ἡ_: wife
  / Καῖσαρ _-αρος, ὁ_: Caesar, the emperor
  / συνέρχομαι _πρός + acc._: come together to
  / ἀφίσταμαι _aor. ἀπέστην + gen._: withdraw from, leave
  / μαίνομαι: rage, be mad
  / κλίνη _-ης, ἡ_: bed
  / καθεύδω: sleep
  / θηρίον _-ου, τό_: wild beast
  / ἀγριαίνομαι: be enraged
  / διαχειρίζομαι _aor. inf. διαχειρίσασθαι_: kill
  / παραίτιος _-ον + gen._: the cause of
  / χωρισμός _-οῦ, ὁ_: separation
][
  - μάλιστα εὐμορφοτάτη: two superlatives together, “most beautiful”.
  - Ξαντίππη: so printed, for Ξανθίππη. P calls her Agrippina, the name of the first of Agrippa’s concubines.
  - καὶ αὐτή … καὶ αὐτή: “she too … she too”.
  - οὐδὲ ἐπ’ αὐτῆς τῆς κλίνης καθεύδει: “she does not even sleep in the same bed with him” (αὐτῆς for τῆς αὐτῆς, my reading); καθεύδει keeps the present tense of her own words.
  - ἔγνω: “he had found out”.
]

// 22
#passage()[
  Πολλαὶ δὲ καὶ ἄλλαι γυναῖκες τοῦ λόγου τῆς ἁγνείας ἐρασθεῖσαι τῶν ἀνδρῶν ἐχωρίζοντο, καὶ ἄνδρες τῶν ἰδίων γυναικῶν τὰς κοίτας ἐχώριζον διὰ τὸ σεμνῶς καὶ ἁγνῶς θέλειν αὐτοὺς θεοσεβεῖν.
][
  / ἐράω _aor. pass. part. ἐρασθείς + gen._: fall in love with
  / χωρίζομαι _+ gen._: separate from
  / τὰς κοίτας χωρίζω: sleep apart
  / σεμνῶς: reverently, purely
  / ἁγνῶς: chastely
  / θεοσεβέω: worship God
][
  - τῶν ἀνδρῶν ἐχωρίζοντο: “separated from their husbands”.
  - διὰ τὸ … θέλειν αὐτούς: “because they wanted”, διά with the article and the infinitive.
]

// 23
#passage()[
  Θορύβου οὖν μεγίστου ὄντος ἐν τῇ Ῥώμῃ καὶ τοῦ Ἀλβίνου δηλώσαντος τὰ κατ’ αὐτὸν τῷ Ἀγρίππᾳ λέγοντος αὐτῷ· «Ἢ σύ με ἐκδίκησον ἀπὸ τοῦ χωρίσαντος τὴν γυναῖκά μου Πέτρου, ἢ ἐγὼ ἐμαυτὸν ἐκδικήσω», καὶ ὁ Ἀγρίππας ταὐτὰ ἔλεγεν πεπονθέναι ὑπ’ αὐτοῦ, χωρίσαντός μου τὰς παλλακίδας.
][
  / θόρυβος _-ου, ὁ_: uproar
  / δηλόω _aor. part. δηλώσας_: make known
  / τὰ κατ’ αὐτόν: what had happened to him
  / ἐκδικέω: avenge; ἐκδικέω τινὰ ἀπό τινος, get someone justice against someone
  / χωρίζω _aor. part. χωρίσας_: separate
  / ταὐτά = τὰ αὐτά: the same things
  / πάσχω _perf. inf. πεπονθέναι_: suffer
][
  - θορύβου … ὄντος and τοῦ Ἀλβίνου δηλώσαντος … λέγοντος are genitives absolute; the main verb is ἔλεγεν, “Agrippa said …”.
  - ἢ … ἢ …: “either … or …”.
  - χωρίσαντός μου τὰς παλλακίδας: χωρίσαντος goes with ὑπ’ αὐτοῦ, “by him, since he separated my concubines (from me)”: Agrippa’s words slip into direct speech.
]

// 24
#passage()[
  Καὶ ὁ Ἀλβῖνος πρὸς αὐτόν· «Τί οὖν περιμένεις, Ἀγρίππα; Εὕρωμεν αὐτὸν, καὶ ὡς περίεργον ἄνδρα ἀνέλωμεν, ὅπως ἕξωμεν ἡμῶν τὰς γυναῖκας, ἵνα κἀκείνους ἐκδικήσωμεν τοὺς μὴ δυναμένους αὐτὸν ἀνελεῖν, ὧν καὶ αὐτῶν ἀπέστησεν τὰς γυναῖκας.»
][
  / περιμένω: wait
  / περίεργος _-ον_: meddlesome; dealing in magic
  / ἀναιρέω _aor. subj. ἀνέλω, inf. ἀνελεῖν_: kill, do away with
  / ἀφίστημι _aor. ἀπέστησα_: take away
][
  - εὕρωμεν, ἀνέλωμεν: subjunctives of exhortation, “let us find”, “let us do away with”.
  - περίεργος, “busybody”, can also mean one who practises magic: τὰ περίεργα in Acts 19:19 are magic books.
  - ἵνα κἀκείνους ἐκδικήσωμεν τοὺς μὴ δυναμένους …: “so that we may also avenge those who cannot do away with him, whose wives he has also taken away”.
]

// 25
#passage(head: [Chapter 35])[
  Ὡς δὲ ταῦτα ἐσκέπτοντο, γνοῦσα ἡ Ξαντίππη τοῦ ἀνδρὸς τὴν συμβουλίαν τὴν πρὸς τὸν Ἀγρίππαν, πέμψασα ἐδήλωσεν τῷ Πέτρῳ, ὅπως ἐξέλθῃ ἀπὸ τῆς Ῥώμης. Καὶ οἱ λοιποὶ ἀδελφοὶ ἅμα τῷ Μαρκέλλῳ παρεκάλουν αὐτὸν ἐξελθεῖν.
][
  / σκέπτομαι: consider, plan
  / συμβουλία _-ας, ἡ_: plan
  / ὅπως _+ subj._: that
  / παρακαλέω: urge
][
  - Μάρκελλος: a senator. In the earlier chapters he had taken Simon into his house, and then came back to Peter.
  - ὅπως ἐξέλθῃ: “(telling him) to go out of Rome”.
]

// 26
#passage()[
  Ὁ δὲ Πέτρος #fol[88] εἶπεν αὐτοῖς· «Δραπετεύωμεν, ἀδελφοί;» Οἱ δὲ ἔλεγον αὐτῷ· «Οὔ, ἀλλ’ ὡς ἔτι σου δυναμένου ὑπηρετεῖν τῷ κυρίῳ.» Πεισθεὶς δὲ τοῖς ἀδελφοῖς ἐξῆλθεν μόνος, εἰπών· «Μηδεὶς ὑμῶν ἐξερχέσθω σὺν ἐμοί, ἀλλ’ ἐξέρχομαι μόνος, μεταμφιάσας τὸ σχῆμά μου.»
][
  / δραπετεύω: run away
  / ὑπηρετέω _+ dat._: serve
  / πείθομαι _aor. pass. part. πεισθείς + dat._: be persuaded by
  / μηδείς: no one
  / μεταμφιάζω _aor. part. μεταμφιάσας_: change (clothing)
  / σχῆμα _-ατος, τό_: dress
][
  - Δραπετεύωμεν; a subjunctive in a question, “are we to run away?”. P has δραπετευγομε, one of its spoken forms.
  - ὡς ἔτι σου δυναμένου …: genitive absolute with ὡς, “(go,) since you can still serve the Lord”. The Slavonic adds “stay in the flesh for our sake”.
  - ἐξέρχομαι μόνος: “I will go out alone”, the present for the future.
]

// 27
#passage()[
  Ὡς δὲ ἐξῄει τὴν πύλην, εἶδεν τὸν κύριον εἰσερχόμενον εἰς τὴν Ῥώμην. Καὶ ἰδὼν αὐτὸν εἶπεν· «Κύριε, ποῦ ὧδε;» Καὶ ὁ κύριος αὐτῷ εἶπεν· «Εἰσέρχομαι εἰς τὴν Ῥώμην σταυρωθῆναι.» Καὶ ὁ Πέτρος εἶπεν αὐτῷ· «Κύριε, πάλιν σταυροῦσαι;» Εἶπεν αὐτῷ· «Ναί, Πέτρε, πάλιν σταυροῦμαι.»
][
  / ἐξῄει: impf. of ἔξειμι (εἶμι), go out; here _+ acc._, go out through
  / πύλη _-ης, ἡ_: gate
  / εἰσέρχομαι: come in
  / ὧδε: here, hither
  / σταυρόω _aor. pass. inf. σταυρωθῆναι_: crucify
  / σταυροῦσαι: 2 sg. pres. pass. of σταυρόω, for σταυροῖ
  / ναί: yes
][
  - Κύριε, ποῦ ὧδε; “Lord, where (are you going) here?” So A, in another order; P has only όδε, the Coptic “Lord, where here, and where are you going?”. In his first edition Lipsius had printed ποῦ ὁδεύεις, “where are you going?”.
  - The Latin of the Vercelli manuscript breaks off in ch. 35: a leaf was torn out already in the 7th century. The words known in Latin, _Domine, quo vadis?_, are in the Latin Martyrdom ascribed to Linus (Lipsius, p. 7).
  - σταυροῦσαι: the ending -σαι of the second person singular, as in δύνασαι, spread to other verbs in later Greek.
]

// 28
#passage()[
  Καὶ ἐλθὼν εἰς ἑαυτὸν ὁ Πέτρος καὶ θεασάμενος τὸν κύριον εἰς οὐρανὸν ἀνελθόντα, ὑπέστρεψεν εἰς τὴν Ῥώμην ἀγαλλιώμενος καὶ δοξάζων τὸν κύριον, ὅτι αὐτὸς εἶπεν «Σταυροῦμαι»· ὃ εἰς τὸν Πέτρον ἤμελλεν γίνεσθαι.
][
  / ἔρχομαι εἰς ἑαυτόν: come to oneself
  / θεάομαι _aor. part. θεασάμενος_: see
  / ἀνέρχομαι _aor. part. ἀνελθών_: go up
  / ὑποστρέφω: turn back
  / δοξάζω: glorify, praise
][
  - ἐλθὼν εἰς ἑαυτόν: as the prodigal son, εἰς ἑαυτὸν δὲ ἐλθών (Luke 15:17).
  - ὃ εἰς τὸν Πέτρον ἤμελλεν γίνεσθαι: “which was going to happen to Peter”: the Lord would be crucified again in Peter. So A, the Coptic and the Slavonic; P has “and he said that it would happen to Peter”.
]

// 29
#passage(head: [Chapter 36])[
  Ἀναβὰς οὖν πάλιν πρὸς τοὺς ἀδελφοὺς ἔλεγεν αὐτοῖς τὸ ὁραθὲν αὐτῷ· κἀκεῖνοι ἐπένθουν τῇ ψυχῇ, κλαίοντες καὶ λέγοντες· «Παρακαλοῦμέν σε, Πέτρε· ἡμῶν τῶν νεωτέρων φρόντισον.»
][
  / ἀναβαίνω _aor. part. ἀναβάς_: go up
  / τὸ ὁραθέν: aor. pass. part. of ὁράω, what had been seen
  / πενθέω: mourn
  / νεώτερος _-α, -ον_: younger
  / φροντίζω _+ gen._: take care of
][
  - ἡμῶν τῶν νεωτέρων: “us, who are young (in the faith)”; so the Slavonic, “the younger in faith”. A has μετεώρων, “unsettled”.
]

// 30
#passage()[
  Καὶ ὁ Πέτρος αὐτοῖς ὅτι «Ἐὰν ᾖ τοῦ κυρίου τὸ θέλημα, γίνεται, καὶ ἐὰν ἡμεῖς μὴ θέλωμεν. Ὑμᾶς δὲ ὁ κύριος στηρίξαι δυνατός ἐστιν εἰς τὴν πίστιν αὐτοῦ, καὶ θεμελιώσει ἐν αὐτῷ καὶ πλατυνεῖ ἐν αὐτῷ, οὓς αὐτὸς ἐφύτευσεν, ἵνα καὶ ὑμεῖς ἄλλους φυτεύσητε δι’ αὐτοῦ. Ἐγὼ δέ, μέχρις με θέλει ὁ κύριος ἐν σαρκὶ εἶναι, οὐκ ἀντιλέγω· καὶ πάλιν θέλοντος λαβεῖν με, ἀγαλλιῶμαι καὶ εὐφραίνομαι.»
][
  / ὅτι: here it introduces direct speech, like a colon
  / θέλημα _-ατος, τό_: will
  / καὶ ἐάν: even if
  / στηρίζω _aor. inf. στηρίξαι_: strengthen
  / θεμελιόω _fut. θεμελιώσω_: found, establish
  / πλατύνω _fut. πλατυνῶ_: enlarge, make grow
  / φυτεύω _aor. ἐφύτευσα_: plant
  / μέχρις: as long as
  / σάρξ _σαρκός, ἡ_: flesh
  / ἀντιλέγω: object
  / εὐφραίνομαι: be glad
][
  - καὶ ὁ Πέτρος αὐτοῖς: εἶπεν is understood.
  - θεμελιώσει … πλατυνεῖ: the object is οὓς αὐτὸς ἐφύτευσεν, “those whom he himself planted”, that is you.
  - ἵνα καὶ ὑμεῖς … δι’ αὐτοῦ: not in P, nor in Lipsius’s first edition; he took it from A and the Coptic.
  - θέλοντος λαβεῖν με: genitive absolute, with the Lord as the subject, “when he wants to take me”.
]

// 31
#passage()[
  Ταῦτα τοῦ Πέτρου λαλοῦντος καὶ #fol[90] τῶν ἀδελφῶν πάντων κλαιόντων, ἰδοὺ στρατιῶται τέσσαρες αὐτὸν παραλαβόντες ἀπήγαγον τῷ Ἀγρίππᾳ. Κἀκεῖνος διὰ τὴν νόσον αὐτοῦ ἐπ’ αἰτίᾳ ἀθεότητος ἐκέλευσεν αὐτὸν σταυρωθῆναι.
][
  / λαλέω: speak
  / στρατιώτης _-ου, ὁ_: soldier
  / παραλαμβάνω _aor. part. παραλαβών_: take
  / ἀπάγω _aor. ἀπήγαγον_: lead away
  / νόσος _-ου, ἡ_: illness
  / ἐπ’ αἰτίᾳ _+ gen._: on a charge of
  / ἀθεότης _-ητος, ἡ_: godlessness
  / κελεύω: order
][
  - ἰδοὺ στρατιῶται τέσσαρες is Lipsius’s own text. The witnesses differ: P has ϊεροποληται τεσσαρῖς; A “ten servants standing by him”; the Coptic “four soldiers of the cohort that stood before the king”; the Latin L “Hieros with four attendants and ten other men”. Lipsius: “one might expect Ἵερος καὶ στρατιῶται τέσσαρες σὺν δέκα ὑπηρέταις”, Hieros and four soldiers with ten servants.
  - διὰ τὴν νόσον αὐτοῦ: “because of his sickness”, his passion for the concubines (my reading); A has τὴν κακὴν νόσον.
  - ἐπ’ αἰτίᾳ is a correction by Lipsius’s brother Hermann; P has επετηαν.
]

// 32
#passage()[
  Συνέδραμεν οὖν τῶν ἀδελφῶν τὸ πλῆθος ὅλον πλουσίων τε καὶ πενήτων, ὀρφανῶν τε καὶ χηρῶν, ἀδυνάτων τε καὶ δυνατῶν, βουλόμενοι ἰδεῖν καὶ ἀφαρπάσαι τὸν Πέτρον, τῶν δήμων ἐκβοώντων ἀκατασχέτῳ καὶ μιᾷ φωνῇ· «Τί ἠδίκησεν ὁ Πέτρος, Ἀγρίππα; Τί σε κακὸν διέθηκεν; Λέγε Ῥωμαίοις.» Καὶ ἕτεροι ἔλεγον· «⟨Φοβητέον⟩, μὴ ἐὰν οὗτος ἀποθάνῃ, καὶ ὁ κύριος ⟨αὐτοῦ⟩ ἀπολέσει ἡμᾶς ⟨πάντας⟩.»
][
  / συντρέχω _aor. συνέδραμον_: run together
  / πλῆθος _-ους, τό_: crowd
  / πένης _-ητος_: poor
  / ὀρφανός _-οῦ, ὁ_: orphan
  / χήρα _-ας, ἡ_: widow
  / ἀδύνατος _-ον_: weak
  / ἀφαρπάζω _aor. inf. ἀφαρπάσαι_: snatch away
  / δῆμος _-ου, ὁ_: people
  / ἐκβοάω: cry out
  / ἀκατάσχετος _-ον_: that cannot be held back
  / ἀδικέω _aor. ἠδίκησα_: do wrong
  / διατίθημι _aor. διέθηκα_: treat; κακόν τινα διατίθημι, do someone harm
  / φοβητέον: one must fear
][
  - τὸ πλῆθος … βουλόμενοι: a plural participle with a collective noun. τῶν δήμων ἐκβοώντων: genitive absolute.
  - The sentence Καὶ ἕτεροι … ⟨πάντας⟩ is not in P and the Slavonic; Lipsius took it from A, with the Coptic and L. The words in ⟨ ⟩ are not in A: he added them from the Coptic and L.
  - μή … ἀπολέσει: μή with the future indicative after “we must fear”: “(we must fear) that, if he dies, his Lord will destroy us all”.
]

// 33
#passage()[
  Καὶ ὁ Πέτρος γενάμενος ἐπὶ τὸν τόπον, καταστείλας τὸν ὄχλον εἶπεν· «Ἄνδρες, οἱ εἰς Χριστὸν στρατευόμενοι· ἄνδρες, οἱ ἐπὶ Χριστὸν ἐλπίζοντες· μέμνησθε ὧν εἴδετε δι’ ἐμοῦ σημείων καὶ τεράτων, μέμνησθε τῆς συμπαθείας τοῦ θεοῦ, δι’ ὑμᾶς πόσας ἰάσεις ἐποίησεν.
][
  / γίνομαι _aor. part. γενάμενος_ ἐπί _+ acc._: come to
  / καταστέλλω _aor. part. καταστείλας_: calm
  / στρατεύομαι: serve as a soldier
  / ἐλπίζω ἐπί _+ acc._: hope in
  / μιμνῄσκομαι _perf. impt. μέμνησθε + gen._: remember
  / σημεῖον _-ου, τό_: sign
  / τέρας _-ατος, τό_: wonder
  / συμπάθεια _-ας, ἡ_: compassion
  / ἴασις _-εως, ἡ_: healing
][
  - γενάμενος: a later form of γενόμενος.
  - οἱ εἰς Χριστὸν στρατευόμενοι: so A, with the Coptic, the Slavonic and L; P has οἱ τοῦ Χριστοῦ στρατιῶται.
  - ὧν εἴδετε δι’ ἐμοῦ σημείων καὶ τεράτων: the relative takes the case of its noun: “the signs and wonders that you saw (done) through me”.
]

// 34
#passage()[
  Ὑπομείνατε αὐτὸν ἐρχόμενον καὶ ἀποδιδόντα ἑκάστῳ κατὰ τὰς πράξεις αὐτοῦ. Καὶ νῦν πρὸς τὸν Ἀγρίππαν μὴ πικραίνεσθε· διάκονος γάρ ἐστιν τῆς πατρικῆς αὐτοῦ ἐνεργείας, καὶ πάντως τοῦτο γίνεται τοῦ κυρίου φανερώσαντός μοι τὸ συμβαῖνον. Ἀλλὰ τί μέλλω καὶ οὐ πρόσειμι τῷ σταυρῷ;»
][
  / ὑπομένω _aor. impt. ὑπομείνατε_: wait for
  / ἀποδίδωμι: pay back
  / πρᾶξις _-εως, ἡ_: deed
  / πικραίνομαι: be bitter, be angry
  / πατρικός _-ή, -όν_: of the father
  / ἐνέργεια _-ας, ἡ_: working
  / πάντως: in any case
  / φανερόω _aor. part. φανερώσας_: make known
  / τὸ συμβαῖνον: what is to happen
  / πρόσειμι (εἶμι) _+ dat._: go to
][
  - ἀποδιδόντα ἑκάστῳ κατὰ τὰς πράξεις αὐτοῦ: Matthew 16:27, as Lipsius notes.
  - διάκονος … τῆς πατρικῆς αὐτοῦ ἐνεργείας: Agrippa is “a servant of the working of his (Christ’s) Father”.
  - τοῦ κυρίου φανερώσαντος: genitive absolute, “since the Lord has made known to me”.
  - τί μέλλω …; “why do I delay …?”
]

// 35
#passage(head: [Chapter 37])[
  Προσελθόντος δὲ καὶ παραστάντος τῷ σταυρῷ, ἤρξατο λέγειν· «Ὦ ὄνομα σταυροῦ, μυστήριον ἀπόκρυφον· ὦ χάρις ἀνέκφραστος #fol[92] ἐπὶ ὀνόματι σταυροῦ εἰρημένη· ὦ φύσις ἀνθρώπου χωρισθῆναι θεοῦ μὴ δυναμένη· ὦ ἄρρητε φιλία καὶ ἀχώριστε, διὰ χειλέων ῥυπαρῶν ἐκφαίνεσθαι μὴ δυναμένη·
][
  / προσέρχομαι _aor. part. προσελθών_: come to
  / παρίσταμαι _aor. part. παραστάς + dat._: stand by
  / ἀπόκρυφος _-ον_: hidden, secret
  / ἀνέκφραστος _-ον_: inexpressible
  / ἐπὶ ὀνόματι: in the name, over the name
  / χωρίζω _aor. pass. inf. χωρισθῆναι + gen._: separate from
  / ἄρρητος _-ον_: unspeakable
  / φιλία _-ας, ἡ_: love, friendship
  / ἀχώριστος _-ον_: inseparable
  / χεῖλος _-ους, τό_: lip
  / ῥυπαρός _-ά, -όν_: dirty, unclean
  / ἐκφαίνω: show; pass. be shown, be uttered
][
  - Προσελθόντος δὲ καὶ παραστάντος: genitive absolute with αὐτοῦ understood, though Peter is also the subject of ἤρξατο.
  - The Slavonic has Χριστοῦ for σταυροῦ, both times. In his first edition Lipsius had εἰρήνη, “peace”, for εἰρημένη, with L.
  - ἄρρητε … ἀχώριστε: adjectives of two endings, so the vocative in -ε goes with the feminine φιλία.
  - A leaves out everything from ὦ φύσις to τὸ μυστήριον (l. 6 of the page); the Coptic leaves out parts.
]

// 36
#passage()[
  Βιάζομαί σε νῦν πρὸς τῷ τέλει τῆς ἐνθάδε λύσεως ὑπάρχων· ὅστις εἶ δηλώσω σε· οὐκ ἠρεμίσω τὸ πάλαι μεμυκὸς τῇ ψυχῇ μου καὶ κρυπτόμενον τοῦ σταυροῦ τὸ μυστήριον.
][
  / βιάζομαι: force, constrain
  / πρὸς τῷ τέλει: at the end
  / ἐνθάδε: here
  / λύσις _-εως, ἡ_: release, departure
  / δηλόω _fut. δηλώσω_: make known, declare
  / ἠρεμίζω _fut. ἠρεμίσω_: keep quiet about
  / πάλαι: long ago, for a long time
  / μύω _perf. part. μεμυκώς_: be shut
  / κρύπτω: hide
][
  - βιάζομαί σε: “I take hold of you by force” (my reading); σε is the love, or the cross, just addressed.
  - πρὸς τῷ τέλει τῆς ἐνθάδε λύσεως ὑπάρχων: “being at the end, at my release from here”, at my death. Usener suspected τῆς ἐνθάδ’ ἐλεύσεως, “of my coming here”.
  - ὅστις εἶ δηλώσω σε: “I will declare you, what you are”. P has διλοσεσε, which Lipsius corrected with the Coptic.
  - τὸ πάλαι μεμυκὸς τῇ ψυχῇ μου: “that was shut up in my soul for a long time”.
  - τοῦ σταυροῦ τὸ μυστήριον: Lipsius thinks that τό should perhaps be deleted.
]

// 37
#passage()[
  Σταυρὸς μὴ τοῦτο ὑμῖν ἔστω τὸ φαινόμενον, οἱ ἐπὶ Χριστὸν ἐλπίζοντες· ἕτερον γάρ τί ἐστιν παρὰ τὸ φαινόμενον τοῦτο κατὰ ⟨τὸ⟩ τοῦ Χριστοῦ πάθος.
][
  / τὸ φαινόμενον: what is seen
  / ἕτερος _-α, -ον_: other, different
  / παρά _+ acc._: beside, other than
  / πάθος _-ους, τό_: suffering, passion
][
  - Peter turns from the cross to the people, οἱ ἐπὶ Χριστὸν ἐλπίζοντες.
  - σταυρὸς μὴ τοῦτο ὑμῖν ἔστω τὸ φαινόμενον: “let the cross not be, for you, this thing that is seen”.
  - ⟨τὸ⟩ is Lipsius’s addition. A leaves out κατὰ … πάθος.
]

// 38
#passage()[
  Καὶ νῦν μάλιστα, ὅτε° δύνασθε οἱ δυνάμενοι ἀκοῦσαι ἐν ἐσχάτῃ ὥρᾳ καὶ τελευταίᾳ τοῦ βίου ὑπάρχοντός μου, ἀκούσατε· παντὸς αἰσθητοῦ° χωρίσατε τὰς ἑαυτῶν ψυχάς, παντὸς φαινομένου, μὴ ὄντος ἀληθοῦς· πηρώσατε ὑμῶν τὰς ὄψεις ταύτας, πηρώσατε ὑμῶν τὰς ἀκοὰς ταύτας, ⟨χωρίσατε⟩ τὰς πράξεις τὰς ἐν φανερῷ·
][
  / ἔσχατος _-η, -ον_: last
  / τελευταῖος _-α, -ον_: final
  / αἰσθητός _-ή, -όν_: perceived by the senses
  / πηρόω _aor. impt. πηρώσατε_: maim; of eyes and ears, blind, deafen
  / ὄψις _-εως, ἡ_: sight; pl. eyes
  / ἀκοή _-ῆς, ἡ_: hearing; pl. ears
  / πρᾶξις _-εως, ἡ_: deed, action
  / ἐν φανερῷ: in the open, visible
][
  - #ms[ὅτι δύνασθε, “because you can”. ὅτε, “now that you can”, is in A; Lipsius: “which perhaps should have been taken into the text”.]
  - #ms[αἰσθητηρίου, “organ of sense”. Lipsius: “I should prefer αἰσθητοῦ”.]
  - οἱ δυνάμενοι ἀκοῦσαι: “you who can hear”. ἐν ἐσχάτῃ ὥρᾳ … ὑπάρχοντός μου: genitive absolute, “since I am in the last hour of my life”.
  - πηρώσατε, both times, is the correction of Usener and Bonnet, with the Coptic and the Latin; A, P and the Slavonic have πληρώσατε, “fill”, which Lipsius says makes no sense.
  - ⟨χωρίσατε⟩ is Lipsius’s addition: without it, τὰς πράξεις has no verb. He compares the Coptic, “cut off from you every work of the body”. Bonnet suspected πρὸς or εἰς τὰς πράξεις.
]

// 39
#passage()[
  Καὶ γνώσεσθε τὰ περὶ Χριστοῦ γεγονότα καὶ τὸ ὅλον τῆς σωτηρίας ὑμῶν μυστήριον· καὶ ταῦτα ὑμῖν εἰρήσθω τοῖς ἀκούουσιν ὡς μὴ εἰρημένα.
][
  / γιγνώσκω _fut. γνώσομαι_: know
  / σωτηρία _-ας, ἡ_: salvation
  / εἰρήσθω: perf. pass. impt. 3 sg. of λέγω (εἴρηκα), let it be said
][
  - After μυστήριον the Slavonic adds “that is always spoken and never heard”.
  - καὶ ταῦτα ὑμῖν εἰρήσθω …: “and let this be said to you who hear as if it had not been said”, perhaps: kept as a secret (my reading). A and the Coptic leave the sentence out.
]

// 40
#passage()[
  Ὥρα δέ σοι, Πέτρε, παραδοῦναι τὸ σῶμα τοῖς λαμβάνουσιν. Ἀπολάβετε οὖν, οἷς ἐστιν ἴδιον. Ἀξιῶ οὖν ὑμᾶς τοὺς δημίους, οὕτως με σταυρώσατε, ἐπὶ τὴν κεφαλὴν καὶ μὴ ἄλλως· καὶ διὰ τί, τοῖς ἀκούουσιν ἐρῶ.»
][
  / ὥρα _+ dat. and inf._: it is time for … to …
  / παραδίδωμι _aor. inf. παραδοῦναι_: hand over
  / ἀπολαμβάνω _aor. impt. ἀπολάβετε_: take, receive
  / ἴδιος _-α, -ον_: one’s own
  / ἀξιόω: ask
  / δήμιος _-ου, ὁ_: executioner
  / ἐπὶ τὴν κεφαλήν: head downwards
  / ἄλλως: otherwise
  / διὰ τί: why
][
  - Ὥρα δέ σοι, Πέτρε: Peter speaks to himself.
  - ἀπολάβετε οὖν, οἷς ἐστιν ἴδιον: “take (it), then, you whose task it is”: the executioners.
  - ἀξιῶ … οὕτως με σταυρώσατε: “I ask you …: crucify me so”, the request followed by an imperative.
]

// 41
#passage(head: [Chapter 38])[
  #fol[94] Ὡς δὲ ἀπεκρέμασαν αὐτὸν ὃν ἠξίωσεν τρόπον, ἤρξατο πάλιν λέγειν· «Ἄνδρες, οἷς ἐστιν ἴδιον τὸ ἀκούειν, ἐνωτίσασθε ἃ νῦν μάλιστα ὑμῖν ἀναγγελῶ ἀποκρεμάμενος. Γινώσκετε τῆς ἁπάσης φύσεως τὸ μυστήριον καὶ τὴν τῶν πάντων ἀρχὴν ἥτις γέγονεν.
][
  / ἀποκρεμάννυμι _aor. ἀπεκρέμασα_: hang up; pass. hang
  / ἀξιόω _aor. ἠξίωσα_: ask
  / ἐνωτίζομαι _aor. impt. ἐνωτίσασθε_: give ear to
  / ἀναγγέλλω _fut. ἀναγγελῶ_: announce
  / ἅπας _ἅπασα, ἅπαν_: all, whole
  / φύσις _-εως, ἡ_: nature
  / ἀρχή _-ῆς, ἡ_: beginning
][
  - ὃν ἠξίωσεν τρόπον: “in the way he had asked”, the noun drawn into the relative clause.
  - ἁπάσης: so Lipsius’s first edition, and A; P has απλ . ισ.
  - After γέγονεν P adds “for the first man is of the earth, earthy, the second from heaven”: 1 Cor. 15:47, which Lipsius deletes with A, the Coptic and the Slavonic.
]

// 42
#passage()[
  Ὁ γὰρ πρῶτος ἄνθρωπος, οὗ γένος ἐν εἴδει ἔχω ἐγώ, κατὰ κεφαλὴν ἐνεχθεὶς ἔδειξεν γένεσιν τὴν οὐκ οὖσαν πάλαι· νεκρὰ γὰρ ἦν αὐτὴ μὴ κίνησιν ἔχουσα·
][
  / γένος _-ους, τό_: kind, race
  / εἶδος _-ους, τό_: form, look
  / κατὰ κεφαλήν: head first
  / φέρω _aor. pass. part. ἐνεχθείς_: carry; pass. be borne, fall
  / γένεσις _-εως, ἡ_: coming into being
  / νεκρός _-ά, -όν_: dead
  / κίνησις _-εως, ἡ_: motion
][
  - οὗ γένος ἐν εἴδει ἔχω ἐγώ: “whose kind I have in (my) form”: hanging head down, Peter has the form of the first man.
  - τὴν οὐκ οὖσαν πάλαι: “that had not been before”. So A; P has τηνυκουσαν παλην, the Slavonic “that was dead long ago”, the Coptic “which did not move”.
  - νεκρὰ … αὐτή: the coming into being, γένεσις, was dead, without motion. μή is added by Lipsius from A.
]

// 43
#passage()[
  Κατασυρεὶς οὖν ἐκεῖνος ὁ καὶ τὴν ἀρχὴν τὴν ἑαυτοῦ εἰς γῆν ῥίψας, τὸ πᾶν τοῦτο τῆς διακοσμήσεως συνεστήσατο, εἶδος ἀποκρεμασθεὶς ⟨τῆς⟩ κλήσεως, ἐν ᾗ τὰ δεξιὰ ἀριστερὰ ἐδόξασεν° καὶ τὰ ἀριστερὰ δεξιά, καὶ πάντα ἐνήλλαξεν τῆς φύσεως αὐτῶν σημεῖα, ὡς καλὰ τὰ μὴ καλὰ νοῆσαι καὶ ἀγαθὰ τὰ ὄντως κακά·
][
  / κατασύρω _aor. pass. part. κατασυρείς_: drag down
  / ῥίπτω _aor. part. ῥίψας_: throw
  / διακόσμησις _-εως, ἡ_: ordering (of the world)
  / συνίστημι _aor. mid. συνεστησάμην_: put together, set up
  / ἀποκρεμάννυμι _aor. pass. part. ἀποκρεμασθείς_: hang
  / κλῆσις _-εως, ἡ_: calling
  / δεξιός _-ά, -όν_: right
  / ἀριστερός _-ά, -όν_: left
  / δοξάζω: think, hold (to be)
  / ἐναλλάσσω _aor. ἐνήλλαξα_: change, exchange
  / νοέω _aor. inf. νοῆσαι_: think, consider
  / ὄντως: really
][
  - #ms[ἔδειξεν, “showed”, with P and the Slavonic. ἐδόξασεν, “held to be”, is A’s; Lipsius: “perhaps to be preferred”, since the Latin, V and L, agrees with it.]
  - Lipsius: “κατασυρεὶς οὖν and what follows are very difficult.” He wrote κατασυρεὶς οὖν with the Coptic and the Slavonic, as his brother Hermann had wanted; P has κατασυρϊουν, A κατασυρίζων. The Coptic: “drawn down, he who had thrown his own beginning on the earth made all things visible to us in creation change place, in the likeness of him who was hung head downwards.”
  - εἶδος ἀποκρεμασθεὶς ⟨τῆς⟩ κλήσεως: Lipsius: “one might expect ἐν εἴδει”, “hanging in the form of the calling”. τῆς κλήσεως is not in P, the Coptic and the Slavonic; he took it from V and L, and added τῆς.
  - αὐτῶν is Lipsius’s correction; P and A have αὐτοῦ.
  - ὡς … νοῆσαι: ὡς with the infinitive, of result: “so that (men) thought …”.
]

// 44
#passage()[
  Περὶ ὧν ὁ κύριος ἐν μυστηρίῳ λέγει· “Ἐὰν μὴ ποιήσητε τὰ δεξιὰ ὡς τὰ ἀριστερὰ καὶ τὰ ἀριστερὰ ὡς τὰ δεξιὰ καὶ τὰ ἄνω ὡς τὰ κάτω καὶ τὰ ὀπίσω ὡς τὰ ἔμπροσθεν, οὐ μὴ ἐπιγνῶτε τὴν βασιλείαν.”
][
  / ἐν μυστηρίῳ: in a mystery, in a hidden saying
  / ἄνω: above
  / κάτω: below
  / ὀπίσω: behind
  / ἔμπροσθεν: in front
  / οὐ μή _+ aor. subj._: certainly not
  / ἐπιγιγνώσκω _aor. subj. ἐπιγνῶ_: come to know
  / βασιλεία _-ας, ἡ_: kingdom
][
  - The saying is not in the Gospels. Lipsius notes “Gospel of the Egyptians”, a lost gospel. Compare 2 Clement 12:2, where the Lord says that his kingdom will come “when the two are one, and the outside as the inside”, and the Gospel of Thomas, saying 22.
  - The Coptic and the Latin V end the saying “you will not enter into the kingdom of heaven”.
]

// 45
#passage()[
  Ταύτην #fol[96] οὖν τὴν ἔννοιαν εἰς ὑμᾶς προάξας, καὶ τὸ σχῆμα ἐν ᾧ ὁρᾶτε ἀποκρεμάμενόν με, ἐκείνου διατύπωσίς ἐστιν τοῦ πρώτως εἰς γένεσιν χωρήσαντος ἀνθρώπου.
][
  / ἔννοια _-ας, ἡ_: thought
  / προάγω _aor. part. προάξας_: bring forward, set before
  / σχῆμα _-ατος, τό_: form, posture
  / διατύπωσις _-εως, ἡ_: image, representation
  / πρώτως: first
  / χωρέω εἰς _+ acc._: go into, come to
][
  - ταύτην … προάξας: the participle has no main verb; Lipsius: “I have not changed it.” The Coptic: “this thought now, in such a form as I have shown you, and this way in which you see me crucified …”.
  - ἐκείνου … ἀνθρώπου: “is an image of that man who first came into being”.
]

// 46
#passage()[
  Ὑμεῖς οὖν, ἀγαπητοί μου, καὶ οἱ νῦν ἀκούοντες καὶ οἱ μέλλοντες ἀκούειν, λήξαντες τῆς πρώτης πλάνης ἐπαναδραμεῖν ὀφείλετε·
][
  / ἀγαπητός _-ή, -όν_: beloved
  / λήγω _aor. part. λήξας + gen._: cease from
  / πλάνη _-ης, ἡ_: error
  / ἐπανατρέχω _aor. inf. ἐπαναδραμεῖν_: run back
  / ὀφείλω: ought
][
  - λήξαντες is in A and the Coptic; P has διξαντεσ.
  - ἐπαναδραμεῖν: “to run back”; the Slavonic adds “to the fatherland above”.
  - ὀφείλετε is not in P and the Slavonic; Lipsius took it from A and the Coptic.
]

// 47
#passage()[
  Προσῆκεν γὰρ ἐπιβαίνειν τῷ τοῦ Χριστοῦ σταυρῷ, ὅστις ἐστὶν τεταμένος λόγος, εἷς καὶ μόνος, περὶ οὗ τὸ πνεῦμα λέγει· “Τί γάρ ἐστιν Χριστὸς ἀλλ’ ὁ λόγος, ἦχος τοῦ θεοῦ;” Ἵνα λόγος ᾖ τοῦτο τὸ ὀρθὸν ξύλον, ἐφ’ ᾧ ἐσταύρωμαι· ἦχος δὲ τὸ πλάγιόν ἐστιν, ἀνθρώπου φύσις· ὁ δὲ ἧλος ὁ συνέχων ἐπὶ τῷ ὀρθῷ ξύλῳ τὸ πλάγιον κατὰ μέσου, ἡ ἐπιστροφὴ καὶ ἡ μετάνοια τοῦ ἀνθρώπου.
][
  / προσῆκεν: impf. of προσήκει, it is fitting
  / ἐπιβαίνω _+ dat._: step on, mount
  / τείνω _perf. pass. part. τεταμένος_: stretch
  / ἦχος _-ου, ὁ_: sound
  / ὀρθός _-ή, -όν_: upright
  / ξύλον _-ου, τό_: wood, beam
  / σταυρόω _perf. pass. ἐσταύρωμαι_: crucify
  / πλάγιος _-α, -ον_: sideways; τὸ πλάγιον, the cross-beam
  / ἧλος _-ου, ὁ_: nail
  / συνέχω: hold together
  / κατὰ μέσου: in the middle
  / ἐπιστροφή _-ῆς, ἡ_: turning (to God)
  / μετάνοια _-ας, ἡ_: repentance
][
  - προσῆκεν γὰρ ἐπιβαίνειν: “for it is fitting (for you) to mount the cross of Christ”: the imperfect of προσήκει for the present.
  - τεταμένος λόγος: “the Word stretched out”, with P, the Coptic and V; the Slavonic and L have τεταγμένος, “set in order”.
  - Τί γάρ ἐστιν Χριστὸς …: Lipsius: “I do not know where this is taken from.”
  - ἵνα λόγος ᾖ …: “so that the Word is this upright beam …, the sound is the cross-beam, the nature of man; and the nail … is the turning and repentance of man.”
  - ἧλος is Lipsius’s correction, with the Coptic; P and the Slavonic have λόγος. τὸ πλάγιον: P has τὸ δὲ πλάγιον.
]

// 48
#passage(head: [Chapter 39])[
  Ταῦτά μοι οὖν σοῦ γνωρίσαντος καὶ ἀποκαλύψαντος, λόγε ζωῆς, ξύλον νῦν ὑπ’ ἐμοῦ εἰρημένον, εὐχαριστῶ σοι οὐκ ἐν χείλεσιν τούτοις τοῖς προσηλωμένοις, οὐδὲ γλώσσῃ, δι’ ἧς ἀλήθεια καὶ ψεῦδος προέρχεται, οὐδὲ λόγῳ τούτῳ ⟨τῷ⟩ ὑπὸ τέχνης φύσεως ὑλικῆς προερχομένῳ,
][
  / γνωρίζω _aor. part. γνωρίσας_: make known
  / ἀποκαλύπτω _aor. part. ἀποκαλύψας_: reveal
  / ζωή _-ῆς, ἡ_: life
  / εἰρημένος: perf. pass. part. of λέγω, said, called
  / εὐχαριστέω _+ dat._: thank
  / προσηλόω _perf. pass. part. προσηλωμένος_: nail to
  / γλῶσσα _-ης, ἡ_: tongue
  / ψεῦδος _-ους, τό_: falsehood
  / προέρχομαι: come forth
  / τέχνη _-ης, ἡ_: art
  / ὑλικός _-ή, -όν_: material
][
  - σοῦ γνωρίσαντος καὶ ἀποκαλύψαντος: genitive absolute, “since you have made this known and revealed it to me”.
  - λόγε ζωῆς, ξύλον νῦν ὑπ’ ἐμοῦ εἰρημένον: Peter speaks to Christ, “Word of life, (whom I have) now called the wood” (my reading).
  - τοῖς προσηλωμένοις: Peter’s lips are nailed, with him, to the cross; A has προσηλουμένοις.
  - ⟨τῷ⟩ is Usener’s addition. προερχομένῳ is Lipsius’s correction; P and A have προσερχομένω.
]

// 49
#passage()[
  Ἀλλ’ ἐκείνῃ τῇ φωνῇ εὐχαριστῶ σοι, βασιλεῦ, τῇ διὰ σιγῆς νοουμένῃ, τῇ μὴ ἐν φανερῷ ἀκουομένῃ, τῇ μὴ δι’ ὀργάνων σώματος προϊούσῃ, τῇ μὴ ἐν σάρκινα ὦτα πορευομένῃ, τῇ μὴ οὐσίᾳ φθαρτῇ ἀκουομένῃ, τῇ μὴ ἐν κόσμῳ οὔσῃ καὶ ἐν γῇ ἀφιεμένῃ, μηδὲ ἐν βίβλοις γραφομένῃ, μηδὲ τινὶ μὲν οὔσῃ, τινὶ δὲ οὐκ οὔσῃ·
][
  / βασιλεύς _-έως, ὁ_: king; voc. βασιλεῦ
  / σιγή _-ῆς, ἡ_: silence
  / νοέω: perceive (with the mind)
  / ὄργανον _-ου, τό_: instrument, organ
  / πρόειμι (εἶμι) _part. προϊών_: come forth
  / σάρκινος _-η, -ον_: of flesh
  / οὖς _ὠτός, τό_: ear
  / πορεύομαι: go
  / οὐσία _-ας, ἡ_: substance, being
  / φθαρτός _-ή, -όν_: perishable
  / ἀφίημι _pass. part. ἀφιέμενος_: send forth, let go
  / βίβλος _-ου, ἡ_: book
][
  - τῇ διὰ σιγῆς νοουμένῃ …: a row of datives with the article, all with τῇ φωνῇ: “with that voice which is perceived through silence, which is not heard openly …”.
  - ἐν σάρκινα ὦτα: ἐν with the accusative, for εἰς; A has εἰς σάρκινα.
  - μηδὲ τινὶ μὲν οὔσῃ, τινὶ δὲ οὐκ οὔσῃ: “nor (a voice) that is there for one and not for another”.
]

// 50
#passage()[
  Ἀλλὰ ταύτῃ, Ἰησοῦ Χριστέ, #fol[98] εὐχαριστῶ σοι· σιγῇ φωνῆς, ᾗ τὸ ἐν ἐμοὶ πνεῦμα σὲ φιλοῦν καὶ σοὶ λαλοῦν καὶ σὲ ὁρῶν ἐντυγχάνει. Σὺ καὶ μόνῳ πνεύματι νοητός·
][
  / φιλέω: love
  / ἐντυγχάνω _+ dat._: meet; speak with, pray to
  / νοητός _-ή, -όν_: perceived by the mind
][
  - σιγῇ φωνῆς: “with the silence of the voice”. So P, and the Slavonic seems to have read “with this silent voice”; A has τῇ δὲ σῇ φωνῇ, “with your voice”, the Coptic “in the silence which is your voice”.
  - ᾗ τὸ ἐν ἐμοὶ πνεῦμα …: “with which the spirit in me, loving you and speaking to you and seeing you, speaks with you” (ἐντυγχάνει, my reading; A has ἐντυγχάνω σοι).
  - σὺ καὶ μόνῳ πνεύματι νοητός: “you are perceived by the spirit alone”; ἐστί, εἶ are often left out in this prayer.
]

// 51
#passage()[
  Σύ μοι πατήρ, σύ μοι μήτηρ, σύ μοι ἀδελφός, σὺ φίλος, σὺ δοῦλος, σὺ οἰκονόμος· σὺ τὸ πᾶν καὶ τὸ πᾶν ἐν σοί· καὶ τὸ ὂν σύ, καὶ οὐκ ἔστιν ἄλλο ὃ ἔστιν εἰ μὴ μόνος σύ.
][
  / φίλος _-ου, ὁ_: friend
  / οἰκονόμος _-ου, ὁ_: steward
  / τὸ ὄν: being, what is
][
  - σύ μοι μήτηρ is not in P; it is in A, the Coptic, the Slavonic and V.
  - σὺ τὸ πᾶν καὶ τὸ πᾶν ἐν σοί: “you are the all, and the all is in you”.
  - οὐκ ἔστιν ἄλλο ὃ ἔστιν εἰ μὴ μόνος σύ: “there is nothing else that is, but you alone”.
]

// 52
#passage()[
  Ἐπὶ τοῦτον οὖν καὶ ὑμεῖς, ἀδελφοί, καταφυγόντες καὶ ἐν αὐτῷ μόνῳ τὸ ὑπάρχειν ὑμᾶς μαθόντες, ἐκείνων τεύξεσθε, ὧν λέγει ὑμῖν· “ἃ οὔτε ὀφθαλμὸς εἶδεν, οὔτε οὖς ἤκουσεν, οὔτε ἐπὶ καρδίαν ἀνθρώπου οὐκ ἀνέβη.”
][
  / καταφεύγω _aor. part. καταφυγών_ ἐπί _+ acc._: take refuge with
  / ὑπάρχω: be, exist
  / τυγχάνω _fut. τεύξομαι + gen._: obtain
  / ὀφθαλμός _-οῦ, ὁ_: eye
  / ἀναβαίνω _aor. ἀνέβην_: go up; ἐπὶ καρδίαν, come into the heart
][
  - Peter turns from Christ to the brethren.
  - ἐν αὐτῷ μόνῳ τὸ ὑπάρχειν ὑμᾶς μαθόντες: “having learned that you have your being in him alone”.
  - ἐκείνων … ὧν λέγει ὑμῖν: “those things of which he speaks to you”.
  - ἃ οὔτε ὀφθαλμὸς εἶδεν …: 1 Corinthians 2:9, as Lipsius notes. οὐκ before ἀνέβη makes a double negative, which does not cancel the first; A leaves it out. P leaves out οὔτε οὖς ἤκουσεν.
]

// 53
#passage()[
  Αἰτοῦμεν οὖν περὶ ὧν ἡμῖν ὑπέσχου δοῦναι, ἀμίαντε Ἰησοῦ· αἰνοῦμέν σε, εὐχαριστοῦμέν σοι καὶ ἀνθομολογούμεθα, δοξάζοντές σε ἔτι ἀσθενεῖς ἄνθρωποι, ὅτι σὺ θεὸς μόνος καὶ οὐχ ἕτερος, ᾧ ἡ δόξα καὶ νῦν καὶ εἰς πάντας τοὺς αἰῶνας τῶν αἰώνων· ἀμήν.»
][
  / αἰτέω: ask
  / ὑπισχνέομαι _aor. ὑπεσχόμην, 2 sg. ὑπέσχου_: promise
  / ἀμίαντος _-ον_: undefiled
  / αἰνέω: praise
  / ἀνθομολογέομαι: give thanks
  / ἀσθενής _-ές_: weak
  / αἰών _-ῶνος, ὁ_: age; εἰς τοὺς αἰῶνας τῶν αἰώνων, for ever and ever
][
  - περὶ ὧν = περὶ τούτων ἅ: “for what you promised to give us”.
  - The Coptic has “you alone are God, with your good Father and the Holy Spirit”, without καὶ οὐχ ἕτερος.
]

// 54
#passage(head: [Chapter 40])[
  Ὡς δὲ τὸ παρεστὸς πλῆθος τὸ ἀμὴν μεγάλῳ ἤχῳ ἐφώνει, ἅμα αὐτῷ τῷ ἀμὴν τὸ πνεῦμα ὁ Πέτρος τῷ κυρίῳ παρέδωκεν.
][
  / παρίστημι _perf. part. παρεστώς, -ός_: stand by
  / ἦχος _-ου, ὁ_: sound, voice
  / φωνέω: say aloud
  / ἅμα _+ dat._: together with, at
  / παραδίδωμι _aor. παρέδωκα_: hand over
][
  - τὸ ἀμὴν … ἐφώνει: “was saying the Amen with a loud voice”.
  - ἅμα αὐτῷ τῷ ἀμήν: “at that very Amen”.
]

// 55
#passage()[
  Ὁ δὲ Μάρκελλος, μηδὲ γνώμην τινὸς λαβών, ὃ μὴ ἐξὸν ἦν, ἰδὼν ὅτι ὁ μακάριος Πέτρος ἀπέπνευσεν, ἰδίαις χερσὶν καθελὼν αὐτὸν #fol[100] τοῦ σταυροῦ ἔλουσεν ἐν γάλακτι καὶ οἴνῳ· καὶ κόψας Χίας μνᾶς ἑπτὰ καὶ σμύρνης καὶ ἀλόης καὶ φύλλου ἄλλας πεντήκοντα, ἐσμύρνισεν αὐτοῦ τὸ λείψανον, καὶ γεμίσας μάκτραν λιθίνην τιμήματος πολλοῦ Ἀττικοῦ μέλιτος, ἐν τῷ ἰδίῳ αὐτοῦ μνημείῳ κατέθετο αὐτό.
][
  / γνώμη _-ης, ἡ_: judgement, consent; γνώμην λαμβάνω, ask leave
  / ἐξόν: part. of ἔξεστι, it being allowed
  / μακάριος _-α, -ον_: blessed
  / ἀποπνέω _aor. ἀπέπνευσα_: breathe one’s last
  / καθαιρέω _aor. part. καθελών_: take down
  / λούω _aor. ἔλουσα_: wash
  / γάλα _-ακτος, τό_: milk
  / κόπτω _aor. part. κόψας_: pound
  / μνᾶ _-ᾶς, ἡ_: mina, a weight
  / σμύρνα _-ης, ἡ_: myrrh
  / ἀλόη _-ης, ἡ_: aloes
  / φύλλον _-ου, τό_: leaf
  / σμυρνίζω _aor. ἐσμύρνισα_: embalm with myrrh
  / λείψανον _-ου, τό_: remains, body
  / γεμίζω _aor. part. γεμίσας + gen._: fill with
  / μάκτρα _-ας, ἡ_: trough
  / λίθινος _-η, -ον_: of stone
  / τίμημα _-ατος, τό_: value
  / μέλι _-ιτος, τό_: honey
  / μνημεῖον _-ου, τό_: tomb
  / κατατίθημι _aor. mid. κατεθέμην_: lay down
][
  - μηδὲ γνώμην τινὸς λαβών, ὃ μὴ ἐξὸν ἦν: “without asking anyone’s leave, which was not allowed”.
  - καθελὼν αὐτὸν τοῦ σταυροῦ: “taking him down from the cross”; A has ἀπὸ τοῦ σταυροῦ.
  - Χίας μνᾶς ἑπτά: seven minas of something from Chios; P has χίας, A χείας. Chios was known for its mastic, a fragrant resin, and the Coptic (C²) has “fifty minas of mastic” (my reading).
  - ἑπτὰ … ἄλλας: from A, which comes closer to L; P and the Slavonic do not have the words. φύλλον: the Coptic has “Indian leaf”, an aromatic leaf.
  - μάκτραν: P has σμακτραν, A σωρόν.
]

// 56
#passage()[
  Ὁ δὲ Πέτρος Μαρκέλλῳ ἐπιστὰς νυκτὸς ἔλεγεν· «Μάρκελλε, ἤκουσας τοῦ κυρίου λέγοντος· “Ἄφετε τοὺς νεκροὺς θάπτεσθαι ὑπὸ τῶν ἰδίων νεκρῶν”;» Τοῦ δὲ Μαρκέλλου εἰρηκότος· «Ναί», ὁ Πέτρος αὐτῷ εἶπεν· «Ἐκεῖνα οὖν ἃ παρέσχου εἰς τὸν νεκρόν, ἀπώλεσας· σὺ γὰρ ζῶν ὑπάρχων ὡς νεκρὸς νεκροῦ ἐπεμελήθης.»
][
  / ἐφίσταμαι _aor. part. ἐπιστάς + dat._: stand by, appear to
  / ἀφίημι _aor. impt. ἄφετε_: let
  / θάπτω: bury
  / εἰρηκώς: perf. part. of λέγω (εἴρηκα), having said
  / παρέχω _aor. mid. 2 sg. παρέσχου_: provide, spend
  / ἀπόλλυμι _aor. ἀπώλεσα_: lose, waste
  / ἐπιμελέομαι _aor. ἐπεμελήθην + gen._: take care of
][
  - Ἄφετε τοὺς νεκροὺς …: Matthew 8:22, “let the dead bury their own dead”, here in the passive: “let the dead be buried by their own dead”. Lipsius’s note on the line has “Matth. 18, 22”, a misprint (my reading).
  - Τοῦ δὲ Μαρκέλλου εἰρηκότος: genitive absolute.
  - Ἐκεῖνα οὖν ἃ παρέσχου …: so A, the Coptic and V; P and the Slavonic have “you did not give to Peter the things that you wasted on his dead body”.
  - ὡς νεκρὸς νεκροῦ ἐπεμελήθης: “like a dead man you cared for a dead man”.
]

// 57
#passage()[
  Ὁ δὲ Μάρκελλος διυπνισθεὶς τοῦ Πέτρου τὸν ἐμφανισμὸν τοῖς ἀδελφοῖς διηγήσατο καὶ ἦν ἅμα τοῖς ὑπὸ Πέτρου στηριχθεῖσιν τῇ εἰς τὸν Χριστὸν πίστει, στηριζόμενος καὶ αὐτὸς ἔτι μᾶλλον μέχρι τῆς ἐπιδημίας Παύλου τῆς εἰς Ῥώμην.
][
  / διυπνίζομαι _aor. pass. part. διυπνισθείς_: wake up
  / ἐμφανισμός _-οῦ, ὁ_: appearance
  / διηγέομαι _aor. διηγησάμην_: tell
  / στηρίζω _aor. pass. part. στηριχθείς_: strengthen
  / ἐπιδημία _-ας, ἡ_: arrival, stay
][
  - μέχρι τῆς ἐπιδημίας Παύλου τῆς εἰς Ῥώμην: “until Paul came to Rome”. At the beginning of the Acts of Peter, Paul leaves Rome for Spain. In Lipsius’s edition the Greek Martyrdom of Paul follows (pp. 104–117).
]

// 58
#passage(head: [Chapter 41])[
  Ὁ δὲ Νέρων γνοὺς ὕστερον τὸν Πέτρον ἀπηλλαγμένον τοῦ βίου, ἐμέμψατο τῷ πραιφέκτῳ Ἀγρίππᾳ, ὅτι μὴ μετὰ γνώμης αὐτοῦ ἀνῃρέθη. Ἐβούλετο γὰρ αὐτὸν περισσοτέρᾳ κολάσει καὶ μεῖζον τιμωρήσασθαι· καὶ γάρ τινας τῶν πρὸς χεῖρα αὐτοῦ ὁ Πέτρος μαθητεύσας ἀποστῆναι αὐτοὺς ἐποίησεν· ὡς ὀργίλως διακεῖσθαι καὶ χρόνῳ ἱκανῷ τῷ Ἀγρίππᾳ μὴ λαλῆσαι.
][
  / ὕστερον: afterwards
  / ἀπαλλάσσω _perf. pass. part. ἀπηλλαγμένος + gen._: set free; pass. depart from
  / μέμφομαι _aor. ἐμεμψάμην + dat._: blame
  / ἀναιρέω _aor. pass. ἀνῃρέθην_: kill
  / περισσότερος _-α, -ον_: greater
  / κόλασις _-εως, ἡ_: punishment
  / μεῖζον: adv., more severely
  / τιμωρέομαι _aor. inf. τιμωρήσασθαι_: punish
  / οἱ πρὸς χεῖρα: those at hand, servants
  / μαθητεύω _aor. part. μαθητεύσας_: make a disciple of
  / ἀφίσταμαι _aor. inf. ἀποστῆναι_: leave, desert
  / ὀργίλως: angrily; ὀργίλως διάκειμαι, be angry
  / ἱκανός _-ή, -όν_: enough; χρόνος ἱκανός, a long time
][
  - μὴ μετὰ γνώμης αὐτοῦ: “without his consent”.
  - μαθητεύσας ἀποστῆναι αὐτοὺς ἐποίησεν: “had made disciples of them and made them leave him”.
  - ὡς ὀργίλως διακεῖσθαι …: ὡς with the infinitive, of result: “so that he was angry, and did not speak to Agrippa for a long time”.
]

// 59
#passage()[
  Ἐζήτει γὰρ πάντας τοὺς ὑπὸ τοῦ Πέτρου μαθητευθέντας ἀδελφοὺς #fol[102] ἀπολέσαι. Καὶ ὁρᾷ νυκτός τινα μαστίζοντα αὐτὸν καὶ λέγοντα· «Νέρων, οὐ δύνασαι νῦν τοὺς τοῦ Χριστοῦ δούλους διώκειν ἢ ἀπολλύειν· ἀπέχου οὖν τὰς χεῖρας ἀπ’ αὐτῶν.»
][
  / ζητέω: seek, try
  / μαθητεύω _aor. pass. part. μαθητευθείς_: make a disciple; pass. become a disciple
  / ὁρᾷ: pres. of ὁράω, sees
  / μαστίζω: whip
  / διώκω: persecute
  / ἀπολλύω: later form of ἀπόλλυμι, destroy
  / ἀπέχω _mid. impt. ἀπέχου_: keep away
][
  - ἐζήτει … ἀπολέσαι: “he tried to destroy”.
  - ὁρᾷ: a historical present.
  - ἀπ’ αὐτῶν is not in P; Lipsius took it from A, the Coptic and the Slavonic.
]

// 60
#passage()[
  Καὶ οὕτως ὁ Νέρων περίφοβος γεγονὼς ἐκ τῆς τοιαύτης ὀπτασίας ἀπέστη τῶν μαθητῶν ἐκείνῳ τῷ καιρῷ, καθ’ ὃν καὶ ὁ Πέτρος τοῦ βίου ἀπηλλάγη. Καὶ ἦσαν τὸ λοιπὸν οἱ ἀδελφοὶ ὁμοθυμαδὸν εὐφραινόμενοι καὶ ἀγαλλιῶντες ἐν κυρίῳ, δοξάζοντες τὸν θεὸν καὶ σωτῆρα τοῦ κυρίου ἡμῶν Ἰησοῦ Χριστοῦ σὺν ἁγίῳ πνεύματι, ᾧ ἡ δόξα εἰς τοὺς αἰῶνας τῶν αἰώνων. Ἀμήν.
][
  / περίφοβος _-ον_: very frightened
  / ὀπτασία _-ας, ἡ_: vision
  / ἀφίσταμαι _aor. ἀπέστην + gen._: keep away from
  / καιρός _-οῦ, ὁ_: time
  / ἀπαλλάσσομαι _aor. ἀπηλλάγην + gen._: depart from
  / τὸ λοιπόν: from then on
  / ὁμοθυμαδόν: with one mind
  / εὐφραίνομαι: be glad
  / ἀγαλλιάω: rejoice
  / σωτήρ _-ῆρος, ὁ_: saviour
][
  - ἐκ τῆς τοιαύτης ὀπτασίας: from A and the Slavonic; P and the Coptic do not have it.
  - ἐκείνῳ τῷ καιρῷ, καθ’ ὃν …: “for the time in which Peter too had departed from life” (my reading).
  - καὶ ἦσαν … ἀμήν: not in P and the Coptic; Lipsius took it from A. The Slavonic ends in a similar way; the Coptic adds only “in the peace of God. Amen.”
  - τὸν θεὸν καὶ σωτῆρα τοῦ κυρίου ἡμῶν …: so printed, “the God and saviour of our Lord”; one would rather expect the accusative, τὸν κύριον ἡμῶν Ἰησοῦν Χριστόν (my reading).
]
