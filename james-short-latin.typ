// James in the Latin lists of the apostles: reading text with vocabulary.
// Compile with: typst compile james-short-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "James in the Latin Lists of the Apostles", author: ())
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
      set text(size: text-size, lang: "la", hyphenate: false)
      set par(leading: 0.72em, spacing: 1.5em)
      main
    },
    {
      glosses(words)
      if remarks != [ ] and remarks != [] { v(1mm); notes(remarks) }
    },
  )
  })
}

// Verse in a slightly smaller size, so that each hexameter fits on one line.
#let verse(it) = text(size: text-size * 0.88, it)
// Page number hung into the margin, so that it does not push a verse line over.
#let hfol(it) = context { let b = fol(it); let w = measure(b).width; h(-w - 1mm); b; h(1mm) }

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
  #text(size: 17pt)[James in the Latin Lists of the Apostles] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Where he preached, died and lies buried, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. The texts run from easy to hard: first single lines of prose, then a complete list, then two pieces of verse.

  *What the lists are.* In the early Middle Ages people collected what was told about the twelve apostles: where each one preached, how he died, where he lies and when his feast is. The lists often contradict each other. Those in section 1 know nothing of Spain. Sections 2–4 link James with it. They are given with the entries on the other apostles, so that you can compare him with them.

  *When did Spain come in?* The list in section 2 says that James preached there. Its oldest manuscript is of the 8th century. The poem in section 4 is a warning: a copyist of the 12th century added Galicia to verses of the 6th century that do not mention it.

  #colbreak()
  *The texts* are from two printings. Small numbers show their pages:
  - #fol[S 207] Th. Schermann, _Prophetarum vitae fabulosae, indices apostolorum_ (1907).
  - #fol[L 184] F. Leo, _Venanti Honori Clementiani Fortunati opera poetica_ (1881).
  Claude transcribed them, and wrote the vocabulary and notes. The entries on James were proofread twice, the rest once. Where a word of the main text is clearly wrong, a better reading from the notes of the editor is used, and mentioned. All readings are in `james-short-latin.md`.

  *Dates.* The lists count days back from the first day of the next month, the _Kalendae_, and include both ends. So _VIII Kalendas Augusti_ is the eighth day before 1 August: 25 July. The notes give each date.

  *Spelling.* As in the other booklets: _ae_ and _oe_, _v_ for the consonant, _i_ for _j_, modern punctuation. Other spellings are kept, such as _Hierosolimorum_ and _Ioannes_ beside _Iohannes_.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / apostolus _-i, m._: apostle
  / celebro _-are_: celebrate
  / civitas _-atis, f._: city
  / Hierosolyma _-ae, f. or -orum, n. pl._: Jerusalem (also Hierusalem)
  / Iacobus _-i, m._: James
  / ibi, ibique: there, and there
  / interpretor _-ari_: _here passive:_ mean
  ], glosses[
  / Kalendae _-arum, f. pl._: first day of the month
  / natalicium _-ii, n._: feast day of a saint
  / occumbo _-ere, -cubui_: fall, die
  / praedico _-are_: preach, preach to
  / provincia _-ae, f._: province
  / sepelio _-ire, sepultus_: bury
  / Zebedaeus _-i, m._: Zebedee, father of James and John
  ])
]

#pagebreak(weak: true)
#section[1. Where James lies][His entry in five lists that do not mention Spain. Each text begins with the title or first words of the list.]

// 1
#passage()[
  #fol[S 216] Quibus locis singuli apostoli iaceant. Iacobus: Hierosolyma.
][
  / singuli _-ae, -a_: each, one by one
  / iaceo _-ere_: lie
][
  - From manuscripts in Fulda and St. Gallen (9th century).
  - iaceant: subjunctive in an indirect question, “in which places each apostle lies”.
]

