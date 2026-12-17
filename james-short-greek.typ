// James in short Greek texts: reading text with vocabulary.
// Compile with: typst compile james-short-greek.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "James in Short Greek Texts", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number of the printing, at the place where the new page starts.
#let fol(it) = box(text(size: 7.5pt, fill: quiet, baseline: -0.35em)[\[#it\]])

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
#let passage(new-paragraph: false, head: none, name: none, main, words, remarks) = {
  counter-passage.step()
  v(if new-paragraph or head != none { 9mm } else { 6mm }, weak: true)
  block(breakable: false, width: 100%, {
  if name != none [#metadata(none)#label(name)]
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
      set par(leading: 0.78em, spacing: 1.2em)
      main
    },
    {
      glosses(words)
      if remarks != [ ] and remarks != [] { v(1mm); notes(remarks) }
    },
  )
  })
}

// Reference to a passage by name.
#let see(name) = context counter-passage.at(label(name)).first()

// Heading of a part, and of a text with a few words about it.
#let part(title) = block(width: 100%, above: 12mm, below: 6mm, sticky: true,
  align(center, text(size: 14pt, title)))
#let section(title, about) = block(width: 100%, above: 11mm, below: 6mm, sticky: true, breakable: false, {
  text(size: 12pt, weight: "bold", title)
  v(-1mm)
  text(size: 9.5pt, fill: luma(30%), about)
})

#align(center)[
  #text(size: 17pt)[James in Short Greek Texts] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Lists of the apostles, his family, Nicetas of Paphlagonia and two apocryphal acts, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. The texts run from easy to hard: the lists in section 1 are short and repeat each other, the speeches of Nicetas in section 3 are the hardest.

  *What they say about James.* The lists all have Herod kill him with the sword, as in Acts 12:2. They differ on where he preached: in Judea, among “the twelve tribes of the dispersion”, or in the East. None of them mentions Spain. Compare the Latin lists, in the booklet on them, where he preaches in Spain from the 8th century on.

  *Numbers.* The lists number the apostles with letters: αʹ 1, βʹ 2, γʹ 3, δʹ 4, εʹ 5, ιβʹ 12, ξηʹ 68.

  #colbreak()
  *The texts* are from three printings. Small numbers show their pages or columns:
  - #fol[S 109] Th. Schermann, _Prophetarum vitae fabulosae, indices apostolorum_ (1907).
  - #fol[PG 104] J.-P. Migne, _Patrologia Graeca_ 105 (1862).
  - #fol[B 46] R. A. Lipsius and M. Bonnet, _Acta apostolorum apocrypha_ II.1 (1898) and II.2 (1903).
  Claude transcribed them, proofread them twice against the page images, and wrote the vocabulary and notes. All variant readings, and the manuscripts, are in `james-short-greek.md`. The text is given as printed. Where it is wrong, the notes say so and give a better reading from the manuscripts.

  *Spelling.* As printed. Migne keeps the grave accent before a comma (κινηθεὶς,) and writes ῤῥ for ρρ.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / ἀναιρέω _aor. pass. ἀνῃρέθην_: kill
  / εὐαγγέλιον _-ου, τό_: gospel
  / εὐαγγελίζομαι: preach the gospel; _+ acc._ preach
  / Ζεβεδαῖος _-ου, ὁ_: Zebedee; ὁ τοῦ Ζεβεδαίου: the son of Zebedee
  / Ἡρώδης _-ου, ὁ_: Herod
  / Ἰάκωβος _-ου, ὁ_: James
  / Ἰουδαία _-ας, ἡ_: Judea
  ], glosses[
  / Ἰωάννης _-ου, ὁ_: John
  / κηρύσσω, κηρύττω _aor. ἐκήρυξα_: proclaim, preach
  / μάχαιρα _-ας, ἡ_: sword; dat. μαχαίρᾳ
  / τετράρχης _-ου, ὁ_: tetrarch, a ruler under Rome
  / φυλή _-ῆς, ἡ_: tribe
  / Χριστός _-οῦ, ὁ_: Christ
  ])
]

#pagebreak(weak: true)
#section[1. Where he preached and how he died][Greek lists of the apostles, in Byzantine manuscripts from the 10th century on. Some are ascribed to early bishops: Epiphanius, Dorotheus of Tyre, Hippolytus. Others stand in the service books (menologia and synaxaria), for the feast of the twelve apostles. James is third or fourth in each list.]

// 1
#passage(name: "epiph")[
  #fol[S 109] γʹ. Ἰάκωβος δὲ ὁ τοῦ Ζεβεδαίου, ἀδελφὸς δὲ Ἰωάννου τοῦ εὐαγγελιστοῦ, ταῖς δώδεκα φυλαῖς τῆς διασπορᾶς ἐκήρυξε τὸ εὐαγγέλιον τοῦ Χριστοῦ, ὑπὸ δὲ Ἡρώδου τοῦ τετράρχου τῶν Ἰουδαίων ἀνῃρέθη μαχαίρᾳ καὶ ἐκεῖ ἐτάφη ἐν τῇ Ἰουδαίᾳ.
][
  / εὐαγγελιστής _-οῦ, ὁ_: evangelist
  / διασπορά _-ᾶς, ἡ_: dispersion: the Jews living outside the Holy Land
  / θάπτω _aor. pass. ἐτάφην_: bury
][
  - The list ascribed to Epiphanius, bishop of Salamis in Cyprus (4th century).
  - ταῖς δώδεκα φυλαῖς τῆς διασπορᾶς: the address of the Letter of James (Jas 1:1), which tradition gives to the other James, the brother of the Lord. One manuscript says it outright: James “himself appears in his letter as a preacher”.
  - τοῦ τετράρχου: the Herod of Acts 12 was Herod Agrippa I, a king. The tetrarch of the gospels was Herod Antipas. Most of these lists mix them up.
  - ἐκεῖ … ἐν τῇ Ἰουδαίᾳ: two witnesses have instead “he fell asleep in a city of Marmarica”, in Libya.
]

