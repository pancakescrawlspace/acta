// Greek Acts and Death of James: reading text with vocabulary.
// Compile with: typst compile acts-of-james-greek.typ
//
// Each passage has three parts: #passage[Greek text][vocabulary][notes].

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Greek Acts and Death of James", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Folio number of the manuscript, at the place where the new page starts.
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
#let passage(new-paragraph: false, greek, words, remarks) = {
  counter-passage.step()
  v(if new-paragraph { 9mm } else { 6mm }, weak: true)
  block(breakable: false, width: 100%, grid(
    columns: (6mm, 1fr, 74mm),
    column-gutter: (1mm, 7mm),
    text(size: 8.5pt, fill: quiet, context counter-passage.display()),
    {
      set text(size: text-size, lang: "el", hyphenate: false)
      set par(leading: 0.78em)
      greek
    },
    {
      glosses(words)
      if remarks != [ ] and remarks != [] { v(1mm); notes(remarks) }
    },
  ))
}

#align(center)[
  #text(size: 17pt)[The Acts and Death of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Greek text from Paris, Bibliothèque nationale de France, grec 1534, fols. 155v–158v, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Words that keep coming back are in the list below. Small numbers such as #fol[156r] show where a new page of the manuscript starts.

  *The text.* Claude transcribed it from microfilm images on Gallica, proofread it against the full-size images, corrected the spelling, and added modern punctuation and paragraphs. It has not been compared with the printed edition (Ebersolt, 1902). The line-by-line transcription, the corrections and the doubtful readings are in `acts-of-james-greek.md`. Claude also wrote the vocabulary and notes, and looked up the rarer words in Liddell–Scott–Jones.

  #colbreak()
  *Where this Greek differs from classical Greek*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - Long participle constructions pile up before the main verb, often as genitive absolutes, even when the same person returns in the main clause.
  - ἐν and εἰς are sometimes exchanged.
  - The infinitive often expresses purpose: ἀποσταλεὶς ἐνέγκαι, “sent to bring”.
  - φέρω (aorist ἤνεγκα) is also used for bringing people, where classical Greek has ἄγω.
  - Final -ν also appears before consonants: ἔσχεν δύο.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Words of the title, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἅγιος _-α, -ον_: holy; saint
  / ἀναιρέω: kill (aor. ἀνεῖλον, aor. pass. ἀνῃρέθην)
  / ἀπόστολος _-ου, ὁ_: “one who is sent out”, apostle
  / βαπτίζω: dip; baptise
  / εὐαγγελίζομαι: bring good news, preach
  / εὐαγγελιστής _-οῦ, ὁ_: writer of a gospel
  / θεολόγος _-ου, ὁ_: “one who speaks about God”; fixed title of John the Evangelist
  / κηρύσσω: proclaim, preach (Attic κηρύττω)
  / κύριος _-ου, ὁ_: master; the Lord
  ], glosses[
  / μαθητής _-οῦ, ὁ_: pupil; disciple
  / μακάριος _-α, -ον_: happy; blessed
  / πνεῦμα _-ατος, τό_: breath, wind; the (Holy) Spirit
  / πρᾶξις _-εως, ἡ_: deed, act
  / σωτήρ _-ῆρος, ὁ_: saviour
  / τέλος _-ους, τό_: end; here: death
  / ὑπάρχω: be present; often simply: be
  / Χριστός _-οῦ, ὁ_: “the anointed one”, Christ
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "el", weight: "bold", hyphenate: false)[
  Πρᾶξις καὶ τέλος τοῦ ἁγίου ἀποστόλου Ἰακώβου, ἀδελφοῦ δὲ τοῦ ἁγίου ἀποστόλου καὶ εὐαγγελιστοῦ Ἰωάννου τοῦ θεολόγου
]))
#v(3mm)

// 1
#passage()[
  #fol[155v] Κατ’ ἐκεῖνον τὸν καιρὸν Ζεβεδαῖος ὁ Γαλιλαῖος ἔσχεν δύο υἱούς· καὶ ὁ μὲν
  πρῶτος ἐκαλεῖτο Ἰάκωβος, ὁ δὲ δεύτερος Ἰωάννης, ὁ καὶ θεολόγος ἐπονομασθείς. Ἐγένοντο δὲ
  οὗτοι οἱ τίμιοι καὶ ἱερώτατοι παῖδες ἐξ ἀρχῆς καλοήθεις καὶ εὔτακτοι καὶ εὐμαθεῖς πάνυ,
  καὶ πρῶτοι μαθηταὶ Ἰωάννου τοῦ προδρόμου καὶ βαπτιστοῦ.
][
  / ὁ καί: also called
  / ἐπονομάζω: give a name, call
  / τίμιος _-α, -ον_: honoured, worthy
  / ἱερός _-ά, -όν_: holy, venerable
  / ἐξ ἀρχῆς: from the beginning
  / καλοήθης _-ες_: good-natured
  / εὔτακτος _-ον_: orderly, well-behaved
  / εὐμαθής _-ές_: quick to learn
  / πάνυ: very
  / πρόδρομος _-ου, ὁ_: forerunner; the usual title of John the Baptist
  / βαπτιστής _-οῦ, ὁ_: one who baptises, Baptist
][

]

// 2
#passage()[
  Ὅθεν καὶ κηρύσσοντος τοῦ προδρόμου Ἰωάννου βάπτισμα μετανοίας καὶ θεασαμένου τὸν Χριστὸν
  ἐρχόμενον πρὸς αὐτὸν καὶ εἰπόντος· «Ἴδε ὁ ἀμνὸς τοῦ θεοῦ ὁ αἴρων τὴν ἁμαρτίαν τοῦ
  κόσμου», #fol[156r] ἀκούσαντες οὗτοι, Ἰάκωβος καὶ Ἰωάννης, κατέλειπον τὸν πρόδρομον
  Ἰωάννην καὶ ἠκολούθησαν τῷ κυρίῳ Ἰησοῦ.
][
  / ὅθεν: from where; therefore
  / βάπτισμα _-ατος, τό_: baptism
  / μετάνοια _-ας, ἡ_: change of mind, repentance
  / θεάομαι: see, watch
  / ἴδε: look!
  / ἀμνός _-οῦ, ὁ_: lamb
  / αἴρω: lift; take away
  / ἁμαρτία _-ας, ἡ_: mistake; sin
  / κόσμος _-ου, ὁ_: order; world
  / καταλείπω: leave behind
  / ἀκολουθέω _+ dat._: follow
][
  - κατέλειπον is an imperfect between aorists, perhaps a slip for κατέλιπον.
  - κηρύσσοντος, θεασαμένου and εἰπόντος all belong to one genitive absolute with τοῦ προδρόμου. The main clause starts at ἀκούσαντες οὗτοι.
  - ἴδε is used as a cry here, so a nominative follows. The quotation is from John 1:29.
]

