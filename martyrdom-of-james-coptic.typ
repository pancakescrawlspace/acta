// The opening of the Coptic Martyrdom of James (Vienna K 361): the Coptic text with an English translation.
// Compile with: typst compile martyrdom-of-james-coptic.typ
//
// Made from the transcription in martyrdom-of-james-coptic.md. Each paragraph is a #pair[Coptic][English].
// Needs the fonts Libertinus Serif and Noto Sans Coptic.

#let cop-font = "Noto Sans Coptic"
#let cop-size = 10.5pt
#let note-size = 8.5pt
#let quiet = luma(45%)

#set document(title: "The opening of the Coptic Martyrdom of James (Vienna K 361)", author: ())
#set page(
  paper: "a4",
  margin: (left: 18mm, right: 18mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em, justify: true)

// Coptic letters, with their strokes, tremas and dots, in the Coptic font wherever they stand.
#show regex("[\u{2C80}-\u{2CFF}\u{03E2}-\u{03EF}][\u{2C80}-\u{2CFF}\u{03E2}-\u{03EF}\u{0300}-\u{036F}\[\]]*"): set text(font: cop-font)

#let cop(body) = text(size: cop-size, hyphenate: false, body)

// Manuscript page, column and line where a paragraph starts.
#let ref(it) = text(font: "Libertinus Serif", size: 7.5pt, fill: quiet, baseline: -0.35em)[#it]

#let pair(r, a, b) = {
  v(3mm, weak: true)
  grid(
    columns: (1fr, 1fr),
    column-gutter: 8mm,
    { set par(leading: 0.75em, justify: false); ref(r); h(0.3em); cop(a) },
    { ref(r); h(0.3em); b },
  )
}

#let part(title, sub) = {
  v(9mm, weak: true)
  align(center)[#text(size: 13pt, title) \ #text(size: 9pt, fill: quiet, sub)]
  v(4mm)
}

#align(center)[
  #text(size: 17pt)[The Martyrdom of James] \
  #v(1mm)
  #text(size: 11pt)[The opening, on a leaf in Vienna (K 361)] \
  #v(1mm)
  #text(size: 9.5pt, fill: quiet)[Sahidic Coptic, from Wessely's facsimile of 1914, with an English translation]
]

#v(5mm)

#columns(2, gutter: 7mm)[
  #set text(size: 9.5pt)

  *What this is.* The beginning of the Coptic Martyrdom of James son of Zebedee, on one parchment leaf in Vienna (K 361): the title, with the day of his feast, and the first part of the story. James goes to the twelve tribes in the Dispersion. Each tribe has its own idol, and all pay tribute and gifts to Herod the tetrarch, who grows too rich to count his wealth. James knows the language of every tribe, and even those of animals. He tells them to leave their idols, and not to pay tax to the king of the earth but to the King of heaven. The tribes are converted, James builds churches, and they bring their gifts and first-fruits to God. The leaf breaks off in mid-sentence.

  *The text.* Wessely, _Griechische und koptische Texte theologischen Inhalts_ IV (1914), no. 196, pp. 7–8: a facsimile drawn by hand, with no transcription or commentary. The leaf is pp. 47–48 of its manuscript, two columns to the page. Claude transcribed the drawing and read every line on enlarged images; it has not been proofread line by line. The transcription, with the leaf line by line and the checks, is in `martyrdom-of-james-coptic.md`; the scan pages are in `source-pages/martyrdom-of-james-coptic-scans.pdf`.

  *The same text in Guidi.* Guidi printed the whole Martyrdom from another manuscript ("Frammenti copti", 1887, pp. 59–60), with an Italian translation in the _Giornale della Società Asiatica Italiana_ 2 (1888), pp. 19–20. His copy tells the story in mostly the same words; the main differences are on page #context counter(page).at(<guidi>).first().

  #colbreak()
  *The translation.* Claude made it. It follows the Coptic closely, paragraph by paragraph, so that the two columns can be read side by side. Words that the English needs but the Coptic only implies are not marked. No specialist has checked it.

  *How to read this.* The small grey references, such as #ref[47a 9], give the manuscript page, column and line where a paragraph starts. Small raised numbers in the English refer to the notes after the text.

  *The Coptic.* The letters are as Wessely draws them, with the manuscript's spelling; the words are divided by Claude. Square brackets [ ] are Wessely's: letters he supplies where the parchment is damaged. Letters with a dot below are dotted in his drawing, as uncertain. The stroke over a letter (ⲛ̄, ⲙ̄) marks a consonant that forms a syllable by itself; over ⲓ̅ⲥ̅ it marks the abbreviated name of Jesus.
]

