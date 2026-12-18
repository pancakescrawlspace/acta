// Acts of John 106–115, the death of John: reading text with vocabulary.
// Compile with: typst compile acts-of-john-106-115-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Greek: ° after a corrected word, ⟨ ⟩ added words.
// The appendix gives Q's shorter text and the ending of four other manuscripts.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Acts of John 106–115: the death of John", author: ())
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
  #text(size: 17pt)[Acts of John 106–115] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    The death of John. Greek text after Bonnet, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[204] show where a new page of Bonnet’s edition starts; where a word is divided between two pages, the number follows the word.

  *The story so far.* In the _Acts of John_ the apostle lives at Ephesus. In chs. 87–105 (`acts-of-john-87-91-greek.pdf` and `acts-of-john-92-105-greek.pdf`) he tells the brethren how the Lord appeared to the apostles; at the end he goes out for a walk with Andronicus (105). The book ends with his death. On a Sunday John speaks to the brethren (106–107), prays (108), and gives thanks over bread and shares it (109–110). Then he has a grave dug outside the city, lies down in it, and dies (111–115). The story is told by one of his companions, who says “we”.

  *The text.* Maximilian Bonnet, _Acta apostolorum apocrypha_ II.1 (Leipzig, 1898), pp. 203–215. Claude transcribed it and proofread it against the page images. The transcription is in `acts-of-john-106-115-greek.md`, with Bonnet’s note on the endings and a selection of his other notes in English; the full notes are in the scan pages, `source-pages/acts-of-john-106-115-greek-scans.pdf`. Claude also wrote the vocabulary and notes.

  *The witnesses.* Chs. 87–105 survive in one manuscript; this part in nine, of the 11th to the 15th century, and in Syriac, Armenian, Coptic, Ethiopic and Latin versions. Bonnet makes one text from eight of the manuscripts. The ninth, Q, has a shorter and smoother form of chs. 106–107 and the beginning of 111, which Bonnet prints separately; it is in the appendix. The notes here name the manuscripts by Bonnet’s letters: P, W, A (together Γ), V, R, B, U (together Δ), and M.

  #colbreak()
  *Corrections.* Bonnet’s text is much better than that of chs. 87–105, and he corrects it seldom. Here a few corrections are made:
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a corrected word: τηρήσας#text(size: 12pt)[°]. ⟨ ⟩ enclose added words. Bonnet’s text is in the notes. The corrections are those that Bonnet calls right or perhaps right, or that he and another editor (Zahn, Lipsius, Corssen) both make or approve. Bonnet’s other suggestions, and the deletions, are in the notes only.
  - Quotation marks, and capitals at the start of a sentence, are added. Speeches are in « », words quoted within them in “ ”. Some commas are added too.

  *What to expect from this Greek.* The narrative is simple Greek, close to that of the New Testament. The prayers are long strings of address: ὁ with a participle, “you who …”, again and again, and in ch. 114 a row of imperatives of the third person, “let the fire withdraw”. Later forms are common: εἰρηκώς, the perfect participle, where classical Greek would have the aorist εἰπών; the vocative θεέ; ἦς for ἦσθα.

  *The endings.* Bonnet’s text ends with John’s death. Other manuscripts go on: the brethren cover him, and later they do not find his body; or they find only his sandals, and a spring welling up. These endings are in the appendix.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀδελφοί _-ῶν, οἱ_: brethren, the Christians
  / ἀγαπητός _-ή, -όν_: beloved; ἀγαπητοί, “dear friends”
  / Βῆρος _-ου, ὁ_: Verus, a disciple of John; in Q Οὐῆρος
  / εἰρηκώς _-υῖα, -ός_: perf. part. of λέγω (εἴρηκα), having said
  / θεέ: voc. of θεός
  / Ἰησοῦς _-οῦ, ὁ_: Jesus; voc. Ἰησοῦ
  / Ἰωάννης _-ου, ὁ_: John; voc. Ἰωάννη
  ], glosses[
  / κύριος _-ου, ὁ_: lord, the Lord
  / οἰκονομία _-ας, ἡ_: God’s plan of salvation; a task entrusted to someone
  / σκάμμα _-ατος, τό_: trench, pit; here the grave
  / -έτω, -έτωσαν: imperative of the third person, “let him …”, “let them …”; -σθω, -σθωσαν in the middle and passive
  / ὁ … (participle): “you who …”, in the prayers
  ])
]
#v(3mm)

// 1
#passage(head: [Chapter 106])[
  #fol[203] Συνῆν οὖν τοῖς ἀδελφοῖς ὁ Ἰωάννης ἀγαλλιώμενος ἐν κυρίῳ. Τῇ δὲ ἑξῆς κυριακῆς οὔσης καὶ τῶν ἀδελφῶν πάντων συλλεγέντων ἤρξατο λέγειν αὐτοῖς·
][
  / σύνειμι _impf. συνῆν + dat._: be with
  / ἀγαλλιάομαι: rejoice greatly
  / τῇ ἑξῆς (ἡμέρᾳ): on the next day
  / κυριακή _-ῆς, ἡ_ (ἡμέρα): the Lord’s day, Sunday
  / συλλέγω _aor. pass. συνελέγην_: gather
][
  - Up to ch. 105 the text comes from one manuscript; from here, from nine, which begin in different ways. One, P, has: “who is not able to tell how his end came, his departure from among men?” This is how Tischendorf’s edition begins the chapter. B leaves out the first sentence.
  - κυριακῆς οὔσης and τῶν ἀδελφῶν … συλλεγέντων are genitives absolute.
  - πάντων is not in the Syriac and Armenian versions; Bonnet asks whether to delete it.
]

// 2
#passage()[
  «Ἀδελφοὶ καὶ σύνδουλοι καὶ συγκληρονόμοι καὶ συμμέτοχοι τῆς τοῦ κυρίου βασιλείας, γινώσκετε τὸν κύριον, πόσας δυνάμεις δι’ ἐμοῦ παρέσχεν ὑμῖν, πόσα τέρατα, ἰάσεις πόσας, πόσα σημεῖα, χαρίσματα οἷα, διδαχάς, κυβερνήσεις, ἀναπαύσεις, διακονίας, γνώσεις, #fol[204] δόξας, χάριτας, δωρεάς, πίστεις, κοινωνίας, ὅσα εἴδετε παρ’ ὀφθαλμοῖς διδόμενα ὑμῖν ὑπ’ αὐτοῦ, μὴ φαινόμενα ὀφθαλμοῖς τούτοις μηδὲ ἀκοαῖς ταύταις ἀκουόμενα.
][
  / σύνδουλος _-ου, ὁ_: fellow servant
  / συγκληρονόμος _-ου, ὁ_: fellow heir
  / συμμέτοχος _-ον + gen._: sharing in
  / δύναμις _-εως, ἡ_: here: mighty deed, miracle
  / παρέχω _aor. παρέσχον_: grant
  / τέρας _-ατος, τό_: wonder
  / ἴασις _-εως, ἡ_: healing
  / χάρισμα _-ατος, τό_: gift (of grace)
  / διδαχή _-ῆς, ἡ_: teaching
  / κυβέρνησις _-εως, ἡ_: guidance
  / ἀνάπαυσις _-εως, ἡ_: rest, refreshment
  / διακονία _-ας, ἡ_: service
  / γνῶσις _-εως, ἡ_: knowledge
  / δωρεά _-ᾶς, ἡ_: gift
  / κοινωνία _-ας, ἡ_: fellowship
  / παρ’ ὀφθαλμοῖς: before your eyes
  / ἀκοή _-ῆς, ἡ_: hearing; ear
][
  - γινώσκετε τὸν κύριον, πόσας …: “you know the Lord, how many …”, that is, you know how many mighty deeds the Lord granted you. The subject of the question is drawn forward as object of the main verb.
  - Several of the words come from Paul’s list of gifts in 1 Corinthians 12:28 (δυνάμεις, χαρίσματα ἰαμάτων, κυβερνήσεις), which Q follows more closely (appendix, passage 36; my comparison).
  - The last words are a paradox: they saw before their eyes what is not seen by “these eyes” and not heard by “these ears”, those of the body (my reading).
  - P and A leave out διδόμενα; Bonnet suggests δεικνύμενα, “shown”, with one question mark. Tischendorf and Zahn read ὁπόσα for ὅσα; several witnesses leave out γνώσεις.
]