// 3
#passage(new-paragraph: true)[
  Ὁ δὲ Ἰησοῦς βαπτισθεὶς ὑπὸ τοῦ Ἰωάννου ἐν τῷ Ἰορδάνῃ ποταμῷ, τῇ ὀγδόῃ ἡμέρᾳ ἐξῆλθεν ὑπὸ
  τοῦ πνεύματος εἰς τὴν ἔρημον πειρασθῆναι ὑπὸ τοῦ διαβόλου. Οὗτοι δὲ οἱ μακάριοι Ἰάκωβος
  καὶ Ἰωάννης ὑπέστρεψαν εἰς τὴν Γαλιλαίαν πρὸς τὸν πατέρα αὐτῶν Ζεβεδαῖον· ἦν γὰρ ὁ
  Ζεβεδαῖος εὐγενὴς καὶ πρῶτος τῶν ἐν τῇ Γαλιλαίᾳ καὶ πλούσιος σφόδρα· καὶ συνδιῆγον μετ’
  αὐτοῦ.
][
  / Ἰορδάνης _-ου, ὁ_: the Jordan
  / ὄγδοος _-η, -ον_: eighth
  / ἔρημος _-ου, ἡ_: desert
  / πειράζω: test, tempt
  / διάβολος _-ου, ὁ_: slanderer; the devil
  / ὑποστρέφω: turn back, return
  / εὐγενής _-ές_: of good family
  / πλούσιος _-α, -ον_: rich
  / σφόδρα: very, extremely
  / συνδιάγω: live together
][
  - ἐξῆλθεν ὑπὸ τοῦ πνεύματος: “went out, driven by the Spirit”. πειρασθῆναι (aor. pass.) is an infinitive of purpose.
]

// 4
#passage(new-paragraph: true)[
  Ὁ δὲ Ἰησοῦς ὑποστρέψας ἀπὸ τῆς ἐρήμου μετὰ τὰς τεσσαράκοντα ἡμέρας τοῦ πειρασμοῦ ἦλθεν
  εἰς Βηθανίαν· καὶ ἀκούσας ὅτι Ἰωάννης ὁ βαπτιστὴς παρεδόθη καὶ ἐν τῇ φυλακῇ ὑπάρχει
  κατάκλειστος, ἀνεχώρησε καὶ ἀπῆλθεν εἰς Καπερναοὺμ τὴν παραθαλασσίαν.
][
  / τεσσαράκοντα: forty
  / πειρασμός _-οῦ, ὁ_: temptation
  / Βηθανία _-ας, ἡ_: Bethany
  / παραδίδωμι: hand over; pass. be arrested
  / φυλακή _-ῆς, ἡ_: guard; prison
  / κατάκλειστος _-ον_: locked up
  / ἀναχωρέω: withdraw
  / Καπερναούμ _ἡ, indecl._: Capernaum, on the Sea of Galilee
  / παραθαλάσσιος _-α, -ον_: by the sea
][

]

// 5
#passage()[
  Καὶ εὗρεν ἐν πρώτοις ἐκεῖ τὸν ἀπόστολον Ἀνδρέαν. Ὁ δὲ Ἀνδρέας ἤνεγκε τὸν ἀδελφὸν τὸν
  ἴδιον Σίμωνα πρὸς τὸν Ἰησοῦν, καὶ ἐκάλεσεν αὐτὸν Πέτρον· ἦσαν δὲ ἁλιεῖς. Καὶ ἐμβὰς ὁ
  Ἰησοῦς εἰς τὸ πλοιάριον αὐτῶν ἐπέρασεν εἰς Βηθσαϊδά, καὶ ἦλθεν εἰς Γεννησαρέτ, κηρύσσων
  καὶ εὐαγγελιζόμενος τὴν ἑαυτοῦ βασιλείαν καὶ θεραπεύων πᾶσαν νόσον καὶ πᾶσαν μαλακίαν
  τοῦ λαοῦ.
][
  / ἐν πρώτοις: first of all
  / ἤνεγκε: aor. of φέρω, here: bring along
  / ἴδιος _-α, -ον_: own
  / ἁλιεύς _-έως, ὁ_: fisherman
  / ἐμβαίνω: step in, go on board
  / πλοιάριον _-ου, τό_: small boat
  / περάω: cross over
  / Βηθσαϊδά, Γεννησαρέτ: places on the Sea of Galilee
  / βασιλεία _-ας, ἡ_: kingship, kingdom
  / θεραπεύω: look after; here: heal
  / νόσος _-ου, ἡ_: illness
  / μαλακία _-ας, ἡ_: weakness, ailment
  / λαός _-οῦ, ὁ_: people
][
  - The subject of ἐκάλεσεν is Jesus, who gives Simon the name Πέτρος.
]

// 6
#passage()[
  Τότε ἰδὼν ὁ κύριος τοὺς δύο ἀδελφούς, Ἰάκωβον λέγω καὶ Ἰωάννην, μετὰ Ζεβεδαίου τοῦ
  πατρὸς αὐτῶν, ἐκάλεσεν αὐτοὺς ἐξ ὀνόματος, καὶ ἀνέβη τῇ ἡμέρᾳ ἐκείνῃ εἰς τὸν οἶκον
  αὐτῶν.
][
  / λέγω: here: I mean
  / ἐξ ὀνόματος: by name
  / ἀναβαίνω: go up
][

]