// 2
#passage()[
  #fol[S 214] Notitia regionum et civitatum, quibus sanctorum apostolorum et evangelistarum venerabilia corpora requiescunt. Iacobus apostolus requiescit in Hierosolyma, in provincia Syria.
][
  / notitia _-ae, f._: list, record
  / regio _-onis, f._: region
  / evangelista _-ae, m._: evangelist
  / venerabilis _-e_: venerable
  / requiesco _-ere_: rest
][
  - quibus: “in which”.
]

// 3
#passage()[
  #fol[S 211] Notitia de locis sanctorum apostolorum. #fol[S 212] VIII Kalendas Augusti natale sancti Iacobi apostoli, fratris Ioannis evangelistae, in Hierosolymis.
][
  / natale _-is, n._: feast day (literally birthday)
][
  - The oldest manuscript is of the 8th century. The printing has abbreviations, written out here: Kl. Aug., nat. s. Iacobi.
  - 25 July, still the feast of St James. The old Spanish rite had it on 30 December.
]

// 4
#passage(name: "arx")[
  #fol[S 213] Petrus et Paulus Romae sepulti sunt. … Iacobus Zebedaei in arce Marmarica.
][
  / arx _arcis, f._: citadel, stronghold
][
  - Iacobus Zebedaei: “James, son of Zebedee”.
  - Marmarica is the coast west of Egypt, in present-day Libya. Some manuscripts of the Greek lists also place his grave there, in “a city of Marmarica” or “Akeim in Marmarica”.
]

// 5
#passage()[
  #fol[S 218] Porro capitulum de apostolis sanctis. … Iacobus, filius Zebedaei, ex tribu Zabulon. Ante unum annum ascensionis Domini nostri occidit eum Herodes.
][
  / porro: next, further
  / capitulum _-i, n._: chapter
  / tribus _-us, f._: tribe
  / ascensio _-onis, f._: ascension
  / occido _-ere, occidi_: kill
][
  - Schermann’s Latin for a Syriac list, from a manuscript of the 9th century.
  - ex tribu Zabulon: “of the tribe of Zebulun”.
  - ante unum annum: “one year before”. Schermann marks it [sic]: in Acts 12:1–2 Herod kills James years after the Ascension.
]

#section[2. The _Breviarium apostolorum_][The “Short account of the apostles” is the oldest text in these booklets that sends James to Spain. Each entry has the same parts: what the name means, family, preaching, death, grave and feast day. Many of the explanations of names are fanciful. The Mozarabic hymn _O Dei verbum_ (783–788) gives most apostles the same lands. Its poet may have known this list (my guess).]

// 6
#passage()[
  #fol[S 207] Breviarium apostolorum ex nomine vel locis ubi praedicaverunt, orti vel obiti sunt.
][
  / breviarium _-ii, n._: short account
  / vel: or; _often simply_ and
  / orior _-iri, ortus_: rise, be born
  / obeo _-ire, obitus_: die
][
  - ex nomine: “by name”. obiti sunt stands for obierunt.
]

// 7
#passage(name: "petrus")[
  Simon, qui interpretatur oboediens, Petrus agnoscens, filius Ioannis, frater Andreae, dicitur ortus vico Bethsaida, provincia Galilaeae; qui propter Simonem magum, licet Dei occulto nutu, Romam pervenit;
][
  / oboediens _-entis_: obedient
  / agnosco _-ere_: recognise
  / vicus _-i, m._: village
  / magus _-i, m._: magician
  / licet: although
  / occultus _-a, -um_: hidden
  / nutus _-us, m._: nod, will
][
  - agnoscens: because Peter recognised Christ (Matt 16:16).
  - Simonem magum: the magician of Acts 8. In the legend Peter follows him to Rome and defeats him there.
]

