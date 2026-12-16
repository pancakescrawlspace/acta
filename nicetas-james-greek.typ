// Nicetas of Paphlagonia, Speech in Praise of James: reading text with vocabulary.
// Compile with: typst compile nicetas-james-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Nicetas of Paphlagonia, Speech in Praise of James", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Column number in Migne, at the place where the new column starts.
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
      main
    },
    {
      glosses(words)
      if remarks != [ ] and remarks != [] { v(1mm); notes(remarks) }
    },
  )
  })
}

#align(center)[
  #text(size: 17pt)[Nicetas of Paphlagonia: In Praise of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Greek text from Migne, Patrologia Graeca 105, cols. 80–100, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[85] show where a new column of Migne's edition starts. Words in italics are printed in italics by Migne: the speeches of the Jews, of Herod and of James, and some quotations.

  *The text.* Nicetas David of Paphlagonia wrote this festal speech around the year 900. It is printed with a Latin translation in J.-P. Migne, _Patrologia Graeca_ 105 (Paris, 1862), cols. 80–100. Claude transcribed the Greek, proofread it twice against the page images, and corrected five obvious misprints. The transcription, Migne's scripture references and the misprints are in `nicetas-james-greek.md`. Claude also wrote the vocabulary and notes, and looked up the rarer words in Liddell–Scott–Jones.

  #colbreak()
  *What to expect from this Greek*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - Nicetas writes learned Byzantine prose in imitation of classical Greek. The grammar is classical; the difficulty is the style.
  - Sentences pile up participles and pairs of near-synonyms. Compounds are common and some are new: θεηγόρος “speaking of God”, ἀγαθοπρεπῶς “as befits the good”.
  - Phrases from the Bible are woven in without warning. The notes give the places, mostly from Migne's references.
  - The optative is frequent, for wishes and for possibility: ἐποπτεύοις, διαπλέκοιμεν.
  - Migne keeps a grave accent before a comma (αὐτὸν,) and writes ῤῥ for ρρ.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀποστολικός _-ή, -όν_: of the apostles
  / ἀρετή _-ῆς, ἡ_: virtue
  / βροντή _-ῆς, ἡ_: thunder; υἱοὶ βροντῆς: sons of thunder (Mark 3:17)
  / Ἐκκλησία _-ας, ἡ_: the Church
  / Ζεβεδαῖος _-ου, ὁ_: Zebedee
  / Ἡρώδης _-ου, ὁ_: Herod, here Agrippa I
  / θεαρχικός _-ή, -όν_: of the Godhead, divine
  / Θεολόγος _-ου, ὁ_: “the Theologian”, title of John the Evangelist
  ], glosses[
  / Ἰάκωβος _-ου, ὁ_: James
  / Ἰουδαῖοι _-ων, οἱ_: the Jews
  / Ἰωάννης _-ου, ὁ_: John
  / Λόγος _-ου, ὁ_: the Word, Christ
  / μακάριος _-α, -ον_: blessed
  / Πνεῦμα _-ατος, τό_: the Holy Spirit
  / Συναγωγή _-ῆς, ἡ_: the Synagogue, the Jewish people
  / χαῖρε: hail!, rejoice!
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "el", weight: "bold", hyphenate: false)[
  Λόγος Εʹ. Εἰς τὸν ἅγιον καὶ πανεύφημον ἀπόστολον Ἰάκωβον τὸν τοῦ Ζεβεδαίου
]))
#v(3mm)

// 1
#passage()[
  #fol[80] Πρώην μὲν ἡμᾶς ἡ ζῶσα τῆς ἀληθινῆς θεολογίας πηγή, ἡ μυστικὴ τοῦ Παρακλήτου βροντή, ἡ ἐναρ#fol[81]μόνιος λύρα καὶ εὔηχος τῶν οὐρανίων φωνῶν· ὁ τῆς τοῦ Θεοῦ χάριτος ἐπώνυμος, Ἰωάννης, ὁ μέγας καὶ #fol[84] πρῶτος τοῦ Θεοῦ Λόγου Θεολόγος, πρὸς ὕμνησιν τῶν αὐτοῦ θαυμασίων ἀγαθοπρεπῶς ξεναγαγών, πολυ#fol[85]τελῆ μὲν ἡμῖν τράπεζαν σεπτῶν ἐννοιῶν· ἡδεῖαν δὲ ὅτι μάλιστα παρεσκευάσατο φιλοτησίαν·
][
  / πρώην: lately, the other day
  / πηγή _-ῆς, ἡ_: spring, source
  / Παράκλητος _-ου, ὁ_: the Paraclete, the Holy Spirit
  / ἐναρμόνιος _-ον_: harmonious
  / λύρα _-ας, ἡ_: lyre
  / εὔηχος _-ον_: sweet-sounding
  / ἐπώνυμος _-ον + gen._: named after
  / ὕμνησις _-εως, ἡ_: singing of praise
  / θαυμάσιος _-α, -ον_: wonderful; τὰ θαυμάσια: wonders
  / ἀγαθοπρεπῶς: as befits the good, nobly
  / ξεναγέω: guide, show round; here aor. part. ξεναγαγών
  / πολυτελής _-ές_: costly, lavish
  / σεπτός _-ή, -όν_: august, holy
  / ἔννοια _-ας, ἡ_: thought
  / ὅτι μάλιστα: as much as possible
  / φιλοτησία _-ας, ἡ_: loving-cup; feast of friends
][
  - The subject is Ἰωάννης, the predicate παρεσκευάσατο: John, at his own feast, set a rich table of thoughts before us. Nicetas had recently praised John; the speech on John follows this one in Migne.
  - ἡ ζῶσα … πηγή, ἡ … βροντή, ἡ … λύρα: titles of John, in apposition to Ἰωάννης.
]

// 2
#passage()[
  οὗ τῆς ἀφθόνου καὶ ζωηρᾶς κατατρυφῶντες ἑστιατορίας, καὶ τῇ δαψιλείᾳ τῆς χάριτος πληρούμενοι καὶ θερμαινόμενοι, οἷά τινα μικρὰν ἐκ καρδίας τῶν λόγων αὐτῷ προσενηνέγκαμεν ἐρυγήν· τῆς μὲν εὐεργεσίας ἄξιον προσενεγκεῖν ἔχοντες οὐδέν· ὡς ἂν δὲ μὴ ἀχαριστίας δεινὴν ἀποισώμεθα γραφὴν, κατὰ δύναμιν τὸν ἔπαινον εἰσενεγκόντες.
][
  / ἄφθονος _-ον_: plentiful, unstinted
  / ζωηρός _-ά, -όν_: lively; life-giving
  / κατατρυφάω _+ gen._: revel in, delight in
  / ἑστιατορία _-ας, ἡ_: banquet
  / δαψίλεια _-ας, ἡ_: abundance
  / θερμαίνω: warm
  / ἐρυγή _-ῆς, ἡ_: belch; here: an outpouring of words
  / εὐεργεσία _-ας, ἡ_: kindness, benefit
  / ἀχαριστία _-ας, ἡ_: ingratitude
  / ἀποφέρομαι _aor. subj. ἀποισώμεθα_: carry off, incur
  / γραφή _-ῆς, ἡ_: here: indictment
  / κατὰ δύναμιν: as well as we could
  / εἰσφέρω _aor. part. εἰσενεγκών_: bring in, contribute
][
  - οὗ τῆς … ἑστιατορίας: “at whose banquet”.
  - ἐρυγή recalls Psalm 44:2, ἐξηρεύξατο ἡ καρδία μου λόγον ἀγαθόν, “my heart has poured forth a good word”.
  - ἄξιον … ἔχοντες οὐδέν: “having nothing worthy to offer in return for the kindness”.
]

// 3
#passage(new-paragraph: true)[
  Νυνὶ δὲ μετ’ αὐτὸν, ἄλλη μυστικὴ διαδέδεκται τράπεζα, καὶ ἄλλος ἡμῖν ζωηρύτου πόματος μεμεστωμένος προεβλήθη κρατήρ· καὶ ὁ ἑστιάτωρ ὡς φιλότιμός τε καὶ δαψιλὴς, οὐδὲν ἐκείνου τῆς μεγαλοπρεπείας λειπόμενος· πάντα δὲ τρόπον ἐξισούμενος, ἀδελφὸς τὴν φύσιν, ἀδελφὸς τὴν πίστιν.
][
  / νυνί: now (emphatic νῦν)
  / διαδέχομαι _pf. διαδέδεγμαι_: succeed, follow
  / ζωηρύτου: printed so; perhaps for ζωορρύτου, flowing with life
  / πόμα _-ατος, τό_: drink
  / μεστόω _pf. pass. part. μεμεστωμένος_: fill
  / προβάλλω _aor. pass. προεβλήθη_: put before, set out
  / κρατήρ _-ῆρος, ὁ_: mixing bowl
  / ἑστιάτωρ _-ορος, ὁ_: host
  / φιλότιμος _-ον_: generous
  / δαψιλής _-ές_: lavish
  / μεγαλοπρέπεια _-ας, ἡ_: magnificence
  / λείπομαι _+ gen._: fall short of
  / ἐξισόω: make equal; mid. be equal
][
  - The host of today’s feast is James, John’s brother: ἀδελφὸς τὴν φύσιν, ἀδελφὸς τὴν πίστιν, accusatives of respect.
]

// 4
#passage()[
  Ἑνὸς γὰρ ἑκάτεροι πατρὸς, ὥσπερ τοῦ Ζεβεδαίου κάτω, οὕτως ἄνω τοῦ Θεοῦ· ὀνόμασι μόνοις Ἰωάννης καὶ Ἰάκωβος διενηνόχασι, μικροῦ τοῖς πράγμασι συναπτόμενοι· ἴσοι τὴν γνώμην, ἴσοι τὴν χάριν, ἴσοι τὴν ἀρετὴν καὶ τὴν πρὸς Θεὸν οἰκείωσιν. Ὧν ἀληθῶς Κύριος εἷς, ὁμοίως ὁρώμενός τε καὶ πιστευόμενος, ὁμοίως προσκυνούμενός τε καὶ λατρευόμενος· μία κλῆσις, μία πρόθεσις, ἐλπὶς μία, ὥσπερ καὶ βάπτισμα ἓν.
][
  / ἑκάτεροι _-αι, -α_: each of the two, both
  / κάτω … ἄνω: below, on earth … above, in heaven
  / διαφέρω _pf. διενήνοχα_: differ
  / μικροῦ: almost
  / συνάπτω: join; pass. be joined
  / γνώμη _-ης, ἡ_: mind, purpose
  / οἰκείωσις _-εως, ἡ_: closeness, kinship
  / λατρεύω: worship
  / κλῆσις _-εως, ἡ_: calling
  / πρόθεσις _-εως, ἡ_: purpose
][
  - ὀνόμασι μόνοις … διενηνόχασι: “they differed in name only, being almost joined in reality”.
  - Ὧν … Κύριος εἷς: “whose Lord is one”. The list that follows echoes Ephesians 4:4–5.
]

// 5
#passage(new-paragraph: true)[
  Ὁμότιμοι τὴν ἐν γράμματι λατρείαν, ὁμότιμοι τὴν πρὸς τὸ πνεῦμα μετάθεσιν. Ὁμόφρονες τὴν ἐπίγνωσιν τοῦ Πατρὸς, ὁμόφρονες τὴν εἰς τὸν Μονογενῆ καὶ ἀγάπησιν· οὐ μόνον δὲ, ἀλλὰ καὶ πρὸς τὴν τοῦ Πνεύματος συγκατάθεσιν καὶ ὑποταγὴν οἱ αὐτοί. Διὸ καὶ Βοανεργὲς, ὅ ἐστιν υἱοὶ βροντῆς, ἄμφω πρὸς αὐτῆς κέκληνται τῆς ἀληθείας, ὡς ἑνὶ καὶ τῷ αὐτῷ Πνεύματι πρὸς τὴν τοῦ Εὐαγγελίου μεγαλοφωνίαν καταρτιζόμενοι καὶ κροτούμενοι·
][
  / ὁμότιμος _-ον_: equal in honour
  / γράμμα _-ατος, τό_: letter; ἡ ἐν γράμματι λατρεία: worship by the letter of the Law
  / μετάθεσις _-εως, ἡ_: change, passing over
  / ὁμόφρων _-ον_: like-minded
  / ἐπίγνωσις _-εως, ἡ_: knowledge
  / Μονογενής _-οῦς, ὁ_: the Only-begotten, the Son
  / ἀγάπησις _-εως, ἡ_: love
  / συγκατάθεσις _-εως, ἡ_: assent
  / ὑποταγή _-ῆς, ἡ_: submission
  / Βοανεργές: Boanerges
  / ἄμφω: both
  / μεγαλοφωνία _-ας, ἡ_: loud voice; grand utterance
  / καταρτίζω: equip, train
  / κροτέω: strike; hammer into shape
][
  - The “letter” is the Law of Moses, the “spirit” the Gospel (2 Corinthians 3:6).
  - Βοανεργές, ὅ ἐστιν υἱοὶ βροντῆς: Mark 3:17. πρὸς αὐτῆς … τῆς ἀληθείας: “by the Truth itself”, that is, by Christ.
]