// 7
#passage(new-paragraph: true)[
  Τοῦ δὲ κυρίου ἡμῶν καὶ θεοῦ ποιουμένου τὸν λόγον περὶ τῆς βασιλείας τῶν οὐρανῶν, ἡ μήτηρ
  αὐτῶν, νομίσασα ὅτι περὶ προσκαίρου καὶ ἐπιγείου βασιλείας ἐπαγγέλλεται,
  προσῆλ#fol[156v]θεν αὐτῷ παρακαλοῦσα καὶ λέγουσα· «Διδάσκαλε, θέλω ἵνα ἐν τῇ δόξῃ σου
  καθίσωσιν οἱ υἱοί μου, εἷς ἐκ δεξιῶν σου καὶ εἷς ἐξ εὐωνύμων».
][
  / ποιέομαι τὸν λόγον: speak
  / οὐρανός _-οῦ, ὁ_: sky, heaven
  / πρόσκαιρος _-ον_: temporary
  / ἐπίγειος _-ον_: earthly
  / ἐπαγγέλλομαι: announce, promise
  / προσέρχομαι _+ dat._: go to, approach
  / παρακαλέω: call on, beg
  / διδάσκαλος _-ου, ὁ_: teacher
  / δόξα _-ης, ἡ_: opinion; glory
  / καθίζω: sit down
  / ἐκ δεξιῶν: on the right
  / ἐξ εὐωνύμων: on the left; εὐώνυμος is a euphemism, “with a good name”
][
  - θέλω ἵνα + subjunctive: “I want … to”, where classical Greek uses an infinitive.
]

// 8
#passage()[
  Ὁ δὲ κύριος ἔφη αὐτῇ· «Οὐκ οἶδας, γύναι, τί αἰτεῖσαι. Τὸ γὰρ καθίσαι ἐκ δεξιῶν μου καὶ
  ἐξ εὐωνύμων οὐκ ἔστιν ἐμὸν δοῦναι, ἀλλ’ οἷς ἡτοίμασται, τουτέστιν τῶν ἀγωνιζομένων
  λαβεῖν, διὰ πλείονος τῆς σπουδῆς, διὰ μείζονος τῆς προθυμίας, διὰ πλειόνων ἀγώνων καὶ
  θλίψεων».
][
  / αἰτέομαι: ask for; αἰτεῖσαι is 2nd sg. present (classical αἰτῇ)
  / οὐκ ἔστιν ἐμόν _+ inf._: it is not up to me to
  / ἑτοιμάζω: prepare
  / τουτέστιν: that is
  / ἀγωνίζομαι: compete, struggle
  / σπουδή _-ῆς, ἡ_: haste; effort
  / προθυμία _-ας, ἡ_: eagerness
  / ἀγών _-ῶνος, ὁ_: contest, struggle
  / θλῖψις _-εως, ἡ_: pressure; hardship
][
  - οἶδας is the late form of οἶσθα. For αἰτεῖσαι the manuscript has αἰτῆσαι, which is also the aorist infinitive: “what to ask for”.
  - Before οἷς supply “it belongs to those”. With τῶν ἀγωνιζομένων supply ἐστίν: “it is up to those who …”.
]

// 9
#passage()[
  Ἐπειδὴ γὰρ ὁ Ἰάκωβος καὶ ὁ Ἰωάννης, διὰ τὸ πρῶτοι προσελθεῖν τῷ σωτῆρι καὶ κατακλιθῆναι
  ἐν τῇ οἰκίᾳ αὐτῶν καὶ διὰ τὸ πολλῆς ἀπολαύειν παρ’ αὐτοῦ φιλίας καὶ παρρησίας, ἐνόμιζον
  ὅτι καὶ τῶν ἑτέρων μαθητῶν προτιμηθήσονται·
][
  / κατακλίνω: make lie down; pass. (aor. κατεκλίθην) lie down at table
  / ἀπολαύω _+ gen._: enjoy
  / φιλία _-ας, ἡ_: friendship
  / παρρησία _-ας, ἡ_: frankness, freedom to speak
  / ἕτερος _-α, -ον_: other
  / προτιμάω _+ gen._: prefer to, honour above
][
  - διὰ τό + infinitive: “because”. The subject of κατακλιθῆναι can be the brothers, or Jesus as their guest.
  - The main clause that goes with ἐπειδή comes only in the next passage: ὁ κύριος φησίν. There οὖν picks up the thread.
]

// 10
#passage()[
  ἵνα οὖν μὴ ταῦτα ὑποπτεύοντες ὅ τε Ἰάκωβος καὶ Ἰωάννης ῥᾳθυμότεροι γένωνται, ταύτης
  ἀπάγων αὐτοὺς τῆς ὑπονοίας ὁ κύριος φησίν· «Οὐκ ἔστιν ἐμὸν δοῦναι, ἀλλ’ ὑμῶν, εἰ
  βουληθείητε, λαβεῖν, ἵνα πλείονα πρὸς τὸ κήρυγμα ἐπιδείξησθε προθυμίαν, ἵνα πλείονα
  πόνον, ἵνα πλείονα σπουδήν.
][
  / ὑποπτεύω: suspect, suppose
  / ῥᾴθυμος _-ον_: careless, lazy
  / ἀπάγω _+ gen._: lead away from
  / ὑπόνοια _-ας, ἡ_: suspicion, idea
  / βουληθείητε: aor. optative of βούλομαι
  / κήρυγμα _-ατος, τό_: proclamation, preaching
  / ἐπιδείκνυμαι: show, display
  / πόνος _-ου, ὁ_: hard work
][
  - ταύτης goes with τῆς ὑπονοίας. With ὑμῶν supply ἐστίν: “it is up to you”.
]

// 11
#passage()[
  Τοῖς γὰρ ἔργοις τίθημι τοὺς στεφάνους ἐγώ, καὶ τοῖς πόνοις τὰς τιμάς, καὶ τῷ ἱδρῶτι τὰ
  βραβεῖα. Αὕτη γάρ», φησί, «παρ’ ἐμοὶ σύστασις ἀρίστη, ἡ ἀπὸ τῶν ἔργων ἐπίδειξις».
  Τούτους δὲ ἐκάλεσεν ὁ κύριος Βοανεργές, ὅ ἐστιν υἱοὺς βροντῆς.
][
  / στέφανος _-ου, ὁ_: wreath, crown
  / ἱδρώς _-ῶτος, ὁ_: sweat
  / βραβεῖον _-ου, τό_: prize in the games
  / σύστασις _-εως, ἡ_: here: recommendation
  / ἐπίδειξις _-εως, ἡ_: display, proof
  / Βοανεργές: nickname, probably Aramaic, from Mark 3:17
  / βροντή _-ῆς, ἡ_: thunder
][
  - παρ’ ἐμοί: “in my eyes”. υἱούς is accusative because it explains Τούτους.
]