// 3
#passage()[
  Στηρίζεσθε οὖν ἐν αὐτῷ μεμνημένοι αὐτοῦ ἐν πάσῃ ὑμῶν πράξει, ἐπιστάμενοι τὸ γεγονὸς εἰς ἀνθρώπους τῆς οἰκονομίας μυστήριον, τίνος ἕνεκεν πεπραγμάτευται ὁ κύριος.
][
  / στηρίζομαι: stand firm
  / μέμνημαι _+ gen._: remember
  / πρᾶξις _-εως, ἡ_: action
  / ἐπίσταμαι: know, understand
  / μυστήριον _-ου, τό_: mystery
  / τίνος ἕνεκεν: for what reason
  / πραγματεύομαι _perf. πεπραγμάτευμαι_: do, carry out (a business)
][
  - τὸ γεγονὸς εἰς ἀνθρώπους τῆς οἰκονομίας μυστήριον: “the mystery of the plan of salvation, which has come about for mankind”.
  - τίνος ἕνεκεν πεπραγμάτευται: an indirect question after ἐπιστάμενοι: “(knowing) for what purpose the Lord has done (all this)”. Compare the end of John’s speech in ch. 102: the Lord “did all things symbolically, and by dispensation (οἰκονομικῶς), for the conversion and salvation of mankind” (my comparison).
]

// 4
#passage()[
  Αὐτὸς δέεται ὑμῶν δι’ ἐμοῦ, ἀδελφοί, καὶ παρακαλεῖ, ἄλυπος θέλων μένειν, ἀνύβριστος, ἀνεπιβούλευτος, ἀκόλαστος· οἶδεν γὰρ καὶ ὕβριν τὴν ἐξ ὑμῶν, οἶδεν καὶ ἀτιμίαν, οἶδεν καὶ ἐπιβουλήν, οἶδεν καὶ κόλασιν παρακουόντων αὐτοῦ τῶν ἐντολῶν.
][
  / δέομαι _+ gen._: beg
  / παρακαλέω: exhort, entreat
  / ἄλυπος _-ον_: without grief
  / ἀνύβριστος _-ον_: not insulted
  / ἀνεπιβούλευτος _-ον_: not plotted against
  / ἀκόλαστος _-ον_: usually: licentious; here: without (having to) punish, see the notes
  / ὕβρις _-εως, ἡ_: insult, outrage
  / ἀτιμία _-ας, ἡ_: dishonour
  / ἐπιβουλή _-ῆς, ἡ_: plot
  / κόλασις _-εως, ἡ_: punishment
  / παρακούω _+ gen._: disobey
][
  - Αὐτός: “he himself”, the Lord; three manuscripts and two versions add ὁ κύριος.
  - The four adjectives answer the four nouns that follow: grief, insult, plotting, and punishment. So ἀκόλαστος probably means that the Lord does not want to have to punish (my reading). The Syriac and Armenian translators took it in its usual sense: “undefiled”, “without wantonness”.
  - κόλασιν παρακουόντων …: “the punishment of those who disobey his commandments”; αὐτοῦ goes with τῶν ἐντολῶν.
]

// 5
#passage(head: [Chapter 107])[
  Μὴ οὖν λυπείσθω ὁ ἀγαθὸς ἡμῶν θεός, ὁ εὔσπλαγχνος, #fol[205] ὁ ἐλεήμων, ὁ ἅγιος, ὁ καθαρός, ὁ ἀμίαντος, ὁ ἄυλος, ὁ μόνος, ὁ εἷς, ὁ ἀμετάβολος, ὁ εἰλικρινής, ὁ ἄδολος, ὁ ἀόργητος, ὁ πάσης λεγομένης ἢ νοουμένης ἡμῖν προσηγορίας ἀνώτερος καὶ ὑψηλότερος θεὸς ἡμῶν Ἰησοῦς Χριστός·
][
  / λυπέω: grieve; _pass._ be grieved
  / εὔσπλαγχνος _-ον_: compassionate
  / ἐλεήμων _-ον_: merciful
  / ἀμίαντος _-ον_: undefiled
  / ἄυλος _-ον_: without matter
  / ἀμετάβολος _-ον_: unchanging
  / εἰλικρινής _-ές_: pure
  / ἄδολος _-ον_: without deceit
  / ἀόργητος _-ον_: free from anger
  / νοέω: think
  / προσηγορία _-ας, ἡ_: name, title
  / ἀνώτερος _-α, -ον + gen._: higher than
  / ὑψηλότερος _-α, -ον_: loftier
][
  - Μὴ λυπείσθω: compare “do not grieve the Holy Spirit of God” (Ephesians 4:30; my comparison).
  - The whole list describes “our God”, who is “Jesus Christ”: in these Acts Jesus is simply God.
  - Χριστός is left out by two manuscripts and the Syriac and Armenian versions; Zahn deletes it, “perhaps rightly” (Bonnet). Three manuscripts and the Syriac leave out ὁ ἄυλος.
]

// 6
#passage()[
  εὐφραινέσθω σὺν ἡμῖν καλῶς ἡμῶν πολιτευομένων, χαιρέτω καθαρῶς βιούντων ἡμῶν, ἀναπαυέσθω σεμνῶς ἡμῶν ἀναστρεφομένων· ἀμεριμνείτω ἐγκρατῶς ἡμῶν βιούντων, ἡδέσθω κοινωνούντων ἡμῶν, μειδιάτω σωφρονούντων ἡμῶν, εὐωχείσθω φιλούντων ἡμῶν αὐτόν.
][
  / εὐφραίνομαι: be glad
  / πολιτεύομαι: live, conduct oneself
  / βιόω: live
  / ἀναπαύομαι: rest
  / σεμνῶς: reverently
  / ἀναστρέφομαι: live, behave
  / ἀμεριμνέω: be free from care
  / ἐγκρατῶς: with self-control
  / ἥδομαι: be pleased
  / κοινωνέω: share, have fellowship
  / μειδιάω: smile
  / σωφρονέω: be sober-minded, chaste
  / εὐωχέομαι: feast
][
  - Each imperative has its genitive absolute: “let him be glad with us when we live well …”.
  - σὺν ἡμῖν: the Syriac and Armenian have “therefore”, and Zahn reads οὖν. For ἡδέσθω Tischendorf and Zahn have ἡδυνέσθω, “let him be delighted”.
]

// 7
#passage()[
  Ταῦτα ὑμῖν, ἀδελφοί, ὁμιλῶ νῦν ἐπειγόμενος πρὸς τὸ προκείμενόν μοι ἔργον ἤδη τελειούμενον ὑπὸ τοῦ κυρίου. Τί γὰρ ἕτερον ἔχοιμι πρὸς ὑμᾶς εἰπεῖν; Ἔχετε τοῦ θεοῦ ἡμῶν τὰ ἐνέχυρα· ἔχετε τοὺς ἀρραβῶνας τῆς ἀγαθωσύνης αὐτοῦ· #fol[206] ἔχετε τὴν ἀπαραίτητον αὐτοῦ παρουσίαν.
][
  / ὁμιλέω: talk, say
  / ἐπείγομαι: hurry
  / πρόκειμαι: lie before, be set before
  / τελειόω: complete
  / ἔχοιμι: opt.; see the notes
  / ἐνέχυρον _-ου, τό_: pledge
  / ἀρραβών _-ῶνος, ὁ_: pledge, first payment
  / ἀγαθωσύνη _-ης, ἡ_: goodness
  / ἀπαραίτητος _-ον_: that cannot be refused or averted; here perhaps: unfailing
  / παρουσία _-ας, ἡ_: presence; coming
][
  - τὸ … ἔργον ἤδη τελειούμενον: “the work already being completed by the Lord”, his death. Bonnet compares John 17:4, “having accomplished the work which you gave me to do”.
  - τί … ἔχοιμι εἰπεῖν: the optative without ἄν, as often in later Greek: “what else could I say?”
  - ἀπαραίτητον: P, W and A have other words (ἀπόληπτον and the like), the Syriac “that cannot be averted by prayer”. Bonnet suggests ἀνεπίλειπτον, “unfailing”, with one question mark.
  - Γ leaves out ἔχετε τοὺς ἀρραβῶνας … αὐτοῦ.
]

// 8
#passage()[
  Εἰ μὲν οὖν μηκέτι ἁμαρτάνετε, ἃ ἐν ἀγνοίᾳ ἐπράξατε ἀφίησιν ὑμῖν· εἰ δὲ καὶ αὐτὸν ἐγνωκότες καὶ ὑπ’ αὐτοῦ ἐλεηθέντες ἐν τοῖς ὁμοίοις πάλιν ἀναστρέφεσθε, καὶ τὰ πρότερα ὑμῖν λογισθήσεται καὶ οὐχ ἕξετε μέρος ἢ ἔλεος ἐνώπιον αὐτοῦ.»
][
  / μηκέτι: no longer
  / ἄγνοια _-ας, ἡ_: ignorance
  / ἀφίημι _3 sg. ἀφίησι_: forgive (τινί τι)
  / ἐγνωκώς: perf. part. of γιγνώσκω
  / ἐλεέω _aor. pass. ἠλεήθην_: have mercy on
  / ἐν τοῖς ὁμοίοις: in the same ways
  / λογίζομαι _fut. pass. λογισθήσομαι_: reckon, count (against)
  / μέρος _-ους, τό_: share
  / ἔλεος _-ους, τό_: mercy
  / ἐνώπιον _+ gen._: before
][
  - The subject of ἀφίησιν is the Lord.
  - Bonnet compares 1 John 2:4: “he who says ‘I know him’ and does not keep his commandments is a liar”.
  - B adds: “but you will be handed over to eternal fire. But if you keep watch, you will escape the eternal fire and the enemy Satan and his snares, and you will receive eternal life in heaven” (my translation).
]