// 6
#passage()[
  ὀφθαλμοὶ δύο τῆς ἁγιοπρεπείας Ἰησοῦ, τὴν ἀνωτάτω τοῦ Δεσποτικοῦ σώματος κατέχοντες σκοπιάν· καὶ πρῶτοι τῶν θεαρχικῶν ἀκτίνων ὁμοίως, ὡς ἁπλοῖ καὶ διειδεῖς καὶ φωτοφανεῖς ἀποπληρούμενοι· καὶ ἀγαθοπρεπῶς ὅλον δι’ ἑαυτῶν καταλάμποντες τὸ σῶμα. Κορυφαῖοι τὴν τάξιν ὡσαύτως, ὡς τῇ κορυφαίᾳ τῶν ἀρετῶν ἀγάπῃ πάντων μᾶλλον τῷ τοῦ Θεοῦ προσῳκειωμένοι ἀγαπητῷ. Διὸ καὶ πρωτόθρονοι, καὶ ἰσότιμοι καὶ πάντων μικροῦ φάναι πρόκριτοι, ὡς τῆς ἴσης καὶ πρώτης παρὰ τῷ Παμβασιλεῖ κατηξιωμένοι τιμῆς.
][
  / ἁγιοπρέπεια _-ας, ἡ_: holy majesty
  / ἀνώτατος _-η, -ον_: highest
  / δεσποτικός _-ή, -όν_: of the Lord
  / σκοπιά _-ᾶς, ἡ_: look-out place
  / ἀκτίς _-ῖνος, ἡ_: ray
  / ἁπλοῦς _-ῆ, -οῦν_: simple, pure
  / διειδής _-ές_: transparent
  / φωτοφανής _-ές_: shining with light
  / ἀποπληρόω: fill up; here: be made
  / καταλάμπω: light up
  / κορυφαῖος _-α, -ον_: foremost; ἡ κορυφαία τῶν ἀρετῶν: the chief of the virtues
  / ὡσαύτως: likewise
  / προσοικειόω _pf. pass. προσῳκείωμαι_: bring close, make one’s own
  / ἀγαπητός _-ή, -όν_: beloved; ὁ ἀγαπητός: the beloved Son
  / πρωτόθρονος _-ον_: having the first seat
  / ἰσότιμος _-ον_: of equal honour
  / πρόκριτος _-ον_: preferred, chosen above others
  / μικροῦ φάναι: so to speak, almost
  / Παμβασιλεύς _-έως, ὁ_: King of all
  / καταξιόω: think worthy
][
  - The brothers are the two eyes on the highest place of Christ’s body, the Church, and light up the whole body: compare Matthew 6:22.
  - τῷ τοῦ Θεοῦ … ἀγαπητῷ: “to God’s Beloved”, Matthew 3:17.
]

// 7
#passage(new-paragraph: true)[
  Τοῦτον οἱ τῆς βροντῆς υἱοὶ τὸν τρόπον ἑνούμενοι καὶ ταυτιζόμενοι, πῶς οὐ τὸν αὐτὸν τῆς εὐφημίας προσοίσονται λόγον; Ὧν γὰρ οἱ ἀγῶνες ἴσοι, καὶ αἱ ἀναῤῥήσεις αἱ αὐταί· ὧν δὲ κοινὴ τῆς ἀρετῆς ἡ κτῆσις, κοινοὶ δῆλον ὅτι οἱ στέφανοι. Τίς οὖν τὰ ἀδιαίρετα διελεῖν, καὶ τὰ κατὰ φύσιν καὶ γνώμην ἡνω#fol[88]μένα πειράσαιτο διιστᾷν; Πῶς δὲ τῶν προκειμένων ἡμῖν ἑκατέρῳ τὸν αἶνον ἰδίᾳ διαπλέκοιμεν; ἃ γὰρ ἂν τις εἴποι περὶ τοῦ ἑνὸς, ταῦτά γε τυχὸν καὶ τῷ ἑτέρῳ ἐφαρμόσειεν. Ἢ, τὰ μὲν ἄλλα, καθάπερ εἴρηται, ταυτιζομένους, τῷ τρόπῳ δὲ τῆς πρὸς τὸν Χριστὸν διαφορουμένους ἀναλύσεως· κοινοποιητέον μὲν κατ’ ἐκεῖνα· διαιρετέον δὲ τὸν λόγον κατὰ ταῦτα.
][
  / ἑνόω: unite
  / ταυτίζω: make the same; pass. be the same
  / εὐφημία _-ας, ἡ_: praise
  / προσφέρω _fut. προσοίσω_: offer; mid. fut. here with passive sense: receive
  / ἀγών _-ῶνος, ὁ_: contest, struggle
  / ἀνάρρησις _-εως, ἡ_: public proclamation of a victor
  / κτῆσις _-εως, ἡ_: possession
  / ἀδιαίρετος _-ον_: undivided
  / διιστάω: set apart
  / πρόκειμαι: lie before; οἱ προκείμενοι ἡμῖν: those set before us
  / αἶνος _-ου, ὁ_: praise
  / ἰδίᾳ: separately
  / διαπλέκω: weave; compose
  / τυχόν: perhaps
  / ἐφαρμόζω: fit, suit
  / διαφορέομαι: be distinguished
  / ἀνάλυσις _-εως, ἡ_: departure; death
  / κοινοποιέω: treat in common; κοινοποιητέον: we must treat in common
][
  - Τοῦτον … τὸν τρόπον: “in this way”.
  - Ἢ, τὰ μὲν ἄλλα …: “Or rather, as they are the same in everything else but differ in the manner of their departure to Christ, we must speak of them together in the first respect and separately in the second.” John died old, James by the sword.
]

// 8
#passage(new-paragraph: true)[
  Καὶ γὰρ τὴν ἐξ ἀνθρώπων γέννησιν πρῶτον καὶ ἀνατροφὴν λαχόντες τὴν αὐτὴν, καὶ ὑπὸ τοῖς αὐτοῖς ἤθεσι καὶ μαθήμασι παιδοτριβούμενοι, καὶ τῇ πατρικῇ τέχνῃ τῆς ἁλείας προσασχολούμενοι, καὶ τὰ πολλὰ τῇ θαλάσσῃ προσέχοντες, καὶ ἄγκιστρον καθιέντες, καὶ δίκτυον χαλῶντες, καὶ αὖθις ἀνακαθαίροντες· μετὰ ταῦτα δὲ τῆς αὐτῆς ὁμοίως πρὸς τοῦ θεαρχικωτάτου κλήσεως ἀξιωθέντες· ὥσπερ μιᾷ μὲν ψυχῇ, δυσὶ δὲ σώμασι χρώμενοι, μίαν ἀμφότεροι τὴν τῆς θεογνωσίας περιελάμφθησαν ἀκτῖνα.
][
  / γέννησις _-εως, ἡ_: birth
  / ἀνατροφή _-ῆς, ἡ_: upbringing
  / λαγχάνω _aor. ἔλαχον_: obtain by lot, receive
  / ἦθος _-ους, τό_: custom; character
  / μάθημα _-ατος, τό_: lesson
  / παιδοτριβέω: train from childhood
  / ἁλεία _-ας, ἡ_: fishing (usually ἁλιεία)
  / προσασχολέομαι _+ dat._: be busy with
  / τὰ πολλά: mostly
  / ἄγκιστρον _-ου, τό_: fish-hook
  / καθίημι: let down
  / δίκτυον _-ου, τό_: net
  / χαλάω: let down
  / ἀνακαθαίρω: clean out
  / θεαρχικώτατος: most divine; ὁ θεαρχικώτατος: Christ
  / θεογνωσία _-ας, ἡ_: knowledge of God
  / περιλάμπω: shine around; pass. be shone upon
][
  - πρὸς τοῦ θεαρχικωτάτου: “by the most divine One”, πρός with the genitive of the agent.
  - μιᾷ μὲν ψυχῇ, δυσὶ δὲ σώμασι: the old definition of friendship, “one soul in two bodies”.
  - μίαν … περιελάμφθησαν ἀκτῖνα: “were lit by one ray”, an accusative with the passive.
]

// 9
#passage()[
  Καὶ καθάπερ ἀστραπῆς ἄνωθεν διαλαμψάσης, μίαν τὴν ἀπ’ αὐτῆς αὐγὴν πάντες ὁμοίως οἱ προσέχοντες ἐναπαστράπτονται, οὕτω δὴ καὶ οὗτοι τῆς Δεσποτικῆς κλήσεως ἠξιωμένοι, ἕπεσθαι μὲν αὐτῷ παρεγγυώσης· ἀνθρώπων δὲ ἁλιεῖς ποιεῖν ὑπισχνουμένης, οὐκ ἐνεδοίασαν τῷ ξενίζοντι τοῦ ῥήματος, οὐκ ἀπορίᾳ τὴν κλῆσιν διεκρούσαντο, οὐδ’ ὥσπερ Ἀθηναῖοι τὸν Παῦλον εἰς τὴν ἑξῆς ὑπερετίθεντο·
][
  / ἀστραπή _-ῆς, ἡ_: lightning
  / διαλάμπω: flash, shine through
  / αὐγή _-ῆς, ἡ_: light, gleam
  / ἐναπαστράπτομαι: be lit up by (a rare compound)
  / παρεγγυάω: command
  / ὑπισχνέομαι: promise
  / ἐνδοιάζω _aor. ἐνεδοίασα_: hesitate
  / ξενίζω: seem strange; τὸ ξενίζον: the strangeness
  / ἀπορία _-ας, ἡ_: perplexity
  / διακρούομαι: put off, evade
  / ἡ ἑξῆς: the next time, later
  / ὑπερτίθεμαι: postpone
][
  - παρεγγυώσης … ὑπισχνουμένης agree with κλήσεως: “the call that bade them follow him and promised to make them fishers of men” (Matthew 4:19).
  - The Athenians put Paul off: Acts 17:32, ἀκουσόμεθά σου πάλιν περὶ τούτου.
]

// 10
#passage()[
  ὁμοῦ δὲ τῷ λόγῳ περιαστραφθέντες τὸν νοῦν, καὶ ὥσπερ ὕλης ἐπιτηδειότητι, τῇ τῆς διανοίας εὐθύτητι τὸ οὐράνιον καταδεξάμενοι πῦρ, ἐπελάθοντο μὲν εὐθὺς ἑαυτῶν· ἐπελάθοντο δὲ οἰκειότητος φυσικῆς· καὶ τὸν πατέρα μετὰ τοῦ πλοίου καταλιπόντες, καὶ συγγενείας ὑπεριδόντες, καὶ τῆς συνήθους διαγωγῆς ἐκστάντες, καὶ πάσης τέρψεως καὶ πάσης σαρκίνης παραμελήσαντες ἡδονῆς, μόνου γεγένηντο τοῦ ἔρωτος τοῦ Ἰησοῦ.
][
  / ὁμοῦ _+ dat._: at the same moment as
  / περιαστράπτω: flash round; pass. be lit up all round
  / ὕλη _-ης, ἡ_: wood, fuel
  / ἐπιτηδειότης _-ητος, ἡ_: fitness
  / εὐθύτης _-ητος, ἡ_: straightness, uprightness
  / καταδέχομαι: receive
  / ἐπιλανθάνομαι _+ gen._: forget
  / οἰκειότης _-ητος, ἡ_: kinship
  / ὑπεροράω _aor. ὑπερεῖδον_: disregard
  / διαγωγή _-ῆς, ἡ_: way of life
  / ἐξίσταμαι _+ gen._: depart from
  / τέρψις _-εως, ἡ_: pleasure
  / σάρκινος _-η, -ον_: of the flesh
  / παραμελέω _+ gen._: neglect
  / ἔρως _-ωτος, ὁ_: love, longing
][
  - ὥσπερ ὕλης ἐπιτηδειότητι: as dry wood catches fire, so the upright mind received the heavenly fire.
  - τὸν πατέρα μετὰ τοῦ πλοίου καταλιπόντες: Matthew 4:22. γεγένηντο, pluperfect: “they had become”, “they belonged”.
]