// 12
#passage(new-paragraph: true)[
  Τελευτήσαντος δὲ Ζεβεδαίου τοῦ πατρὸς αὐτῶν ἐν τῇ Γαλιλαίᾳ, ἡ μήτηρ αὐτῶν ἐκολλήθη τῇ
  μητρὶ τοῦ κυρίου. Τὴν δὲ κτῆσιν αὐτῶν, πολλὴν οὖσαν ἐν τῇ Γαλιλαίᾳ, ἐπώλησαν ἅπασαν καὶ
  ἠγόρασαν ἐν Ἱεροσολύμοις, ὅ ἐστιν ἡ ἁγία Σιών, ὥς φησιν Ἱππόλυτος ὁ Θηβαῖος.
][
  / τελευτάω: end; die
  / κολλάω: glue; pass. (aor. ἐκολλήθην) + dat. attach oneself to
  / κτῆσις _-εως, ἡ_: possession, property
  / πωλέω: sell
  / ἀγοράζω: buy
  / Ἱεροσόλυμα _-ων, τά_: Jerusalem
  / Σιών _ἡ, indecl._: Zion, the hill in Jerusalem where tradition places the Last Supper
  / Ἱππόλυτος ὁ Θηβαῖος: Hippolytus of Thebes, a Byzantine chronicler
][
  - ἠγόρασαν has no object. A house must be meant: see τῶν οἰκημάτων in the next passage.
]

// 13
#passage()[
  Καὶ τοῦ Καϊά#fol[157r]φα ἀρχιερατεύσαντος τὸν ἐνιαυτὸν ἐκεῖνον καὶ ξένου ὑπάρχοντος τῶν
  ἐκεῖσε (ἀπὸ γὰρ τῆς Κίου ἦν τῆς Βιθυνῶν ἐπαρχίας), ἔδωκαν αὐτῷ τὰ ἡμίση τῶν οἰκημάτων ἐν
  χρήσει, καὶ τὰ ἡμίση ἡτοίμασαν τὸ πάσχα. Καὶ διὰ τοῦτο ἦν γνωστὸς τῷ ἀρχιερεῖ, ἤγουν τῷ
  Καϊάφᾳ, ὁ μαθητὴς ἐκεῖνος, ὅ ἐστιν ὁ θεολόγος Ἰωάννης.
][
  / Καϊάφας _-α, ὁ_: Caiaphas
  / ἀρχιερατεύω: be high priest
  / ἐνιαυτός _-οῦ, ὁ_: year
  / ξένος _-η, -ον + gen._: here: a stranger to
  / ἐκεῖσε: to there; here: there
  / Κίος _-ου, ἡ_: Cius, a town in Bithynia
  / Βιθυνοί _-ῶν, οἱ_: Bithynians, in the north-west of Asia Minor
  / ἐπαρχία _-ας, ἡ_: province
  / ἥμισυς _-εια, -υ_: half
  / οἴκημα _-ατος, τό_: room; building
  / χρῆσις _-εως, ἡ_: use
  / πάσχα _τό, indecl._: Passover
  / γνωστός _-ή, -όν + dat._: known to
  / ἀρχιερεύς _-έως, ὁ_: high priest
  / ἤγουν: that is to say
][
  - Two genitive absolutes go with τοῦ Καϊάφα. He is also the αὐτῷ after ἔδωκαν.
  - τὰ ἡμίση ἡτοίμασαν τὸ πάσχα: “in the other half they prepared the Passover meal”.
  - The story explains John 18:15, where an unnamed disciple is γνωστὸς τῷ ἀρχιερεῖ.
]

// 14
#passage(new-paragraph: true)[
  Μετὰ δὲ τὴν θείαν καὶ ἁγίαν εἰς οὐρανοὺς ἀνάληψιν τοῦ κυρίου καὶ θεοῦ καὶ σωτῆρος ἡμῶν
  Ἰησοῦ Χριστοῦ, καὶ τῆς τοῦ ἁγίου πνεύματος καθόδου εἰς τοὺς δώδεκα μαθητὰς γενομένης,
  λοιπὸν διαμερισθέντων αὐτῶν εἰς πάντα τὰ ἔθνη, ὁ μακάριος Ἰάκωβος ὁ τοῦ Ζεβεδαίου υἱὸς
  ἐξῆλθεν εἰς τὰς πόλεις τῆς Ἰουδαίας, κηρύσσων καὶ εὐαγγελιζόμενος τὸν Χριστὸν ἐπὶ δέκα
  ἔτη, ἰάσεις τε πολλὰς καὶ σημεῖα μεγάλα ἐπιδεικνύμενος,
][
  / θεῖος _-α, -ον_: divine
  / ἀνάληψις _-εως, ἡ_: taking up; the Ascension
  / κάθοδος _-ου, ἡ_: way down, descent
  / λοιπόν: then, from then on
  / διαμερίζω: divide up
  / ἔθνος _-ους, τό_: people, nation
  / ἐπὶ δέκα ἔτη: for ten years
  / ἴασις _-εως, ἡ_: healing
  / σημεῖον _-ου, τό_: sign; miracle
][
  - Again two genitive absolutes: τῆς … καθόδου … γενομένης and διαμερισθέντων αὐτῶν.
]

// 15
#passage()[
  καὶ εἰς τὰς συναγωγὰς εἰσερχόμενος, τὰ ἀναγινωσκόμενα τοῦ νόμου καὶ τῶν προφητῶν
  ἑρμηνεύων ἅπασιν, καὶ πείθων τοὺς Ἰουδαίους ἐξ αὐτῶν τῶν γραφῶν ὅτι Ἰησοῦς ἐστιν ὁ
  Χριστός, ὁ υἱὸς τοῦ θεοῦ τοῦ ζῶντος· πολλοὺς δὲ μαθητεύων ὁ μακάριος τοῦ κυρίου
  ἀπόστολος Ἰάκωβος καὶ διδάσκων καὶ νουθετῶν καὶ κατηχῶν καὶ βαπτίζων, Ἰουδαίους τε καὶ
  Ἕλληνας, ἄνδρας τε καὶ γυναῖκας.
][
  / συναγωγή _-ῆς, ἡ_: synagogue
  / ἀναγινώσκω: read (aloud)
  / νόμος _-ου, ὁ_: here: the Law of Moses
  / προφήτης _-ου, ὁ_: prophet
  / ἑρμηνεύω: explain
  / γραφή _-ῆς, ἡ_: writing; pl. the Scriptures
  / ζάω: live
  / μαθητεύω _+ acc._: make someone a disciple
  / νουθετέω: warn, advise
  / κατηχέω: teach by word of mouth
  / Ἕλλην _-ηνος, ὁ_: Greek; here: non-Jew, pagan
][

]