// 9
#passage(head: [Chapter 108])[
  Καὶ εἰπὼν ταῦτα πρὸς αὐτοὺς ηὔξατο οὕτως· «Ὁ τὸν στέφανον τοῦτον πλέξας τῇ σῇ πλοκῇ, Ἰησοῦ· ὁ τὰ πολλὰ ταῦτα ἄνθη εἰς τὸ ἀδιάπνευστόν σου ἄνθος τοῦ προσώπου ἐναρμόσας, ὁ ἐγκατασπείρας τοὺς λόγους τούτους· ὁ μόνος κηδεμὼν τῶν σῶν δούλων καὶ ἰατρὸς δωρεὰν ἰώμενος·
][
  / εὔχομαι _aor. ηὐξάμην_: pray
  / στέφανος _-ου, ὁ_: crown, wreath
  / πλέκω _aor. ἔπλεξα_: weave, plait
  / πλοκή _-ῆς, ἡ_: weaving
  / ἄνθος _-ους, τό_: flower
  / ἀδιάπνευστος _-ον_: not breathed through; perhaps: unfading, whose scent does not escape (my guess)
  / ἐναρμόζω _aor. ἐνήρμοσα_: fit in
  / ἐγκατασπείρω _aor. ἐγκατέσπειρα_: sow in
  / κηδεμών _-όνος, ὁ_: guardian
  / ἰατρός _-οῦ, ὁ_: physician
  / δωρεάν: freely, without payment
  / ἰάομαι: heal
][
  - The crown is perhaps the community, whose members are the flowers woven into it (my reading).
  - τοῦ προσώπου is left out by three manuscripts and two versions; Zahn deletes it.
  - ἐγκατασπείρας has no object of place: A adds μοι, “in me”; Bonnet suggests adding μου τῇ ψυχῇ or ἡμῶν ταῖς ψυχαῖς, “in my soul”, “in our souls”, with two question marks.
]

// 10
#passage()[
  ὁ μόνος εὐεργέτης καὶ ἀνυπερήφανος, ὁ μόνος ἐλεήμων καὶ φιλάνθρωπος, ὁ μόνος σωτὴρ καὶ δίκαιος, ὁ ἀεὶ ὁρῶν τὰ πάντων καὶ ἐν πᾶσιν ὢν καὶ πανταχοῦ παρὼν καὶ τὰ πάντα #fol[207] περιέχων καὶ πληρῶν τὰ πάντα, Χριστὲ Ἰησοῦ, θεὲ κύριε,
][
  / εὐεργέτης _-ου, ὁ_: benefactor
  / ἀνυπερήφανος _-ον_: without arrogance
  / φιλάνθρωπος _-ον_: loving mankind
  / σωτήρ _-ῆρος, ὁ_: saviour
  / τὰ πάντων: the affairs of all
  / πανταχοῦ: everywhere
  / πάρειμι: be present
  / περιέχω: surround, encompass
  / πληρόω: fill
][
  - V has πατήρ, “father”, for σωτήρ, which Lipsius approves; the Latin and Armenian versions have “saviour”. For εὐεργέτης the Syriac has “minister” (Bonnet: did it read ὑπηρέτης?).
  - θεέ: the vocative of θεός in later Greek; classical Greek uses the nominative, ὦ θεός.
]

// 11
#passage()[
  ὁ ταῖς σαῖς δωρεαῖς καὶ τῷ σῷ ἐλέει περισκεπάζων τοὺς ἐπὶ σὲ ἐλπίζοντας, ὁ ἐπιστάμενος ἀκριβῶς τοῦ πανταχῇ ἡμῶν ἀντιδίκου τὰς τέχνας τάς τε ἐπηρείας πάσας ἃς καθ’ ἡμῶν ἐπιβουλεύει· σὺ μόνος, κύριε, βοήθησον ἐν τῇ ἐπισκοπῇ σου τοῖς σοῖς δούλοις. Ναί, κύριε.»
][
  / περισκεπάζω: cover, protect
  / ἐλπίζω ἐπί _+ acc._: hope in
  / ἀκριβῶς: exactly
  / πανταχῇ: everywhere
  / ἀντίδικος _-ου, ὁ_: adversary, the devil
  / τέχνη _-ης, ἡ_: craft; trick
  / ἐπήρεια _-ας, ἡ_: spiteful attack
  / ἐπιβουλεύω: plot
  / βοηθέω _+ dat._: help
  / ἐπισκοπή _-ῆς, ἡ_: care, oversight
  / ναί: yes, truly
][
  - τοῦ πανταχῇ ἡμῶν ἀντιδίκου: “of our adversary, who is everywhere”.
  - Most witnesses leave out ναὶ κύριε; Bonnet asks whether to delete it.
]

// 12
#passage(head: [Chapter 109])[
  Καὶ αἰτήσας ἄρτον εὐχαρίστησεν οὕτως· «Τίνα αἶνον ἢ ποίαν προσφορὰν ἢ τίνα εὐχαριστίαν κλῶντες τὸν ἄρτον τοῦτον ἐπονομάσωμεν, ἀλλ’ ἢ σὲ μόνον, κύριε Ἰησοῦ;
][
  / αἰτέω: ask for
  / εὐχαριστέω _aor. ηὐχαρίστησα_: give thanks; here printed εὐχαρίστησεν
  / αἶνος _-ου, ὁ_: praise
  / προσφορά _-ᾶς, ἡ_: offering
  / εὐχαριστία _-ας, ἡ_: thanksgiving
  / κλάω: break
  / ἐπονομάζω: name (over something)
  / ἀλλ’ ἤ: except, but
][
  - εὐχαρίστησεν without the augment, as Bonnet prints it; P and W have ηὐχαρίστησεν. Such forms are common in later Greek.
  - ἐπονομάσωμεν: deliberative subjunctive, “what praise … shall we name”. Over this bread they name no other praise than Jesus himself (my reading).
  - There is bread, but no cup.
  - Several witnesses leave out κύριε; Bonnet asks whether to delete it.
]

// 13
#passage()[
  Δοξάζομέν σου τὸ λεχθὲν ὑπὸ τοῦ πατρὸς ὄνομα. Δοξάζομέν σου τὸ λεχθὲν διὰ υἱοῦ ὄνομα. Δοξάζομέν σου τὴν εἴσοδον τῆς θύρας. Δοξάζομέν σου τὴν δειχθεῖσαν ἡμῖν διὰ σοῦ ἀνάστασιν. Δοξάζομέν σου τὴν ὁδόν.
][
  / δοξάζω: glorify
  / λεχθείς _-εῖσα, -έν_: aor. part. pass. of λέγω: spoken; called
  / εἴσοδος _-ου, ἡ_: entrance
  / θύρα _-ας, ἡ_: door
  / δειχθείς: aor. part. pass. of δείκνυμι
  / ἀνάστασις _-εως, ἡ_: resurrection
][
  - σου goes with the nouns: “your name”, “your entrance”.
  - The names come from the Gospel of John: “I am the door” (10:9), “I am the resurrection” (11:25), “I am the way” (14:6). In ch. 98 the cross of light is given the same kind of names (my comparison).
  - ὑπὸ τοῦ πατρός: the Syriac leaves out ὑπό; Corssen conjectures ἀπό.
]

// 14
#passage()[
  Δοξάζομέν σου τὸν σπόρον, τὸν λόγον, τὴν χάριν, τὴν πίστιν, τὸ ἅλας, τὸν ἄλεκτον μαργαρίτην, #fol[208] τὸν θησαυρόν, τὸ ἄροτρον, τὴν σαγήνην, τὸ μέγεθος, τὸ διάδημα, τὸν δι’ ἡμᾶς λεχθέντα υἱὸν ἀνθρώπου, τὸν χαρισάμενον ἡμῖν τὴν ἀλήθειαν, τὴν ἀνάπαυσιν, τὴν γνῶσιν, τὴν δύναμιν, τὴν ἐντολήν, τὴν παρρησίαν, τὴν ἐλπίδα, τὴν ἀγάπην, τὴν ἐλευθερίαν, τὴν εἰς σὲ καταφυγήν.
][
  / σπόρος _-ου, ὁ_: seed
  / ἅλας _-ατος, τό_: salt
  / ἄλεκτος _-ον_: unspeakable
  / μαργαρίτης _-ου, ὁ_: pearl
  / θησαυρός _-οῦ, ὁ_: treasure
  / ἄροτρον _-ου, τό_: plough
  / σαγήνη _-ης, ἡ_: drag-net
  / μέγεθος _-ους, τό_: greatness
  / διάδημα _-ατος, τό_: diadem, crown
  / χαρίζομαι _aor. ἐχαρισάμην_: grant
  / παρρησία _-ας, ἡ_: boldness, freedom of speech
  / ἐλευθερία _-ας, ἡ_: freedom
  / καταφυγή _-ῆς, ἡ_: refuge
][
  - Images from the Gospels: the seed (Mark 4), the salt (Matthew 5:13), the plough (Luke 9:62), and, as Bonnet notes, the pearl, the treasure and the net (Matthew 13:44–47); “the word” is John 1:1 (Bonnet). The others are my comparisons.
  - τὸν … λεχθέντα υἱὸν ἀνθρώπου: “who for our sake was called Son of Man” (Bonnet compares John 5:27, Mark 8:38 and others).
  - τὸν ἄλεκτον: the manuscripts have ἄληκτον, “unceasing”, ἐκλεκτόν, “chosen”, and ἀληθινόν, “true”; Bonnet asks whether τὸν ἄλεκτον is τὸ ἅλας written a second time by mistake (two question marks). For τὴν πίστιν the Armenian has “grain” (Bonnet: τὸν σῖτον??).
  - Many witnesses leave out τὸν χαρισάμενον ἡμῖν; Bonnet asks whether to delete it, “but compare εἰς σέ” later in the sentence.
]