// 11
#passage(new-paragraph: true)[
  Μιᾶς ταύτης ἁγίας καὶ ὑψηλῆς ἐπιθυμίας, πᾶσαν ἠλλάξαντο τὴν ἀπόλαυσιν τῶν γεηρῶν· καὶ οὐ τῆς κατὰ τὸ σῶμα φυσικῆς σχέσεως μόνον μεγαλοφυΐᾳ φρονήματος ὑπερανέβησαν, τῷ γράμματι δὲ τοῦ νόμου καὶ ταῖς Μωσαϊκαῖς παραδόσεσι πλέον ἢ ἔδει κρατούμενοι, πρὸς τὸ πνεῦμα νωθέστερον ἐχώρουν· οὐδὲ συντόνως μὲν καὶ πιστῶς προσίεσαν τῷ πνεύματι, τοῦ καινοῦ δὲ ὑπερεφρόνουν νομοθέτου· ἢ ἐτίμων μὲν, ἴσα δὲ Μωσέως, ἢ τινος ἄλλου τῶν προφητῶν·
][
  / ἀλλάσσομαι _+ acc. + gen._: give (one thing) in exchange for (another)
  / ἀπόλαυσις _-εως, ἡ_: enjoyment
  / γεηρός _-ά, -όν_: earthly
  / σχέσις _-εως, ἡ_: tie, relationship
  / μεγαλοφυΐα _-ας, ἡ_: greatness of mind
  / φρόνημα _-ατος, τό_: spirit, mind
  / ὑπεραναβαίνω _+ gen._: rise above
  / Μωσαϊκός _-ή, -όν_: of Moses
  / παράδοσις _-εως, ἡ_: tradition
  / νωθής _-ές_: sluggish
  / σύντονος _-ον_: intense; συντόνως: eagerly
  / πρόσειμι _impf. 3 pl. προσίεσαν_: go to, approach
  / ὑπερφρονέω _+ gen._: look down on
  / νομοθέτης _-ου, ὁ_: lawgiver
  / ἴσα _+ gen._: on a level with
  / Μωσῆς _-έως, ὁ_: Moses
][
  - Μιᾶς … ἐπιθυμίας: genitive of price, “for this one desire”.
  - The negative οὐ runs through the whole sentence: they not only rose above bodily ties, they also did not let the letter of the Law slow them, did not follow the Spirit while despising the new lawgiver, did not honour Christ only as much as Moses.
]

// 12
#passage()[
  πάντων δὲ τῶν ἐξ αἰῶνος ἁγίων Θεὸν καὶ Κύριον καὶ Υἱὸν Θεοῦ ζῶντος, καὶ τὸν προκατηγγελμένον προφήτην ταῖς Γραφαῖς, καὶ Χριστὸν εἶναι τὸν ἐρχόμενον πεπιστευκότες τὸν Ἰησοῦν, οὕτως αὐτῷ θερμότητι πίστεως ἐπηκολούθουν, οὐ τῷ ὁρωμένῳ προσκόπτοντες, ἀλλὰ τῷ νοουμένῳ κατευθυνόμενοι τοῦ Πνεύματος. Οὐ γὰρ λίθος αὐτοῖς προσκόμματος, ὥσπερ τοῖς τὸν νοῦν σκολιοῖς, οὐδὲ πέτρα τέθειται σκανδάλου, ἀλλὰ λίθος ἐκλεκτὸς, ἀκρογωνιαῖος, ἔντιμος, τοῖς θεμελίοις ὑποβεβλημένος Σιών.
][
  / ἐξ αἰῶνος: from all eternity
  / προκαταγγέλλω: announce beforehand
  / ὁ ἐρχόμενος: he who is to come (Matthew 11:3)
  / θερμότης _-ητος, ἡ_: warmth, fervour
  / ἐπακολουθέω _+ dat._: follow
  / προσκόπτω _+ dat._: stumble at
  / κατευθύνω: guide; pass. be guided
  / πρόσκομμα _-ατος, τό_: stumbling
  / σκολιός _-ά, -όν_: crooked
  / σκάνδαλον _-ου, τό_: snare, stumbling block
  / ἐκλεκτός _-ή, -όν_: chosen
  / ἀκρογωνιαῖος _-α, -ον_: at the corner; corner-stone
  / ἔντιμος _-ον_: precious
  / θεμέλιον _-ου, τό_: foundation
  / ὑποβάλλω _pf. pass. ὑποβέβλημαι_: lay underneath
][
  - πάντων δὲ τῶν ἐξ αἰῶνος ἁγίων Θεὸν καὶ Κύριον: “God and Lord of all the saints from eternity”.
  - τὸν προκατηγγελμένον προφήτην: Deuteronomy 18:15. Υἱὸν Θεοῦ ζῶντος: Matthew 16:16.
  - τῷ ὁρωμένῳ … τῷ νοουμένῳ: what was seen, a man, and what was understood, God.
  - λίθος προσκόμματος … πέτρα σκανδάλου: 1 Peter 2:8. λίθος ἐκλεκτὸς ἀκρογωνιαῖος ἔντιμος: Isaiah 28:16.
]

// 13
#passage(new-paragraph: true)[
  Τοῦτον τὸν λίθον Ἰάκωβος καὶ Ἰωάννης, τὴν τῶν ἐν τῷ πνεύματι σκάψαντες διάνοιαν καὶ τὴν καρδίαν #fol[89] βαθύναντες, καὶ τὸν νοῦν μεταλλεύσαντες καὶ εὑρηκότες, καὶ ἐν αὐτῷ τῆς αὐτῶν πίστεως τὰ θεμέλια καταπηξάμενοι, κραταιοί τινες καὶ ἀνένδοτοι πρός τε τοὺς νοουμένους ὁμοίως καὶ τοὺς ὁρωμένους γεγένηντο πειρασμούς·
][
  / σκάπτω: dig
  / διάνοια _-ας, ἡ_: thought; meaning
  / βαθύνω: deepen, dig deep
  / μεταλλεύω: mine
  / καταπήγνυμι: drive in, fix firmly
  / κραταιός _-ά, -όν_: strong
  / ἀνένδοτος _-ον_: unyielding
  / πειρασμός _-οῦ, ὁ_: temptation, trial
][
  - The image comes from Luke 6:48, the man who dug deep, ἔσκαψεν καὶ ἐβάθυνεν, and laid his foundation on rock.
  - τὴν τῶν ἐν τῷ πνεύματι … διάνοιαν: “the meaning of what is spiritual”.
  - πρός τε τοὺς νοουμένους … καὶ τοὺς ὁρωμένους … πειρασμούς: against trials of the mind and of the senses.
]

// 14
#passage()[
  ὅθεν τῆς κορυφαίας ἅμα τῷ μεγάλῳ Πέτρῳ καὶ ἀκροτάτης παρ’ αὐτῷ καταξιοῦνται τιμῆς, καὶ τὴν ἀπὸ τοῦ θεαρχικοῦ σώματος ἐπὶ τοῦ ὄρους ἀστράψασαν, ὡς πιστοτάτοις παραδεικνύει μορφήν. Τούτοις καὶ τὴν κατὰ τὸ πάθος τῆς ἀνθρωπίνης ἐν αὐτῷ φύσεως ἀγωνίαν καὶ ἀδημονίαν, ὡς οἰκειοτάτοις ἀνατίθησιν· καὶ μετὰ τὸ δεῖπνον εὐθὺς, συλλήπτορας αὐτοὺς παρειλήφει τῆς προσευχῆς· εἰ καὶ τὸ πολὺ τῆς λύπης ἀπέκναιε, καὶ ὕπνῳ τούτοις κατενάρκα τὸν λογισμόν.
][
  / ἀκρότατος _-η, -ον_: highest
  / ἀστράπτω: flash, shine
  / μορφή _-ῆς, ἡ_: form
  / παραδείκνυμι: show
  / ἀγωνία _-ας, ἡ_: anguish
  / ἀδημονία _-ας, ἡ_: distress
  / ἀνατίθημι: entrust, confide
  / συλλήπτωρ _-ορος, ὁ_: helper, partner
  / παραλαμβάνω _plpf. παρειλήφει_: take along
  / ἀποκναίω: wear out
  / καταναρκάω: numb
  / λογισμός _-οῦ, ὁ_: reason, mind
][
  - The subject of παραδείκνυσι and ἀνατίθησι is Christ. The Transfiguration: Matthew 17:1–2. Gethsemane: Matthew 26:37–43.
  - εἰ καὶ τὸ πολὺ τῆς λύπης ἀπέκναιε …: “even if the weight of grief wore them out and numbed their minds with sleep”.
]

// 15
#passage(new-paragraph: true)[
  Καὶ κατὰ πᾶσαν δὲ τῶν δύο τούτων τοῦ Θεοῦ παίδων τὴν μετὰ τοῦ Κυρίου τὴν συναναστροφὴν, καὶ τοῦ ζήλου τὴν θερμότητα, καὶ τῆς πίστεως τὴν δοκιμότητα, καὶ τῆς ἀγάπης τὴν τελειότητα· ναὶ δὴ καὶ κατὰ τὴν τοῦ Πνεύματος ἄνωθεν ἐπέλευσιν καὶ τὸν τῶν γλωσσῶν μερισμὸν καὶ τὴν διανομὴν τῶν δωρεῶν, οὐδὲν ἕτερον ἡγοῦμαι τοῦ ἑτέρου διενεγκεῖν. Ὅθεν εἷς ἀμφοτέρων καὶ κοινὸς ἄχρι τούτων αὐτοῖς ὁ αἶνος, μιᾷ Χριστοῦ μεμορφωμένοις μορφῇ, καὶ ἑνὶ τῷ αὐτῷ Πνεύματι, τὸν ἴσον τρόπον κατηρτισμένοις καὶ χαρακτηριζομένοις. Ἐπεὶ δὲ ἴδιος ἑκατέρῳ τῆς μεταστάσεως ὅ τε χρόνος ὑπάρχει καὶ ὁ τρόπος, ἰδίᾳ λοιπὸν καὶ τὸν λόγον τῶν ἐγκωμίων ἀποδῶμεν.
][
  / παῖς _παιδός, ὁ_: child; servant
  / συναναστροφή _-ῆς, ἡ_: living together
  / ζῆλος _-ου, ὁ_: zeal
  / δοκιμότης _-ητος, ἡ_: proven worth
  / τελειότης _-ητος, ἡ_: perfection
  / ναὶ δή: yes, and indeed
  / ἐπέλευσις _-εως, ἡ_: coming, descent
  / μερισμός _-οῦ, ὁ_: dividing
  / διανομή _-ῆς, ἡ_: distribution
  / δωρεά _-ᾶς, ἡ_: gift
  / μορφόω: form, shape
  / καταρτίζω _pf. pass. κατήρτισμαι_: make complete
  / χαρακτηρίζω: stamp, mark
  / μετάστασις _-εως, ἡ_: departure from life
  / ἐγκώμιον _-ου, τό_: speech of praise
][
  - τὸν τῶν γλωσσῶν μερισμόν: the divided tongues of fire at Pentecost, Acts 2:3.
  - οὐδὲν ἕτερον ἡγοῦμαι τοῦ ἑτέρου διενεγκεῖν: “I think the one did not differ from the other in anything”.
  - ἰδίᾳ … ἀποδῶμεν: “let us give each his praise separately”.
]

// 16
#passage(new-paragraph: true)[
  Τῷ μὲν οὖν Εὐαγγελιστῇ πρότερον ἀφωσίωται κατὰ δύναμιν ἡ αἴνεσις· καὶ πνευματικῶς αὐτοῦ τῆς μεγάλης κατατρυφῶντες ἀρετῆς, καθὼς οἷοί τε ἦμεν, ἀπετίσαμεν μετρίως τὴν ὀφειλήν. Νῦν δέ μοι, ὦ ἄριστε καὶ δοκιμώτατε Χριστοῦ μαθητὰ, δεῦρο καὶ σὺ σήμερον, Ἰάκωβε, ὁ τῶν ὑψηλῶν τοῦ Θεοῦ Λόγου θεατὴς καὶ ποιητὴς ἔργων· καὶ τῶν ἀποῤῥήτων μύστης καὶ μυσταγωγὸς λόγων.
][
  / ἀφοσιόω: discharge a sacred duty; pf. pass. ἀφωσίωται: has been paid as due
  / αἴνεσις _-εως, ἡ_: praise
  / πνευματικῶς: spiritually
  / οἷός τε εἰμί: be able
  / ἀποτίνω _aor. ἀπέτισα_: pay back
  / μετρίως: in moderate measure
  / ὀφειλή _-ῆς, ἡ_: debt
  / δοκιμώτατος _-η, -ον_: most approved
  / δεῦρο: come!
  / θεατής _-οῦ, ὁ_: one who sees, witness
  / ποιητής _-οῦ, ὁ_: doer
  / ἀπόρρητος _-ον_: not to be spoken, secret
  / μύστης _-ου, ὁ_: initiate
  / μυσταγωγός _-οῦ, ὁ_: one who initiates others
][
  - δεῦρο καὶ σὺ σήμερον: Nicetas calls James to come and inspire his speech, as a poet calls on the Muse.
  - θεατὴς καὶ ποιητὴς ἔργων … μύστης καὶ μυσταγωγὸς λόγων: such balanced pairs are typical of the style.
]