// 16
#passage()[
  Τοὺς δὲ προσερχομένους αὐτῷ ἀσθενεῖς καὶ δαιμονῶντας ἐπιτιθῶν τὰς χεῖρας αὐτοῦ ἔλεγεν·
  «Ἰᾶται ὑμᾶς Ἰησοῦς Χριστὸς ὁ Ναζωραῖος»· καὶ παραχρῆμα πάντες τῶν παθῶν ἀπηλλάττοντο.
  Ἐπίστευσαν δὲ πολλοὶ καὶ ἐκ τῶν ἀρχόντων διὰ τοῦ λόγου αὐτοῦ καὶ τῆς διδαχῆς, ὅτι ἦν
  πάνυ σοφὸς ὁ μακάριος Ἰάκωβος καὶ λογιώτατος, καὶ πάνυ ἤλεγχεν τοὺς σοφοὺς Ἰουδαίων τε
  καὶ Ἑλλήνων.
][
  / ἀσθενής _-ές_: weak, ill
  / δαιμονάω: be possessed by a demon
  / ἐπιτιθέω: late form of ἐπιτίθημι, lay on
  / ἰάομαι: heal
  / Ναζωραῖος _-ου, ὁ_: from Nazareth
  / παραχρῆμα: at once
  / πάθος _-ους, τό_: suffering
  / ἀπαλλάττω: set free; pass. + gen. be freed from
  / πιστεύω: believe
  / ἄρχων _-οντος, ὁ_: leader, official
  / διδαχή _-ῆς, ἡ_: teaching
  / λόγιος _-α, -ον_: learned, eloquent
  / ἐλέγχω: refute, prove wrong
][
  - The accusative τοὺς δὲ προσερχομένους … hangs loose: “as for those who came to him …”.
  - ὅτι ἦν πάνυ σοφός: here ὅτι is “because”.
]

// 17
#passage(new-paragraph: true)[
  Οἱ οὖν δείλαιοι καὶ παράνομοι Ἰουδαῖοι #fol[157v] ἀνθίσταντο αὐτὸν πάντοτε· οὐ γὰρ
  ὑπέφερον τὴν βροντὴν τοῦ στόματος τῆς διδασκαλίας αὐτοῦ καὶ τὸ πλούσιον καὶ
  πεπαρρησιασμένον τοῦ λόγου.
][
  / δείλαιος _-α, -ον_: wretched
  / παράνομος _-ον_: lawless
  / ἀνθίσταμαι: oppose, resist; normally + dat., here + acc.
  / πάντοτε: always
  / ὑποφέρω: bear, endure
  / διδασκαλία _-ας, ἡ_: teaching
  / παρρησιάζομαι: speak frankly
][
  - βροντήν recalls the “sons of thunder” in passage 11. τὸ πλούσιον and τὸ πεπαρρησιασμένον are used as nouns.
]

// 18
#passage()[
  Καὶ προσελθόντες Ἡρώδῃ τῷ καὶ Ἀντιπάτρῳ, ὡς ὁ Ἰώσηππος ἱστορεῖ (οὗτος δὲ ἦν Ἀριστοβούλου
  τοῦ ἐκ Μαριάμης, τοῦ ἀρχιερέως Ὑρκανοῦ θυγατρός, υἱός)· προσελθόντες οὖν, ὡς ἤδη εἶπον,
  τῷ Ἡρώδῃ οἱ ἐμβρόντητοι καὶ θεομάχοι Ἰουδαῖοι μετὰ καὶ δώρων πολλῶν, ᾐτοῦντο ἀναιρεθῆναι
  τὸν μακάριον Ἰάκωβον ἐπὶ Κλαυδίου Καίσαρος, δόντες αὐτῷ καὶ χρήματα ἱκανά.
][
  / Ἰώσηππος _-ου, ὁ_: Josephus, the Jewish historian
  / ἱστορέω: inquire; record
  / Ἀριστόβουλος _-ου, ὁ_: Aristobulus, son of Herod the Great and Mariamme
  / Μαριάμη _-ης, ἡ_: Mariamme
  / Ὑρκανός _-οῦ, ὁ_: Hyrcanus II, high priest
  / ἐμβρόντητος _-ον_: thunderstruck; stupid
  / θεομάχος _-ον_: fighting against God
  / μετὰ καί _+ gen._: together with
  / ἐπί _+ gen._: in the time of
  / Κλαύδιος Καῖσαρ: the emperor Claudius (41–54)
  / χρήματα _-ων, τά_: money
  / ἱκανός _-ή, -όν_: enough; considerable
][
  - This Herod is Agrippa I, a grandson of Herod the Great.
  - Josephus: probably _Antiquities_ 18.130–134, on the family of Agrippa. Section 130 has nearly the same words, ἐκ Μαριάμμης τῆς Ὑρκανοῦ θυγατρός. She was in fact Hyrcanus’s granddaughter (_War_ 1.241). Josephus does not mention the death of this James.
  - Josephus calls the king only Agrippa. “Herod” comes from Acts 12. Ἀντιπάτρῳ is perhaps a slip for “Agrippa”. Eusebius, _Church History_ 2.10.10, suggests that the king had two names.
  - υἱός, at the very end, goes with Ἀριστοβούλου. θυγατρός describes Mariamme. προσελθόντες οὖν picks up the thread after the aside.
  - ᾐτοῦντο (middle of αἰτέω) takes an accusative with infinitive: “asked for James to be killed”.
]