// 15
#passage()[
  Σὺ γὰρ εἶ μόνος, κύριε, ἡ ῥίζα τῆς ἀθανασίας καὶ ἡ πηγὴ τῆς ἀφθαρσίας καὶ ἡ ἕδρα τῶν αἰώνων, λεχθεὶς ταῦτα πάντα δι’ ἡμᾶς νῦν, ὅπως καλοῦντές σε διὰ τούτων γνωρίζωμέν σου τὸ μέγεθος, ἀθεώρητον ἡμῖν ἐπὶ τοῦ παρόντος ὑπάρχον, καθαροῖς δὲ θεωρητὸν μόνον ἐν τῷ μόνῳ σου ἀνθρώπῳ εἰκονιζόμενον.»
][
  / ῥίζα _-ης, ἡ_: root
  / ἀθανασία _-ας, ἡ_: immortality
  / πηγή _-ῆς, ἡ_: spring
  / ἀφθαρσία _-ας, ἡ_: incorruptibility
  / ἕδρα _-ας, ἡ_: seat, foundation
  / αἰών _-ῶνος, ὁ_: age; pl. the ages, eternity
  / γνωρίζω: come to know
  / ἀθεώρητος _-ον_: invisible
  / ἐπὶ τοῦ παρόντος: for the present
  / ὑπάρχω: be
  / θεωρητός _-ή, -όν_: visible
  / εἰκονίζω: portray, represent in an image
][
  - λεχθεὶς ταῦτα πάντα δι’ ἡμᾶς: “called all these names for our sake”: the names are for us, who cannot see his greatness.
  - The last words are hard: “visible only to the pure, portrayed in your only man”; probably the human form of Jesus (my reading). Tischendorf read υἱῷ, “son”, for ἀνθρώπῳ; Γ has θεωρούμενον for εἰκονιζόμενον.
  - Four manuscripts add “look upon those who have believed in you in truth”, and three of them “bless this bread, and us through it”.
]

// 16
#passage(head: [Chapter 110])[
  Καὶ κλάσας τὸν ἄρτον ἐπέδωκεν πᾶσιν ἡμῖν, ἑκάστῳ τῶν ἀδελφῶν ἐπευχόμενος ἄξιον ἔσεσθαι αὐτὸν τῆς τοῦ κυρίου χάριτος καὶ τῆς ἁγιωτάτης εὐχαριστίας. Γευσάμενος #fol[209] δὲ καὶ αὐτὸς ὁμοίως καὶ εἰρηκώς· «Κἀμοὶ μέρος ἔστω μεθ’ ὑμῶν», καὶ «Εἰρήνη μεθ’ ὑμῶν, ἀγαπητοί»,
][
  / ἐπιδίδωμι _aor. ἐπέδωκα_: hand out
  / ἐπεύχομαι _+ dat._: pray for
  / ἄξιος _-α, -ον + gen._: worthy of
  / ἔσεσθαι: fut. inf. of εἰμί
  / ἁγιώτατος _-η, -ον_: most holy
  / εὐχαριστία _-ας, ἡ_: here: the Eucharist
  / γεύομαι: taste
  / κἀμοί: καὶ ἐμοί
][
  - ἄξιον ἔσεσθαι αὐτόν: “that he would be worthy”: accusative and infinitive after ἐπευχόμενος.
  - The sentence runs on into ch. 111: the participles γευσάμενος and εἰρηκώς have their main verb in μετὰ ταῦτα ἔφη.
  - Κἀμοὶ μέρος ἔστω μεθ’ ὑμῶν: “let me too have a share with you”.
  - After ἀγαπητοί V adds “he dismissed them all in peace”, and the Ethiopic “and dismissed them to their own homes”: “rightly?” (Bonnet).
]

// 17
#passage(head: [Chapter 111])[
  μετὰ ταῦτα ἔφη τῷ Βήρῳ· «Παραλαβών τινας σὺν σοὶ ἄνδρας δύο ἔχοντας κοφίνους καὶ σκαφεῖα ἀκολούθησόν μοι». Ὁ δὲ Βῆρος μὴ μελλήσας διεπράξατο ὃ ἐκελεύσθη ὑπὸ τοῦ δούλου τοῦ θεοῦ Ἰωάννου.
][
  / παραλαμβάνω _aor. παρέλαβον_: take along
  / κόφινος _-ου, ὁ_: basket
  / σκαφεῖον _-ου, τό_: spade
  / ἀκολουθέω _+ dat._: follow
  / μέλλω _aor. ἐμέλλησα_: hesitate, delay
  / διαπράττομαι _aor. διεπραξάμην_: carry out
  / κελεύω _aor. pass. ἐκελεύσθην_: command
][
  - Βῆρος is the Latin name Verus: Οὐῆρος in Q and in Γ; βήρρος in B, βίρρος in U.
  - Instead of μετὰ ταῦτα ἔφη τῷ Βήρῳ, Γ has a scene in which John makes Eutyches, “also called Verus”, deacon and entrusts him with the flock of Christ, until his martyrdom. Q has a similar scene (passage 37).
  - τινας … ἄνδρας δύο: “some men, two of them”.
]

// 18
#passage()[
  Προελθὼν οὖν ὁ μακάριος Ἰωάννης τῆς οἰκίας ἐβάδιζε πρὸ τῶν πυλῶν, εἰρηκὼς τοῖς πλείοσιν #fol[210] ἀποστῆναι ἀπ’ αὐτοῦ· καὶ γενόμενος εἴς τι μνημεῖον ἀδελφοῦ ἡμῶν ἔφη τοῖς νεανίσκοις· «Σκάψατε ⟨ὧδε⟩, τέκνα». Κἀκεῖνοι ἔσκαπτον. Ὁ δὲ μᾶλλον ἐπέκειτο αὐτοῖς λέγων· «Βαθύτερον ἔστω τὸ σκάμμα».
][
  / προέρχομαι _aor. προῆλθον + gen._: go out of
  / μακάριος _-α, -ον_: blessed
  / βαδίζω: walk
  / πύλη _-ης, ἡ_: gate
  / οἱ πλείονες: the greater number, most
  / ἀφίσταμαι _aor. ἀπέστην_: go away
  / μνημεῖον _-ου, τό_: tomb
  / νεανίσκος _-ου, ὁ_: young man
  / σκάπτω: dig
  / ὧδε: here
  / ἐπίκειμαι _+ dat._: press, urge on
  / βαθύς _-εῖα, -ύ_: deep
][
  - ⟨ὧδε⟩ is in M and the Coptic and Ethiopic versions: “perhaps true” (Bonnet).
  - εἰρηκώς, perfect participle, is used like the aorist εἰπών. εἴς τι μνημεῖον: εἰς for πρός, “to a tomb”.
  - The place differs in the witnesses: V “in the middle of the city”; Metaphrastes “up a mountain, where his church now stands”.
  - τέκνα: “children”, an affectionate address.
]

// 19
#passage()[
  Κἀκείνων σκαπτόντων ὡμίλει αὐτοῖς τὸν λόγον τοῦ θεοῦ καὶ προετρέπετο τοὺς σὺν αὐτῷ ἀπὸ τῆς οἰκίας ἐξεληλυθότας, οἰκοδομῶν καὶ καταρτίζων αὐτοὺς ἐπὶ τὸ τοῦ θεοῦ μέγεθος καὶ ἐπευχόμενος ἑκάστῳ ἡμῶν.
][
  / ὁμιλέω _+ dat._: talk with
  / προτρέπομαι: exhort
  / ἐξεληλυθώς: perf. part. of ἐξέρχομαι
  / οἰκοδομέω: build up, edify
  / καταρτίζω: equip, make complete
][
  - ὡμίλει … τὸν λόγον: “he spoke the word of God to them”.
  - ἑκάστῳ ἡμῶν: the narrator was among them.
]