// 17
#passage()[
  Ἡ κινύρα τοῦ Πνεύματος, ἡ ἡδύφωνος καὶ καλλίφωνος· ἡ εὐμελῆ καὶ εὐάρμοστον τοῖς εὐθέσι τὸν νοῦν, τὴν τῆς θεολογίας ἀνακρουομένη φωνήν· ἡ μεγάλη τοῦ Θεοῦ Λόγου βροντὴ, ἡ ὑψηγόρως, ἡ μεγαληγόρως τὴν ἀνάστασιν τοῦ Ἰησοῦ, ταῖς Ἰουδαϊκαῖς διανοίαις ἐνηχήσασα, καὶ τὴν σκληρότητα τῆς αὐτῶν καρδίας καταθραύσασα· τὴν ἔρημον δὲ τέως ἐκκλησίαν συσσείσασα τῶν ἐθνῶν, καὶ ἠρέμα πρὸς αἴσθησιν τοῦ κηρυττομένου Λόγου προσάγουσα, καὶ τῇ ἀποβολῇ τῆς ἀγνώμονος Συναγωγῆς τὴν εὐγνώμονα μνηστευομένη Χριστῷ.
][
  / κινύρα _-ας, ἡ_: lyre (the Hebrew kinnor)
  / ἡδύφωνος _-ον_: sweet-voiced
  / καλλίφωνος _-ον_: fair-voiced
  / εὐμελής _-ές_: melodious
  / εὐάρμοστος _-ον_: well-tuned
  / ἀνακρούομαι: strike up (a tune)
  / ὑψηγόρως: in lofty words
  / μεγαληγόρως: grandly, boldly
  / ἐνηχέω _+ dat._: sound in
  / σκληρότης _-ητος, ἡ_: hardness
  / καταθραύω: shatter
  / τέως: until then
  / συσσείω: shake, stir up
  / ἠρέμα: gently
  / αἴσθησις _-εως, ἡ_: perception
  / ἀποβολή _-ῆς, ἡ_: rejection
  / ἀγνώμων _-ον_: unfeeling, ungrateful
  / εὐγνώμων _-ον_: kindly, grateful
  / μνηστεύομαι: betroth
][
  - ἡ εὐμελῆ … τὴν τῆς θεολογίας ἀνακρουομένη φωνήν: “who strikes up the melodious voice of theology, well tuned for upright minds”.
  - τὴν ἔρημον … ἐκκλησίαν … τῶν ἐθνῶν: the Church of the gentiles, “desolate” until then (Isaiah 54:1, Galatians 4:27).
  - τῇ ἀποβολῇ … Συναγωγῆς τὴν εὐγνώμονα μνηστευομένη Χριστῷ: “betrothing the grateful bride (the Church) to Christ, while the ungrateful Synagogue was rejected”.
]

// 18
#passage(new-paragraph: true)[
  Δεῦρό μοι, μακαριώτατε Ἰάκωβε, ὁ τῷ ἀπλάστῳ τοῦ ἤθους καὶ ἀγαθοειδεῖ καὶ μονοτρόπῳ, τῷ ἑνὶ καὶ ἀγαθῷ μόνῳ τὴν φύσιν ἀγαπηθεὶς, καὶ τῶν πατρικῶν εὐλογιῶν κληρονόμος ἀποδειχθεὶς, καὶ ταύτῃ τὸν πρὸ γεννήσεως μεμισημένον Ἡσαῦ ἐπτερνικὼς καὶ παρευδοκιμηκὼς, ὡς τῶν πρωτοτοκίων τῆς κατὰ πνεῦμα γεννήσεως ἠξιωμένος. Ὁ τῷ ἀληθινῷ Ἰσαὰκ, τὴν ἀληθῶς φίλην αὐτῷ τῆς πίστεως προεισενεγκάμενος τροφὴν, καὶ διὰ τοῦτο κατέναντι τοῦ πατρὸς εὐηρεστηκὼς, καὶ διὰ τοῦτο τελέως εὐλογηθείς· καὶ #fol[92] ἀντὶ σίτου καὶ οἴνου, τῷ σώματι καὶ αἵματι τοῦ Μονογενοῦς στηριχθείς· καὶ κύριος καὶ κριτὴς τῶν ὁμογενῶν ὑπ’ αὐτοῦ καταστάς.
][
  / ἄπλαστος _-ον_: natural, unaffected
  / ἀγαθοειδής _-ές_: of good nature
  / μονότροπος _-ον_: of one kind; single-minded
  / εὐλογία _-ας, ἡ_: blessing
  / κληρονόμος _-ου, ὁ_: heir
  / ἀποδείκνυμι: show; appoint
  / ταύτῃ: in this way
  / μισέω: hate
  / πτερνίζω _pf. ἐπτέρνικα_: trip by the heel, supplant
  / παρευδοκιμέω: surpass in good repute
  / πρωτοτόκια _-ων, τά_: birthright
  / προεισφέρω: bring in first
  / κατέναντι _+ gen._: before, in the sight of
  / εὐαρεστέω: please
  / στηρίζω: strengthen, sustain
  / κριτής _-οῦ, ὁ_: judge
  / ὁμογενής _-ές_: of the same race; οἱ ὁμογενεῖς: one’s own people
  / καθίσταμαι _aor. κατέστην_: be appointed
][
  - The paragraph plays on James’s namesake, the patriarch Jacob. Jacob was ἄπλαστος (Genesis 25:27 in the Septuagint), loved by God before his birth while Esau was hated (Malachi 1:2, Romans 9:11–13), supplanted Esau (Genesis 27:36), brought Isaac the food he loved (Genesis 27:4) and was blessed with corn and wine (Genesis 27:28). The apostle is fed instead with the body and blood of Christ.
  - τῷ ἑνὶ καὶ ἀγαθῷ μόνῳ τὴν φύσιν: God, who alone is good by nature (Mark 10:18).
  - κριτὴς τῶν ὁμογενῶν: judge of the twelve tribes, Matthew 19:28.
]

// 19
#passage(new-paragraph: true)[
  Δεῦρό μοι, πρόσαγε τὸ θεηγόρον στόμα, ὑψηγόρον φθέγμα, καὶ θεόφθογγον ἐνιεὶς λαλιὰν, ἔμπνευσον ῥῆμα πιστὸν καὶ ἀληθινὸν, ῥῆμα τῆς ὑμετέρας ἀποστολῆς, εἴτ’ οὖν ἀθλήσεως ἄξιον· οὐ γάρ μοι θέμις ἐγχειρεῖν τοῖς ὑπὲρ ἐμέ· _Βροτὸς_ \[Sixt. Ἄνθρωπος\] γὰρ _ἄλλως νήχεται λόγοις_, κατὰ τὴν Γραφήν· _πνοὴ δὲ_, φησὶν, _παντοκράτορος ἡ διδάσκουσά με_.
][
  / προσάγω: bring near
  / θεηγόρος _-ον_: speaking of God
  / ὑψηγόρος _-ον_: speaking loftily
  / φθέγμα _-ατος, τό_: voice
  / θεόφθογγος _-ον_: with God’s voice
  / ἐνίημι: put in, inspire
  / λαλιά _-ᾶς, ἡ_: speech
  / ἐμπνέω: breathe into, inspire
  / ἀποστολή _-ῆς, ἡ_: mission, apostleship
  / ἄθλησις _-εως, ἡ_: contest; martyrdom
  / εἴτ’ οὖν: or rather
  / θέμις: right, allowed
  / ἐγχειρέω _+ dat._: attempt
  / βροτός _-οῦ, ὁ_: mortal
  / ἄλλως: in vain
  / νήχομαι: swim; flounder
  / πνοή _-ῆς, ἡ_: breath
  / παντοκράτωρ _-ορος, ὁ_: the Almighty
][
  - Βροτὸς … ἄλλως νήχεται λόγοις: Job 11:12 in the Septuagint, “mortal man flounders in vain with words”. In brackets Migne gives Ἄνθρωπος, the reading of the Sixtine edition of the Septuagint.
  - πνοὴ δὲ … παντοκράτορός ἐστιν ἡ διδάσκουσα: Job 32:8.
]

// 20
#passage()[
  Ἄρτι γὰρ τοῦ θεαρχικωτάτου Λόγου, ὥσπερ ἀεὶ τῇ θεότητι, οὕτω καὶ κατὰ τὴν νοερὰν αὐτοῦ ψυχὴν καὶ ὁμόθεον, τὸ πάντα πληροῦν ἐπειγομένου· καὶ τὰ ὑποχθόνια μὲν κατὰ τὴν ἐκεῖσε διὰ τοῦ σταυροῦ κάθοδον αὐτοῦ τε πληροῦντος, καὶ πρὸς ἑαυτὸν ἀνακεφαλαιοῦντος· τὰ ἐπουράνια δὲ αὖθις, διὰ τῆς ἐπὶ τοὺς οὐρανοὺς ὑψώσεως, τῆς οἰκείας ἐμπιπλῶντος δόξης, τοῦ συμφυοῦς δὲ Πνεύματος ἄνωθεν, ὥσπερ βιαίας πνοῆς ἐπὶ τοὺς μαθητὰς ἰόντος, καὶ πᾶσαν αὐτοῖς αἴσθησιν, πᾶν τε μέλος τοῦ σώματος καὶ πᾶσαν κίνησιν, καὶ πᾶσαν ἐνέργειαν κατορθοῦντος πρὸς εὐσέβειαν·
][
  / ἄρτι: just now
  / θεότης _-ητος, ἡ_: divinity
  / νοερός _-ά, -όν_: of the mind, spiritual
  / ὁμόθεος _-ον_: one with God
  / ἐπείγομαι: hasten
  / ὑποχθόνιος _-ον_: under the earth; τὰ ὑποχθόνια: the underworld
  / κάθοδος _-ου, ἡ_: descent
  / ἀνακεφαλαιόω: sum up, gather up
  / ἐπουράνιος _-ον_: heavenly
  / ὕψωσις _-εως, ἡ_: lifting up, exaltation
  / ἐμπιπλάω _+ gen._: fill with
  / συμφυής _-ές_: of the same nature
  / βίαιος _-α, -ον_: violent
  / κίνησις _-εως, ἡ_: movement
  / ἐνέργεια _-ας, ἡ_: activity
  / κατορθόω: set straight, direct
  / εὐσέβεια _-ας, ἡ_: piety
][
  - The sentence runs on to κατεδράξαντο. It opens with two genitive absolutes, τοῦ … Λόγου … ἐπειγομένου and τοῦ … Πνεύματος … ἰόντος.
  - τὸ πάντα πληροῦν: Ephesians 4:10. ἀνακεφαλαιοῦντος: Ephesians 1:10. ὥσπερ βιαίας πνοῆς: Acts 2:2.
]