// 2
#passage()[
  #fol[S 154] γʹ. Ἰάκωβος δὲ ὁ τοῦ Ζεβεδαίου τὰς δώδεκα φυλὰς τοῦ Ἰσραήλ, μεθ’ ὧν εὐαγγελιζόμενος τὸν Χριστὸν ἀναιρεῖται μαχαίρᾳ ὑπὸ Ἡρώδου τοῦ τετράρχου ἐν Καισαρείᾳ τῆς Παλαιστίνης.
][
  / Ἰσραήλ, ὁ: Israel
  / μετά _+ gen._: with, among
  / Καισάρεια _-ας, ἡ_: Caesarea, the Roman capital of Palestine
][
  - The list ascribed to Dorotheus, bishop of Tyre.
  - As printed, τὰς δώδεκα φυλάς has no verb. Four manuscripts have διῆλθεν, “travelled through”, instead of μεθ’ ὧν, and add ὃς καί before ἀναιρεῖται: “he went through the twelve tribes of Israel preaching Christ, and he is killed …”.
  - ἀναιρεῖται: historic present, as often in these lists.
  - ἐν Καισαρείᾳ: Herod went down to Caesarea after the death of James (Acts 12:19).
]

// 3
#passage()[
  #fol[S 165] δʹ. Ἰάκωβος ἀδελφὸς αὐτοῦ ἐν τῇ Ἰουδαίᾳ κηρύσσων ὑπὸ Ἡρώδου τοῦ τετράρχου ἀναιρεῖται μαχαίρᾳ καὶ θάπτεται ἐκεῖ.
][
][
  - The list ascribed to Hippolytus of Rome (3rd century). The entry before is John’s, so ἀδελφὸς αὐτοῦ is “his brother”.
  - One manuscript has instead of καὶ θάπτεται ἐκεῖ: ἐκοιμήθη δὲ ἐν Ἀκεὶμ τῆς Μαρμαρικῆς, “he fell asleep in Akeim in Marmarica”.
]

// 4
#passage()[
  #fol[S 171] Τὰ ὀνόματα τῶν ἁγίων καὶ ἐνδόξων ἀποστόλων τῶν ιβʹ, καὶ ποῦ ἐδίδαξαν καὶ πῶς ἐτελειώθησαν.

  δʹ. Ἰωάννης ὁ εὐαγγελιστής. \
  εʹ. Ἰάκωβος ὁ ἀδελφὸς αὐτοῦ, υἱοὶ Ζεβεδαίου ταὐτοῦ ὑπάρχοντος· ὁ μὲν Ἰάκωβος ὑπὸ Ἡρώδου τελειοῦται ξίφει, ὁ δὲ Ἰωάννης ἐν Ἐφέσῳ ἐτελειώτησεν μετὰ ξηʹ ἔτη μετὰ τὴν κυρίου ἀνάληψιν.
][
  / ἔνδοξος _-ον_: glorious
  / τελειόω: complete; _pass._ be perfected, die a martyr
  / ταὐτοῦ: for τοῦ αὐτοῦ, of the same
  / ξίφος _-ους, τό_: sword
  / Ἔφεσος _-ου, ἡ_: Ephesus
  / ἀνάληψις _-εως, ἡ_: taking up, the Ascension
][
  - An anonymous list, with the title as printed.
  - υἱοὶ Ζεβεδαίου ταὐτοῦ ὑπάρχοντος: “sons of Zebedee, the same man”, that is, of one father.
  - ἐτελειώτησεν: so printed. It looks like a mixture of ἐτελεύτησεν, “died”, and ἐτελειώθη (my reading). The other manuscript has μετέστη, “passed away”.
  - μετὰ ξηʹ ἔτη: 68 years after the Ascension, about the year 100.
]

// 5
#passage()[
  #fol[S 177] Οἱ λοιποὶ ιβʹ ἀπόστολοι. … δʹ. Ἰάκωβος ὁ τοῦ [Ἀλφαίου, θεολόγος] ξίφει ὑπὸ Ἡρώδου ἀνῃρέθη.
][
  / λοιπός _-ή, -όν_: remaining, other
  / Ἀλφαῖος _-ου, ὁ_: Alphaeus
  / θεολόγος _-ου, ὁ_: theologian; _in Byzantine Greek_ John the Evangelist
][
  - From a chronicle under the name of Symeon Logothetes.
  - The square brackets are Schermann’s: these words do not belong here. James son of Alphaeus is not killed by Herod, and the theologian is John. Something is then missing after ὁ τοῦ, probably Ζεβεδαίου (my guess).
]

// 6
#passage()[
  #fol[S 185] Τέταρτος Ἰάκωβος, ὁ τοῦ Ζεβεδαίου ὁ ὑπὸ Ἡρώδου μαχαίρᾳ σφαγείς.
][
  / σφάζω _aor. pass. part. σφαγείς_: slaughter, kill
][
  - From the menologium of the emperor Basil, the short form of the lists in the service books.
]

// 7
#passage()[
  #fol[S 186] δʹ. Ἰάκωβος ὁ τοῦ Ζεβεδαίου. Ὃς ἐν πάσῃ τῇ Ἰουδαίᾳ τὸν Χριστὸν κηρύττων ὑπὸ Ἡρώδου τοῦ καὶ Ἀγρίππα διὰ τὸ εὐπαῤῥησίαστον αὐτοῦ μαχαίρᾳ ἀναιρεῖται.
][
  / Ἀγρίππας _-α, ὁ_: Agrippa
  / εὐπαρρησίαστος _-ον_: outspoken; τὸ εὐπ.: frankness
][
  - The longer form in the synaxaria. Here Herod is rightly “the one also called Agrippa”.
  - Ὅς: “he”, a relative at the start of a sentence.
]

// 8
#passage()[
  #fol[S 195] δʹ. Ἰάκωβος ὁ τοῦ Ζεβεδαίου, ἐν πάσῃ τῇ Ἰουδαίᾳ κηρύξας ὑπὸ Ἡρώδου μαχαίρᾳ ἀναιρεῖται.
][
][
  - The abbreviated form in the synaxaria.
]