// 20
#passage()[
  Ὡς δὲ ἐτέλεσαν τὸ σκάμμα οἱ νεανίσκοι καθὼς ἠβουλήθη, ἡμῶν μηδὲν εἰδότων ἀποδύεται τὰ ἱμάτια αὐτοῦ ἃ ἠμφίεστο καὶ ἐπιβάλλει αὐτὰ ὥσπερ τινὰ στρωμνὴν ἐν τῷ βάθει τοῦ σκάμματος, καὶ ἐν μόνῳ τῷ δικροσσίῳ στὰς ἀνατείνας τὰς χεῖρας ηὔξατο οὕτως·
][
  / τελέω _aor. ἐτέλεσα_: finish
  / βούλομαι _aor. ἠβουλήθην_: wish
  / εἰδώς _-υῖα, -ός_: part. of οἶδα
  / ἀποδύομαι: take off
  / ἀμφιέννυμαι _plpf. ἠμφιέσμην_: wear
  / ἐπιβάλλω: put on
  / στρωμνή _-ῆς, ἡ_: bed, bedding
  / βάθος _-ους, τό_: depth, bottom
  / δικρόσσιον _-ου, τό_: a garment fringed on both sides; here probably a linen undergarment (my guess)
  / ἵστημι _aor. part. στάς_: stand
  / ἀνατείνω _aor. ἀνέτεινα_: stretch up
][
  - ἡμῶν μηδὲν εἰδότων: “while we knew nothing (of what he meant to do)”.
  - ἀποδύεται, ἐπιβάλλει: historic presents.
  - δικροσσίῳ: δικροσίῳ V and U, διακρουσίῳ R, διχροσίῳ Γ; Bonnet compares the use of the word earlier in the Acts (187, 3).
  - After χεῖρας the Ethiopic adds “looking towards the east”; compare ch. 115.
]

// 21
#passage(head: [Chapter 112])[
  «Ὁ ἐκλεξάμενος ἡμᾶς εἰς ἀποστολὴν ἐθνῶν· ὁ πέμψας ἡμᾶς εἰς τὴν οἰκουμένην θεός· ὁ δείξας ἑαυτὸν διὰ τοῦ νόμου καὶ τῶν προφητῶν· ὁ μὴ ἠρεμήσας πώποτε ἀλλὰ ἀεὶ σῴζων ἀπὸ καταβολῆς κόσμου τοὺς δυναμένους σωθῆναι· ὁ διὰ πάσης φύσεως ἑαυτὸν γνωρίσας·
][
  / ἐκλέγομαι _aor. ἐξελεξάμην_: choose
  / ἀποστολή _-ῆς, ἡ_: mission
  / ἔθνη _-ῶν, τά_: the nations, the gentiles
  / οἰκουμένη _-ης, ἡ_: the inhabited world
  / ἠρεμέω _aor. ἠρέμησα_: be at rest
  / πώποτε: ever
  / καταβολὴ κόσμου: the foundation of the world
  / φύσις _-εως, ἡ_: nature
  / γνωρίζω: make known
][
  - For τοῦ νόμου καὶ τῶν προφητῶν, Γ and the Syriac have τῶν ἀποστόλων, “the apostles”: “strange indeed” (Bonnet).
  - In this prayer God is addressed with ὁ and a participle, then with σύ and σοῦ (σοὺς λόγους, ἐπὶ σέ).
]

// 22
#passage()[
  ὁ καὶ μέχρι ζῴων ἑαυτὸν κηρύξας· ὁ τὴν ἔρημον καὶ ἀγριωθεῖσαν ψυχὴν ἥμερον καὶ ἡσύχιον ποιήσας· ὁ διψώσῃ αὐτῇ τοὺς σοὺς λόγους ἑαυτὸν δούς· ὁ νεκρουμένῃ αὐτῇ ἐν τάχει ὀφθείς· ὁ βυθιζομένῃ αὐτῇ εἰς ἀνομίαν νόμος φανείς· ὁ νενικημένῃ αὐτῇ ὑπὸ τοῦ Σατανᾶ ἐμφανισθείς·
][
  / μέχρι _+ gen._: as far as, even to
  / ζῷον _-ου, τό_: animal
  / κηρύσσω _aor. ἐκήρυξα_: proclaim
  / ἔρημος _-ον_: desolate
  / ἀγριόω _aor. pass. ἠγριώθην_: make wild
  / ἥμερος _-ον_: tame
  / ἡσύχιος _-ον_: quiet
  / διψάω _+ acc._: thirst for
  / νεκρόω: put to death
  / ἐν τάχει: quickly
  / ὀφθείς: aor. part. pass. of ὁράω, having appeared
  / βυθίζομαι: sink
  / ἀνομία _-ας, ἡ_: lawlessness
  / φανείς: aor. part. of φαίνομαι
  / νικάω: conquer
  / ἐμφανίζομαι _aor. ἐνεφανίσθην_: appear
][
  - μέχρι ζῴων: in the _Acts of John_ even animals obey John: the partridge (chs. 56–57) and the bugs in the inn (chs. 60–61) (my note).
  - The soul is the person of the following datives: διψώσῃ αὐτῇ τοὺς σοὺς λόγους, “to her when she thirsted for your words”.
  - For ἑαυτόν, V and U have “the drink of eternal life”; for ἐν τάχει, R has ἐν τάφῳ, “in the tomb”.
]

// 23
#passage()[
  ὁ νικήσας τὸν ἀντίδικον αὐτῆς ἐπὶ σὲ καταφυγούσης· ὁ δοὺς αὐτῇ τὴν σὴν χεῖρα καὶ ἀνεγείρας τῶν ἐν ᾅδου πραγμάτων· ὁ μὴ ἐάσας αὐτὴν ἐν σώματι πολιτεύεσθαι· ὁ δείξας αὐτῇ τὸν ἴδιον ἐχθρόν· ὁ τὴν ἐπὶ σὲ γνῶσιν #fol[212] καθαρὰν πεποιημένος, θεὲ Ἰησοῦ·
][
  / καταφεύγω _aor. κατέφυγον_: flee for refuge
  / ἀνεγείρω _aor. ἀνήγειρα_: raise up
  / ᾅδης _-ου, ὁ_: Hades; ἐν ᾅδου: in Hades
  / ἐάω _aor. εἴασα_: let
  / πολιτεύομαι: live
  / ἐχθρός _-οῦ, ὁ_: enemy
  / πεποιημένος: perf. part. mid. of ποιέω
][
  - αὐτῆς … καταφυγούσης: “her adversary, when she had fled to you”.
  - ἀνεγείρας τῶν ἐν ᾅδου πραγμάτων: “raised her up out of the affairs of Hades”, a genitive of separation (my reading). B has πταισμάτων, “stumblings”.
  - ὁ μὴ ἐάσας αὐτὴν ἐν σώματι πολιτεύεσθαι: “who did not let her live in (the ways of) the body” (my reading).
  - τὴν ἐπὶ σὲ γνῶσιν: “the knowledge of you”.
]

// 24
#passage()[
  ὁ τῶν ὑπερουρανίων πατήρ· ὁ τῶν ἐπουρανίων δεσπότης· ὁ τῶν αἰθερίων νόμος καὶ τῶν ἀερίων δρόμος· ὁ τῶν ἐπιγείων φύλαξ καὶ τῶν ὑπογείων φόβος καὶ τῶν ἰδίων χάρις· δέξαι καὶ τοῦ σοῦ Ἰωάννου τὴν ψυχὴν τάχα ἠξιωμένην ὑπὸ σοῦ ⟨Ἰησοῦ⟩.
][
  / ὑπερουράνιος _-ον_: above the heavens
  / ἐπουράνιος _-ον_: heavenly
  / δεσπότης _-ου, ὁ_: master
  / αἰθέριος _-α, -ον_: of the upper air
  / ἀέριος _-α, -ον_: of the (lower) air
  / δρόμος _-ου, ὁ_: course
  / ἐπίγειος _-ον_: on the earth
  / φύλαξ _-ακος, ὁ_: guard
  / ὑπόγειος _-ον_: under the earth
  / οἱ ἴδιοι: one’s own people
  / δέχομαι _aor. imp. δέξαι_: receive
  / τάχα: perhaps; quickly
  / ἀξιόω _perf. pass. ἠξίωμαι_: count worthy
][
  - The world in layers, from above the heavens down to under the earth.
  - ⟨Ἰησοῦ⟩: the Syriac has “Jesus”, and Zahn adds it, “perhaps rightly” (Bonnet).
  - After δεσπότης the Syriac adds “and God of those in heaven”, which Zahn put in his text. Before φόβος Bonnet thinks words may be missing, such as ὁ τῶν ἐναντίων, “(the terror) of the adversaries” (two question marks).
  - τάχα ἠξιωμένην: “which has perhaps been counted worthy”, or “soon”; B has ταχέως, “quickly”, and three manuscripts add ἤδη, “already”.
]