// 21
#passage()[
  ἡνίκα τούτοις ὅρασις μὲν ταῖς πυρίναις γλώσσαις λαμπρυνομένη κατηστράπτετο· ἀκοὴ δὲ τῷ ῥοιζήματι τῆς θείας ἠχῆς καθηγιάζετο· καὶ ὄσφρησις μὲν, ταῖς μυστικαῖς ἀκτῖσι τῆς χάριτος, οἷα μυριπνόοις ἀνέθαλλε εὐωδεστάτοις ὀσμαῖς· γλῶσσαι δὲ τούτοις ὑπερφυῶς θεοφορούμεναι καὶ κρείττονος ἐμφορούμεναι θεολογίας, οὕτω πρὸς πᾶσαν ἐθνῶν διάλεκτον μεθηρμόζοντο τῷ πνεύματι, ὥστε καὶ μέθην τοῖς ἀμύστοις αὐτῶν καταγινώσκεσθαι· δι’ ἁφῆς δὲ πάσης, καὶ πάσης λογικῆς δυνάμεως καὶ νοερᾶς ἡ θεία καταδεδωκυῖα χάρις, καὶ ὅλους δι’ ὅλου τούτους ἀκραιφνῶς πληροῦσα· καὶ ἔξω μὲν ἑαυτῶν, ἔξω δὲ τοῦ κόσμου καθιστῶσα παντός· (Ὢ μακαρίας ἐκστάσεως καὶ ζηλωτῆς! ὢ τῆς ἐπαινετῆς ἐκείνης ἀλλοιώσεως, ἐντὸς καθίστη Θεοῦ!)
][
  / ἡνίκα: when
  / ὅρασις _-εως, ἡ_: sight
  / πύρινος _-η, -ον_: fiery
  / λαμπρύνω: make bright
  / καταστράπτω: flash upon; pass. be lit up
  / ἀκοή _-ῆς, ἡ_: hearing
  / ῥοίζημα _-ατος, τό_: rushing noise
  / ἠχή _-ῆς, ἡ_: sound
  / καθαγιάζω: hallow
  / ὄσφρησις _-εως, ἡ_: sense of smell
  / μυρίπνοος _-ον_: breathing perfume
  / ἀναθάλλω: sprout again, revive
  / εὐώδης _-ες_: fragrant
  / ὑπερφυῶς: wonderfully
  / θεοφορέομαι: be possessed by God, be inspired
  / ἐμφορέομαι _+ gen._: be filled with
  / διάλεκτος _-ου, ἡ_: language
  / μεθαρμόζω: adapt; pass. be tuned to
  / μέθη _-ης, ἡ_: drunkenness
  / ἄμυστος _-ον_: uninitiated
  / καταγινώσκω: accuse; pass. be accused of
  / ἁφή _-ῆς, ἡ_: touch
  / καταδίδωμι _pf. part. καταδεδωκώς_: give; intr., of a channel, open into
  / ἀκραιφνῶς: purely, wholly
  / ἔκστασις _-εως, ἡ_: being outside oneself, ecstasy
  / ζηλωτός _-ή, -όν_: enviable
  / ἐπαινετός _-ή, -όν_: praiseworthy
  / ἀλλοίωσις _-εως, ἡ_: change
][
  - The five senses in turn: sight, hearing, smell, tongues (taste), touch.
  - μέθην … καταγινώσκεσθαι: they were thought drunk, Acts 2:13.
  - καταδεδωκυῖα is printed so, but fits badly. Migne’s Latin translates _pervadens_, “pervading”, which fits καταδεδυκυῖα, “having gone down into” (from καταδύω); perhaps that is the right reading.
]

// 22
#passage()[
  ἡνίκα τῶν ὑπὸ Χριστοῦ πρῶτον πρὸς αὐτοὺς εἰρημένων καὶ ἀμυδρῶς ἀκουομένων, ἔλεγχος ἦν τὰ παρόντα σαφής· καὶ ὧν ἀμαυροῖς ἴχνεσι πίστεως ἐν λογισμοῖς ἐνετύπουν τὴν σκιαγραφίαν, τούτων ἐκεῖ τότε φανήν τε καὶ εὔδηλον καταθεασάμενοι τὴν πλήρωσιν, καὶ τῶν λογισμῶν τὴν διάκρισιν ἀποβαλόντες καὶ τὴν διψυχίαν ἀφέντες, καὶ τὸν φόβον ἀποσκευασάμενοι, καὶ πᾶσαν δειλίαν καὶ πᾶν πάθος ἀποκαθηράμενοι τῆς ψυχῆς, τῆς οὐρανίας λοιπὸν ἦσαν ἐν συναισθήσει ζωῆς· ὅτε δὴ λαμπρὸν ὄντι μάλιστα τὸν ἀῤῥαβῶνα δεξάμενοι τῆς τελειότητος, ἀξιολογωτάτης ἐντεῦθεν ἐλπίδος καὶ θεοτελεστάτης κατεδράξαντο.
][
  / ἀμυδρῶς: dimly
  / ἔλεγχος _-ου, ὁ_: proof
  / ἀμαυρός _-ά, -όν_: faint
  / ἴχνος _-ους, τό_: trace
  / ἐντυπόω: imprint
  / σκιαγραφία _-ας, ἡ_: outline, sketch
  / φανός _-ή, -όν_: bright, clear
  / εὔδηλος _-ον_: quite clear
  / καταθεάομαι: behold
  / πλήρωσις _-εως, ἡ_: fulfilment
  / διάκρισις _-εως, ἡ_: doubting
  / διψυχία _-ας, ἡ_: double-mindedness
  / ἀποσκευάζομαι: get rid of
  / δειλία _-ας, ἡ_: cowardice
  / ἀποκαθαίρω: cleanse away
  / συναίσθησις _-εως, ἡ_: awareness
  / ὄντι: truly (τῷ ὄντι)
  / ἀρραβών _-ῶνος, ὁ_: pledge, first instalment
  / ἀξιόλογος _-ον_: notable
  / θεοτελής _-ές_: perfected by God
  / καταδράσσομαι _+ gen._: lay hold of
][
  - ἔλεγχος ἦν τὰ παρόντα σαφής: “what they now saw was a clear proof of what Christ had told them before”.
  - τὸν ἀρραβῶνα: the Spirit as pledge, 2 Corinthians 1:22 and 5:5.
]

// 23
#passage(new-paragraph: true)[
  Τότε δὴ, τότε ζῆλος μὲν πάλιν οὐχ ἧττον τοῦ πρώτου, τὸν ἀπαίδευτον εἰλήφει λαόν· πῦρ δὲ τοὺς ὑπεναντίους κατεσθίον, εἰς ἀντίπαλον καὶ θεομάχον μοῖραν, κατὰ τῆς ἀποστολικῆς ἤτοι θεαρχικῆς ἐξῆπτε πίστεως καὶ βουλῆς.
][
  / ἧττον: less
  / ἀπαίδευτος _-ον_: uneducated, boorish
  / λαμβάνω _plpf. εἰλήφει_: take, seize
  / ὑπεναντίος _-α, -ον_: opposed; οἱ ὑπεναντίοι: adversaries
  / κατεσθίω: devour
  / ἀντίπαλος _-ον_: hostile
  / θεομάχος _-ον_: fighting against God
  / μοῖρα _-ας, ἡ_: part; party
  / ἤτοι: or rather
  / ἐξάπτω: kindle, stir up
  / βουλή _-ῆς, ἡ_: plan, counsel
][
  - ζῆλος … τὸν ἀπαίδευτον εἰλήφει λαόν· πῦρ δὲ τοὺς ὑπεναντίους κατεσθίον: Isaiah 26:11.
  - οὐχ ἧττον τοῦ πρώτου: “no less than the first time”, when Jesus was killed.
]

// 24
#passage()[
  Ὥσπερ δὲ τὴν ἀρχὴν ὁ δυσμενὴς καθαιρουμένην αὐτοῦ τὴν τυραννίδα διὰ τῆς ἐπιφανείας αἰσθόμενος τοῦ Ἰησοῦ, Ἰούδαν μὲν ἤγειρεν εἰς προδοσίαν· πάντα δὲ τὸν ἀσύνθετον ὀχλαγωγήσας δῆμον, εἰς ἐπισύστασιν ἐξέμηνεν· ἀρχιερεῖς τε #fol[93] καὶ γραμματεῖς πάντας ἐξῆπτε πρὸς θεοκτονίαν· καὶ ὁ Πιλάτος τὸν ἀθῶον ἐξεδίδου, καὶ οἱ στρατιῶται κατέπαιζον· καὶ ὁ σταυρὸς ὕψωτο, καὶ ὁ δίκαιος τοῖς ἀνόμοις συνεσταύρωτο· κἀντεῦθεν ἐδόκει μὲν τὸ χρῆμα κατὰ νοῦν τοῖς ἀσεβέσι χωρεῖν, καὶ τεθνάναι τὸν Ἰησοῦν, καὶ τὴν αὐτοῦ καταπαύσασθαι διδαχὴν, καὶ διεσκορπίσθαι τοὺς μαθητάς· ἐλάνθανον δὲ διὰ τῆς αὐτῶν κακουργίας, δόξαν μὲν ὁδοποιοῦντες Χριστῷ· αἰσχύνην δὲ καὶ ὄλεθρον αἰώνιον ἑαυτοῖς περιποιούμενοι.
][
  / τὴν ἀρχήν: at first
  / δυσμενής _-οῦς, ὁ_: the enemy, the devil
  / καθαιρέω: pull down, destroy
  / τυραννίς _-ίδος, ἡ_: tyranny
  / ἐπιφάνεια _-ας, ἡ_: appearance, coming
  / προδοσία _-ας, ἡ_: betrayal
  / ἀσύνθετος _-ον_: faithless; unruly
  / ὀχλαγωγέω: stir up a crowd
  / ἐπισύστασις _-εως, ἡ_: uprising
  / ἐκμαίνω: drive mad
  / θεοκτονία _-ας, ἡ_: the killing of God
  / ἀθῷος _-ον_: innocent
  / ἐκδίδωμι: hand over
  / καταπαίζω: mock
  / ὑψόω _plpf. pass. ὕψωτο_: raise
  / συσταυρόω: crucify with
  / κατὰ νοῦν: as one wishes
  / καταπαύομαι: come to an end
  / διασκορπίζω: scatter
  / κακουργία _-ας, ἡ_: wickedness
  / ὁδοποιέω: make a way, prepare
  / περιποιέομαι: get for oneself
][
  - The comparison is taken up in the next paragraph: Ὥσπερ οὖν πρὸ τοῦ Πνεύματος ταῦτα, οὕτω καὶ μετὰ τὸ Πνεῦμα.
  - ὁ δίκαιος τοῖς ἀνόμοις συνεσταύρωτο: compare Isaiah 53:12.
  - ἐλάνθανον … ὁδοποιοῦντες: “they did not notice that they were preparing the way for Christ’s glory”.
]

// 25
#passage(new-paragraph: true)[
  Ὥσπερ οὖν πρὸ τοῦ Πνεύματος ταῦτα, οὕτω καὶ μετὰ τὸ Πνεῦμα, ἐπειδὴ τὸ ἔργον Ἰησοῦ πάλιν ἐν τοῖς ἀποστόλοις διὰ τοῦ Πνεύματος ἀνενεοῦτο, καὶ ὁ τῆς χάριτος λόγος ἐπαῤῥησιάζετο, καὶ τὸ μέγα θαῦμα τῆς ἀναστάσεως μεγαλοπρεπῶς ἀνεκηρύττετο.
][
  / ἀνανεόω: renew
  / παρρησιάζομαι: speak freely; pass. be proclaimed openly
  / ἀνακηρύττω: proclaim aloud
][
  - ταῦτα: supply ἐγένετο. The clauses with ἐπειδή give the occasion; the main verb, ἐκμαίνεται, comes two passages further on.
]

// 26
#passage()[
  Οἱ πρὸ μικροῦ δὲ φυγάδες καὶ δεδιότες καὶ τρέμοντες, σὺν μεγάλῃ παῤῥησιαζόμενοι δυνάμει τὸ μαρτύριον ἀπεδίδουν τῷ Θεῷ· καὶ ὁ ἐπὶ τῇ Ὡραίᾳ τοῦ ἱεροῦ πύλῃ καθήμενος ἀνώρθωτο χωλὸς, καὶ ἐκ νεκρῶν ἀνίστατο Ταβυθὰ, καὶ πᾶσα νόσος καὶ πᾶσα μαλακία οὐ προσευχῇ μόνον, καὶ χειρὸς ὁσίας ἁφῇ, ἀλλὰ καὶ τῇ σκιᾷ μόνῃ τῶν μαθητῶν ἐθεραπεύετο· καὶ πάντα συνόλως φάναι τὰ ἔργα τοῦ Χριστοῦ, καὶ μείζονα ὧν ἐκεῖνος πεποίηκεν, ὡς ἡ ἐπαγγελία, τῷ ὀνόματι τοῦ διδασκάλου κατειργάζοντο.
][
  / πρὸ μικροῦ: a little before
  / φυγάς _-άδος, ὁ_: fugitive
  / δέδια _pf. part. δεδιώς_: fear
  / τρέμω: tremble
  / μαρτύριον _-ου, τό_: testimony
  / Ὡραία πύλη: the Beautiful Gate of the Temple
  / ἀνορθόω _plpf. pass. ἀνώρθωτο_: set upright
  / χωλός _-ή, -όν_: lame
  / Ταβυθά: Tabitha
  / μαλακία _-ας, ἡ_: weakness, illness
  / ὅσιος _-α, -ον_: holy
  / σκιά _-ᾶς, ἡ_: shadow
  / συνόλως φάναι: in short
  / ἐπαγγελία _-ας, ἡ_: promise
  / κατεργάζομαι: accomplish
][
  - Acts 4:33 (with great power they gave their testimony), 3:2–8 (the lame man at the Beautiful Gate), 9:36–41 (Tabitha), 5:15 (Peter’s shadow).
  - μείζονα ὧν ἐκεῖνος πεποίηκεν, ὡς ἡ ἐπαγγελία: John 14:12.
]