// 8
#passage()[
  ibique praedicans evangelium XXV annorum eiusdem urbis tenuit pontificatum; sexto autem et tricesimo anno post passionem Domini sub Nerone Caesare, ut voluit, cruce suspensus est, cuius natalicium III Kalendas Iulias celebratur.
][
  / evangelium _-ii, n._: gospel
  / pontificatus _-us, m._: office of bishop
  / tricesimus _-a, -um_: thirtieth
  / passio _-onis, f._: suffering, Passion
  / crux _crucis, f._: cross
  / suspendo _-ere, -pensus_: hang
][
  - XXV annorum … pontificatum: “for twenty-five years”.
  - ut voluit: in the legend Peter asked to be crucified head down.
  - 29 June.
]

// 9
#passage()[
  Paulus, qui interpretatur pius, ortus ex tribu Beniamin, apostolus gentium: hic secundo post ascensionem Domini anno baptizatus et sub Nerone Romae eodem die, quo et Petrus, capite truncatus ibique sepultus est.
][
  / pius _-a, -um_: devout
  / gens _gentis, f._: people; _pl._ gentiles
  / baptizo _-are_: baptise
  / capite truncare: behead
][
  - hic: “he”. In this list hic often takes up the subject again.
]

// 10
#passage()[
  Andreas, qui interpretatur virilis vel decorus, #fol[S 208] frater Petri: hic praedicavit Scythiam et Achaiam, ibique in civitate Patras cruce suspensus occubuit pridie Kalendas Decembris.
][
  / virilis _-e_: manly
  / decorus _-a, -um_: handsome, seemly
  / Scythia: land north of the Black Sea
  / Achaia: Greece, the Peloponnese
  / Patras: Patras, in Greece
  / pridie: on the day before
][
  - praedicavit Scythiam: in this list praedico takes a land as its object, “preached in”.
  - virilis: from Greek ἀνήρ, “man”.
  - 30 November.
]

// 11
#passage(new-paragraph: true, name: "iacobus")[
  Iacobus, qui interpretatur supplantatus, filius Zebedaei, frater Ioannis: hic Spaniae et occidentalia loca praedicat et sub Herode gladio caesus occubuit, sepultusque est in Achaia Marmarica VIII Kalendas Augusti.
][
  / supplanto _-are_: trip up, supplant
  / Spania _-ae, f._: Spain (Hispania)
  / occidentalis _-e_: western
  / gladius _-ii, m._: sword
  / caedo _-ere, caesus_: cut down, kill
][
  - Iacobus is the Hebrew name Jacob. Five witnesses have supplantator, “supplanter”: Jacob took his brother’s place (Gen 27:36).
  - Spaniae et occidentalia loca: two constructions mixed. Two manuscripts have datives, Hispaniae et occidentalibus locis: “to Spain and the places of the West”. No manuscript that Schermann used leaves out Spain.
  - sub Herode gladio: Acts 12:2. So James must have come back from Spain. The list does not say so.
  - Achaia Marmarica seems to be the same place as in passage #see("arx"). Achaia looks like a misunderstood place name, such as Akeim (my guess). There is nothing yet about a grave in Spain.
  - 25 July.
]

// 12
#passage(new-paragraph: true)[
  Ioannes, qui interpretatur gratia Dei, apostolus et evangelista, filius Zebedaei, frater Iacobi, dilectus Domini, praedicator Asiae et in Epheso VI Kalendas Ianuarias sepultus; natalicia VIII Kalendas Iulias dicuntur, quando et sancti Ioannis Baptistae natalicia celebrantur.
][
  / gratia _-ae, f._: grace
  / dilectus _-a, -um_: beloved
  / praedicator _-oris, m._: preacher
  / Ephesus _-i, f._: city in Asia Minor
][
  - dilectus Domini: “the one whom the Lord loved” (John 13:23).
  - 27 December, and 24 June. Most manuscripts say it more clearly: others put his death on 24 June, the birthday of John the Baptist.
]