// 9
#passage()[
  #fol[S 198] γʹ. Ἰάκωβος ὁ τοῦ Ζεβεδαίου· οὗτος ταῖς ιβʹ φυλαῖς τοῦ Ἰσραὴλ ταῖς ἐν τῇ διασπορᾷ εὐαγγελισάμενος τὸν Χριστὸν ἀναιρεῖται μαχαίρᾳ ὑπὸ Ἡρώδου τοῦ τετράρχου.
][
][
  - A text between the lists of Hippolytus and Dorotheus.
  - εὐαγγελίζομαι takes the person preached to in the dative, and what is preached in the accusative.
]

// 10
#passage()[
  #fol[S 201] γʹ. Ἰάκωβος ὁ τοῦ Ζεβεδαίου ἀδελφὸς Ἰωάννου, ἐκήρυξεν ἐν Ἰουδαίᾳ τὸ εὐαγγέλιον, ἀνῃρέθη μαχαίρᾳ ὑπὸ Ἡρώδου τοῦ τετράρχου καὶ κεῖται ἐν Καισαρείᾳ.
][
  / κεῖμαι: lie
][
  - A text between the last one and that of Epiphanius (passage #see("epiph")). Only this one puts his grave at Caesarea.
]

// 11
#passage()[
  #fol[S 204] Στίχοι εἰς τοὺς ιβʹ ἀποστόλους. … \
  #fol[S 205] Μάχαιρα τέμνει τοὺς Ἰακώβου δρόμους.
][
  / στίχος _-ου, ὁ_: line of verse
  / τέμνω: cut, cut short
  / δρόμος _-ου, ὁ_: running, race; course
][
  - Verses by John of Euchaita (11th century), one line for each apostle, on his death. Twelve syllables, the usual Byzantine verse.
  - “A sword cuts short James’s race.” Compare 2 Tim 4:7, τὸν δρόμον τετέλεκα.
]

#section[2. His family][Who his parents were, and how he was related to Jesus. The texts do not agree: his mother is Hierokleia in one, Salome, a daughter of Joseph, in another. In the third Salome is another woman.]

// 12
#passage()[
  #fol[S 203] Τὰ ὀνόματα τῶν ιβʹ ἀποστόλων καὶ τῶν γεννησάντων αὐτούς. … γʹ. δʹ. Ἰάκωβος καὶ Ἰωάννης ἀδελφοί, ἐκ πατρὸς Ζεβεδαίου, μητρὸς καὶ Ἱεροκλείας, ἁλιεῖς καὶ αὐτοί.
][
  / γεννάω: beget; οἱ γεννήσαντες: the parents
  / Ἱεροκλεία _-ας, ἡ_: Hierokleia
  / ἁλιεύς _-έως, ὁ_: fisherman
][
  - γʹ. δʹ.: the two brothers share one entry, as nos. 3 and 4.
  - μητρὸς καὶ Ἱεροκλείας: the καί is odd. One manuscript has δέ, and two editions leave it out: “and of their mother Hierokleia”.
  - ἁλιεῖς καὶ αὐτοί: “fishermen too”, like Peter and Andrew in the entry before.
]

// 13
#passage(name: "baptism")[
  #fol[S 161] Εὕρομεν οὖν ἐν τοῖς ὑπομνήμασι τοῦ ἁγίου Σωφρονίου καὶ ἄλλα μὲν πλεῖστα μνήμης ἄξια, ἀλλὰ μὴν καὶ τοῦτο· ὅτι μόνον τὸν ἅγιον Πέτρον ὁ κύριος οἰκείαις χερσὶ ἐβάπτισε, #fol[S 162] Πέτρος δὲ Ἀνδρέαν, καὶ Ἀνδρέας Ἰάκωβον καὶ Ἰωάννην· οὗτος δὲ τοὺς λοιποὺς ἀποστόλους· καὶ ὅτι τὴν δέσποιναν ἡμῶν θεοτόκον Ἰωάννης σὺν τῷ Πέτρῳ ἐβάπτισεν· καὶ προθείς, ὅτι ἀνεψιὸς ἦν ὁ θεολόγος τοῦ κυρίου ἡμῶν Ἰησοῦ Χριστοῦ κατὰ σάρκα.
][
  / ὑπόμνημα _-ατος, τό_: memoir, record
  / Σωφρόνιος _-ου, ὁ_: Sophronius
  / μνήμη _-ης, ἡ_: memory; μνήμης ἄξιος: worth remembering
  / ἀλλὰ μήν: and moreover
  / οἰκεῖος _-α, -ον_: one’s own
  / δέσποινα _-ης, ἡ_: lady, mistress
  / θεοτόκος _-ου, ἡ_: Mother of God
  / προτίθημι _aor. part. προθείς_: set out; add
  / ἀνεψιός _-οῦ, ὁ_: cousin; _later_ nephew
  / σάρξ _σαρκός, ἡ_: flesh; κατὰ σάρκα: by birth
][
  - From a text on who baptised the apostles. Among Schermann’s sources are fragments of a speech by Sophronius in praise of St John.
  - οὗτος δέ: Andrew, or John. Most sources have Ἰωάννης δὲ καὶ Ἰάκωβος, so that James and John baptise the other apostles.
  - καὶ προθείς: the participle has no main verb. Two sources have προστίθησιν, “he adds”.
  - ἀνεψιός: John’s mother was a daughter of Joseph (next passage), so he is a nephew of Jesus “by birth”.
]