// 25
#passage(head: [Chapter 113])[
  Ὁ κἀμὲ φυλάξας μέχρι τῆς ἄρτι ὥρας καθαρὸν ἑαυτῷ καὶ ἀμιγῆ μίξεως γυναικός· ὁ θέλοντί μοι ἐν νεότητι γῆμαι ἐπιφανεὶς καὶ εἰρηκώς μοι· “Χρῄζω σου, Ἰωάννη”·
][
  / κἀμέ: καὶ ἐμέ
  / φυλάσσω _aor. ἐφύλαξα_: keep
  / ἄρτι: just now; ἡ ἄρτι ὥρα: the present hour
  / ἀμιγής _-ές + gen._: unmixed with, untouched by
  / μίξις _-εως, ἡ_: intercourse
  / νεότης _-ητος, ἡ_: youth
  / γαμέω _aor. ἔγημα, inf. γῆμαι_: marry (of the man)
  / ἐπιφαίνομαι _aor. part. ἐπιφανείς_: appear
  / χρῄζω _+ gen._: need
][
  - θέλοντί μοι … ἐπιφανείς: “who appeared to me when I wanted to marry in my youth”.
  - The Armenian leaves out everything about John’s marriage, from ὁ θέλοντι to the first μοι on p. 213.
]

// 26
#passage()[
  ὁ καὶ ἀσθένειάν μοι σωματικὴν προοικονομήσας· ὁ τρίτον μου βουληθέντος γῆμαι παραυτίκα ἐμποδίσας με°, ἔπειτα δὲ ἡμέρας ὥρᾳ τρίτῃ ἐν θαλάσσῃ εἰρηκώς μοι· “Ἰωάννη, εἰ μὴ ἦς ἐμός, εἴασα ἄν σε γῆμαι”·
][
  / ἀσθένεια _-ας, ἡ_: weakness, illness
  / σωματικός _-ή, -όν_: of the body
  / προοικονομέω: arrange beforehand
  / τρίτον: for the third time
  / παραυτίκα: at once
  / ἐμποδίζω _aor. ἐνεπόδισα_: hinder, prevent
  / ἡμέρας ὥρᾳ τρίτῃ: at the third hour of the day, about nine in the morning
  / ἦς: you were, for ἦσθα
][
  - #ms[ἐμποδίσας μοι. με is the reading of B: “perhaps rightly”.]
  - For ἀσθένειάν μοι, three manuscripts have “an illness when I was already marrying” (R: “about to marry”). The Syriac: “who chose for me barrenness of body, when three times, disobedient, I wanted to take a wife”.
  - μου βουληθέντος: genitive absolute, “when I wanted to marry a third time”.
  - εἰ μὴ ἦς … εἴασα ἄν: unreal condition, “if you were not mine, I would have let you marry”.
]

// 27
#passage()[
  ὁ πηρώσας με δύο ἔτη, πενθεῖν καὶ δεῖσθαί σου παρασχόμενος· ὁ τῷ τρίτῳ ἔτει ἐπανοίξας μοι τοῦ #fol[213] νοὸς τὰς ὄψεις καὶ τοὺς φαινομένους ὀφθαλμοὺς χαρισάμενός μοι· ὁ διαβλέψαντός μου καὶ τὸ ἀτενίσαι γυναικὶ ἐπαχθές μοι διαγράψας·
][
  / πηρόω: maim; here: blind
  / ἔτος _-ους, τό_: year
  / πενθέω: mourn
  / παρέχομαι: here: make (me do something), give occasion to
  / ἐπανοίγω _aor. ἐπανέῳξα, later ἐπήνοιξα_: open
  / νοῦς _gen. νοός (= νοῦ), ὁ_: mind
  / ὄψις _-εως, ἡ_: sight; pl. eyes
  / φαινόμενος: visible
  / διαβλέπω: see clearly, see again
  / ἀτενίζω _+ dat._: gaze at
  / ἐπαχθής _-ές_: hateful, burdensome
  / διαγράφω: mark out, prescribe
][
  - δεῖσθαί σου: “to pray to you”.
  - τοῦ νοὸς τὰς ὄψεις … τοὺς φαινομένους ὀφθαλμούς: first the eyes of the mind, then the visible eyes, those of the body.
  - διαβλέψαντός μου: genitive absolute, “when I saw again”. τὸ ἀτενίσαι γυναικί is the object: “made even gazing at a woman hateful to me”.
]

// 28
#passage()[
  ὁ τῆς προσκαίρου φαντασίας ῥυσάμενός με καὶ εἰς τὴν ἀεὶ μένουσαν ⟨ζωὴν⟩ ὁδηγήσας με· ὁ τῆς ἐν σαρκὶ ῥυπαρᾶς μανίας χωρίσας με· ὁ τοῦ πικροῦ θανάτου στερήσας με, ἐπὶ δὲ σὲ καταστήσας με μόνον·
][
  / πρόσκαιρος _-ον_: lasting only a time
  / φαντασία _-ας, ἡ_: appearance, illusion
  / ῥύομαι _aor. ἐρρυσάμην + gen._: rescue from
  / ὁδηγέω: lead
  / σάρξ _σαρκός, ἡ_: flesh
  / ῥυπαρός _-ά, -όν_: filthy
  / μανία _-ας, ἡ_: madness
  / χωρίζω _+ gen._: separate from
  / πικρός _-ά, -όν_: bitter
  / στερέω _aor. ἐστέρησα + gen._: deprive of
  / καθίστημι _aor. κατέστησα_: set, establish
][
  - ⟨ζωὴν⟩: in R and the Armenian; Lipsius approves it, and Bonnet says that “something certainly seems to have dropped out”.
  - τοῦ πικροῦ θανάτου στερήσας με: literally “who deprived me of bitter death”, that is, spared me it. B has χωρίσας; Zahn reads σώσας, “saved”.
]

// 29
#passage()[
  ὁ τὴν ἀπόκρυφον νόσον τῆς ψυχῆς μου φιμώσας καὶ τὴν φανερὰν πρᾶξιν ἐκκόψας· ὁ θλίψας καὶ ἐξορίσας τὸν ἐν ἐμοὶ στασιάζοντα· ὁ ἄσπιλόν μου τὴν πρὸς σὲ φιλίαν τηρήσας°· ὁ ἄθραυστόν μου τὴν πρὸς σὲ πορείαν καταρτίσας· ὁ ἀνενδοίαστόν μου τὴν εἰς σὲ πίστιν δούς· ὁ καθαράν μου τὴν εἰς σὲ γνώμην ὑπογράψας·
][
  / ἀπόκρυφος _-ον_: hidden
  / νόσος _-ου, ἡ_: disease
  / φιμόω: muzzle, silence
  / φανερός _-ά, -όν_: open, visible
  / ἐκκόπτω: cut out
  / θλίβω _aor. ἔθλιψα_: press hard, crush
  / ἐξορίζω: banish
  / στασιάζω: rebel
  / ἄσπιλος _-ον_: spotless
  / τηρέω: keep
  / ἄθραυστος _-ον_: unbroken
  / πορεία _-ας, ἡ_: journey
  / ἀνενδοίαστος _-ον_: without doubt
  / γνώμη _-ης, ἡ_: mind, purpose
  / ὑπογράφω: trace out
][
  - #ms[καταστήσας, the word just used in the passage before. τηρήσας is the reading of B, and the Syriac has “you kept”: “perhaps rightly, certainly better”.]
  - The adjectives are predicative: “who kept my love for you spotless, who made my journey to you unbroken …”.
  - The Coptic has the clause ὁ ἄσπιλόν … after καταρτίσας, “not badly” (Bonnet).
]

// 30
#passage()[
  ὁ τῶν ἔργων ἑκάστῳ τὸν ἐπάξιον ἀποδιδοὺς μισθόν· ὁ ἐγκαταθέμενός μου τῇ ψυχῇ μηδὲν ἔχειν κτῆμα ἢ σὲ μόνον· τί γὰρ σοῦ τιμιώτερον; Νῦν οὖν, κύριε, ὅτε ἣν ἐπιστεύθην οἰκονομίαν #fol[214] παρὰ σοῦ ἐτέλεσα, καταξίωσόν με τῆς σῆς ἀναπαύσεως, τὸ ἐν σοὶ τέλος χαριζόμενός μοι, ὅπερ ἐστὶν ἄρρητος καὶ ἄφθεγκτος σωτηρία.
][
  / ἐπάξιος _-α, -ον_: deserved
  / ἀποδίδωμι: pay
  / μισθός _-οῦ, ὁ_: wages, reward
  / ἐγκατατίθεμαι _aor. ἐγκατεθέμην_: put into
  / κτῆμα _-ατος, τό_: possession
  / τίμιος _-α, -ον_: precious
  / πιστεύομαι _aor. ἐπιστεύθην + acc._: be entrusted with
  / καταξιόω _+ gen._: count worthy of
  / ἄρρητος _-ον_: unspeakable
  / ἄφθεγκτος _-ον_: unutterable
  / σωτηρία _-ας, ἡ_: salvation
][
  - τῶν ἔργων ἑκάστῳ: “for each of our works”.
  - ἣν ἐπιστεύθην οἰκονομίαν … ἐτέλεσα: the noun stands inside the relative clause, “now that I have finished the task with which I was entrusted by you”. Bonnet compares 1 Corinthians 9:17, οἰκονομίαν πεπίστευμαι.
  - For ὁ τῶν ἔργων … τιμιώτερον V has: “who counted as nothing the delights of the world on earth, beside you, the true pearl”. For ὅπερ … σωτηρία B has “and the unspeakable light”.
]