// 13
#passage()[
  Thomas, qui interpretatur abyssus, Didymus, hoc est Christi similis: hic Parthis et Medis praedicat, et destinans orientalem plagam, ibique evangelium praedicavit. #fol[S 209] Lancea enim ibi transfixus occubuit in Calaminice, Indiae civitate; ibi sepultus est in honore XII Kalendas Ianuarii.
][
  / abyssus _-i, f._: deep, abyss
  / similis _-e + gen._: like
  / Parthi, Medi: peoples in Persia
  / destino _-are_: aim for, head for
  / orientalis _-e_: eastern
  / plaga _-ae, f._: region
  / lancea _-ae, f._: spear
  / transfigo _-ere, -fixus_: pierce
][
  - Didymus is Greek for “twin”. So he was thought to look like Christ.
  - Parthis, Calaminice: so other manuscripts. Schermann prints Partis and Calamnice.
  - in honore: “with honour”.
  - 21 December.
]

// 14
#passage()[
  Philippus, qui interpretatur os lampadis, a Bethsaida civitate ortus, unde et Petrus, Gallis praedicavit Christum; deinde Hierapoli Phrygiae provinciae crucifixus et lapidatus obiit, ibique cum filiabus suis quiescit, cuius natalicium Kalendas Maias celebratur.
][
  / os _oris, n._: mouth
  / lampas _-adis, f._: lamp
  / Galli _-orum, m. pl._: Gauls
  / Hierapolis: city in Phrygia
  / Phrygia: region in Asia Minor
  / crucifigo _-ere, -fixus_: crucify
  / lapido _-are_: stone
  / quiesco _-ere_: rest
][
  - unde et Petrus: “where Peter too came from” (John 1:44).
  - filiabus: dative and ablative plural of filia.
  - 1 May.
]

// 15
#passage()[
  Iacobus, frater Domini, Hierosolimorum primus episcopus: hic dum Hierusalem Christum Dei filium praedicaret, et de templo a Iudaeis praecipitatus lapidibusque opprimitur, ibique iuxta templum humatur. Eius natalicium et ordinatio VI Kalendas Ianuarias creditur.
][
  / episcopus _-i, m._: bishop
  / praecipito _-are_: throw down
  / lapis _-idis, m._: stone
  / opprimo _-ere_: crush
  / iuxta _+ acc._: beside
  / humo _-are_: bury
  / ordinatio _-onis, f._: consecration
  / credo _-ere_: believe
][
  - The other James, whom Paul calls “the brother of the Lord” (Gal 1:19).
  - Hierusalem: here “in Jerusalem”.
  - et … praecipitatus …que opprimitur: read “he is both thrown down and crushed”.
  - 27 December.
]

// 16
#passage()[
  Bartholomaeus apostolus nomen e Syriaca lingua suscepit et interpretatur filius suspendentis aquas. #fol[S 210] Lycaoniam praedicavit; ad ultimum in Albano, maioris Armeniae urbe, vivens a barbaris decoriatus atque per iussum regis Astargis decollatus, sicque terrae conditus IX Kalendas Septembris.
][
  / suscipio _-ere, -cepi_: take up, receive
  / Lycaonia: region in Asia Minor
  / ad ultimum: at last
  / barbarus _-i, m._: barbarian
  / decorio _-are_: skin, flay
  / iussum _-i, n._: command
  / decollo _-are_: behead
  / condo _-ere, conditus_: lay away, bury
][
  - vivens decoriatus: “flayed alive”. So three witnesses, and two more have decoriatur. The others have decoratus, “honoured”, a copying mistake.
  - Other texts call the king Astyages.
  - 24 August.
]