// 14
#passage()[
  Ὁ γὰρ Ἰωσὴφ ὁ μνήστωρ τῆς παρθένου τέσσαρας υἱοὺς ἔσχεν ἐκ τῆς βιωτικῆς αὐτοῦ γυναικὸς Ἰάκωβον, Σίμωνα, Ἰούδαν καὶ Ἰωσῆ, καὶ τρεῖς θυγατέρας Ἐσθήρ, Θάμαρ καὶ Σαλώμην ὁμώνυμον τῇ μητρί, ἥν τινα ἐξέδοτο Ἰωσὴφ πρὸς γάμον τῷ Ζεβεδαίῳ. Μεθ’ ἧς ἔτεκεν ὁ Ζεβεδαῖος Ἰάκωβον καὶ τὸν εὐαγγελιστὴν Ἰωάννην, ὃς τρεῖς μητέρας ἔσχεν ἐπὶ τῆς γῆς· τὴν Σαλώμην, ἐξ ἧς καὶ γεγέννηται σωματικῶς· …
][
  / μνήστωρ _-ορος, ὁ_: _here_ = μνηστήρ, betrothed
  / παρθένος _-ου, ἡ_: virgin
  / βιωτικός _-ή, -όν_: of this life, worldly
  / Ἰωσῆς _gen. and acc. Ἰωσῆ, ὁ_: Joses
  / Σαλώμη _-ης, ἡ_: Salome
  / ὁμώνυμος _-ον + dat._: of the same name as
  / ἥν τινα: for ἥντινα, whom
  / ἐκδίδωμι _aor. mid. ἐξεδόμην_: give in marriage
  / τίκτω _aor. ἔτεκον_: bear; _of a father_ beget
  / σωματικῶς: bodily
][
  - ἐκ τῆς βιωτικῆς αὐτοῦ γυναικός: from his wife in ordinary life, before Mary was entrusted to him.
  - The four sons are the “brothers of the Lord” of Mark 6:3. The first of them is the other James, not the son of Zebedee.
  - τῇ μητρί: their mother, Joseph’s first wife, was also called Salome.
  - τρεῖς μητέρας: the sentence goes on with John’s other two “mothers”: the thunder (Mark 3:17) and Mary (John 19:27).
]

// 15
#passage()[
  #fol[S 193] Εἰσὶ δὲ καὶ γυναῖκες αἱ διακονοῦσαι τῷ σωτῆρι Χριστῷ καὶ τοῖς ἀποστόλοις. Αὗται αἳ καὶ μυροφόροι προσαγορεύονται, Μαρία ἡ Μαγδαλήνη καὶ Σαλώμη, γυνὴ Χουζᾶ ἐπιτρόπου Ἡρώδου τοῦ Φιλίππου, καὶ ἡ μήτηρ τῶν υἱῶν Ζεβεδαίου, Μαρία Ἰακώβου τοῦ μικροῦ, μήτηρ Ἰούδα, γυνὴ ἀδελφοῦ τοῦ κυρίου καὶ Ἰωσῆ μήτηρ, ἡ ἀναθρέψασα τὸν ἀδελφὸν τοῦ κυρίου Ἰωσῆ υἱὸν Ἰωσὴφ καὶ Ἰωάννα.
][
  / διακονέω: serve
  / σωτήρ _-ῆρος, ὁ_: saviour
  / μυροφόρος _-ου, ἡ_: bearer of ointment
  / προσαγορεύω: call, name
  / Μαγδαλήνη _-ης, ἡ_: of Magdala
  / Χουζᾶς _gen. -ᾶ, ὁ_: Chuza
  / ἐπίτροπος _-ου, ὁ_: steward
  / μικρός _-ά, -όν_: small; ὁ μικρός: the Less
  / ἀνατρέφω _aor. ἀνέθρεψα_: bring up
  / Ἰωάννα _-ας, ἡ_: Joanna
][
  - From the longer form in the synaxaria. Schermann puts the passage in square brackets: only two manuscripts have it.
  - The myrrh-bearers are the women who brought ointment to the tomb (Mark 16:1).
  - γυνὴ Χουζᾶ: in Luke 8:3 the wife of Chuza is Joanna, who comes at the end here. Her husband was the steward of Herod Antipas, not of Philip.
  - ἡ μήτηρ τῶν υἱῶν Ζεβεδαίου: Matt 27:56. Where Matthew has her, Mark 15:40 has Salome. Here they are two women.
  - The rest is muddled. Mary the mother of James the Less and of Joses (Mark 15:40) becomes also the mother of Judas, the wife of a brother of the Lord, and the woman who brought up Joses.
]

#section[3. Nicetas of Paphlagonia][Nicetas David wrote speeches in praise of each apostle in the 9th or 10th century. His speech on James has a booklet of its own. Here James appears in the speeches on John, Thomas and Simon. This is learned, ornate Greek, with long sentences built from participles and many rare words.]

// 16
#passage(head: [From the speech on John])[
  #fol[PG 104] Ἐντεῦθεν πᾶσι μὲν ἁγίοις προσήκων ὁ ἔπαινος, ὡς ἐξ ἑνὸς τοῦ τῶν φώτων γεννωμένοις Πατρός· οὐχ ἥκιστα δὲ τοῖς κορυφαίοις καὶ πρεσβυτάτοις τοῦ Λόγου θεολόγοις· ὧν Πέτρος μὲν, ὡς τῆς ἱερᾶς πίστεως πέτρα καὶ ἀῤῥαγὴς προετιμήθη κρηπίς· Ἰάκωβος δὲ, ὡς πρῶτος τῶν ἀποστόλων τῷ ποτηρίῳ καὶ τῷ τοῦ πάθους βαπτίσματι κοινωνεῖν μέλλων Χριστῷ, καὶ βάσις ἁγίας ἐλπίδος τοῖς ἁγίοις ἐσόμενος.
][
  / ἐντεῦθεν: hence
  / προσήκω _+ dat._: belong to, befit
  / ἔπαινος _-ου, ὁ_: praise
  / ἥκιστα: least; οὐχ ἥκιστα: not least
  / κορυφαῖος _-α, -ον_: leading, foremost
  / πρεσβύτατος _-η, -ον_: eldest; most honoured
  / ἀρραγής _-ές_: unbroken
  / προτιμάω: honour above others
  / κρηπίς _-ῖδος, ἡ_: foundation
  / ποτήριον _-ου, τό_: cup
  / πάθος _-ους, τό_: suffering
  / κοινωνέω _+ dat._: share in
  / βάσις _-εως, ἡ_: footing, foundation
][
  - Supply ἐστί with προσήκων.
  - ὁ τῶν φώτων Πατήρ: “the Father of lights” (Jas 1:17).
  - τοῦ Λόγου θεολόγοις: “to those who spoke of God the Word”: Peter, James and John.
  - Πέτρος … πέτρα: Matt 16:18.
  - τῷ ποτηρίῳ καὶ τῷ … βαπτίσματι: “Can you drink the cup that I drink, or be baptised with the baptism that I am baptised with?” (Mark 10:38–39). James was the first of the twelve to die as a martyr.
]