#part[Text and translation][Vienna K 361, pp. 47–48 of the manuscript]

#v(2mm)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 8mm,
  align(center, { set par(justify: false); ref[47a 1–7] ; linebreak(); cop[ⲧⲙⲁⲣⲧⲩⲣⲓⲁ ⲛⲓ̈ⲁⲕⲱⲃⲟⲥ ⲡⲁⲡⲟⲥⲧⲟⲗⲟⲥ · ⲡϣⲏⲣⲉ ⲛ̄ⲍⲉⲃⲉⲇⲁⲓⲟⲥ ⲡⲥⲟⲩ ⲙⲛ̄ⲧⲥⲁϣϥⲉ ⲙ̄ⲡⲁⲣⲙⲟⲩⲧⲉ · ϩⲛ̄ ⲟⲩⲉⲓⲣⲏⲛⲏ · ⲁⲙⲏⲛ] }),
  align(center, { set par(justify: false); ref[47a 1–7]; linebreak(); text(size: 9.5pt)[THE MARTYRDOM OF JAMES THE APOSTLE, THE SON OF ZEBEDEE, (ON) THE SEVENTEENTH OF PARMOUTE.#super[1] IN PEACE. AMEN.] }),
)

#pair[47a 9][ⲁⲥϣⲱⲡⲉ [ⲇ]ⲉ ⲛ̄ⲧⲉⲣⲉ ⲓ̈ⲁⲕⲱⲃⲟⲥ ⲡϣⲏⲣⲉ ⲛ̄ⲍⲉⲃⲁⲓⲇⲉⲟⲥ ⲃⲱⲕ ⲉϩⲣ[ⲁ]ⲓ̈ ⲉⲧⲙⲛ̄ⲧⲥⲛⲟⲟⲩⲥ ⲙ̄ⲫⲩⲗⲏ · ⲉⲧϩⲉⲛ ⲧⲇⲓⲁⲥⲡⲟⲣⲁ ⲉϥⲧⲁϣⲉⲟⲉⲓϣ ⲛⲁⲩ ⲙ̄ⲡϫⲟⲉⲓⲥ ⲓ̅ⲥ̅ ϫⲉ ⲛ̄ⲧⲟϥ ⲡⲉ ⲡⲛⲟⲩⲧⲉ ϩⲛ̄ ⲟⲩⲙⲉ ·][Now it came to pass, when James the son of Zebedee went up to the twelve tribes that are in the Dispersion, preaching to them the Lord Jesus, that he is God in truth —]

#pair[47a 20][ⲉⲡⲓⲇⲏ ⲧⲙⲛ̄ⲧⲥⲛⲟⲟⲩⲥ · ⲙ̄ⲫⲩⲗⲏ ⲉⲧⲙ̄ⲙⲁⲩ ⲟⲩⲉⲧ ⲡⲉⲥⲙⲟⲧ ⲙ̄ⲡⲉⲓⲇⲱⲗⲟⲛ ⲉⲧⲉⲣⲉ ⲧⲉⲫⲩⲗⲏ ⲧⲉⲫⲩⲗⲏ ⲡⲓⲥⲧⲉⲩⲉ ⲉⲣⲟϥ · ⲁⲩⲱ ϩⲩ[ⲣ]ⲱⲇⲏⲥ ⲡⲇⲉⲧⲣⲁⲁⲣⲭⲏⲥ ⲡⲉⲧⲟ ⲛ̄ⲣ̄ⲣⲟ ⲉϫⲱⲟⲩ ⲉⲩϯ ⲫⲟⲣⲟⲥ ⲛⲁϥ · ⲟⲩ[ⲉ]ⲧ ⲡⲧⲉⲗⲟⲥ ⲛ̄ⲧⲉⲫⲩⲗⲏ ⲧⲉⲫⲩⲗⲏ ⲉⲧⲟⲩϯ ⲙ̄ⲙⲟⲟⲩ ⲛⲁϥ · ⲁⲩⲱ ⲛⲉⲙⲛ̄ ⲏⲡⲉ ⲛ̄ⲇⲱⲣⲟⲛ ⲉⲧⲟⲩϯ ⲙ̄ⲙⲟⲟⲩ ⲛⲁϥ ϩⲱⲥⲇⲉ ⲛⲉϥⲗⲟ ⲉϥϫⲓ ⲏⲡⲉ · ⲙ̄ⲡⲉⲭⲣⲏⲙⲁ ⲛ̄ⲧⲙⲛ̄ⲧⲣ̄ⲙⲙⲁⲟ][since among those twelve tribes the form of the idol in which each tribe believed was different; and Herod the tetrarch#super[2] was the one who reigned over them, and they paid him tribute; the tax of each tribe that they paid him was different,#super[3] and there was no counting the gifts that they gave him, so that he had given up counting the money of his wealth.]

#pair[47b 16][ⲓ̈ⲁⲕⲱⲃⲟⲥ ⲇⲉ ⲛ̄ⲧⲉⲣⲉϥⲃⲱⲕ ⲉϩⲣⲁⲓ̈ ⲉⲣⲟⲟⲩ · ⲁϥⲧⲁϣⲉⲟⲉⲓϣ ⲛⲁⲩ · ⲁϥⲉⲓⲙⲉ ⲉⲧⲉⲥⲡⲉ ⲛ̄ⲧⲉⲫⲩⲗⲏ ⲧⲉⲫⲩⲗⲏ ⲁϥⲧⲁϣⲉⲟⲉⲓϣ ⲛⲁⲩ ⲕⲁⲧⲁ ⲧⲉⲩⲁⲥⲡⲉ · ⲛⲉⲩϣⲁϫⲉ ⲅⲁⲣ ⲙ̄ⲙⲛ̄ⲧⲥⲛⲟⲟⲩⲥ ⲛ̄ⲁⲥⲡⲉ ⲉⲩϣⲟⲃⲉ ⲉⲛⲉⲩⲉⲣ[ⲏ]ⲩ][And James, when he had gone up to them, preached to them. He understood the language of each tribe, and preached to them in their own language; for they spoke twelve languages, different from one another.]

#pair[48a 2][ⲓ̈ⲁⲕⲱⲃⲟⲥ ⲇⲉ ⲁϥⲛⲟⲉⲓ ⲙ̄ⲙⲟⲟⲩ ⲧⲏⲣⲟⲩ ⲉⲡⲓⲇⲏ ⲁϥⲧⲁⲙⲟⲟⲩ ϫⲉ ⲡϫⲟⲉⲓⲥ ⲛ̄ⲛⲓⲛⲁⲥⲡⲉ ⲧⲏⲣⲟⲩ ⲡⲉ ⲟⲩⲙⲟⲛⲟⲛ ϫⲉ ⲧⲁⲛⲣⲱⲙⲉ ⲙ̄ⲙⲁⲧⲉ ⲁⲗⲗⲁ ⲧⲁⲛ̄ϫⲁⲧϥⲉ ⲙⲛ̄ ⲛ̄ϩⲁⲗⲁⲧⲉ [ⲙ]ⲛ̄ ⲛⲉⲑⲩⲣⲓⲟⲛ ⲙⲛ̄ ⲛ̄ⲧⲃⲛⲟⲟⲩⲉ ⲙⲛ̄ ⲅⲉⲛⲟⲥ ⲛⲓⲙ ⲉⲩϣⲁⲛϣⲁϫⲉ ϣⲁϥⲉⲓⲙⲉ ϫⲉ ⲉⲩϫⲉ ⲟⲩ ·][And James understood them all, since he had told them that he is the lord of all the languages:#super[4] not only that of men alone, but that of reptiles and birds and wild beasts and cattle and every kind; when they speak, he understands what they are saying.]

#pair[48a 17][ⲓ̈ⲁⲕⲱⲃⲟⲥ ⲇⲉ ⲁϥⲧⲁϣⲉⲟⲉⲓϣ ⲛⲁⲩ ϫⲉ ⲕⲱ ⲛ̄ⲥⲱⲧⲛ̄ ⲛ̄ⲛⲉⲓⲡⲉⲧϣⲟⲩⲉⲓⲧ · ⲛ̄ⲧⲉⲧⲛ̄ϣⲙ̄ϣⲉ ⲙ̄ⲡⲛⲟⲩⲧⲉ ⲡⲉⲧϯ ⲱⲛ̄ϩ ⲛⲏⲧⲛ̄ · ⲉⲣⲉ ⲡⲉⲧⲛ̄ⲛⲉⲓϥⲉ ϩⲛ̄ ⲛⲉϥϭⲓϫ][And James preached to them: "Put behind you these vain things, and worship God, who gives you life, in whose hands your breath is.#super[5]]

#pair[48a 26][ⲡⲁⲓ̈ ⲡⲉⲧⲛⲁⲕⲣⲓⲛⲉ ⲙ̄ⲡⲧⲏⲣϥ̄ ⲛ̄ⲟⲩϩⲟⲟⲩ ⲛ̄ⲟⲩⲱⲧ ⲁⲩⲱ ⲙ̄ⲡⲣ̄ϯ ⲧⲉⲗⲟⲥ ⲛ̄ⲣ̄ⲣⲟ ⲙ̄ⲡⲕⲁϩ ⲁⲗⲗⲁ ⲉⲧⲉⲧⲛⲁϯ ⲙ̄ⲡⲣ̄ⲣⲟ ⲛ̣̄ⲧ̣ⲡ̣ⲉ̣][He it is who will judge the universe in a single day. And do not pay tax to the king of the earth, but you shall give to the King of heaven."#super[6]]

#pair[48b 7][ⲁⲩⲱ ⲛ̄ⲧⲉⲩⲛⲟⲩ ⲁⲧⲁⲓⲥⲑⲏⲥⲓⲥ ⲙ̄ⲡⲛⲟⲩⲧⲉ ⲕⲓⲙ ϩⲓϩⲟⲩⲛ ⲛ̄ⲧⲙⲛ̄ⲧⲥⲛⲟⲟⲩⲥ ⲙ̄ⲫⲩⲗⲏ ⲁⲩⲧⲁϫⲣⲟ ϩⲛ̄ ⲧⲡⲓⲥⲧⲓⲥ · ⲁⲩⲕⲱ ⲛ̄ⲥⲱⲟⲩ ⲛ̄ⲛⲉⲩⲡⲉⲧϣⲟⲩⲉⲓⲧ · ⲁⲩⲧⲟϭⲟⲩ ⲉⲡⲛⲟⲩⲧⲉ ⲁⲩⲱ ⲁⲡⲁⲡⲟⲥⲧⲟⲗⲟⲥ ⲕⲱⲧ ⲛ̄ϩⲉⲛⲉⲕⲕⲗⲏⲥⲓⲁ ⲕⲁⲧⲁ ⲡⲟⲗⲓⲥ · ⲁⲩϫⲓ ⲛ̄ⲛⲉⲩⲇⲱⲣⲟⲛ ⲙⲛ̄ ⲛⲉⲩⲁⲡⲁⲣⲭⲏ ⲁⲩⲧⲟⲟⲟⲟⲩ · ⲉⲡⲛⲟⲩⲧⲉ ϩⲙ̄ ⲡⲉⲩϩⲏⲧ ⲧⲏⲣϥ̄ ϫⲓⲛ …][And at once the awareness of God stirred within the twelve tribes. They were strengthened in the faith; they put their vain things behind them and joined themselves to God. And the apostle built churches city by city. They took their gifts and their first-fruits and dedicated them#super[7] to God with all their heart, from … #text(fill: quiet)[(the leaf ends here)]#super[8]]

#part[Notes][Claude's]

#set par(justify: false)
#set text(size: 9pt)
#set enum(spacing: 0.9em)

+ *47a 5–6, the date.* 17 Parmoute is 12 April in the Julian calendar. The e-Clavis entry on the Martyrdom (nasscal.com) says that the Coptic Church celebrates the martyrdom on 17 Parmoute, and that the Arabic text gives 27 Parmoute. Lewis's English of the Arabic has "the twenty-seventh day of Pharmouthi" (_The Mythological Acts of the Apostles_, p. 35). Guidi's copy has the 7th (ⲛ̄ⲥⲟⲩⲥⲁϣϥ), and his Italian "il 7 di Pharmuthi".
+ *47b 2, ⲡⲇⲉⲧⲣⲁⲁⲣⲭⲏⲥ:* "the tetrarch", with ⲇ for ⲧ, as in ϩⲱⲥⲇⲉ for ϩⲱⲥⲧⲉ "so that" (47b 12). Guidi's copy also writes the double ⲁ: ⲡⲧⲉⲧⲣⲁⲁⲣⲭⲏⲥ.
+ *47b 5, ⲟⲩ[ⲉ]ⲧ:* "different", the same word as in 47a 23. The letter after Wessely's bracket looks a little like ϯ in the drawing, but ⲟⲩⲉⲧ fits both places, and Guidi's copy has ⲟⲩⲉⲧ at both.
+ *48a 4–6, "since he had told them that he is the lord of all the languages".* The drawing reads ⲉⲡⲓⲇⲏ ⲁϥⲧⲁⲙⲟⲟⲩ ϫⲉ ⲡϫⲟⲉⲓⲥ ⲛ̄ⲛⲓⲛⲁⲥ | ⲡⲉⲧⲏⲣⲟⲩ ⲡⲉ. My reading: ⲛ̄ⲛⲓⲛⲁⲥⲡⲉ ⲧⲏⲣⲟⲩ, "of all the languages" (ⲁⲥⲡⲉ, "language"), with an extra ⲛⲓ that I cannot explain. The words that follow, ⲧⲁ ⲛ̄ⲣⲱⲙⲉ "that of men" and ⲧⲁ ⲛ̄ϫⲁⲧϥⲉ "that of reptiles", need a feminine noun to refer to, and ⲁⲥⲡⲉ is feminine. Who "he" is, is not clear: the Lord, or James, who is the subject of "he understands" at the end of the sentence. The other copies say it plainly. Guidi's copy: ⲉⲡⲓⲇⲏ ⲁ ⲡϫⲟⲉⲓⲥ ⲧⲥⲁⲃⲟⲟⲩ ⲉⲁⲥⲡⲉ ⲛⲓⲙ, "since the Lord taught them every language" (Guidi: "Poichè il Signore insegnò loro (agli Apostoli) ogni lingua"), and then "they (the apostles) understand". The Arabic: "because the Lord inspired them with the knowledge of all languages" (Lewis, p. 35).
+ *48a 24–25, "in whose hands your breath is":* ⲛⲉⲓϥⲉ is a spelling of ⲛⲓϥⲉ "breath"; Guidi's copy has ⲛⲓϥⲉ. Compare Daniel 5:23, "the God in whose hand your breath is".
+ *48b 3–6, the tax.* In Guidi's copy this is also what Herod hears of James, and why he has him brought before him: that he preaches "do not pay tax to the king of the earth, but give your tax and your gifts to the King of heaven" (p. 60). In the Arabic, Herod hears that James taught them "not to give gifts to the kings of the earth, nor tribute to Nero the Emperor, nor to Herod the Governor" (Lewis, p. 36). In 48b 6 the last three letters, ⲧⲡⲉ "heaven", are dotted in the drawing.
+ *48b 24, "dedicated them":* the drawing has ⲁⲩⲧⲟⲟⲟⲟⲩ, which I cannot read as a Coptic word. Guidi's copy has ⲁⲩⲧⲟϭⲟⲩ ⲉⲡⲛⲟⲩⲧⲉ here, "they attached them to God", which Guidi translates "offrirono a Dio". My guess: the leaf has the same word, and its ϭ is damaged or was drawn as ⲟ. The same verb is in 48b 16: ⲁⲩⲧⲟϭⲟⲩ ⲉⲡⲛⲟⲩⲧⲉ, "they joined themselves to God".
+ *48b 26, "from …":* the sentence goes on to the next leaf, which is not in Wessely. In Guidi's copy it ends "from the least of them to the greatest" (ϫⲓⲛ ⲙ̄ⲡⲉⲩⲕⲟⲩⲓ ϣⲁ ⲡⲉⲩⲛⲟϭ; Guidi: "grandi e piccoli"). After that, Guidi's copy tells how Herod hears of it, has James brought, questions him, and kills him with the sword.

#part[Compared with Guidi's copy][the main differences in the part this leaf covers] <guidi>

#text(size: 9pt)[Guidi's copy ("Frammenti copti", pp. 59–60) tells the same story, mostly in the same words. The English in the middle column is Claude's, from Guidi's Coptic.]

#v(2mm)
#table(
  columns: (1fr, 1fr, 1fr),
  stroke: (x, y) => if y == 0 { (bottom: 0.5pt + quiet) } else { (top: 0.3pt + luma(80%)) },
  inset: (x: 3pt, y: 4pt),
  table.header([*Vienna K 361*], [*Guidi's copy*], [*Guidi's Italian (p. 19)*]),
  [the seventeenth of Parmoute], [the 7th of Parmoute], [il 7 di Pharmuthi],
  [the Lord Jesus], [the name of Christ], [il nome di Cristo],
  [the idol "in which each tribe believed"], [which each tribe worshipped], [che ciascuna tribù adorava],
  ["so that he had given up counting the money of his wealth"], [so that he could not count the gifts given to him in his kingdom], [tanto che non potea noverare i doni che gli davano nel suo regno],
  ["since he had told them that he is the lord of all the languages … he understands"], [since the Lord taught them every language … they understand], [Poichè il Signore insegnò loro (agli Apostoli) ogni lingua … gli Apostoli intendevano],
  ["will judge the universe"], [will judge the whole earth], [giudicherà tutta la terra],
  ["they were strengthened in the faith"], [he strengthened them in the faith], [egli le confermò nella fede],
  ["joined themselves to God"], [turned to God (ⲁⲩⲕⲟⲧⲟⲩ)], [ritornarono a Dio],
  [churches "city by city"], [churches tribe by tribe], [delle chiese per le varie tribù],
)

#pagebreak(weak: true)
#part[The leaf line by line][as Wessely draws it; line 8 of p. 47, col. a, is the ornamental band under the title; \* marks an enlarged initial in the margin]

#let L = (
  ("ⲧⲙⲁⲣⲧⲩⲣⲓⲁ ⲛ", "*ⲁⲩⲱ ϩⲩ[ⲣ]ⲱⲇⲏⲥ", "ⲉⲛⲉⲩⲉⲣ[ⲏ]ⲩ", "ⲙ̄ⲡⲧⲏⲣϥ̄ ⲛ̄ⲟⲩ"),
  ("ⲓ̈ⲁⲕⲱⲃⲟⲥ ⲡⲁⲡⲟⲥ", "ⲡⲇⲉⲧⲣⲁⲁⲣⲭⲏⲥ", "*ⲓ̈ⲁⲕⲱⲃⲟⲥⲇⲉⲁϥⲛⲟⲉⲓ", "ϩⲟⲟⲩ ⲛ̄ⲟⲩⲱⲧ"),
  ("ⲧⲟⲗⲟⲥ · ⲡϣⲏⲣⲉ", "ⲡⲉⲧⲟⲛ̄ⲣ̄ⲣⲟⲉϫⲱⲟⲩ", "ⲙ̄ⲙⲟⲟⲩⲧⲏⲣⲟⲩ", "ⲁⲩⲱⲙ̄ⲡⲣ̄ϯⲧⲉ"),
  ("ⲛ̄ⲍⲉⲃⲉⲇⲁⲓⲟⲥⲡⲥⲟⲩ", "ⲉⲩϯⲫⲟⲣⲟⲥⲛⲁϥ", "*ⲉⲡⲓⲇⲏⲁϥⲧⲁⲙⲟⲟⲩ", "ⲗⲟⲥⲛ̄ⲣ̄ⲣⲟⲙ̄ⲡⲕⲁϩ"),
  ("ⲙⲛ̄ⲧⲥⲁϣϥⲉ ⲙ̄", "ⲟⲩ[ⲉ]ⲧⲡⲧⲉⲗⲟⲥ", "ϫⲉⲡϫⲟⲉⲓⲥ ⲛ̄ⲛⲓⲛⲁⲥ", "ⲁⲗⲗⲁⲉⲧⲉⲧⲛⲁ"),
  ("ⲡⲁⲣⲙⲟⲩⲧⲉ · ϩⲛ̄", "ⲛ̄ⲧⲉⲫⲩⲗⲏⲧⲉ", "ⲡⲉⲧⲏⲣⲟⲩⲡⲉ", "ϯⲙ̄ⲡⲣ̄ⲣⲟⲛ̣̄ⲧ̣ⲡ̣ⲉ̣"),
  ("ⲟⲩⲉⲓⲣⲏⲛⲏ · ⲁⲙⲏⲛ", "ⲫⲩⲗⲏ ⲉⲧⲟⲩϯ", "ⲟⲩⲙⲟⲛⲟⲛ ϫⲉⲧⲁⲛ", "*ⲁⲩⲱⲛ̄ⲧⲉⲩⲛⲟⲩ"),
  ("(ornament)", "ⲙ̄ⲙⲟⲟⲩⲛⲁϥ·", "ⲣⲱⲙⲉⲙ̄ⲙⲁⲧⲉ", "ⲁⲧⲁⲓⲥⲑⲏⲥⲓⲥⲙ̄"),
  ("*ⲁⲥϣⲱⲡⲉ[ⲇ]ⲉⲛ̄ⲧⲉ", "ⲁⲩⲱⲛⲉⲙⲛ̄ⲏⲡⲉ", "ⲁⲗⲗⲁⲧⲁⲛ̄ϫⲁⲧϥⲉ", "ⲡⲛⲟⲩⲧⲉⲕⲓⲙ"),
  ("ⲣⲉⲓ̈ⲁⲕⲱⲃⲟⲥ ⲡϣⲏ", "ⲛ̄ⲇⲱⲣⲟⲛⲉⲧⲟⲩ", "ⲙⲛ̄ⲛ̄ϩⲁⲗⲁⲧⲉ", "ϩⲓϩⲟⲩⲛ ⲛ̄ⲧⲙⲛ̄"),
  ("ⲣⲉ ⲛ̄ⲍⲉⲃⲁⲓⲇⲉⲟⲥ", "ϯⲙ̄ⲙⲟⲟⲩⲛⲁϥ", "[ⲙ]ⲛ̄ⲛⲉⲑⲩⲣⲓⲟⲛ", "ⲧⲥⲛⲟⲟⲩⲥ ⲙ̄"),
  ("ⲃⲱⲕⲉϩⲣ[ⲁ]ⲓ̈ ⲉⲧ", "ϩⲱⲥⲇⲉⲛⲉϥⲗⲟ", "ⲙⲛ̄ⲛ̄ⲧⲃⲛⲟⲟⲩⲉ", "ⲫⲩⲗⲏ ⲁⲩⲧⲁϫⲣⲟ"),
  ("ⲙⲛ̄ⲧⲥⲛⲟⲟⲩⲥⲙ̄", "ⲉϥϫⲓⲏⲡⲉ· ⲙ̄ⲡⲉ", "ⲙⲛ̄ⲅⲉⲛⲟⲥⲛⲓⲙ", "ϩⲛ̄ⲧⲡⲓⲥⲧⲓⲥ ·"),
  ("ⲫⲩⲗⲏ · ⲉⲧϩⲉⲛ", "ⲭⲣⲏⲙⲁ ⲛ̄ⲧⲙⲛ̄ⲧ", "ⲉⲩϣⲁⲛϣⲁϫⲉ", "ⲁⲩⲕⲱⲛ̄ⲥⲱⲟⲩ"),
  ("ⲧⲇⲓⲁⲥⲡⲟⲣⲁⲉϥ", "ⲣ̄ⲙⲙⲁⲟ", "ϣⲁϥⲉⲓⲙⲉ ϫⲉⲉⲩ", "ⲛ̄ⲛⲉⲩⲡⲉⲧϣⲟⲩ"),
  ("ⲧⲁϣⲉⲟⲉⲓϣⲛⲁⲩ", "*ⲓ̈ⲁⲕⲱⲃⲟⲥⲇⲉⲛ̄ⲧⲉ", "ϫⲉⲟⲩ ·", "ⲉⲓⲧ · ⲁⲩⲧⲟϭⲟⲩ"),
  ("ⲙ̄ⲡϫⲟⲉⲓⲥⲓ̅ⲥ̅ ϫⲉ", "ⲣⲉϥⲃⲱⲕⲉϩⲣⲁⲓ̈", "*ⲓ̈ⲁⲕⲱⲃⲟⲥⲇⲉⲁϥ", "ⲉⲡⲛⲟⲩⲧⲉⲁⲩⲱ"),
  ("ⲛ̄ⲧⲟϥⲡⲉⲡⲛⲟⲩⲧⲉ", "ⲉⲣⲟⲟⲩ· ⲁϥⲧⲁϣⲉ", "ⲧⲁϣⲉⲟⲉⲓϣⲛⲁⲩ", "ⲁⲡⲁⲡⲟⲥⲧⲟⲗⲟⲥ"),
  ("ϩⲛ̄ⲟⲩⲙⲉ ·", "ⲟⲉⲓϣⲛⲁⲩ· ⲁϥⲉⲓ", "ϫⲉⲕⲱⲛ̄ⲥⲱⲧⲛ̄", "ⲕⲱⲧ ⲛ̄ϩⲉⲛⲉⲕ"),
  ("*ⲉⲡⲓⲇⲏⲧⲙⲛ̄ⲧ", "ⲙⲉⲉⲧⲉⲥⲡⲉⲛ̄ⲧⲉ", "ⲛ̄ⲛⲉⲓⲡⲉⲧϣⲟⲩ", "ⲕⲗⲏⲥⲓⲁⲕⲁⲧⲁ"),
  ("ⲥⲛⲟⲟⲩⲥ · ⲙ̄ⲫⲩ", "ⲫⲩⲗⲏⲧⲉⲫⲩⲗⲏ", "ⲉⲓⲧ · ⲛ̄ⲧⲉⲧⲛ̄", "ⲡⲟⲗⲓⲥ · ⲁⲩϫⲓⲛ̄"),
  ("ⲗⲏⲉⲧⲙ̄ⲙⲁⲩ", "ⲁϥⲧⲁϣⲉⲟⲉⲓϣ", "ϣⲙ̄ϣⲉⲙ̄ⲡⲛⲟⲩⲧⲉ", "ⲛⲉⲩⲇⲱⲣⲟⲛⲙⲛ̄"),
  ("ⲟⲩⲉⲧⲡⲉⲥⲙⲟⲧ", "ⲛⲁⲩⲕⲁⲧⲁⲧⲉⲩ", "ⲡⲉⲧϯⲱⲛ̄ϩⲛⲏ", "ⲛⲉⲩⲁⲡⲁⲣⲭⲏ"),
  ("ⲙ̄ⲡⲉⲓⲇⲱⲗⲟⲛ", "ⲁⲥⲡⲉ · ⲛⲉⲩϣⲁϫⲉ", "ⲧⲛ̄ · ⲉⲣⲉⲡⲉⲧⲛ̄", "ⲁⲩⲧⲟⲟⲟⲟⲩ · ⲉⲡ"),
  ("ⲉⲧⲉⲣⲉⲧⲉⲫⲩⲗⲏ", "ⲅⲁⲣⲙ̄ⲙⲛ̄ⲧⲥⲛⲟ", "ⲛⲉⲓϥⲉ ϩⲛ̄ⲛⲉϥϭⲓϫ", "ⲛⲟⲩⲧⲉϩⲙ̄ⲡⲉⲩ"),
  ("ⲧⲉⲫⲩⲗⲏⲡⲓⲥ", "ⲟⲩⲥⲛ̄ⲁⲥⲡⲉⲉⲩϣⲟⲃⲉ", "*ⲡⲁⲓ̈ⲡⲉⲧⲛⲁⲕⲣⲓⲛⲉ", "ϩⲏⲧⲧⲏⲣϥ̄ ϫⲓⲛ"),
  ("ⲧⲉⲩⲉⲉⲣⲟϥ·", "", "", ""),
)