// 17
#passage()[
  Matthaeus, apostolus et evangelista, qui interpretatur donatus: hic etiam e tribu sua Levi sumpsit cognomen; ex publicano a Christo electus primum quidem in Iudaea evangelizavit, postmodum in Macedonia, et passus in Persida; requiescit in montibus Parthorum XI Kalendas Octobris.
][
  / dono _-are_: give
  / sumo _-ere, sumpsi_: take
  / cognomen _-inis, n._: second name
  / publicanus _-i, m._: tax collector
  / eligo _-ere, electus_: choose
  / evangelizo _-are_: preach the gospel
  / postmodum: afterwards
  / patior _pati, passus_: suffer, be martyred
  / Persida _-ae, f._: Persia
][
  - ex publicano: “from being a tax collector” (Matt 9:9).
  - Parthorum: so one manuscript. Schermann prints Partorum.
  - 21 September.
]

// 18
#passage(name: "simon")[
  Simon zelotes, qui interpretatur zelus: hic est Chananaeus, zelo Dei fervens, par cognomento Petri et similis in honore. Hic accepit Aegypti principatum, et post Iacobum iustum cathedram dicitur tenuisse Hierosolymorum.
][
  / zelus _-i, m._: zeal
  / zelotes _-ae, m._: zealot
  / ferveo _-ere_: burn, glow
  / par _paris_: equal
  / cognomentum _-i, n._: second name
  / principatus _-us, m._: leadership
  / cathedra _-ae, f._: bishop’s seat
][
  - Chananaeus: an Aramaic word for zealot (Mark 3:18). It has nothing to do with Canaan.
  - par cognomento Petri: “equal to Peter in name”, since both were called Simon.
  - Iacobum iustum: James the Just, the brother of the Lord.
]

// 19
#passage()[
  Post annum CXX meruit sub Adriano per crucem #fol[S 211] sustinere martyrium passionis. Iacet in Portoforo; eius natalicium celebratur V Kalendas Novembris.
][
  / mereo _-ere, -ui_: deserve, be granted
  / sustineo _-ere_: undergo
  / martyrium _-ii, n._: martyrdom
][
  - sub Adriano: under the emperor Hadrian (117–138).
  - The apostle Simon is mixed up with Simeon, the second bishop of Jerusalem. The list of passage #see("arx") says that he was crucified at the age of 120, under Trajan.
  - Portoforo: an unknown place. The manuscripts have porro foro, portophoto, portico foro.
  - 28 October.
]

// 20
#passage()[
  Iudas, qui interpretatur confessor, Iacobi frater, in Mesopotamia atque interioribus Ponti praedicavit; sepultus in Nerito, Armeniae urbe, cuius festivitas celebratur V Kalendas Novembris.
][
  / confessor _-oris, m._: one who professes his faith
  / interiora _-um, n. pl._: inner parts
  / Pontus _-i, m._: region on the Black Sea
  / festivitas _-atis, f._: feast
][
  - Nerito: probably Beryto, Beirut, as in other lists (my guess).
  - 28 October.
]

// 21
#passage()[
  Mathias, de septuaginta discipulis unus, et pro Iuda Scarioth duodecimus inter apostolos subrogatus, electus sorte et solus sine cognomento, cui datur evangelii praedicatio in Iudaea. Explicit.
][
  / septuaginta: seventy
  / subrogo _-are_: choose as a substitute
  / sors _sortis, f._: lot
  / praedicatio _-onis, f._: preaching
  / explicit: here ends
][
  - Acts 1:15–26. The seventy disciples: Luke 10:1.
]

#section[3. Memory verses][Seven hexameters to learn the lands of the apostles by heart, from a manuscript of the 11th century in Paris. Often the verb is left out: think of “preaches to” or “gives laws to”.]