// 17
#passage(new-paragraph: true)[
  Ἀλλ’ ἴδωμεν, ὅθεν τὴν ἀρχὴν κινηθεὶς, καὶ δι’ ἧς ἀναγόμενος καὶ προκόπτων ὁδοῦ, ταύτην ἐπήρθη τῆς τελειότητος τὴν περιωπήν. Ἄρτι γὰρ τοῦ μεγάλου καὶ ἀληθινοῦ φωτὸς, τοῖς ἐν σκότει καθημένοις ἀνίσχοντος· καὶ ἄνωθεν μὲν ἐξ οὐρανῶν τοῦ Πατρὸς τῆς δόξης ἀγαπητὸν Υἱὸν εἶναι τὸν βαπτιζόμενον ἐμβροντήσαντος·
][
  / τὴν ἀρχήν: at first
  / κινέω: set moving
  / ἀνάγω: lead up
  / προκόπτω: advance
  / ἐπαίρω _aor. pass. ἐπήρθην_: lift up
  / τελειότης _-ητος, ἡ_: perfection
  / περιωπή _-ῆς, ἡ_: lookout, high place
  / ἄρτι: just now, just
  / ἀνίσχω: rise
  / ἀγαπητός _-ή, -όν_: beloved
  / ἐμβροντάω: thunder out
][
  - The subject of κινηθείς and ἐπήρθη is John, the hero of this speech: “from where he started, and by which road he was led up”.
  - ἄρτι γὰρ … : a chain of genitives absolute, which runs on into the next passage. The light is Christ, rising for “those who sit in darkness” (Isa 9:2; Matt 4:16).
  - τοῦ Πατρὸς … ἐμβροντήσαντος: the voice from heaven at the baptism of Jesus (Matt 3:17).
]

// 18
#passage()[
  κάτωθεν δὲ τοῦ βαπτίζοντος, Ἀμνὸν εἶναι τοῦ Θεοῦ τοῦτον μαρτυρήσαντος· #fol[PG 105] καὶ τοῦ Πνεύματος δὲ περιστερᾶς εἴδει κατιόντος, καὶ τὴν μαρτυρίαν ἀμφοῖν ἐπισφραγίζοντος, οἷά τις ἡλιακὴ πρὸς τοῖς ἄλλοις τοῦ Λόγου μύσταις, καὶ τοῖς υἱοῖς Ζεβεδαίου προσέπεσε μαρμαρυγή·
][
  / κάτωθεν: from below
  / ἀμνός _-οῦ, ὁ_: lamb
  / μαρτυρέω: bear witness
  / περιστερά _-ᾶς, ἡ_: dove
  / εἶδος _-ους, τό_: form; εἴδει: in the form of
  / κάτειμι _part. κατιών_: come down
  / ἀμφοῖν: of both
  / ἐπισφραγίζω: seal, confirm
  / οἷός τις: like a
  / ἡλιακός _-ή, -όν_: of the sun
  / μύστης _-ου, ὁ_: initiate
  / προσπίπτω _aor. προσέπεσον + dat._: fall upon
  / μαρμαρυγή _-ῆς, ἡ_: flashing, gleam
][
  - τοῦ βαπτίζοντος: John the Baptist: “Behold the Lamb of God” (John 1:29).
  - The Spirit comes down as a dove (Luke 3:22) and seals the witness of both, the Father and the Baptist.
  - Main clause at last: “like a gleam of the sun, it fell on the sons of Zebedee too, besides the other initiates of the Word”.
]

// 19
#passage()[
  καὶ καθάπερ τινὰ σπινθῆρα γνώσεως ἐλλαμφθέντες τοῦ μαρτυρουμένου, ἐπειδὴ μετ’ ὀλίγον αὐτοὺς ὁ θεαρχικώτατος ἐκάλεσε παραστὰς, οὐδὲ βραχὺ γοῦν πρὸς τὴν κλῆσιν ἀνεβάλοντο· οὐ συνηθείας οἰκείων, οὐ φίλων, οὐχ ὁμηλίκων, οὔθ’ ὅλως συγγενικῆς φιλίας, καὶ ἑταιρίας ἐπεσχέθησαν τοῖς δεσμοῖς· ἀλλὰ καὶ τὰ προσόντα πάντα, καὶ τὴν ἑστίαν τὴν πατρικήν· ναὶ δὴ καὶ αὐτὸν τὸν πατέρα μετὰ τοῦ πλοίου καὶ τῆς ἁλιευτικῆς ἀφέντες (ὢ τῆς πίστεως!) ἀκολουθοῦσι τῷ Ἰησοῦ· ἐν ἀληθινῇ καὶ γνησίᾳ καρδίας συμφυόμενοι στοργῇ.
][
  / καθάπερ: just as, like
  / σπινθήρ _-ῆρος, ὁ_: spark
  / ἐλλάμπω _aor. pass. part. ἐλλαμφθείς_: shine on; _pass._ be lit up
  / θεαρχικώτατος: most divine; ὁ θ.: Christ
  / παρίστημι _aor. part. παραστάς_: stand by
  / γοῦν: at least
  / κλῆσις _-εως, ἡ_: calling
  / ἀναβάλλομαι: put off, delay
  / συνήθεια _-ας, ἡ_: intimacy, habit
  / οἰκεῖοι _-ων, οἱ_: relatives, household
  / ὁμῆλιξ _-ικος, ὁ_: one of the same age
  / συγγενικός _-ή, -όν_: of kinsmen
  / ἑταιρία _-ας, ἡ_: companionship
  / ἐπέχω _aor. pass. ἐπεσχέθην_: hold back
  / δεσμός _-οῦ, ὁ_: bond
  / τὰ προσόντα: what one has
  / ἑστία _-ας, ἡ_: hearth, home
  / ἁλιευτική _-ῆς, ἡ_: fishing gear
  / ἀφίημι _aor. part. ἀφείς_: leave
  / γνήσιος _-α, -ον_: genuine
  / συμφύομαι: grow together with
  / στοργή _-ῆς, ἡ_: love, affection
][
  - σπινθῆρα … ἐλλαμφθέντες: an accusative with a passive verb: “lit up with a spark”. τοῦ μαρτυρουμένου: “of the one witnessed to”, Christ.
  - The calling of the sons of Zebedee: Matt 4:21–22.
  - οὐ συνηθείας … τοῖς δεσμοῖς: “they were not held back by the bonds of intimacy with their family, of friends, …”.
  - ὢ τῆς πίστεως: genitive of exclamation, “oh, what faith!”
]