#let cell(s) = if s.starts-with("(") { text(size: 8pt, fill: quiet, s) } else { cop(text(size: 10pt, s)) }

#align(center, table(
  columns: (auto, auto, auto, 4mm, auto, auto),
  column-gutter: (0mm, 6mm, 0mm, 0mm, 6mm),
  stroke: none,
  inset: (x: 2pt, y: 2.4pt),
  align: (right, left, left, center, left, left),
  table.header(
    [], text(size: 8.5pt)[*p. 47 (ⲙⲍ), col. a*], text(size: 8.5pt)[*col. b*], [], text(size: 8.5pt)[*p. 48 (ⲙⲏ), col. a*], text(size: 8.5pt)[*col. b*],
  ),
  ..L.enumerate().map(((i, r)) => (
    text(size: 7.5pt, fill: quiet, str(i + 1)),
    cell(r.at(0)), cell(r.at(1)),
    [],
    cell(r.at(2)), cell(r.at(3)),
  )).flatten(),
))

#v(3mm)
#text(size: 9pt)[In 48b 6 a short vertical stroke stands in the margin before the line, and the next line begins with an enlarged ⲁ. At the foot of his p. 8, Wessely also draws the decorated title (p. 47, col. a, lines 1–5) as it looks in the manuscript, inside a frame with a plaited border.]