// 22
#passage()[
  #verse[
  #fol[S 215] Romanis Petrus, Andreas sanctus Achivis. \
  Aethiopes Matthaeus adit, loca Partica Thomas. \
  Iacobus Hispaniis, Asiae dat iura Iohannes. \
  Nilicolas Simon, Hebraeos Matthias cogit. \
  Alter habet Solimam Iacobus, Iuda Mesopotamos. \
  Paulus adit gentes, totus quas continet orbis. \
  Bartholomaeus Indos, Gallos tu porro Philippus.
  ]
][
  / Achivi _-orum, m. pl._: Greeks
  / adeo _-ire_: go to
  / ius _iuris, n._: right, law
  / Nilicola _-ae, m._: one who lives by the Nile
  / cogo _-ere_: gather; compel
  / Solima _-ae, f._: Jerusalem
  / contineo _-ere_: hold
  / orbis _-is, m._: circle; world
][
  - Third line: the two sons of Zebedee side by side, James for Spain (here plural, like “the Spains”) and John for Asia. The hymn _O Dei verbum_ pairs them in the same way.
  - dat iura: “gives laws to”, with datives.
  - Fifth line: alter … Iacobus, the other James, the brother of the Lord. Iuda = Iudas. Schermann prints the comma after Solimam.
  - gentes, totus quas continet orbis: “the peoples whom the whole world holds”.
  - Last line: tu … Philippus, “you, Philip”: supply “teach”.
]

#section[4. Venantius Fortunatus, and a later addition][Fortunatus was bishop of Poitiers in the 6th century. In his poem _De virginitate_ the saints gather in heaven for the wedding of the virgin with Christ. Every land sends its own, with their relics as gifts. The metre is the elegiac couplet, as in Ovid.]

// 23
#passage()[
  #verse[
  #fol[L 184] Siderei proceres, ad regia vota frequentes, \
  #h(1.5em) certatim veniunt adglomerando chorum.

  #text(fill: quiet)[. . .]

  Iurisconsulti Pauli comitante volatu \
  #h(1.5em) princeps Romana currit ab arce Petrus: \
  conveniunt ad festa simul sua dona ferentes \
  #h(1.5em) hi quorum cineres urbs caput orbis habet.
  ]
][
  / sidereus _-a, -um_: starry, heavenly
  / procer _-eris, m._: nobleman
  / votum _-i, n._: vow; _here pl._ wedding
  / frequens _-entis_: in large numbers
  / certatim: in competition, eagerly
  / adglomero _-are_: crowd together
  / chorus _-i, m._: choir, company
  / iurisconsultus _-i, m._: lawyer
  / comitor _-ari_: accompany
  / volatus _-us, m._: flight
  / festum _-i, n._: feast
  / donum _-i, n._: gift
  / cinis _-eris, m._: ash
][
  - comitante volatu: “with the flight of Paul, the lawyer, beside him”. Paul had studied the law (Acts 22:3).
  - urbs caput orbis: Rome, “the city that is the head of the world”.
]

// 24
#passage(name: "iacobos")[
  #verse[
  Culmen apostolicum radianti luce coruscum \
  #h(1.5em) nobilis Andream mittit Achaia suum. \
  #hfol[L 185]Praecipuum meritis Ephesus veneranda Iohannem \
  #h(1.5em) dirigit et Iacobos terra beata sacros, \
  laeta suis votis Hierapolis alma Philippum, \
  #h(1.5em) producens Thomam munus Edessa pium.
  ]
][
  / culmen _-inis, n._: top, height
  / radio _-are_: shine
  / coruscus _-a, -um_: flashing, bright
  / praecipuus _-a, -um_: outstanding
  / meritum _-i, n._: merit
  / venerandus _-a, -um_: venerable
  / dirigo _-ere_: send
  / sacer _-cra, -crum_: holy
  / laetus _-a, -um_: glad
  / almus _-a, -um_: kindly
  / produco _-ere_: bring forward
  / munus _-eris, n._: gift
  / Edessa: city in Mesopotamia
][
  - culmen apostolicum: in apposition to Andream.
  - Iacobos: both men called James. They come together from the “blessed land”, probably the Holy Land.
]