// 27
#passage()[
  Ἐπειδὴ οὖν ταῦτα τοῦτον ὡρᾶτο γινόμενα τὸν τρόπον, ἐκμαίνεται μὲν αὖθις ὁ τῶν φόνων πατήρ· ἐκμαίνεται δὲ καὶ πᾶσα ἡ ὑπ’ ἐκείνῳ στρατηγουμένη Συναγωγή· καὶ ἡ μάχαιρα στιλβοῦται, καὶ τείνεται τὸ τόξον, καὶ ῥομφαία καὶ πόλεμος ἐῤῥιπίζετο κατὰ τῆς Ἐκκλησίας.
][
  / ἐκμαίνομαι: rage
  / φόνος _-ου, ὁ_: murder
  / στρατηγέω: lead as general
  / μάχαιρα _-ας, ἡ_: sword
  / στιλβόω: polish, make gleam
  / τείνω: stretch; τείνειν τόξον: bend a bow
  / τόξον _-ου, τό_: bow
  / ῥομφαία _-ας, ἡ_: sword
  / ῥιπίζω: fan into flame, stir up
][
  - ὁ τῶν φόνων πατήρ: the devil, “a murderer from the beginning” (John 8:44).
  - The sword and bow: Psalms 7:13 and 36:14.
]

// 28
#passage(new-paragraph: true)[
  Πρῶτον μὲν οὖν, παραγγελίαις, ἀπειλαῖς, φυλακαῖς, πληγαῖς, τοὺς ἱεροὺς τοῦ Λόγου θεολόγους οἰομένη φοβεῖν, ἀναστέλλειν αὐτῶν (ὢ τῆς ἀσεβείας! ὢ τῆς σκαιότητος!) ἐπειρᾶτο τὴν θεολογίαν. Ἐπεὶ δὲ τούτοις εἰς μάτην ᾐσθάνετο πονοῦσα· οὐ γὰρ μανίαις ἀφρόνων τὸ Θεῖον περιτρέπεται· οὐδὲ οἱ ἀληθεῖς τούτου ῥᾷον ὑπείκουσι συνήγοροι· οἷα δὲ ἄργυρος τῇ πυρώσει καθαιρόμενοι, εὐφωνοτέραν τῆς πίστεως οἴδασιν ἀποδιδόναι τὴν φθογγήν· διὰ τοῦτο τὴν συνήθη λοιπὸν εἰς ὑπόμνησιν εἴληφε μιαιφονίαν· καὶ δὴ ζήλῳ προφητοκτόνῳ διαθερμανθεῖσα, πρῶτον μὲν λίθοις κατέλευσε τὸν Στέφανον, οἷα δεκτὸν καλλιέρημα τοῦτον μιαιφόνοις ἱερουργοῦσα χερσὶν, τὴν ὑπὲρ τῶν θυομένων χριστοπρεπῶς ἀναφέροντα προσευχήν.
][
  / παραγγελία _-ας, ἡ_: command
  / ἀπειλή _-ῆς, ἡ_: threat
  / φυλακή _-ῆς, ἡ_: prison
  / πληγή _-ῆς, ἡ_: blow
  / ἀναστέλλω: check, stop
  / σκαιότης _-ητος, ἡ_: stupidity
  / εἰς μάτην: in vain
  / περιτρέπω: overturn
  / ὑπείκω: yield
  / συνήγορος _-ου, ὁ_: advocate
  / πύρωσις _-εως, ἡ_: burning; refining by fire
  / εὔφωνος _-ον_: clear-sounding
  / φθογγή _-ῆς, ἡ_: voice
  / ὑπόμνησις _-εως, ἡ_: reminder
  / μιαιφονία _-ας, ἡ_: bloodthirstiness
  / προφητοκτόνος _-ον_: that kills the prophets
  / διαθερμαίνω: heat through
  / καταλεύω: stone to death
  / καλλιέρημα _-ατος, τό_: auspicious sacrifice
  / ἱερουργέω: offer as a sacrifice
  / θύομαι: sacrifice
  / χριστοπρεπῶς: as befits Christ
][
  - The subject throughout is the Synagogue: οἰομένη, ἐπειρᾶτο, ᾐσθάνετο, εἴληφε, κατέλευσε.
  - οἷα δὲ ἄργυρος τῇ πυρώσει καθαιρόμενοι: compare Psalm 65:10.
  - Stephen was stoned while praying for those who “sacrificed” him (Acts 7:58–60).
]

// 29
#passage(new-paragraph: true)[
  Γευσαμένη δὲ τοῦ ἀποστολικοῦ αἵματος ἡ ἐναγὴς, καὶ ἡσθεῖσα κομιδῇ, οἷα ἐκείνη ἀεὶ τοῖς τοιούτοις ἐπιτερπομένη, ἐμελέτα μὲν πάντας, εἴ γε δυνατὸν, ἐπὶ τῷ ὁμοιώματι διαχειρίσασθαι Στεφάνου, οὐκ εἶχεν δὲ ὅπως τὴν αὐτῆς μελέτην συντελέσαι, ὁρῶσα μὴ καθ’ ἕνα τῷ λόγῳ τοὺς πιστεύοντας προστιθεμένους, ἀλλὰ κατὰ χιλίους τε καὶ μυρίους τὴν Ἐκκλησίαν διὰ τῶν προστατῶν τοῦ λόγου συγκροτουμένην καὶ πληθυνομένην.
][
  / γεύομαι _+ gen._: taste
  / ἐναγής _-ές_: accursed
  / ἥδομαι _aor. ἥσθην_: take pleasure
  / κομιδῇ: very much
  / ἐπιτέρπομαι: delight in
  / μελετάω: plan
  / εἴ γε δυνατόν: if at all possible
  / διαχειρίζομαι: kill
  / ὁμοίωμα _-ατος, τό_: likeness
  / προστίθημι: add
  / μυρίοι _-αι, -α_: ten thousand
  / συγκροτέω: gather together
  / πληθύνω: increase
][
  - ἡ ἐναγής: the Synagogue. τοῦ ἀποστολικοῦ αἵματος: Stephen’s blood.
  - The believers added by thousands: Acts 2:41, 4:4, 6:7.
]

// 30
#passage(new-paragraph: true)[
  Τί οὖν ποιεῖ; ἆρα γὰρ ἡττήθη τῆς τῶν σημείων θεοπρεπότητος; ἆρ’ ἔδεισε τὸν ὑπερηφάνοις ἀντιτασσόμενον, ταπεινοῖς δὲ χάριν ἐπιμετροῦντα; τὸν #fol[96] κραταιὸν ἐν πολέμοις; τὸν δεδοξασμένον ἐν ἁγίοις, τὸν θαυμαστὸν ἐν δόξαις, οὗ πολλὰ τῆς δυνάμεως εἴληφεν ὑποδείγματα, καὶ τοῦ θεομαχεῖν ὑπανεχώρησεν; Οὐδαμῶς· ὥσπερ δὲ τῷ Πιλάτῳ προσιοῦσα πρώην, σταυρόν τε καὶ θάνατον ἐν κραυγαῖς Σοδόμων καὶ Γομόῤῥας κατὰ τοῦ Θεοῦ Λόγου παρῃτεῖτο, οὕτω μετὰ ταῦτα τῷ Ἡρώδῃ προσπίπτουσα, τὴν κατὰ τῶν ἀποστόλων αὐτοῦ κατελιπάρει σφαγήν.
][
  / ἡττάομαι _+ gen._: be defeated by
  / θεοπρεπότης _-ητος, ἡ_: divine majesty
  / δείδω _aor. ἔδεισα_: fear
  / ὑπερήφανος _-ον_: proud
  / ἀντιτάσσομαι _+ dat._: oppose
  / ταπεινός _-ή, -όν_: humble
  / ἐπιμετρέω: measure out, grant
  / κραταιός _-ά, -όν_: mighty
  / ὑπόδειγμα _-ατος, τό_: example, proof
  / θεομαχέω: fight against God
  / ὑπαναχωρέω _+ gen._: withdraw from
  / κραυγή _-ῆς, ἡ_: shout, outcry
  / παραιτέομαι: ask for
  / προσπίπτω _+ dat._: fall at the feet of
  / καταλιπαρέω: beg earnestly
  / σφαγή _-ῆς, ἡ_: slaughter
][
  - ὑπερηφάνοις ἀντιτασσόμενον, ταπεινοῖς δὲ χάριν: James 4:6. κραταιὸν ἐν πολέμοις: Psalm 23:8. δεδοξασμένον ἐν ἁγίοις, θαυμαστὸν ἐν δόξαις: Exodus 15:11.
  - ἐν κραυγαῖς Σοδόμων καὶ Γομόῤῥας: the crowd’s cry “crucify him” is compared to the outcry of Sodom (Genesis 18:20).
]

// 31
#passage(new-paragraph: true)[
  _Οὐδεμία_, λέγουσα, _τῷ ἔθνει σου, κράτιστε βασιλεῦ, οὐδεμία σωτηρίας ἐλπίς. Διαπεπτώκαμεν, ἀπολώλαμεν. Κινδυνεύομεν οἰχήσεσθαι τέλεον καὶ διαφθαρήσεσθαι, ἀπὸ προσώπου τῶν μαθητῶν τοῦ Ἰησοῦ. Οὐκ ἀπέχρησεν ἐκεῖνος ἔτι ζῶν ὀπίσω αὐτοῦ τὸν λαὸν ὑποπλανᾷν· νῦν δὲ τὴν ἐκείνου διδαχὴν οἱ ὡμιληκότες αὐτῷ διαδεξάμενοι, ἐξέστησαν τὸ ἔθνος ἡμῶν· ἀπώλεσαν τὸ δωδεκάφυλον ἡμῶν. Ὀλίγου δεῖν πάντας ἐπεσπάσαντο τοὺς λαούς. Ἀποστασίαν ἀπὸ Καίσαρος ἐκδιδάσκουσιν. Πρὸς τὴν σὴν βασιλείαν ἐξυβρίζουσιν, τὸν πατρῷον ἀθετοῦσι νόμον. Καὶ οὐ μόνον, ἀλλὰ καὶ εἰς αὐτὸν τὸν τῶν πατέρων ἀσεβοῦσι Θεὸν, τὸν ἐσταυρωμένον ἐκεῖνον θεοποιοῦντες Ἰησοῦν. Εἴπερ οὖν μὴ θᾶττον αὐτοῖς τὴν ἀξίαν δίκην, ὦ μέγιστε βασιλεῦ, ἐπιβαλεῖς, εἰς περίοπτον τὸ χρῆμα τοῦτο καταλήξει κακόν._
][
  / κράτιστος _-η, -ον_: most excellent
  / διαπίπτω _pf. διαπέπτωκα_: fall apart, be ruined
  / ἀπόλλυμαι _pf. ἀπόλωλα_: be lost
  / οἴχομαι _fut. inf. οἰχήσεσθαι_: be gone
  / τέλεον: completely
  / διαφθείρω: destroy
  / ἀπὸ προσώπου _+ gen._: because of
  / ἀποχράω: be enough; οὐκ ἀπέχρησεν: it was not enough for him
  / ὑποπλανάω: lead astray
  / ὁμιλέω _+ dat._: keep company with
  / ἐξίστημι: drive out of its senses
  / δωδεκάφυλον _-ου, τό_: the twelve tribes
  / ὀλίγου δεῖν: almost
  / ἐπισπάομαι: draw after oneself
  / ἀποστασία _-ας, ἡ_: revolt
  / ἐκδιδάσκω: teach
  / ἐξυβρίζω: behave insolently
  / πατρῷος _-α, -ον_: of the fathers
  / ἀθετέω: set aside, reject
  / θεοποιέω: make into a god
  / θᾶττον: quickly
  / ἐπιβάλλω: impose
  / περίοπτος _-ον_: seen from all sides, notorious
  / καταλήγω: end in
][
  - λέγουσα: the Synagogue speaks to Herod. Migne sets her speech in italics.
  - τὸ δωδεκάφυλον ἡμῶν: Acts 26:7. Ἀποστασίαν ἀπὸ Καίσαρος: compare the charge against Jesus, John 19:12.
  - εἰς περίοπτον … καταλήξει κακόν: “this business will end in an evil plain for all to see”.
]