// 20
#passage(new-paragraph: true)[
  Καὶ ταῖς μὲν ἀκτῖσι τῶν λόγων τῆς χάριτος τῶν ἐκ τοῦ θεαρχικοῦ στόματος ἐξαλλομένων, περιλαμπόμενοί τε τὸν νοῦν, καὶ εἰς καινὸν ἄνθρωπον καὶ θεοειδῆ μεταμορφούμενοι· τοῖς τῶν ἔργων δὲ θαυμασίοις τὴν πίστιν κραταιούμενοι, καὶ ἡμέραν ἐξ ἡμέρας τὸν τῆς ἀγάπης ἀναζωπυροῦντες πυρσόν·
][
  / ἀκτίς _-ῖνος, ἡ_: ray
  / θεαρχικός _-ή, -όν_: divine
  / ἐξάλλομαι: leap out
  / περιλάμπω: shine round
  / θεοειδής _-ές_: godlike
  / μεταμορφόω: transform
  / θαυμάσιος _-α, -ον_: wonderful; τὰ θ.: wonders
  / κραταιόω: strengthen
  / ἀναζωπυρέω: rekindle
  / πυρσός _-οῦ, ὁ_: torch, fire
][
  - τὸν νοῦν, τὴν πίστιν: accusatives of respect.
  - εἰς καινὸν ἄνθρωπον: Eph 4:24.
  - The participles have no main verb: the sentence turns into the comparison of the next two passages (my reading).
]

// 21
#passage()[
  καὶ καθάπερ τὰ τῶν φυτῶν εὐγενέστερα ἢ εὐθαλέστερα, γῆς τε πίονος καὶ καλῆς λαχόντα τῆς ὑποκειμένης· ἱκανῶς δὲ καὶ τῆς παρὰ τῶν φυτοκόμων ἀξιούμενα κομιδῆς· θᾶττόν τε πρὸς ὕψος ἀναδίδοται, καὶ βαθείας καθιέντα ῥίζας, ἁδρύνεταί τε κατὰ τάχος, καὶ πολὺν, ὡς εἰκὸς, ἀποδίδωσι τὸν καρπόν·
][
  / φυτόν _-οῦ, τό_: plant
  / εὐγενής _-ές_: well-born, noble
  / εὐθαλής _-ές_: thriving
  / πίων _πίονος_: fat, rich
  / λαγχάνω _aor. ἔλαχον, part. λαχών_: get by lot; _+ gen._ get a share of
  / ὑπόκειμαι: lie beneath
  / φυτοκόμος _-ου, ὁ_: gardener
  / κομιδή _-ῆς, ἡ_: care
  / θᾶττον: faster
  / ἀναδίδωμι: send up; _pass._ shoot up
  / καθίημι _part. καθιείς_: let down
  / ῥίζα _-ης, ἡ_: root
  / ἁδρύνομαι: ripen, grow strong
  / εἰκός: likely; ὡς εἰκός: naturally
][
  - τὰ … εὐγενέστερα: neuter plural subject with singular verbs (ἀναδίδοται, ἁδρύνεται, ἀποδίδωσι).
  - The good soil of the parable of the sower (Luke 8:8, 15).
]

// 22
#passage()[
  οὕτως οἱ τοῦ Λόγου δοκιμώτατοι μαθηταὶ, καλῆς ὅτι μάλιστα καὶ ἀγαθῆς ὄντες διανοίας, οἷς μὲν τῶν ἱερῶν τῆς σοφίας ὀργίων κατηξίωντο, τὴν καρδίαν βαθυνόμενοι· οἷς δὲ τῶν ἔργων Χριστοῦ τὴν μεγαλοπρέπειαν κατεθεῶντο, πρὸς οὐράνιον ὕψος πίστεως τὸν νοῦν ἀνατεινόμενοι, εὐγενῆ καὶ ὥριμον τὸν τῆς ἀγάπης ἀπεδίδουν καρπόν.
][
  / δόκιμος _-ον_: approved, excellent
  / ὅτι μάλιστα: as much as possible
  / διάνοια _-ας, ἡ_: mind
  / ὄργια _-ων, τά_: secret rites, mysteries
  / καταξιόω _+ gen._: think worthy of
  / βαθύνω: deepen
  / μεγαλοπρέπεια _-ας, ἡ_: magnificence
  / καταθεάομαι: look at closely
  / ἀνατείνω: stretch up
  / ὥριμος _-ον_: ripe
][
  - καλῆς … καὶ ἀγαθῆς … διανοίας: genitive of quality. Compare “an honest and good heart”, ἐν καρδίᾳ καλῇ καὶ ἀγαθῇ, in the parable (Luke 8:15).
  - οἷς μὲν … οἷς δὲ: “through the mysteries of wisdom that they were thought worthy of …, through the works of Christ whose splendour they beheld …”.
]