// 25
#passage()[
  #verse[
  Inde triumphantem fert India Bartholomaeum, \
  #h(1.5em) Matthaeum eximium Naddaver alta virum. \
  Hinc Simonem ac Iudam lumen Persida gemellum \
  #h(1.5em) laeta relaxato mittit ad astra sinu, \
  et sine rore ferax Aegyptus torrida Marcum, \
  #h(1.5em) Lucae evangelica participante tuba.
  ]
][
  / triumpho _-are_: triumph
  / eximius _-a, -um_: excellent
  / Naddaver: city in Ethiopia
  / gemellus _-a, -um_: twin
  / relaxo _-are_: loosen, open
  / astrum _-i, n._: star
  / sinus _-us, m._: fold, bosom
  / ros _roris, m._: dew, rain
  / ferax _-acis_: fertile
  / torridus _-a, -um_: scorched
  / participo _-are_: share, join in
  / tuba _-ae, f._: trumpet
][
  - lumen … gemellum: “twin light”, in apposition to Simon and Jude. Order: Persida laeta, relaxato sinu, mittit ad astra.
  - sine rore ferax: Egypt is fertile without rain, because of the Nile.
]

// 26
#passage(name: "vincenti")[
  #verse[
  Africa Cyprianum, dat Siscia clara Quirinum; \
  #h(1.5em) Vincenti Hispana surgit ab arce decus.

  #text(fill: quiet)[. . .]

  Iustinam Patavi, Eufemiam huc Calchedon offert, \
  #h(1.5em) Eulalia Emerita tollit ab urbe caput.
  ]
][
  / Siscia: town in Pannonia, now Sisak
  / clarus _-a, -um_: famous
  / surgo _-ere_: rise
  / decus _-oris, n._: glory
  / Patavium _-ii, n._: Padua
  / Calchedon _-onis, f._: Chalcedon, on the Bosporus
  / Emerita _-ae, f._: Mérida, in Spain
  / tollo _-ere_: raise
][
  - Cyprian, bishop of Carthage; Quirinus, bishop of Siscia.
  - Here is Spain, and its saint is not James: “the glory of Vincent rises from the Spanish citadel”. Vincent was a deacon of Saragossa, martyred at Valencia.
  - Spain sends a second saint: “Eulalia raises her head from the city of Mérida”. Iustinam, Eufemiam: Justina of Padua and Euphemia of Chalcedon.
]

// 27
#passage(new-paragraph: true)[
  #fol[S 215] Beatus Fortunatus, Pictaviensis praesul, versificator luculentus, in codice laudum suarum olim sic cecinit dicens: …

  #verse[
  Praecipuum meritis Ephesus veneranda Ioannem, \
  #h(1.5em) Alphaei Iacobum Ierusalem tribuit. \
  Quam repetunt populi, Iacobum, natum Zebedaei, \
  #h(1.5em) Galiciae tellus mittit ad astra poli.
  ]
][
  / beatus _-a, -um_: blessed
  / Pictaviensis _-e_: of Poitiers
  / praesul _-is, m._: bishop
  / versificator _-oris, m._: poet
  / luculentus _-a, -um_: brilliant
  / codex _-icis, m._: book
  / cano _-ere, cecini_: sing
  / tribuo _-ere_: give
  / repeto _-ere_: go to again, visit
  / natus _-i, m._: son
  / tellus _-uris, f._: land
  / Galicia _-ae, f._: Galicia, in the north-west of Spain
  / polus _-i, m._: heaven
][
  - The same lines in a manuscript of Montpellier, 12th century, from Schermann’s notes.
  - in codice laudum suarum: “in the book of his songs of praise”.
  - The copyist keeps the first line and replaces the “blessed land” of passage #see("iacobos") by three lines that separate the two Jameses.
  - Alphaei Iacobum: James, son of Alphaeus.
  - Order: Galiciae tellus, quam repetunt populi, mittit Iacobum. The peoples who visit it must be the pilgrims.
  - By then the pilgrims went to Compostela. None of the manuscripts of Leo’s edition has these lines: they are a later addition, not by Fortunatus.
]