// 19
#passage()[
  Ὁ δὲ Ἡρώδης ἀποστείλας τινὰς τῆς τάξεως αὐτοῦ ἤνεγκεν αὐτὸν εἰς Ἱερουσαλήμ, ὡς καὶ αἱ
  Πράξεις τῶν ἀποστόλων δηλοῦσι· «Κατ’ ἐκεῖνον» γάρ φησιν «τὸν καιρόν», δηλονότι ἐπὶ
  Κλαυδίου Καίσαρος, «ἐπέβαλεν Ἡρώδης ὁ βασιλεὺς τὰς χεῖρας κακῶσαί τινας τῶν ἀπὸ τῆς
  ἐκκλησίας· ἀνεῖλε δὲ Ἰάκωβον τὸν ἀδελφὸν Ἰωάννου μαχαίρᾳ».
][
  / τάξις _-εως, ἡ_: order; here: staff, guard
  / Ἱερουσαλήμ _ἡ, indecl._: Jerusalem
  / δηλόω: make clear
  / δηλονότι: that is, of course
  / ἐπιβάλλω τὰς χεῖρας: lay hands on someone
  / κακόω: mistreat
  / ἐκκλησία _-ας, ἡ_: assembly; church
  / μάχαιρα _-ας, ἡ_: knife, sword
][
  - ἤνεγκεν: “had him brought”. The subject of φησιν is the book.
  - The quotation is from the Acts of the Apostles, 12:1–2. κακῶσαι is an infinitive of purpose.
  - Eusebius, _Church History_ 2.9.1, quotes the verses with the same aside: δῆλον δ’ ὅτι τὸν ἐπὶ Κλαυδίου. The author probably used him, directly or through a later writer.
]

// 20
#passage()[
  Λέγει δὲ Κλήμης ὁ Στρωματεὺς ὅτι ὁ στρατιώτης ὁ ἀποσταλεὶς ὑπὸ Ἡρώδου τοῦ βασιλέως
  ἐνέγκαι τὸν ἅγιον ἀπόστολον Ἰάκωβον ἐν Ἱεροσολύμοις, κατὰ τὴν ὁδὸν διδαχθεὶς ὑπ’ αὐτοῦ
  τὸ σωτήριον κήρυγμα, ὡμολόγησεν εἶναι Χριστιανός· καὶ λαβὼν τὴν ἐν Χριστῷ σφραγῖδα καὶ
  βαπτισθεὶς ὑπ’ αὐτοῦ, σὺν αὐτῷ ἀνῃρέθη.
][
  / Κλήμης _-εντος, ὁ_: Clement of Alexandria, here named after his work Στρωματεῖς, “Patchwork”
  / ἐνέγκαι: aor. inf. of φέρω, Attic usually ἐνεγκεῖν; here: to bring
  / σωτήριος _-ον_: saving, that brings salvation
  / ὁμολογέω: agree; confess
  / Χριστιανός _-οῦ, ὁ_: Christian
  / σφραγίς _-ῖδος, ἡ_: seal; here: the mark of baptism
][
  - ὁ στρατιώτης is the subject of ὡμολόγησεν. ἐν Ἱεροσολύμοις: here “to Jerusalem”.
  - Eusebius tells a similar story right after the verses from Acts (2.9.2–3). He takes it from Clement’s _Hypotyposes_, not the Στρωματεῖς. There the man is the one who brought James into court. On the way to their death he asks James’s forgiveness; nothing is said of a baptism.
]

// 21
#passage(new-paragraph: true)[
  Ὁ δὲ βασιλεὺς Ἡρώδης μαθὼν τὴν παρουσίαν τοῦ ἁγίου καὶ μακαρίου Ἰακώβου τοῦ ἀποστόλου,
  καθίσας ἐπὶ τοῦ βήματος ἐκέλευσεν ἄγεσθαι αὐτὸν σὺν τῷ ἐνέγκαντι αὐτῷ στρατιώτῃ. Καὶ
  ἀτενίσας ὁ βασιλεὺς εἰς αὐτὸν εἶπεν· «Οἱ ἀρχιερεῖς καὶ οἱ ἄρχοντες τῶν
  Ἰου#fol[158r]δαίων Ἰησοῦν τὸν διδάσκαλον ὑμῶν, βασιλέα ἑαυτὸν λέγοντα εἶναι καὶ
  ἀντιλέγοντα τῷ Καίσαρι, παρέδωκαν τῷ Πιλάτῳ· καὶ σταυρώσαντες αὐτόν, ἀποθανόντος αὐτοῦ
  ἔθηκαν εἰς μνημεῖον ὡς νεκρόν.
][
  / παρουσία _-ας, ἡ_: presence; arrival
  / βῆμα _-ατος, τό_: platform; judge’s seat
  / ἀτενίζω _εἰς_: stare at
  / ἀντιλέγω _+ dat._: speak against, oppose
  / Πιλάτος _-ου, ὁ_: Pilate
  / σταυρόω: crucify
  / μνημεῖον _-ου, τό_: monument; tomb
  / νεκρός _-οῦ, ὁ_: corpse, dead man
][
  - σὺν τῷ ἐνέγκαντι αὐτῷ στρατιώτῃ: read αὐτόν for αὐτῷ, “who had brought him”.
]

// 22
#passage()[
  Ὑμεῖς δὲ ἐκλέψατε αὐτὸν νυκτὸς καὶ πλανᾶτε τὸν ἰδιώτην καὶ ἀπαίδευτον λαὸν ὅτι ἀνέστη ἐκ
  νεκρῶν. Καὶ οἱ ἀρχιερεῖς δείραντες ὑμᾶς παρήγγειλαν μηδενὶ λαλεῖν ἐπὶ τῷ ὀνόματι αὐτοῦ.
  Ἀλλὰ μὴν καὶ τὴν Ἰουδαίαν πᾶσαν ἐπλάνησας, ἀντιλέγων τῷ Καίσαρι καὶ προσδοκῶν εἶναι τὸν
  Ἰησοῦν βασιλέα».
][
  / κλέπτω: steal
  / πλανάω: lead astray, mislead
  / ἰδιώτης _-ου, ὁ_: private person; here as an adjective: simple
  / ἀπαίδευτος _-ον_: uneducated
  / ἀνίσταμαι: stand up, rise
  / δέρω: flay; beat (aor. ἔδειρα)
  / παραγγέλλω: order
  / λαλέω: chat; speak
  / ἀλλὰ μὴν καί: and what is more
  / προσδοκάω: expect
][
  - ἐπλάνησας: from here on Herod speaks to James alone.
]