// 23
#passage(new-paragraph: true)[
  Ὅθεν αὐτοῖς περὶ τὰ ἥττω φανεῖσι πιστοῖς, καὶ περὶ τὰ μείζω λογισθῆναι πιστοῖς· καὶ τῶν ἔργων Ἰησοῦ τὴν λαμπρότητα πίστεως ὑποσχόντες τελειότητι, καὶ τῆς ὑπερουσίου θεότητος, ὡς ἐφικτὸν ἀνθρωπίνῃ κατηξιοῦντο φύσει.
][
  / ἥττων _-ον_: less
  / λογίζομαι _aor. pass. ἐλογίσθην_: count, reckon
  / λαμπρότης _-ητος, ἡ_: brightness
  / ὑπέχω _aor. part. ὑποσχών_: hold out; receive
  / ὑπερούσιος _-ον_: beyond being
  / θεότης _-ητος, ἡ_: Godhead
  / ἐφικτός _-ή, -όν_: attainable
][
  - Supply “it was given” before the infinitive: “hence to them, who had been found faithful in lesser things, it was given to be counted faithful in greater too” (Luke 16:10).
  - ὑποσχόντες τελειότητι: “having met the brightness of Jesus’s works with perfect faith” (my reading).
  - κατηξιοῦντο: they were thought worthy of the Godhead itself, “as far as human nature can reach”: the Transfiguration, in the next passage.
]

// 24
#passage()[
  Καὶ γὰρ οὐ τοῖς πολλοῖς ἑαυτὸν ἐνεπίστευεν ὁ ὑπερούσιος, σαφῶς ἑκάστου τὰ κρύφια τῆς καρδίας καταθεωρῶν· οὐδὲ πᾶσιν ἐξαπίνης τοῖς μαθηταῖς· ἀλλ’ οὓς ἀξιωτέρους ᾔδει, καὶ μᾶλλον τῶν ἄλλων πιστοτέρους παραλαβών· καὶ τῷ Θαβωρίῳ προσαναγαγὼν, τὴν αὐτοῦ δόξαν ἠρέμα μεταμορφούμενος ὑπέδειξεν.

  Τοῦτο μὲν οὖν, οὐ τοῦ Ἰωάννου μόνον, ἀλλὰ καὶ Ἰακώβου καὶ Πέτρου τῆς πίστεως ἀπόδειξις ἐναργής·
][
  / ἐμπιστεύω: entrust
  / κρύφιος _-α, -ον_: hidden
  / καταθεωρέω: look into
  / ἐξαπίνης: suddenly
  / παραλαμβάνω: take along
  / Θαβώριον _-ου, τό_: Mount Tabor
  / προσανάγω: bring up to
  / ἠρέμα: gently, a little
  / μεταμορφόομαι: be transfigured
  / ὑποδείκνυμι: show
  / ἀπόδειξις _-εως, ἡ_: proof
  / ἐναργής _-ές_: clear, manifest
][
  - οὐ τοῖς πολλοῖς ἑαυτὸν ἐνεπίστευεν: John 2:24.
  - Jesus takes Peter, James and John up the mountain (Matt 17:1–2). Tradition calls it Tabor.
  - The speech goes on with John alone.
]

// 25
#passage(head: [From the speech on Thomas])[
  #fol[PG 133] Ὥσπερ οὖν ἐν τούτοις, οὐδὲν Ἀνδρέου καὶ Πέτρου, καὶ τῶν υἱῶν Ζεβεδαίου ἀπελείφθη Θωμᾶς, οὕτω καὶ τοῦ τέλους συστοίχου τοῖς πρώτοις ἐπιτετυχὼς, ἀκολούθως καὶ δόξης ἐκείνοις τῆς αὐτῆς, καὶ ἴσης παρὰ τῷ διδασκάλῳ καὶ Θεῷ τετυχήκει τιμῆς·
][
  / ἀπολείπομαι _aor. ἀπελείφθην + gen._: fall behind
  / σύστοιχος _-ον + dat._: matching, of the same rank as
  / ἐπιτυγχάνω _perf. part. ἐπιτετυχώς + gen._: meet with, obtain
  / ἀκολούθως: accordingly
  / τυγχάνω _pluperf. ἐτετυχήκει + gen._: obtain
][
  - οὐδέν: “in no way”, accusative of respect.
  - τέλος: his end, a martyr’s death like theirs.
  - τετυχήκει: pluperfect without augment.
]

// 26
#passage(head: [From the speech on Simon the Zealot])[
  #fol[PG 241] Ὡς γὰρ τῷ Σίμωνι μὲν ἡ τοῦ Πέτρου προστέθειται προσηγορία, διὰ τὸ τῆς πίστεως ἑδραῖον καὶ ἀκλινές· τοῖς υἱοῖς δὲ Ζεβεδαίου βροντῆς ἀκοῦσαι διὰ τὸ μεγαλόφωνον υἱοῖς· οὕτω καὶ σοὶ ἡ τοῦ Ζηλωτοῦ ἐπωνυμία διὰ τὴν τοῦ θείου ζήλου περιουσίαν προσετέθη.
][
  / προστίθημι _perf. pass. προστέθειμαι_: add, give besides
  / προσηγορία _-ας, ἡ_: name
  / ἑδραῖος _-α, -ον_: firm, steadfast
  / ἀκλινής _-ές_: unbending
  / βροντή _-ῆς, ἡ_: thunder
  / μεγαλόφωνος _-ον_: loud-voiced
  / Ζηλωτής _-οῦ, ὁ_: Zealot
  / ἐπωνυμία _-ας, ἡ_: surname
  / ζῆλος _-ου, ὁ_: zeal
  / περιουσία _-ας, ἡ_: abundance
][
  - ἀκοῦσαι: “to be called”, as in εὖ ἀκούειν. Supply “it was given”: “to the sons of Zebedee to be called sons of thunder”, βροντῆς … υἱοῖς (Mark 3:17).
  - σοί: Nicetas speaks to Simon himself.
]