// 31
#passage(head: [Chapter 114])[
  Καὶ ἐρχομένου μου πρός σε ὑποχωρησάτω πῦρ, νικηθήτω σκότος· ἀτονησάτω χάος· μαρανθήτω κάμινος· σβεσθήτω γέεννα· ἀκολουθησάτωσαν ἄγγελοι, φοβηθήτωσαν δαίμονες· θραυσθήτωσαν ἄρχοντες, δυνάμεις πεσέτωσαν· δεξιοὶ τόποι στηκέτωσαν, ἀριστεροὶ μὴ μενέτωσαν·
][
  / ὑποχωρέω: withdraw
  / σκότος _-ους, τό_: darkness
  / ἀτονέω: grow weak
  / χάος _-ους, τό_: the abyss
  / μαραίνω _aor. pass. ἐμαράνθην_: put out, make wither
  / κάμινος _-ου, ἡ_: furnace
  / σβέννυμι _aor. pass. ἐσβέσθην_: quench
  / γέεννα _-ης, ἡ_: Gehenna, hell
  / θραύω _aor. pass. ἐθραύσθην_: shatter
  / ἄρχων _-οντος, ὁ_: ruler; here a hostile power
  / δεξιός _-ά, -όν_: on the right
  / στήκω: stand, stand firm (later Greek)
  / ἀριστερός _-ά, -όν_: on the left
][
  - ἐρχομένου μου: genitive absolute. John asks for a safe way to God past fire, darkness and hostile powers.
  - Right and left, with powers, rulers and demons, also stand together in ch. 98, at the cross of light (my comparison).
  - For χάος R has σκώληξ, “the worm”. For ἀκολουθησάτωσαν V has ἐντραπήτωσαν, “let them be ashamed”, which Lipsius approves.
]

// 32
#passage()[
  ὁ διάβολος φιμωθήτω, ὁ Σατανᾶς καταγελασθήτω· ὁ θυμὸς αὐτοῦ ἐκκαυθήτω· ἡ μανία αὐτοῦ ἠρεμησάτω· ἡ τιμωρία αὐτοῦ ἀσχημονείτω· ἡ ὁρμὴ αὐτοῦ ὀδυνάσθω· τὰ τέκνα αὐτοῦ παταχθήτω καὶ ὅλη ἡ ῥίζα αὐτοῦ ἀπορρηχθήτω°.
][
  / καταγελάω _aor. pass. κατεγελάσθην_: laugh at
  / θυμός _-οῦ, ὁ_: anger
  / ἐκκαίω _aor. pass. ἐξεκαύθην_: burn out
  / τιμωρία _-ας, ἡ_: vengeance
  / ἀσχημονέω: be disgraced
  / ὁρμή _-ῆς, ἡ_: attack
  / ὀδυνάομαι: suffer pain
  / πατάσσω _aor. pass. ἐπατάχθην_: strike
  / ἀπορρήσσω _aor. pass. ἀπερρήχθην_: tear off; later form of ἀπορρήγνυμι
][
  - #ms[ἀπορρηθήτω, “an old corruption, evidently: perhaps ἀπορρηχθήτω?” (Bonnet). Zahn conjectures the same from the Syriac, “let it be crushed”. The manuscripts have all kinds of words here, such as ἀπορριζωθήτω and ἐκριζωθήτω, “let it be uprooted”.]
  - τὰ τέκνα … παταχθήτω: a neuter plural with a singular verb, as in classical Greek.
  - Γ, U and B leave out ὁ θυμὸς αὐτοῦ ἐκκαυθήτω.
]

// 33
#passage()[
  Καὶ δός μοι τὴν πρὸς σὲ ὁδὸν ἀνύβριστον καὶ ἀνεπηρέαστον διανύσαι, ἀπολαμβάνοντα ἅπερ ὑπέσχου τοῖς καθαρῶς βιοῦσιν καὶ σὲ μόνον ἀγαπήσασιν.»
][
  / ἀνεπηρέαστος _-ον_: unharmed, unmolested
  / διανύω _aor. διήνυσα_: finish (a journey)
  / ἀπολαμβάνω: receive (what is due)
  / ὑπισχνέομαι _aor. ὑπεσχόμην, 2 sg. ὑπέσχου_: promise
][
  - ἀνύβριστον: in ch. 106 the Lord wished to stay “uninsulted”; here John asks the same for his journey.
  - ἀπολαμβάνοντα: accusative, because it goes with the subject of the infinitive διανύσαι, after the dative μοι.
  - For σὲ μόνον ἀγαπήσασιν, Γ has “who have loved a holy life”.
  - Here V adds: “And as we wept and lamented he answered and said to me: ‘My child Prochorus, why do you weep, and urge these brothers to lament, when I am going to the kingdom?’” (my translation).
]

// 34
#passage(head: [Chapter 115])[
  #fol[215] Καὶ ⟨ἀτενίσας πρὸς ἀνατολὰς ἐδόξασεν τὸν θεόν,⟩ σφραγισάμενός ⟨τε⟩ ἑαυτὸν ὅλον ἑστὼς καὶ εἰρηκώς· «Σὺ μετ’ ἐμοῦ, κύριε Ἰησοῦ Χριστέ», κατεκλίθη ἐν τῷ σκάμματι ἔνθα τὰ ἱμάτια αὐτοῦ ὑπέστρωσεν· καὶ εἰπὼν ἡμῖν· «Εἰρήνη μεθ’ ὑμῶν, ἀδελφοί», ⟨πάντων ἡμῶν ὁρώντων⟩ παρέδωκε τὸ πνεῦμα χαίρων.
][
  / ἀνατολαί _-ῶν, αἱ_: the east
  / σφραγίζομαι: seal oneself, make the sign of the cross over
  / ἑστώς: perf. part. of ἵσταμαι, standing
  / κατακλίνομαι _aor. κατεκλίθην_: lie down
  / ἔνθα: where
  / ὑποστρώννυμι _aor. ὑπέστρωσα_: spread under
  / παραδίδωμι _aor. παρέδωκα_: hand over, give up
][
  - #ms[Καὶ σφραγισάμενος ἑαυτόν; ἀδελφοί, παρέδωκε.] The first addition, with τε, is from Γ, in the wording of A (P and W: “towards heaven”); the Syriac also says that John turned to the east. Corssen approves it, “perhaps rightly” (Bonnet). The second is from M: “perhaps true”.
  - Σὺ μετ’ ἐμοῦ: understand ἴσθι, “be with me”, or εἶ, “you are with me”.
  - παρέδωκε τὸ πνεῦμα: the same words as at the death of Jesus, John 19:30 (my comparison). Γ, R and M leave out παρέδωκε τὸ πνεῦμα χαίρων: in them it is not said that John dies.
  - The Latin “Abdias” has a light here, so great “that no one could bear to look at it”.
]

#v(12mm)
#align(center)[
  #text(size: 14pt)[Appendix]
  #v(1mm)
  #text(size: 10pt, fill: quiet)[The shorter text of Q, and the other endings]
]
#v(2mm)
#block(width: 100%)[
  *Q* (Paris, gr. 1468, 11th century) has a shorter form of John’s speech, leaves out the prayers and the breaking of bread (chs. 108–110), and breaks off in ch. 111. Bonnet prints it below the main text. It is given here without corrections; his suggestions are in the notes.
]