// 23
#passage(new-paragraph: true)[
  Μέλλοντος δὲ τοῦ μακαρίου Ἰακώβου ἀποκρίνασθαι τῷ Ἡρώδῃ, προλαβὼν ὁ σὺν αὐτῷ στρατιώτης
  ἀπεκρίθη ἐναντία τῷ βασιλεῖ. Ὁ δὲ βασιλεὺς θυμωθεὶς πάνυ ἔδωκε κατ’ αὐτῶν τὴν ἀπόφασιν·
  καὶ παραχρῆμα ἐν φόνῳ μαχαίρας ἀνῃρέθησαν ἀμφότεροι ὑπὸ τῶν δημίων.
][
  / μέλλω: be about to
  / προλαμβάνω: take first; be too quick for someone
  / ἐναντίος _-α, -ον + dat._: opposite, opposed to
  / θυμόομαι: become angry
  / ἀπόφασις _-εως, ἡ_: here: sentence, verdict
  / φόνος _-ου, ὁ_: murder, slaughter
  / ἀμφότεροι _-αι, -α_: both
  / δήμιος _-ου, ὁ_: executioner
][
  - ἐν φόνῳ μαχαίρας: “by the sword”, a phrase from Hebrews 11:37.
]

// 24
#passage(new-paragraph: true)[
  Μετὰ δὲ τὴν τοῦ ἁγίου καὶ πανευφήμου ἀποστόλου Ἰακώβου ἀναίρεσιν ὁ βασιλεὺς Ἡρώδης
  εὐθέως κατέκλεισε καὶ τὸν ἅγιον καὶ μακάριον τοῦ Χριστοῦ ἀπόστολον Πέτρον ἐν τῇ φυλακῇ·
  ὁ δὲ ὑπὸ ἁγίου ἀγγέλου ἐρρύσθη νυκτὸς ἐξ αὐτῆς.
][
  / πανεύφημος _-ον_: praised by all
  / ἀναίρεσις _-εως, ἡ_: killing
  / κατακλείω: lock up
  / ἄγγελος _-ου, ὁ_: messenger; angel
  / ῥύομαι: rescue; aor. pass. ἐρρύσθην
][

]

// 25
#passage()[
  Τότε ὁ βασιλεὺς Ἡρώδης κατελθὼν εἰς Καισάρειαν τὴν Στράτωνος ἐποίησεν ἑορτὴν μεγίστην
  εἰς τιμὴν τοῦ Καίσαρος Κλαυδίου, ἐπισυνάξας ἐκεῖσε τοὺς ὑπὸ τὴν αὐτοῦ ἐξουσίαν, ὑπάτους
  καὶ στρατηγοὺς καὶ τοπάρχας, ἡγουμένους τε καὶ τυράννους καὶ τοὺς ἐπ’ ἐξουσιῶν καὶ
  πάντας τοὺς ἄρχοντας τῶν χωρῶν.
][
  / Καισάρεια ἡ Στράτωνος: Caesarea, on the coast, once called Strato’s Tower
  / ἑορτή _-ῆς, ἡ_: festival
  / ἐπισυνάγω: gather together
  / ἐξουσία _-ας, ἡ_: power; office
  / ὕπατος _-ου, ὁ_: highest; consul
  / τοπάρχης _-ου, ὁ_: district governor
  / ἡγούμενος _-ου, ὁ_: leader, governor
  / χώρα _-ας, ἡ_: land, region
][
  - Passages 25–28 combine Acts 12:20–23 with Josephus, _Antiquities_ 19.343–347, which Eusebius quotes in _Church History_ 2.10.3–7. Josephus too has a festival at Caesarea, once Strato’s Tower, εἰς τὴν Καίσαρος τιμήν.
]

// 26
#passage()[
  Καὶ ἀναβὰς εἰς ὕψος, τῶν λαῶν ἐπισυνηγμένων, φορῶν ἐσθῆτα βασιλικὴν ἐξ ἀργύρου
  πεποιημένην καὶ ἐπὶ ἀνατολὰς θεωρῶν, τοῦ ἡλίου ἀνατέλλοντος #fol[158v] ὁ ἄργυρος
  ἐξήστραπτεν πάνυ, καὶ ἦν φοβερὸς τοῖς ὁρῶσιν.
][
  / ὕψος _-ους, τό_: height
  / φορέω: wear
  / ἐσθής _-ῆτος, ἡ_: clothing, robe
  / βασιλικός _-ή, -όν_: royal
  / ἄργυρος _-ου, ὁ_: silver
  / ἀνατολή _-ῆς, ἡ_: rising; pl. the east
  / θεωρέω: look at, look
  / ἀνατέλλω: rise
  / ἐξαστράπτω: flash like lightning
  / φοβερός _-ά, -όν_: frightening
][
  - The nominatives ἀναβάς, φορῶν and θεωρῶν (Herod) hang loose: the subject turns out to be ὁ ἄργυρος.
  - ἐσθῆτα βασιλικήν is from Acts 12:21. The silver is from Josephus (19.344): στολὴν … ἐξ ἀργύρου πεποιημένην. There too it shines in the first rays of the sun and frightens those who look.
]

// 27
#passage()[
  Αὐτὸς δὲ ὁ βασιλεύς, ὥσπερ βρενθυνόμενος καὶ γανύμενος, διελέγετο αὐτοῖς περὶ Τυρίων καὶ
  Σιδωνίων, ὅτι ἦσαν αὐτῷ παροξύναντες καὶ διὰ Βλάστου εἰρήνευσαν. Οἱ δὲ προσωπολῆπται
  μεγιστᾶνες ἔλεγον αὐτῷ ὅτι «Ἕως τοῦ νῦν ὡς ἄνθρωπόν σε εἴχομεν, οὐκ ᾔδειμεν δὲ ὅτι θεὸς
  εἶ, εὐεργέτης, ἀγαθὸς καὶ προνοητής, καὶ ἐπλανώμεθα ἕως ἄρτι». Ὁ δὲ οὐκ ἐπετίμησεν
  αὐτοῖς, ἀλλ’ ἡδέως ἤκουε ταῦτα ἐπὶ ὥραν ἱκανήν.
][
  / βρενθύνομαι: be haughty, swagger (more often βρενθύομαι)
  / γάνυμαι: beam with joy
  / διαλέγομαι _+ dat._: talk with
  / Τύριοι, Σιδώνιοι: the people of Tyre and Sidon
  / παροξύνω: provoke
  / Βλάστος _-ου, ὁ_: Herod’s chamberlain, see Acts 12:20
  / εἰρηνεύω: make peace
  / προσωπολήπτης _-ου, ὁ_: one who looks at a person’s rank; here as an adjective: fawning
  / μεγιστᾶνες _-ων, οἱ_: great men, nobles
  / εὐεργέτης _-ου, ὁ_: benefactor
  / προνοητής _-οῦ, ὁ_: one who takes care, provider
  / πλανάομαι: wander; be mistaken
  / ἕως ἄρτι: until now
  / ἐπιτιμάω _+ dat._: rebuke
  / ἡδέως: with pleasure
  / ἐπὶ ὥραν ἱκανήν: for a good while
][
  - ἔλεγον αὐτῷ ὅτι: before direct speech ὅτι works like a colon.
  - ἦσαν αὐτῷ παροξύναντες: “had provoked him”, normally with αὐτόν. ὡς ἄνθρωπόν σε εἴχομεν: ἔχω ὡς, “regard as”.
  - Josephus (19.345–346) has the flatterers say εἰ καὶ μέχρι νῦν ὡς ἄνθρωπον ἐφοβήθημεν, and the king οὐκ ἐπέπληξεν τούτοις.
]