// 32
#passage(new-paragraph: true)[
  Τί οὖν διανοηθῶμεν Ἡρώδην, ὡς εἰκὸς, φάναι; _Τί δὲ ποιητέον ἡμῖν; πῶς δὲ κατὰ τοσούτου πρὸς σφαγὰς ὄχλου χωροῦντες, οὐ μείζω τὴν βλάβην καὶ ἀργαλεώτερον ἀπεργασαίμεθα τὸ κακόν,_ _Ἀλλ’ οὐ κατὰ πάντων ἄρδην_, φασὶ, _τὸ ὑμέτερον κράτος διαναστῆναι παραινοῦμεν· καὶ γὰρ πρὸς τῷ δυσχερεῖ τοῦ πράγματος, οὐδ’ αὐτῷ ἂν ἀρέσαι τῷ Καίσαρι τοσούτοις αἵμασι τὴν πόλιν μιαίνειν καὶ ἀχρειοῦν· τοὺς ἐπισήμους δὲ τῶν αὐτοῦ μαθητῶν. Δώδεκα δὲ τὸν ἀριθμὸν οὗτοι, οἷς καὶ ὁ πᾶς ὄχλος ἑπόμενος ἀποπλανᾶται· τούτους, ὦ λαμπρότατε βασιλεῦ, εἰ ἀπαγάγοις, ἕξεις μὲν τὸν Θεὸν εὐμενῆ· ὅλῳ δὲ τῷ ἔθνει εἰρηναίαν ζωὴν χαριῇ· καί σοι τῆς εὐεργεσίας ταύτης μεγίστην εἰδότες χάριν, ἀξιόχρεων εἰσοίσομεν ἀμοιβήν._
][
  / διανοέομαι: think, suppose
  / ὡς εἰκός: as is likely
  / ποιητέον: one must do
  / βλάβη _-ης, ἡ_: harm
  / ἀργαλέος _-α, -ον_: grievous
  / ἀπεργάζομαι: bring about
  / ἄρδην: utterly
  / διανίσταμαι: rise up
  / παραινέω: advise
  / δυσχερής _-ές_: difficult; τὸ δυσχερές: the difficulty
  / ἀρέσκω _+ dat._: please
  / μιαίνω: defile
  / ἀχρειόω: make useless, ruin
  / ἐπίσημος _-ον_: notable
  / ἀποπλανάω: lead astray
  / ἀπάγω: lead away; ἀπάγειν: lead off to death
  / εὐμενής _-ές_: well-disposed
  / εἰρηναῖος _-α, -ον_: peaceful
  / χαρίζομαι _fut. 2 sg. χαριῇ_: grant as a favour
  / ἀξιόχρεως _-ων_: adequate, worthy
  / εἰσφέρω _fut. εἰσοίσω_: bring in, pay
  / ἀμοιβή _-ῆς, ἡ_: repayment, reward
][
  - Τί οὖν διανοηθῶμεν Ἡρώδην … φάναι;: “what are we to suppose Herod said?”
  - Herod’s reply ends at τὸ κακόν. The Jews answer from Ἀλλ’ οὐ κατὰ πάντων, with φασί between.
  - τοὺς ἐπισήμους δὲ τῶν αὐτοῦ μαθητῶν: supply “take away”, explained by τούτους … εἰ ἀπαγάγοις.
]

// 33
#passage(new-paragraph: true)[
  Ἅμα τοίνυν τῇ πονηρᾷ βουλῇ, καὶ Ἡρώδης ὤδινε τὴν ἀδικίαν. _Συλλαμβάνει δὲ πόνον, ἀνομίαν δὲ τίκτει_· καὶ οἱ στρατιῶται παρηγγέλλοντο, καὶ ὁ λόχος ἡτοιμάζετο, καὶ τὸ ἔνεδρον κατεσκευάζετο.
][
  / ἅμα _+ dat._: together with, at the same time as
  / ὠδίνω: be in labour with
  / συλλαμβάνω: conceive
  / πόνος _-ου, ὁ_: toil; mischief
  / ἀνομία _-ας, ἡ_: lawlessness
  / παραγγέλλω: give orders; pass. receive orders
  / λόχος _-ου, ὁ_: ambush; troop
  / ἔνεδρον _-ου, τό_: ambush
  / κατασκευάζω: prepare
][
  - ὤδινε τὴν ἀδικίαν. Συλλαμβάνει δὲ πόνον, ἀνομίαν δὲ τίκτει: Psalm 7:15.
]

// 34
#passage()[
  Τὸ πλῆθος μὲν οὖν τῶν μαθητῶν, διὰ τὴν ἐπὶ τῷ Στεφάνῳ θλίψιν, τὴν Ἱερουσαλὴμ καταλιπόντες, καὶ πρὸς τὰς ἔξω πόλεις καὶ κώμας ἄλλοι διασπαρέντες ἀλλαχοῦ, τὸν λόγον τῆς ἀληθείας ἐπεκηρυκεύοντο· Ἰάκωβος δὲ ὁ μέγας, ἐπειδὴ καθ’ ὅλην τὴν Ἰουδαίαν τε καὶ Γαλιλαίαν, ὡς βροντῆς υἱὸς ἀληθῶς ὢν, τὸ τοῦ Θεοῦ Εὐαγγέλιον ἐμβροντήσας γεγωνότερον, τὴν ἐν Ἱεροσολύμοις αὖθις ἐπισκεψόμενος ἐκκλησίαν ἐπανῆγεν·
][
  / θλῖψις _-εως, ἡ_: affliction, persecution
  / κώμη _-ης, ἡ_: village
  / διασπείρω _aor. pass. διεσπάρην_: scatter
  / ἀλλαχοῦ: elsewhere
  / ἐπικηρυκεύομαι: proclaim like a herald
  / ἐμβροντάω: thunder forth
  / γεγωνός _-υῖα, -ός_: loud; γεγωνότερον: more loudly
  / ἐπισκέπτομαι: visit
  / ἐπανάγω: return
][
  - The disciples scattered after the persecution over Stephen: Acts 8:1–4.
  - ὡς βροντῆς υἱὸς … ἐμβροντήσας: a play on “sons of thunder”.
]

// 35
#passage()[
  συναρπάζεται μὲν ἐξαπίνης χειρὶ στρατιωτικῇ, τῷ Ἡρώδου δὲ βήματι προσάγεται· ὃς καὶ ὕβρεσι βαλλόμενος, καὶ ὀνείδεσι πλυνόμενος, καὶ μάστιξιν ἐταζόμενος, καὶ παραγγελλόμενος παραγγελίᾳ παντάπασιν ἐξόμνυσθαι τὸν Χριστὸν, ἢ θάνα#fol[97]τον ἐπηρτῆσθαι τὴν ζημίαν, _Ἀμήχανον_, ἐξεβόησεν, _ἄνδρα σώφρονος μετέχοντα λογισμοῦ, ἑλέσθαι μὲν ἐν συγκρίσει τὸν σκότον ὑπὲρ τὸ φῶς· θάνατον δὲ θέσθαι προτιμότερον τῆς ζωῆς. Ἀδυνατώτερον δὲ πολλῷ, τὸν ἐν συναισθήσει τῆς Ἰησοῦ τοῦ Χριστοῦ θειότητος καὶ μακαριότητος γενόμενον, ἄλλο τι τῶν πάντων ἐκείνου σεβασμιώτερον, ἢ τῆς εἰς αὐτὸν ἀγάπης καὶ πίστεως ἀξιοθεώτερον ἡγήσασθαι._
][
  / συναρπάζω: seize
  / ἐξαπίνης: suddenly
  / στρατιωτικός _-ή, -όν_: of soldiers
  / βῆμα _-ατος, τό_: tribunal
  / ὕβρις _-εως, ἡ_: insult
  / ὄνειδος _-ους, τό_: reproach
  / πλύνω: wash; ὀνείδεσι πλύνειν: heap with abuse
  / μάστιξ _-ιγος, ἡ_: whip
  / ἐτάζω: examine; torment
  / ἐξόμνυμαι: deny on oath
  / ἐπαρτάω: hang over; pf. pass. inf. ἐπηρτῆσθαι: impend
  / ζημία _-ας, ἡ_: penalty
  / ἀμήχανος _-ον_: impossible
  / ἐκβοάω: cry out
  / σύγκρισις _-εως, ἡ_: comparison
  / σεβάσμιος _-α, -ον_: venerable
  / ἀξιόθεος _-ον_: worthy of God
][
  - παραγγελλόμενος … ἐξόμνυσθαι τὸν Χριστὸν, ἢ θάνατον ἐπηρτῆσθαι τὴν ζημίαν: “being ordered to forswear Christ, or else have death hang over him as the penalty”.
  - Ἀμήχανον … ἄνδρα σώφρονος μετέχοντα λογισμοῦ ἑλέσθαι …: “it is impossible for a man of sound mind to choose …”.
]

// 36
#passage(new-paragraph: true)[
  _Οὔκουν ὅς γε πεπίστευκεν ἐκ Θεοῦ τε γενέσθαι τόδε τὸ πᾶν, καὶ παρ’ αὐτοῦ δεδόσθαι προφήτας καὶ νόμον ἐν Ἰσραὴλ, τὸν ἀγαπητὸν δύναιτ’ ἂν ἀρνεῖσθαι καὶ συμφυῆ καὶ μονογενῆ, δι’ οὗ πάντα γέγονεν, ἃ τῆς δόξης πεποίηκε Πατὴρ, καὶ ἐν ᾧ συνέστηκε τὰ πάντα. Τοῦτο μόνον λυπηρὸν, ὦ βασιλεῦ, τοῦτο θλίψεως ἡμῖν αἴτιον, ὅτι ἅπαξ μόνον, ἀλλ’ οὐ μυριάκις ὑπὲρ τῆς Ἰησοῦ θεότητος καὶ δόξης ἀποθανεῖν δυνατόν._
][
  / οὔκουν: surely not
  / ὅς γε: one who
  / δύναιτ’ ἂν: for δύναιτο ἄν, potential optative
  / συνίστημι _pf. συνέστηκα_: hold together
  / λυπηρός _-ά, -όν_: painful
  / ἅπαξ: once
  / μυριάκις: ten thousand times
][
  - δι’ οὗ πάντα γέγονεν: John 1:3. ἐν ᾧ συνέστηκε τὰ πάντα: Colossians 1:17.
  - ἃ τῆς δόξης πεποίηκε Πατήρ: “which the Father of glory has made” (Ephesians 1:17).
]

// 37
#passage(new-paragraph: true)[
  Τούτοις τὸν μιαρώτατον ἐμβροντηθέντα καὶ μανέντα, παρευθὺ κελεῦσαι τοῦτον ἀπαγαγεῖν, καὶ τὴν πανολβίαν κάραν μαχαίρᾳ τεμεῖν. Οὐ θαυμαστὸν δὲ εἰ ὁ τῆς ἀδικίας πυθμὴν, ὁ ὁδοποιὸς τοῦ Ἀντιχρίστου, ὁ τῆς ἀσεβείας πληρωτὴς, οὐ θαυμαστὸν εἰ τὰς χεῖρας ἐπὶ τοὺς ἀποστόλους ἐπιβαλὼν, τὸν δεξιὸν ἀνεῖλε τῆς Ἐκκλησίας ὀφθαλμόν· ἀλλ’ ἐκεῖνο θαυμασιώτερον, εἰ μὴ εἰς οἰκοδομὴν τοῦτο μείζω, καὶ νίκην αὐτῆς περιφανεστέραν ᾠκονόμητο· καὶ οὐδὲ τοῦτο τοσούτῳ θαυμαστὸν, ὅσον εἰ μὴ τοῖς Χριστοῦ διώκταις ἐντεῦθεν ἡ πανωλεθρία ἐπισέσεισται.
][
  / μιαρός _-ά, -όν_: foul, abominable
  / ἐμβροντάομαι: be thunderstruck
  / μαίνομαι _aor. pass. ἐμάνην_: rage
  / παρευθύ: at once
  / πανόλβιος _-ον_: all-blessed
  / κάρα _τό_: head
  / τέμνω _aor. ἔτεμον_: cut
  / πυθμήν _-ένος, ὁ_: bottom; root
  / ὁδοποιός _-οῦ, ὁ_: one who prepares the way
  / πληρωτής _-οῦ, ὁ_: one who fills up
  / οἰκοδομή _-ῆς, ἡ_: building up
  / περιφανής _-ές_: conspicuous, glorious
  / οἰκονομέω: arrange; of God’s providence
  / διώκτης _-ου, ὁ_: persecutor
  / πανωλεθρία _-ας, ἡ_: utter ruin
  / ἐπισείω: shake over; bring down on
][
  - τὸν μιαρώτατον … κελεῦσαι: accusative and infinitive, as if after “they say”: “the abominable man, thunderstruck and raving, ordered …”.
  - τὸν δεξιὸν … τῆς Ἐκκλησίας ὀφθαλμόν: James, one of the Church’s two eyes (passage 6).
  - ἀλλ’ ἐκεῖνο θαυμασιώτερον, εἰ μὴ …: “it would be more wonderful if this had not been arranged to build the Church up”.
]