// 35
#passage(head: [Q: chapter 106])[
  #fol[203] Ὡς δὲ ἔγνω τὴν μετάστασιν αὐτοῦ δι’ ἀποκαλύψεως κυρίου, κυριακῆς ἡμέρας οὔσης συνὼν τοῖς ἀδελφοῖς, μετὰ τὴν θείαν καὶ φρικτὴν μυσταγωγίαν καὶ τὴν κλάσιν τοῦ ἄρτου, πάντων συνηγμένων, εἶπεν· «Ἐπειδή, ὦ τεκνία μου, ὁ χρόνος τῆς #fol[204] ζωῆς μου βραχὺς καὶ ὀλιγοστός ἐστιν καὶ μέλλω πρὸς τὸν κύριόν μου πορεύεσθαι, στηρίζεσθε ἐν τῇ πίστει καὶ ἀγάπῃ τοῦ Χριστοῦ· καὶ ἃ εἴδετε παρ’ ἐμοῦ ἐπιτελούμενα καὶ παρελάβετε μὴ ἐπιλάθεσθε, ἵνα κἀγὼ ἐν τῇ ἀναστάσει τοῦ κυρίου εἴπω· “Ἰδοὺ ἐγὼ καὶ τὰ παιδία ἅ μοι ἔδωκεν ὁ θεός”.
][
  / μετάστασις _-εως, ἡ_: departure (from life)
  / ἀποκάλυψις _-εως, ἡ_: revelation
  / θεῖος _-α, -ον_: divine
  / φρικτός _-ή, -όν_: awe-inspiring
  / μυσταγωγία _-ας, ἡ_: celebration of the mysteries, the liturgy
  / κλάσις _-εως, ἡ_: breaking
  / συνάγω _perf. pass. συνῆγμαι_: gather
  / τεκνίον _-ου, τό_: little child
  / βραχύς _-εῖα, -ύ_: short
  / ὀλιγοστός _-ή, -όν_: very little
  / ἐπιτελέω: accomplish
  / παραλαμβάνω: receive (a teaching)
  / ἐπιλανθάνομαι _aor. ἐπελαθόμην_: forget
  / ἰδού: behold
][
  - αὐτοῦ: his own departure (= ἑαυτοῦ).
  - Q does not tell of the breaking of bread (it leaves out chs. 108–110), but mentions it here in one phrase, in the language of the later liturgy (my observation).
  - Ἰδοὺ ἐγὼ …: Hebrews 2:13 (Bonnet), from Isaiah 8:18.
]

// 36
#passage(head: [Q: chapters 106–107])[
  Μνημονεύετε ὅσας δι’ ἐμοῦ ὑμῖν παρέσχεν ὁ θεὸς ἀντιλήψεις, χαρίσματα ἰαμάτων, κυβερνήσεις, γνώσεις, κοινωνίας, πίστεις, διδασκαλίας, δωρεὰς ἰαμάτων· καὶ γίνεσθε χρηστοὶ καὶ οἰκτίρμονες, ἀλλήλους #fol[205] οἰκοδομοῦντες, ἀναστρεφόμενοι ἐν πάσῃ ἐγκρατείᾳ καὶ σεμνότητι. Ταῦτα λέγω πρὸς ὑμᾶς, ἀδελφοί· ἤδη πρὸς τὸ προκείμενόν μοι ἔργον πορεύομαι· καὶ εἰ καὶ τῷ σώματι ἀπολειφθῶ ἀφ’ ὑμῶν, ἀλλὰ τῷ πνεύματι οὐκ ἀπολειφθήσομαι. Ἔχετε τοῦ θεοῦ ἡμῶν τὰ ἐνέχυρα· ἔχετε τοὺς ἀρραβῶνας τῆς ἀγαθωσύνης #fol[206] αὐτοῦ· ἔχετε αὐτὸν ἐν μέσῳ ὑμῶν πάντοτε καλῶς πολιτευομένων ὑμῶν.»
][
  / μνημονεύω: remember
  / ἀντίληψις _-εως, ἡ_: help
  / ἴαμα _-ατος, τό_: healing
  / διδασκαλία _-ας, ἡ_: teaching
  / χρηστός _-ή, -όν_: kind
  / οἰκτίρμων _-ον_: compassionate
  / ἐγκράτεια _-ας, ἡ_: self-control
  / σεμνότης _-ητος, ἡ_: dignity
  / ἀπολείπομαι _aor. ἀπελείφθην_: be parted (from)
  / ἀλλά: after εἰ καί: yet, still
  / πάντοτε: always
][
  - Bonnet suggests πορευόμενος for πορεύομαι, with one question mark; then it is one sentence: “this I say to you, brethren, as I am already going …”, as in the main text (passage 7).
  - εἰ καί with the subjunctive ἀπολειφθῶ: later Greek, “even if I am parted from you in body”. Compare Colossians 2:5 (my comparison).
  - ἀντιλήψεις, κυβερνήσεις and χαρίσματα ἰαμάτων are in 1 Corinthians 12:28 (my comparison).
  - Where the main text has the “unfailing presence” of God, Q has the simpler “you have him always among you”.
]

// 37
#passage(head: [Q: chapter 111])[
  #fol[209] Καὶ ταῦτα πλείονα εἰπόντος αὐτοῦ καὶ τοῦ λαοῦ τοῖς δάκρυσιν τῷ ἐδάφει βρεχόντων, εἶπεν πρὸς Εὐτυχῆ καὶ τὸν #fol[210] Οὐῆρον· «Τέκνον Εὐτυχῆ, σὲ καθίστημι μετὰ θεὸν πρωτόθρονον καὶ ποιμένα τοῦ λαοῦ τούτου· βλέπε, τέκνον Οὐῆρι, πῶς μέλλεις ποιμᾶναι τὸ ποίμνι . . . .
][
  / λαός _-οῦ, ὁ_: people
  / δάκρυ _-υος, τό_: tear
  / ἔδαφος _-ους, τό_: ground
  / βρέχω: wet
  / Εὐτυχής _-οῦς, ὁ_: Eutyches; acc. Εὐτυχῆ, here also used as voc.
  / πρωτόθρονος _-ον_: having the first seat, chief bishop
  / ποιμήν _-ένος, ὁ_: shepherd
  / βλέπω: here: look to it, take care
  / ποιμαίνω _aor. ἐποίμανα_: tend (a flock)
  / ποίμνιον _-ου, τό_: flock
][
  - ταῦτα πλείονα: Bonnet suggests ταῦτα καὶ πλείονα, “this and more”.
  - τοῦ λαοῦ … βρεχόντων: a plural participle with a collective noun. For τῷ ἐδάφει (the manuscript has τῷ ἐδάφη) Bonnet suggests τὸ ἔδαφος: “wetting the ground with their tears”.
  - πρὸς Εὐτυχῆ καὶ τὸν Οὐῆρον: Bonnet suggests τὸν καὶ Οὐῆρον, “Eutyches, also called Verus”. Then they are one man, as in Γ.
  - Οὐῆρι: so printed; Οὐῆρε is expected, and this is probably a misprint (my guess).
  - Here Q breaks off, in the middle of the word ποίμνιον, at the end of a page. The next page goes on with another book on John, by “Prochorus”.
]

#v(6mm)
#block(width: 100%)[
  *The other endings.* Bonnet’s text ends with παρέδωκε τὸ πνεῦμα χαίρων. In a note on pp. 215–216 he tells how the manuscripts go on.
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - B and M end at once, with a doxology.
  - V: “So they covered him with earth, as he had commanded, and having laid a linen cloth on his face they went away, each to his home. And when they came after the third day and dug, they did not find his body.”
  - R: “So we brought a linen sheet and spread it over him, and went into the city. On the next day we went out and did not find his body; for it had been taken away by the power of our Lord Jesus Christ.”
  - P, W, A and U have the story that follows here, with small differences between them.
]

// 38
#passage(head: [The ending of P, W, A and U])[
  Ἀπέλυσεν τοὺς ἀδελφούς. Ἐλθόντες οὖν ἐπὶ τὴν αὔριον αὐτὸν μὲν οὐχ εὗρον, ἀλλὰ τὰ σανδάλια αὐτοῦ καὶ βρύουσαν τὴν πηγήν. Καὶ μετὰ ταῦτα ἐμνήσθημεν τὸ εἰρημένον Πέτρῳ ὑπὸ τοῦ κυρίου περὶ αὐτοῦ· «Τί γάρ σοι μέλει ἐὰν αὐτὸν θέλω μένειν ἕως ἔρχομαι;» Καὶ ἐδόξασαν ἐπὶ τῷ γεγονότι θαύματι τὸν θεόν, καὶ οὕτως πιστεύσαντες ἀνεχώρησαν αἰνοῦντες καὶ εὐλογοῦντες τὸν φιλάνθρωπον θεόν, ὅτι αὐτῷ πρέπει δόξα νῦν καὶ ἀεὶ καὶ εἰς τοὺς αἰῶνας τῶν αἰώνων, ἀμήν.
][
  / ἀπολύω: send away
  / ἡ αὔριον: the next day
  / σανδάλιον _-ου, τό_: sandal
  / βρύω: gush, well up
  / μιμνῄσκομαι _aor. ἐμνήσθην_: remember; here _+ acc._
  / τὸ εἰρημένον: what was said
  / μέλει _+ dat._: it matters to
  / θαῦμα _-ατος, τό_: miracle
  / ἀναχωρέω: go away
  / αἰνέω: praise
  / εὐλογέω: bless
  / πρέπει _+ dat._: it is fitting for
][
  - Bonnet gives this in his note, without capitals and punctuation; they are added here, and the small differences between the manuscripts are left out.
  - εὗρον … ἐμνήσθημεν … ἐδόξασαν: the story changes between “they” and “we”.
  - The Lord’s words to Peter are John 21:22 in other words: “If I want him to remain until I come, what is that to you?” The evangelist adds that from this saying some believed that this disciple would not die (21:23).
  - τὴν πηγήν: “the spring”. U has τὴν γῆν, “the earth welling up”, as Zahn had conjectured.
]