// 28
#passage()[
  Καὶ ἀνανεύσας εἶδεν ἐπάνω τῆς κεφαλῆς αὐτοῦ ἄγγελον κυρίου κατέχοντα ῥομφαίαν ἐν τῇ
  χειρὶ καὶ δώσαντα αὐτῷ κατὰ γαστρός· καὶ μέγα στενάξας πρὸς τὸν λαὸν εἶπεν· «Ὃν ὑμεῖς
  λέγετε θεόν, ἰδοὺ ὡς κατάκριτος κολάζομαι». Καὶ ἐπὶ τὴν αὔριον διὰ τοῦ στόματος αὐτοῦ
  καὶ τοῦ ἀφεδρῶνος ἐξενέγκας αἷμα μετὰ καὶ σκωλήκων ἐξέψυξεν ὁ ἄθλιος, ἀξίαν τῆς
  βλασφημίας τὴν δίκην ἀπενεγκάμενος.
][
  / ἀνανεύω: throw the head back, look up
  / ἐπάνω _+ gen._: above
  / κατέχω: hold
  / ῥομφαία _-ας, ἡ_: large sword
  / γαστήρ _-στρός, ἡ_: belly
  / στενάζω: groan
  / ἰδού: look! see!
  / κατάκριτος _-ον_: condemned
  / κολάζω: punish
  / ἡ αὔριον: the next day
  / ἀφεδρών _-ῶνος, ὁ_: latrine; here: the anus
  / ἐκφέρω: carry out; here: discharge
  / σκώληξ _-ηκος, ὁ_: worm
  / ἐκψύχω: breathe one’s last
  / ἄθλιος _-α, -ον_: miserable
  / βλασφημία _-ας, ἡ_: blasphemy
  / δίκη _-ης, ἡ_: justice; punishment
  / ἀποφέρομαι: carry off, receive
][
  - ὃν ὑμεῖς λέγετε θεόν: “I, whom you call a god”.
  - δώσαντα: late aorist participle of δίδωμι, here “giving a blow”. ἐξενέγκας: the same for ἐκφέρω.
  - In Josephus (19.346) the king sees an owl above his head, an ἄγγελος (“messenger”) of evils. Eusebius’s quotation (2.10.6) has no owl, only the ἄγγελος. This points to Eusebius as the author’s source. Acts 12:23 also has an angel, but there the king does not see him. The worms are from Acts.
]

// 29
#passage(new-paragraph: true)[
  Μετὰ δὲ τὸ τελειωθῆναι τὸν μακάριον καὶ ἅγιον Ἰάκωβον τὸν ἀπόστολον μαχαίρᾳ καὶ τὸν σὺν
  αὐτῷ στρατιώτην, εὐθέως συνήχθησαν οἱ ἀπόστολοι, Πέτρος καὶ Ἰωάννης καὶ Ἰάκωβος ὁ
  ἀδελφὸς τοῦ κυρίου καὶ οἱ λοιποί, καὶ ἐποίησαν τὸν κοπετὸν καὶ θρῆνον πολὺν ἐπ’ αὐτὸν
  σφόδρα, καὶ εἶθ’ οὕτως τὴν ἐφύμνιον κήδευσιν, καὶ συνέστειλαν αὐτοὺς ἐντίμως μηνὶ
  Ἀπριλλίῳ τριακάδι.
][
  / τελειόω: complete; pass. die as a martyr
  / συνάγω: bring together
  / λοιπός _-ή, -όν_: remaining, other
  / κοπετός _-οῦ, ὁ_: beating of the breast, mourning
  / θρῆνος _-ου, ὁ_: lament
  / εἶθ’ οὕτως: and after that
  / ἐφύμνιος _-ον_: with hymns
  / κήδευσις _-εως, ἡ_: funeral
  / συστέλλω: draw together; wrap for burial
  / ἐντίμως: with honour
  / μήν _μηνός, ὁ_: month
  / Ἀπρίλλιος _-ου, ὁ_: April
  / τριακάς _-άδος, ἡ_: the thirtieth day
][
  - Ἰάκωβος ὁ ἀδελφὸς τοῦ κυρίου is a different James. κήδευσιν is also an object of ἐποίησαν.
]

// 30
#passage()[
  Μεγάλα δὲ καὶ πολλὰ θαυμάσια καὶ παράδοξα τέρατα ἐγένοντο εἰς τὸν τάφον αὐτοῦ, καὶ οὐ
  μόνον τότε, ἀλλὰ καὶ μέχρι τοῦ νῦν γίνονται ἀεννάως, εἰς δόξαν καὶ τιμὴν τοῦ μεγάλου
  θεοῦ καὶ σωτῆρος ἡμῶν Ἰησοῦ Χριστοῦ, ᾧ ἡ δόξα καὶ τὸ κράτος ἅμα τῷ πατρὶ σὺν τῷ ἁγίῳ
  πνεύματι νῦν καὶ ἀεὶ καὶ εἰς τοὺς αἰῶνας τῶν αἰώνων. Ἀμήν.
][
  / θαυμάσιος _-α, -ον_: wonderful
  / παράδοξος _-ον_: unexpected, strange
  / τέρας _-ατος, τό_: wonder, miracle
  / ἀεννάως: without ceasing
  / κράτος _-ους, τό_: strength, power
  / ἅμα _+ dat._: together with
  / αἰών _-ῶνος, ὁ_: age; εἰς τοὺς αἰῶνας τῶν αἰώνων: for ever and ever
][
  - εἰς τὸν τάφον: here “at the tomb”. μέχρι τοῦ νῦν: “until now”.
]