// 38
#passage(new-paragraph: true)[
  Ἰάκωβος μὲν οὖν ὁ μακαριώτατος, ὡς ἀρνίον ἄκακον, ὡς πρόβατον ἄμωμον, ὀπίσω τοῦ ἀμνοῦ τοῦ Θεοῦ σφαγιασθεὶς, καὶ διὰ τοῦ ἀρχιερέως τοῦ μεγάλου θυσία ζῶσα, λογική τε καὶ θελητὴ τῷ ζῶντι Θεῷ προσενεχθεῖσα, ἐπρέσβευσε μὲν ὑπὲρ τῶν ἀποστόλων, ἐπρέσβευσε δὲ ὑπὲρ τῆς Ἐκκλησίας· τοῖς μὲν, τὸ ἔργον εὐοδοῦσθαι τῆς ἀποστολῆς· τὴν δὲ, τῆς Ἰουδαϊκῆς ἀπαλλάττεσθαι μιαιφονίας· καὶ ῥήγνυσθαι μὲν τοὺς τῷ Εὐαγγελίῳ μαχομένους· λυτροῦσθαι δὲ τοὺς εὐδοκοῦντας αὐτῷ.
][
  / ἀρνίον _-ου, τό_: lamb
  / ἄκακος _-ον_: innocent
  / πρόβατον _-ου, τό_: sheep
  / ἄμωμος _-ον_: spotless
  / ὀπίσω _+ gen._: after
  / σφαγιάζω: slaughter as a sacrifice
  / θυσία _-ας, ἡ_: sacrifice
  / λογικός _-ή, -όν_: rational, spiritual
  / θελητός _-ή, -όν_: desired, acceptable
  / πρεσβεύω: intercede
  / εὐοδόω: give success; pass. prosper
  / ἀπαλλάττομαι _+ gen._: be freed from
  / ῥήγνυμι: break, shatter
  / λυτρόω: ransom, free
  / εὐδοκέω _+ dat._: be pleased with
][
  - ὡς ἀρνίον ἄκακον: Jeremiah 11:19. θυσία ζῶσα: Romans 12:1. τοῦ ἀρχιερέως τοῦ μεγάλου: Christ, Hebrews 4:14.
  - τοῖς μὲν … τὴν δὲ: “for the apostles … for the Church”; the infinitives give the content of his prayer.
]

// 39
#passage(new-paragraph: true)[
  Ταύτης ἀποτέλεσμα τῆς ἱκεσίας, ἡ παρ’ ἐλπίδα τοῦ Πέτρου σωτηρία· τῶν τε δεσμῶν καὶ τῆς εἱρκτῆς καὶ τῆς ἀπαγωγῆς, ἣν αὐτὸν ἔμελλεν Ἡρώδης ἀπαγαγεῖν εὐθὺς μετὰ τὸ Πάσχα, δι’ ἀγγέλου χειρὸς ἀπαλλαγή. Οὐ μόνον δὲ, ἀλλὰ καὶ ἡ αὐτοῦ Ἡρώδου θεήλατος πληγὴ, δι’ ἣν αὐτίκα τοῦ μιαροῦ σώματος σκώληκας ἐξέρψαντος, βιαίως ἀπέῤῥηξε τὴν ψυχήν. Ἐντεῦθεν δὲ καὶ ἡ χάρις τὰ ἔθνη μετιοῦσα, τοῖς Ἰουδαίοις τὸν οἶκον εἰς ἐρήμωσιν ἠφίει.
][
  / ἀποτέλεσμα _-ατος, τό_: result
  / ἱκεσία _-ας, ἡ_: supplication
  / παρ’ ἐλπίδα: beyond hope
  / δεσμός _-οῦ, ὁ_: bond, chain
  / εἱρκτή _-ῆς, ἡ_: prison
  / ἀπαγωγή _-ῆς, ἡ_: leading away to execution
  / ἀπαλλαγή _-ῆς, ἡ_: deliverance
  / θεήλατος _-ον_: sent by God
  / σκώληξ _-ηκος, ὁ_: worm
  / ἐξέρπω: crawl out
  / ἀπορρήγνυμι: break off; τὴν ψυχὴν ἀπορρηγνύναι: die
  / μετέρχομαι: go over to
  / ἐρήμωσις _-εως, ἡ_: desolation
  / ἀφίημι _impf. ἠφίει_: leave
][
  - Peter’s release: Acts 12:4–11. Herod’s death, eaten by worms: Acts 12:23.
  - τὸν οἶκον εἰς ἐρήμωσιν: Matthew 23:38.
]

// 40
#passage(new-paragraph: true)[
  Ἀλλ’, ὦ κήρυξ θερμότατε τῆς ἀληθείας τοῦ Εὐαγγελίου! ὁ μετὰ Πέτρου καὶ Ἰωάννου τὴν ἀνωτάτω τάξιν καὶ τὴν κορυφὴν τῆς ἀποστολικῆς καθέδρας διειληχώς· χαῖρε, ὡς τὸ ποτήριον Χριστοῦ τοῖς συμμαθηταῖς προπιὼν, καὶ τὸ σωτήριον βάπτισμα, κατὰ τὴν ὑπόσχεσιν βαπτισθείς· καὶ διπλῷ στεφάνῳ, τῆς ἀποστολῆς καὶ τῆς μαρτυρίας, κατακοσμηθείς.
][
  / κῆρυξ _-υκος, ὁ_: herald (Migne accents κήρυξ)
  / θερμός _-ή, -όν_: warm; fervent
  / κορυφή _-ῆς, ἡ_: summit
  / καθέδρα _-ας, ἡ_: seat, chair
  / διαλαγχάνω _pf. διείληχα_: obtain as one’s share
  / ποτήριον _-ου, τό_: cup
  / συμμαθητής _-οῦ, ὁ_: fellow disciple
  / προπίνω: drink first, drink to
  / σωτήριος _-ον_: saving
  / ὑπόσχεσις _-εως, ἡ_: promise
  / διπλοῦς _-ῆ, -οῦν_: double
  / μαρτυρία _-ας, ἡ_: witness; martyrdom
  / κατακοσμέω: adorn
][
  - The cup and the baptism are martyrdom, as promised in Mark 10:38–39. James drank it first of the apostles.
  - A series of greetings, χαῖρε, now closes the speech.
]

// 41
#passage(new-paragraph: true)[
  Χαῖρε, ὅτι νήπιος ὢν ἔτι τὴν πνευματικὴν ἡλι#fol[100]κίαν, βασιλείας ἐπιγείου προτίμησιν ᾔτησας· οὐδὲ γὰρ ἀνέχεταί ποτε ψυχὴ μεγαλοφυὴς, μικροπρεπές τι ποθεῖν· εἰς ἄνδρα δὲ τελειούμενος, τῆς ἔγγιστα παρὰ τῷ Βασιλεῖ τῆς δόξης πρωτοκαθεδρίας ἠξιώθης.
][
  / νήπιος _-α, -ον_: childish, immature
  / ἡλικία _-ας, ἡ_: age, maturity
  / προτίμησις _-εως, ἡ_: precedence
  / αἰτέω _aor. ᾔτησα_: ask for
  / ἀνέχομαι: endure, bear
  / μεγαλοφυής _-ές_: great-souled
  / μικροπρεπής _-ές_: petty
  / τελειόω: complete; pass. come to maturity
  / ἔγγιστα: nearest
  / πρωτοκαθεδρία _-ας, ἡ_: the first seat
][
  - James and John asked for the first seats in the kingdom: Mark 10:35–37. εἰς ἄνδρα … τελειούμενος: compare Ephesians 4:13.
]

// 42
#passage(new-paragraph: true)[
  Χαῖρε, μάκαρ αὐτόπτα τοῦ Λόγου καὶ θεόπτα, ὅτι τῆς ἁλείας ἁλείαν, τῆς ἐπιθυμίας ἐπιθυμίαν, καὶ τῆς κληρονομίας κληρονομίαν ἀμειψάμενος, τοῖς ἀβεβαίοις τὰ μένοντα, καὶ τοῖς κάτω καὶ ῥέουσι τὰ οὐράνια κατεκτήσω, καὶ μὴ μεταπίπτοντα.
][
  / μάκαρ _-αρος_: blessed
  / αὐτόπτης _-ου, ὁ_: eyewitness (Luke 1:2)
  / θεόπτης _-ου, ὁ_: one who has seen God
  / ἀμείβομαι _+ acc. + gen._: take (one thing) in exchange for (another)
  / ἀβέβαιος _-ον_: unstable
  / ῥέω: flow; τὰ ῥέοντα: things that pass away
  / κατακτάομαι: acquire
  / μεταπίπτω: change
][
  - τῆς ἁλείας ἁλείαν …: “fishing for fishing, desire for desire, inheritance for inheritance”: fishing for men instead of fish.
]

// 43
#passage(new-paragraph: true)[
  Χαῖρε, ὥσπερ μετὰ σώματος ἀμέσως τῷ Θεανθρώπῳ προσωμίλεις πρὶν ἐπὶ γῆς, οὕτω νῦν τῷ αὐτῷ προσεχῶς ἐν τῷ πνεύματι συμφυόμενος, πρόσωπον πρὸς πρόσωπον ἐντυγχάνεις ἐν τοῖς οὐρανοῖς.
][
  / ἀμέσως: directly
  / Θεάνθρωπος _-ου, ὁ_: the God-man
  / προσομιλέω _+ dat._: converse with
  / προσεχῶς: closely
  / συμφύομαι: grow together with
  / ἐντυγχάνω: meet; speak with
][
  - πρόσωπον πρὸς πρόσωπον: 1 Corinthians 13:12.
]

// 44
#passage(new-paragraph: true)[
  Χαῖρε καὶ κατευφραίνου ἐν Κυρίῳ τῷ Θεῷ σου καὶ βασιλεῖ σου· καὶ ἡμᾶς ἐποπτεύοις ἄνωθεν ἵλεως· ἄσπιλον δὲ καὶ ἄμωμον ἡμῖν, ὦ τρισμακαριώτατε τῶν ἀποστόλων, καὶ τῆς τοῦ νῦν αἰῶνος κακίας ἀνεπίβουλον \[ἀνεπιβούλευτον\] διατετηρηκὼς τὴν ψυχὴν, ἀμίαντον παραστήσαις τῷ δεσπότῃ Χριστῷ, εἰς δόξαν Πατρὸς καὶ Υἱοῦ καὶ ἁγίου Πνεύματος, εἰς τοὺς αἰῶνας τῶν αἰώνων. Ἀμήν.
][
  / κατευφραίνομαι: rejoice
  / ἐποπτεύω: watch over
  / ἵλεως _-ων_: gracious
  / ἄσπιλος _-ον_: spotless
  / τρισμακάριος _-α, -ον_: thrice blessed
  / κακία _-ας, ἡ_: wickedness
  / ἀνεπίβουλος _-ον_: safe from attack
  / διατηρέω: keep, preserve
  / ἀμίαντος _-ον_: undefiled
  / παρίστημι _aor. opt. παραστήσαις_: present
][
  - ἐποπτεύοις and παραστήσαις are optatives of wish: “may you watch over us …, may you present …”.
  - ἄσπιλον δὲ καὶ ἄμωμον ἡμῖν … τὴν ψυχήν: “keeping our soul spotless and blameless …, may you present it undefiled”. Migne adds in brackets the correction ἀνεπιβούλευτον.
]