#section[4. Two apocryphal acts][Both begin with the apostles casting lots for the lands of the world. In the first James and John are sent to the East.]

// 27
#passage(name: "andrew")[
  #fol[B 46] Καὶ ἀναστάντες ἔβαλον κλήρους τίς ποῦ ἀπέλθῃ καὶ ὁποῖον ἔθνος περιποιήσειαν αὐτῶν. καὶ ἐκληρώθη Πέτρος τὴν #fol[B 47] περιτομήν· Ἰάκωβος καὶ Ἰωάννης τὴν ἀνατολήν· Φίλιππος τὰς πόλεις τῆς Σαμαρείας καὶ τὴν Ἀσίαν· Βαρθολομαῖος τὴν Ἀλβανόπολιν· Ματθαῖος τὴν Παρθίαν καὶ τὴν Μυρμηνίδα πόλιν· Θωμᾶς τὴν μεγάλην Ἀρμενίαν καὶ τὴν Ἰνδικὴν χώραν· Λεβέος καὶ Θαδδαῖος τὴν Βερονικίδα· Σίμων ὁ Κανανίτης τὴν Βαρβαρίαν· μετὰ τοὺς πάντας ἔλαχεν καὶ τὸν Ἀνδρέαν ἡ Βυθινία καὶ ἡ Λακεδαιμονία καὶ Ἀχαΐα.
][
  / κλῆρος _-ου, ὁ_: lot
  / ὁποῖος _-α, -ον_: what kind of, which
  / περιποιέομαι: win, gain for oneself
  / κληρόω _pass. + acc._: get by lot
  / περιτομή _-ῆς, ἡ_: circumcision; _here_ the Jews
  / ἀνατολή _-ῆς, ἡ_: the East
  / Σαμάρεια _-ας, ἡ_: Samaria
  / Ἀλβανόπολις _-εως, ἡ_: Albanopolis, in Armenia
  / Παρθία _-ας, ἡ_: Parthia
  / Ἰνδικός _-ή, -όν_: Indian
  / Κανανίτης _-ου, ὁ_: Cananaean, Zealot
  / Βαρβαρία _-ας, ἡ_: land of the barbarians
  / Βιθυνία _-ας, ἡ_: Bithynia
  / Λακεδαιμονία _-ας, ἡ_: Lacedaemon, Sparta
][
  - The first chapter of the Martyrdom of Andrew (first version), after the Ascension.
  - περιποιήσειαν αὐτῶν: a plural verb after a singular question, “which people (each) of them should win”. Bonnet suggests περιποιήσῃ or περιποιήσηται.
  - Πέτρος τὴν περιτομήν: Peter is the apostle of the circumcised (Gal 2:7–9).
  - Ἰάκωβος καὶ Ἰωάννης: the pairing with John shows that this is the son of Zebedee. The East, not Spain.
  - Μυρμηνίς, Βερονικίς: I could not identify these places.
  - Λεβέος καὶ Θαδδαῖος: one man, “Lebbaeus who is also Thaddaeus” (Matt 10:3). Bonnet suggests Λεββαῖος ⟨ὁ⟩ καὶ Θαδδαῖος.
  - ἔλαχεν καὶ τὸν Ἀνδρέαν ἡ Βυθινία: the lands are the subject now: “Bithynia … got Andrew”.
]

// 28
#passage(new-paragraph: true)[
  #fol[B 99] Κατ’ ἐκεῖνον τὸν καιρὸν ἦμεν πάντες οἱ ἀπόστολοι ἐν Ἱεροσολύμοις, Σίμων ὁ λεγόμενος Πέτρος καὶ Ἀνδρέας ὁ ἀδελφὸς αὐτοῦ, Ἰάκωβος ὁ τοῦ Ζεβεδαίου καὶ Ἰωάννης ὁ ἀδελφὸς αὐτοῦ, Φίλιππος καὶ Βαρθολομαῖος, Θωμᾶς καὶ Ματθαῖος ὁ τελώνης, Ἰάκωβος Ἀλφαίου καὶ Σίμων ὁ Κανα#fol[B 100]ναῖος, καὶ Ἰούδας Ἰακώβου, καὶ διείλαμεν τὰ κλίματα τῆς οἰκουμένης, ὅπως εἷς ἕκαστος ἡμῶν ἐν τῷ κλίματι τῷ λαχόντι αὐτῷ καὶ εἰς τὸ ἔθνος ἐν ᾧ ὁ κύριος αὐτὸν ἀπέστειλεν πορευθῇ. κατὰ κλῆρον οὖν ἔλαχεν ἡ Ἰνδία Ἰούδᾳ Θωμᾷ τῷ καὶ Διδύμῳ·
][
  / Ἱεροσόλυμα _-ων, τά_: Jerusalem
  / τελώνης _-ου, ὁ_: tax collector
  / Καναναῖος _-ου, ὁ_: Cananaean, Zealot
  / διαιρέω _aor. διεῖλον_: divide
  / κλίμα _-ατος, τό_: region
  / οἰκουμένη _-ης, ἡ_: the inhabited world
  / πορεύομαι _aor. pass. ἐπορεύθην_: go
  / Δίδυμος _-ου, ὁ_: Didymus, “twin”
][
  - The opening of the Acts of Thomas, probably written in Syria in the 3rd century.
  - ἦμεν: “we were”. The writer speaks as one of the apostles.
  - The names follow the list in Matt 10:2–4, with Judas son of James from Luke 6:16.
  - τῷ λαχόντι αὐτῷ: “that fell to him by lot”; so also ἔλαχεν ἡ Ἰνδία Ἰούδᾳ.
  - διείλαμεν: late aorist with the endings of the first aorist (classical διείλομεν).
  - Ἰούδᾳ Θωμᾷ: in the Syriac tradition Thomas’s own name is Judas.
  - Some manuscripts leave the whole list of names out.
]
