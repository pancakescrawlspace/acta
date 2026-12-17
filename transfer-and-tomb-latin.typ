// The transfer and the tomb of James: reading text with vocabulary.
// Compile with: typst compile transfer-and-tomb-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Transfer and the Tomb of James", author: ())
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
  #text(size: 17pt)[The Transfer and the Tomb of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    How his body came to Spain and was found there: Latin texts from the 9th century to about 1600, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. The texts of Part I run from easy to hard: the ornate chapter from the Codex Calixtinus comes last, when you already know the story. Small numbers such as #fol[AS 13] and #fol[LF 187] show where a new page of the printing starts.

  *The texts* come from two printings. AS is the _Acta Sanctorum_, July, vol. VI (Palmé reprint), pp. 12–18, where Guilielmus Cuperus collected old testimonies. LF is A. López Ferreiro, _Historia de la Santa A. M. Iglesia de Santiago de Compostela_ I (1898), pp. 179–191 and 204–205. Claude transcribed them, proofread them twice against the page images, corrected misprints, and added modern punctuation, paragraphs and headings. The transcriptions and the lists of corrections are in `transfer-acta-sanctorum-latin.md` and `transfer-of-james-latin.md`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *Spelling.* The printings spell in different ways. Here all texts have _ae_ and _oe_ (the Codex Calixtinus writes _e_), _v_ for the consonant and _i_ for _j_. Other medieval spellings are kept, such as _Yspania_, _littus_ (litus), _michi_ (mihi) and _precium_ (pretium).

  *Where this Latin differs from classical Latin*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - _quatenus_ or _quatinus_ means “that”, like _ut_. _qualiter_ means “how”. _quod_ can introduce a reported statement.
  - The ablative of the gerund often stands for a present participle: _gaudendo_, “rejoicing”.
  - _praefatus_, _praedictus_ and _supradictus_ mean “the aforesaid”.
  - _ipse_ and _idem_ are often no more than “he” or “the”.
  - Deponent verbs can have a passive sense: _ubi nunc veneratur_, “where he is now venerated”.
  - _facere_ with an infinitive means “have something done”.
  - _tunc temporis_ and _tum temporis_ mean “at that time”.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / Adefonsus _-i, m._: Alfonso
  / apostolus _-i, m._: apostle; apostolicus: of the apostle
  / beatus _-a, -um_: blessed; as a title: Saint
  / Compostella _-ae, f._: Compostela
  / discipulus _-i, m._: disciple
  / ecclesia _-ae, f._: church
  / episcopus _-i, m._: bishop
  / fertur, feruntur _+ inf._: he is said to, they are said to
  / fides _-ei, f._: faith
  / Gallaecia _-ae, f._: Galicia
  / Hermogenes _-is_, Philetus _-i, m._: two magicians whom James converted
  / Herodes _-is, m._: Herod Agrippa I, king of the Jews
  / Hierosolyma _-ae, f. or -orum, n._: Jerusalem; also Hierusalem, Iherosolima, Ierosolima
  ], glosses[
  / Hispania, Yspania _-ae, f._: Spain; Hispani: the Spaniards
  / Iacobus _-i, m._: James
  / Iria _-ae, f._: Iria (now Padrón), port in Galicia; Iriensis: of Iria
  / Liberum Donum _-i, n._: “Free Gift”, the place of the tomb
  / Lupa _(“she-wolf”)_, Luparia _-ae, f._: the lady who owns the land
  / navis _-is, f._, navigium _-ii, n._: ship; navigium also: voyage
  / praedico _-are_: preach; praedicatio: preaching
  / sepelio _-ire, -ivi, sepultum_: bury; sepultura _-ae, f._: burial
  / sepulcrum, sepulchrum _-i, n._: tomb; also tumulus, tumba
  / transfero _-ferre, -tuli, -latum_: carry over; translatio _-onis, f._: transfer
  / virtus _-utis, f._: virtue; power; also: miracle
  ])
]

#pagebreak(weak: true)
#part[I. The Transfer]

#section[1. Pope Leo’s letter in the Breviary of Évora][The oldest account of the transfer is a letter that goes under the name of a Pope Leo. López Ferreiro thinks of Leo III (795–816), others of a later Leo. This short version was printed in 1548 as four lessons for the feast of the transfer on 30 December (AS 14).]

// 1
#passage()[
  #fol[AS 14] _Lectio I._ Noscat vestra fraternitas, dilectissimi, qualiter in Hispaniam integrum corpus beatissimi apostoli Iacobi translatum est. Post ascensionem enim Domini adventumque Spiritus sancti, ab ipsa passione Christi anni revolutione, tempore azymorum, beatissimus Iacobus apostolus, perlustratis Iudaeorum synagogis, Hierosolymis captus sub Abiathar pontifice, et simul cum Iosia discipulo suo, iussu Herodis, capite plexus est.
][
  / nosco _-ere_: get to know
  / fraternitas _-atis, f._: brotherhood
  / dilectus _-a, -um_: dear, beloved
  / integer _-gra, -grum_: whole
  / ascensio _-onis, f._: ascension
  / adventus _-us, m._: coming
  / passio _-onis, f._: suffering, Passion
  / revolutio _-onis, f._: going round
  / azyma _-orum, n._: (feast of) unleavened bread, Passover
  / perlustro _-are_: go through
  / synagoga _-ae, f._: synagogue
  / pontifex _-icis, m._: (high) priest; later: bishop
  / iussu _+ gen._: by order of
  / capite plecto _-ere, plexus_: behead
][
  - Noscat vestra fraternitas: “let your brotherhood know”, a polite form of address: “know, brothers”.
  - ab ipsa … revolutione: “when a year had gone round since Christ’s passion”. The Calixtinus has another number (passage #see("leo-cal")).
  - Josias is the scribe who led James to his death and was converted on the way. Passages #see("josias") and #see("pax") tell the story without his name.
]

// 2
#passage()[
  _Lectio II._ Sublatum est autem corpus illius a discipulis nocte prae timore Iudaeorum; qui, angelo Domini comitante, pervenerunt in Ioppen ad littus maris. Ibi vero haesitantes quid agere deberent, nutu Dei adfuit parata navis. Ascendunt gaudentes cum Salvatoris Alumno, et, sublatis velis, prospero vento magnaque tranquillitate navigantes, Iriae Gallaeciae portui applicuerunt.
][
  / tollo _-ere, sustuli, sublatum_: raise; take away
  / prae _+ abl._: because of
  / comitor _-ari_: accompany
  / Ioppe _-es, f._: Joppa, now Jaffa
  / littus _-oris, n._: shore (litus)
  / haesito _-are_: hesitate, be in doubt
  / nutus _-us, m._: nod; will
  / Salvator _-oris, m._: Saviour
  / alumnus _-i, m._: pupil
  / velum _-i, n._: sail
  / prosperus _-a, -um_: favourable
  / tranquillitas _-atis, f._: calm
  / applico _-are, -cui + dat._: put in at
][
  - haesitantes hangs loose: “as they were in doubt … a ship stood ready”.
  - cum Salvatoris Alumno: with the body of James.
]

// 3
#passage(name: "evora-tomb")[
  _Lectio III._ Egressi de navi posuerunt corpus in quodam praediolo, vocitato Liberum Donum, distante a praefata urbe fere decem et octo passuum millibus, ubi nunc veneratur. Invenerunt autem in loco idolum a paganis constructum et cryptam, in qua erant ferrea instrumenta ad lapides elaborandos. Gaudentes igitur idolum diruerunt minutatim, et, reclusa tellure, in sepulcro lapideo, quod exscalpserant, corpus Apostoli recondiderunt, facta super domuncula cum altari.
][
  / egredior _-gredi, -gressus_: go out of
  / praediolum _-i, n._: small estate
  / vocito _-are_: call, name
  / disto _-are_: be distant
  / mille passuum: a mile
  / idolum _-i, n._: idol
  / paganus _-i, m._: pagan
  / crypta _-ae, f._: vault
  / instrumentum _-i, n._: tool
  / elaboro _-are_: work, shape
  / diruo _-ere, -ui_: tear down
  / minutatim: into small pieces
  / recludo _-ere, -clusi, -clusum_: open
  / tellus _-uris, f._: earth
  / lapideus _-a, -um_: of stone
  / exscalpo _-ere, -scalpsi_: carve out
  / recondo _-ere, -didi_: lay away
  / domuncula _-ae, f._: small house
  / altare _-is, n._: altar
][
  - praefata urbe: Iria.
  - facta super domuncula: ablative absolute, with super as an adverb: “with a small house built above it”.
]

// 4
#passage()[
  _Lectio IV._ Post aliquod autem temporis intervallum, duobus ibi remanentibus, Theodoro scilicet et Athanasio, alii eodem, quo venerant, navigio ad propria sunt reversi. Qui remanserunt, indesinenter ibi vigilantes, tandem obierunt, et sepulti iussu ipsorum (alter ad dextram, alter ad sinistram Magistri) a populis, quos Deo lucrifecerant, tunc fuere.
][
  / intervallum _-i, n._: interval
  / scilicet: namely; of course
  / proprius _-a, -um_: (one’s) own; ad propria: home
  / indesinenter: without ceasing
  / vigilo _-are_: keep watch
  / obeo _-ire, -ii_: die
  / lucrifacio _-ere, -feci_: win
][
  - sepulti … fuere: for sepulti sunt. fuere = fuerunt.
]

#section[2. The same letter in the Codex Calixtinus][The Codex Calixtinus is the great book about James that was made in the 12th century and is kept at Compostela. Its version of the letter is longer and more solemn (LF 179–182).]

// 5
#passage(name: "leo-cal")[
  #fol[LF 179] Noscat fraternitas vestra, dilectissimi rectores totius christianitatis, qualiter in Yspania integrum corpus beatissimi Iacobi apostoli territorio Gallaeciae translatum est. Post ascensionem Domini nostri ad caelos, adventumque Spiritus super discipulos, ab ipsa passione Christi in revolutione anni undecimi, tempore azimorum, beatissimus apostolus Iacobus, perlustratis Iudaeorum synagogis, Iherosolymis captus ab Abiatar pontifice, simul cum Iosia suo discipulo iussu Herodis capite plexus est.
][
  / rector _-oris, m._: ruler, leader; also: helmsman
  / christianitas _-atis, f._: Christendom
  / territorium _-ii, n._: territory
  / undecimus _-a, -um_: eleventh
][
  - rectores totius christianitatis: here the pope writes to the leaders of the whole Christian world.
  - in revolutione anni undecimi: “in the course of the eleventh year”. López Ferreiro remarks that Jesus was then commonly thought to have died in the year 33.
]

// 6
#passage()[
  Sublatum est autem corpus illius beatissimi Iacobi apostoli a discipulis suis nocte prae timore Iudaeorum; qui, angelo Domini comitante, pervenerunt in Iopem ad littus maris. Ibi vero #fol[LF 180] haesitantes ad invicem quid agere deberent, ecce nutu Dei affuit parata navis. Qui gaudentes intrant in eam, portantes alumpnum nostri Redemptoris, erectisque velis, simul cum prosperis ventis, cum magna tranquilitate navigantes super undas maris, collaudantes clementiam nostri Salvatoris, Hyriae pervenerunt ad portum. Ibi prae gaudio cecinerunt hunc Daviticum versum: «In mari viae tuae, et semitae tuae in aquis multis.»
][
  / ad invicem: with one another
  / redemptor _-oris, m._: redeemer
  / erigo _-ere, erexi, erectum_: raise
  / collaudo _-are_: praise together
  / clementia _-ae, f._: mercy
  / cano _-ere, cecini_: sing
  / Daviticus _-a, -um_: of David
  / versus _-us, m._: verse
  / semita _-ae, f._: path
][
  - alumpnum: medieval spelling of alumnum. Hyriae: Iriae.
  - In mari … multis: Psalm 76:20 in the numbering of the Latin Bible (77:19 in many modern ones).
]

// 7
#passage()[
  Egressi de navi, deducentes posuerunt beatissimum corpus in quoddam praediolum vocitatum Liberum Donum, distantem a praefata urbe octo milibus, ubi nunc veneratur. Quo in loco invenerunt vastissimum ydolum a paganis constructum; ibi vero circumspicientes invenerunt cryptam, in qua erant ferrea instrumenta, cum quibus artifices lapidum erant assueti agere domorum aedificia.
][
  / vastus _-a, -um_: huge
  / ydolum: idolum
  / circumspicio _-ere_: look around
  / artifex _-icis, m._: craftsman
  / assuetus _-a, -um_: accustomed
  / aedificium _-ii, n._: building
][
  - distantem: for distans, with praediolum.
  - octo milibus: eight miles. The Breviary has eighteen, and Alfonso III counts twelve from the landing place (passage #see("miles")).
]

// 8
#passage(name: "leo-tomb")[
  Gaudentes igitur ipsi clientuli praefatum idolum diruerunt atque minutatim in pulverem redegerunt. Deinde cavantes in altum posuerunt firmissimum fundamentum, ibique desuper fecerunt parvam arcuatam #fol[LF 181] domum, ubi construxerunt lapideo opere sepulchrum, ubi artificiali ingenio conditur corpus apostolicum. Superaedificatur ecclesia quantitate minima, quae altari ornata divo felicem devoto pandit aditum populo.
][
  / clientulus _-i, m._: follower
  / pulvis _-eris, m._: dust
  / redigo _-ere, -egi, -actum_: reduce
  / cavo _-are_: hollow out, dig
  / in altum: into the depth
  / fundamentum _-i, n._: foundation
  / desuper: above it
  / arcuatus _-a, -um_: vaulted
  / artificialis _-e_: skilful
  / ingenium _-ii, n._: talent, skill; also: trick
  / condo _-ere_: bury
  / superaedifico _-are_: build on top
  / quantitas _-atis, f._: size
  / divus _-a, -um_: holy
  / devotus _-a, -um_: devout
  / pando _-ere_: open
  / aditus _-us, m._: entrance
][
  - quae … populo: “which, adorned with a holy altar, opens a happy entrance to the devout people”. Note the rhyme divo – devoto – populo.
]

// 9
#passage()[
  Post humationem sanctissimi corporis laudes celebraverunt superno Regi, psallentes hos Daviticos versus: «Laetabitur iustus in Domino et sperabit in eo, et laudabuntur omnes recti corde.» Et iterum: «In memoria aeterna erit iustus; ab auditione mala non timebit.»
][
  / humatio _-onis, f._: burial
  / celebro _-are_: celebrate
  / supernus _-a, -um_: on high
  / psallo _-ere_: sing (psalms)
  / rectus _-a, -um_: straight; upright
  / auditio _-onis, f._: hearing; report
][
  - Psalm 63:11 and Psalm 111:7 (modern 64:10 and 112:6–7).
]

// 10
#passage(name: "leo-harvest")[
  Post aliquantum vero temporis, ab eiusdem Apostoli alumnis in fidei agnitione plebibus edoctis, brevi adolevit fecunda ac Deo multiplicata messis. Inito autem salubri consilio, duo clientuli remanserunt ibi ad custodiendum pretiosissimum talentum, beati scilicet Iacobi corpus venerandum, quorum unus dictus est Theodorus, alter vero Athanasius. Alii vero discipuli, Deo comite, ad praedicandum Yspanias ingressi sunt.
][
  / aliquantum _-i, n._: a certain amount
  / agnitio _-onis, f._: knowledge
  / plebs _-bis, f._: people
  / edoceo _-ere, -cui, -ctum_: teach thoroughly
  / brevi: in a short time
  / adolesco _-ere, -evi_: grow up
  / fecundus _-a, -um_: fruitful
  / multiplico _-are_: multiply
  / messis _-is, f._: harvest
  / ineo _-ire, -ii, -itum_: enter; consilium inire: make a plan
  / saluber _-bris, -bre_: healthy; sensible
  / talentum _-i, n._: talent; here: treasure
  / comes _-itis, m._: companion
  / ingredior _-gredi, -gressus_: enter
][
  - ab … alumnis … plebibus edoctis: ablative absolute, “when the peoples had been taught by the Apostle’s pupils to know the faith”.
]

// 11
#passage(name: "leo-guards")[
  Ut praemissimus, illi duo discipuli pedissequi, pro reverentia illius magistri, dum summo cum affectu praefatum sepulchrum pervigiles #box[inde#fol[LF 182]sinenter] pervigilarent, iusserunt se post obitum suum a christianis iuxta magistrum suum, unus ad dexteram illius et alius ad sinistram, sepeliri. Sicque definito termino vitae, naturae debitum persolventes, felici excessu spiritum exalarunt, caeloque animas gaudendo intulerunt.
][
  / praemitto _-ere, -misi_: send ahead; say before
  / pedissequus _-i, m._: attendant
  / reverentia _-ae, f._: respect
  / affectus _-us, m._: affection
  / pervigil _-ilis_: ever watchful
  / pervigilo _-are_: watch over
  / iuxta _+ acc._: next to; also: according to
  / obitus _-us, m._: death
  / definio _-ire_: end, fix
  / terminus _-i, m._: end
  / debitum _-i, n._: debt
  / persolvo _-ere, -solvi_: pay (in full)
  / excessus _-us, m._: departure
  / exalo _-are_: breathe out (exhalo)
  / infero _-ferre, -tuli_: bring into
][
  - exalarunt: for exalaverunt. naturae debitum persolvere, “pay nature’s debt”, means “die”.
]

// 12
#passage(name: "leo-end")[
  Quos praeceptor non deserens egregius caelo terraque secum collocari obtinuit divinitus, stolaque purpurea in aeterna curia cum eiusdem discipulis gaudet ornatus corona, miseris se deposcentibus invicto suffragio patrocinaturus, auxiliante Domino et Salvatore nostro Iesu Christo, cuius regnum et imperium cum Patre et Spiritu sancto perenniter manet in saecula saeculorum. Amen.
][
  / praeceptor _-oris, m._: teacher
  / desero _-ere, -ui_: abandon
  / egregius _-a, -um_: excellent
  / colloco _-are_: place
  / obtineo _-ere, -ui_: obtain, bring about
  / divinitus: from God, by God’s will
  / stola _-ae, f._: robe
  / curia _-ae, f._: court
  / deposco _-ere_: ask for, call upon
  / suffragium _-ii, n._: support, intercession
  / patrocinor _-ari + dat._: protect
  / auxilior _-ari_: help
  / perenniter: for ever
  / saeculum _-i, n._: age; in saecula saeculorum: for ever and ever
][
  - Order: praeceptor egregius, quos non deserens, … obtinuit: “The excellent teacher did not abandon them, and obtained from God that they were placed with him in heaven and on earth.”
  - cum eiusdem discipulis: for cum suis discipulis.
  - patrocinaturus: future participle of purpose, “to protect the wretched who call upon him”.
]

#section[3. The same letter in a manuscript of the Escorial][From a 12th-century collection of canon law (LF 179–182). The Latin is clumsy and the case endings are often wrong. They are left as they are, with an explanation where needed.]

// 13
#passage()[
  #fol[LF 179] In Christi nomini Leo episcopus vobis in Christo credentibus et cuncto populo catholico. Notescimus vobis de translatione beatissimi Iacobi Zebedaei, fratris Iohannis apostoli et evangelistae, qui decollatus est ab Herode rege in Hierosolima, ut liber Actus apostolorum docet.
][
  / cunctus _-a, -um_: all, whole
  / catholicus _-a, -um_: catholic
  / notesco _-ere_: here: make known
  / evangelista _-ae, m._: evangelist
  / decollo _-are_: behead
  / Actus _-uum, m._: Acts
][
  - nomini: for nomine.
  - Iacobi Zebedaei: James the son of Zebedee. His death is told in Acts 12:1–2.
]

// 14
#passage(name: "ulla")[
  Huius beatissimi sacra ossa a Domino vero ordinante ad Hispanias translata, videlicet contra mare Britanicum condita; et sic levatum est de Hierosolimis corpus eius navigio in rathem; et manu Domini gubernante sic #fol[LF 180] requievit inter Illa rathe et Sare, quod dicitur Bisria, in locum Iliae.
][
  / os _ossis, n._: bone
  / ordino _-are_: arrange, command
  / videlicet: that is to say
  / contra _+ acc._: here: facing
  / mare Britanicum: the sea towards Britain
  / levo _-are_: lift, take up
  / ratis, rathis _-is, f._: raft; ship
  / guberno _-are_: steer
  / requiesco _-ere, -evi_: rest, come to rest
][
  - vero: according to the editors no more than “and”. With translata and condita supply sunt.
  - inter Illa … et Sare: probably the rivers Ulla and Sar, which Alfonso III calls Volia and Sar (passage #see("miles")). What rathe is doing between them I cannot explain. Ilia must be Iria.
]

// 15
#passage(name: "arcis")[
  Inde vero levatum est corpus eius a suis discipulis, flendo et indulgentiam petendo; elongaverunt eum de loco Iliae duodecim miliarios, ubi corpus eius sanctum tumulatum est sub arcis marmoricis, occidentalis urbe, cuius celeberrima illarum gentium veneratione excolitur.
][
  / fleo _-ere_: weep
  / indulgentia _-ae, f._: mercy, pardon
  / elongo _-are_: take away to a distance
  / miliarius _-i, m._, miliarium _-ii, n._: mile
  / tumulo _-are_: bury
  / arca, archa _-ae, f._: chest, coffin
  / marmoricus, marmoreus _-a, -um_: of marble
  / occidentalis _-e_: western
  / celeber _-bris, -bre_: famous
  / veneratio _-onis, f._: reverence
  / excolo _-ere_: honour; cultivate
][
  - sub arcis marmoricis: “under marble chests”, or perhaps “arches” (arcubus), as in passage #see("arcubus"). Some lists of the apostles say that James lies at “Marmarica”. Several scholars quoted in the _Acta Sanctorum_ think that this name comes from a misread “marble chest”.
  - occidentalis urbe: perhaps “in a western city”. With cuius celeberrima a noun such as memoria seems to be missing (my guess).
]

// 16
#passage()[
  #fol[LF 181] Unde et eius discipuli Tessefor, Torquatus et Anastasius ibidem meruerunt requiem habere; et alii vero quatuor ascenderunt rathem et reversi sunt ad priorem Hierosolimam. Et dum essent pariter, flatum draconis destruxerunt per meritum beati Iacobi, et eius instrumenta disruperunt in montem qui ab initio vocatus fuerat Illicinus, et ex tunc vocabimus eum Montem Sacrum.
][
  / ibidem: in the same place
  / mereo _-ere, -ui_: deserve; here: be granted
  / requies _-ietis, f., acc._ requiem: rest
  / prior _-ius_: former
  / pariter: together
  / flatus _-us, m._: breath
  / draco _-onis, m._: dragon
  / meritum _-i, n._: merit
  / disrumpo _-ere, -rupi_: break to pieces
  / ex tunc: from then on
][
  - Tessefor: the Spanish editors read Theodor, the Theodore of the other versions. Anastasius is Athanasius.
  - vocabimus: for vocavimus. _b_ and _v_ sounded alike in Spain.
  - The dragon and the mountain come back in passages #see("dragon") to #see("illicinus").
]

// 17
#passage()[
  #fol[LF 182] Vos vero, fratres et in Christo fide habentes, pro nobis preces offerte Domino; quia quod superius diximus, verum est.
][
  / preces _-um, f._: prayers
  / offero _-ferre, obtuli, oblatum_: offer; hand over
  / superius: above
][
  - fide: for fidem.
]

#section[4. The transfer in the _Historia Compostellana_][The history of the see of Compostela, put together by several authors before the middle of the 12th century. Cuperus copied this passage in the Royal Library in Madrid in 1721 and found it “much simpler and more likely” than the other accounts: there is no Lupa, no king and no dragon (AS 13).]

// 18
#passage()[
  #fol[AS 13] Sicut igitur ex veritate evangelica didicimus, Dominus ac Redemptor noster, quadragesima resurrectionis suae die in caelum ascensurus, discipulis suis Evangelium per universum orbem terrarum praedicare et gentes ad veram fidem conversas in nomine sanctae et individuae Trinitatis baptizare praecepit, dicens: «Ite in universum mundum, praedicate Evangelium omni creaturae», etc.
][
  / evangelicus _-a, -um_: of the Gospel
  / quadragesimus _-a, -um_: fortieth
  / resurrectio _-onis, f._: resurrection
  / orbis terrarum _-is, m._: the world
  / gentes _-ium, f._: the peoples, the gentiles
  / converto _-ere, -verti, -versum_: turn; convert
  / individuus _-a, -um_: undivided
  / baptizo _-are_: baptise
  / praecipio _-ere, -cepi, -ceptum_: command
  / creatura _-ae, f._: creature
][
  - discipulis … praecepit: with an infinitive (praedicare, baptizare) instead of ut.
  - Mark 16:15; compare Matthew 28:19. The forty days are in Acts 1:3.
]

// 19
#passage()[
  Aliis itaque apostolis ex praecepto Domini ad diversas provincias et ad diversas civitates evangelicae praedicationis studio commigrantibus, beatus Iacobus, sancti Ioannis apostoli et evangelistae frater, Hierosolymis remansit, verbum Dei praedicaturus, ibique ab Herode ob Christi confessionem et catholicae fidei assertionem decollatus, primus omnium apostolorum subiit martyrium. Unde beatus Lucas evangelista in Actibus apostolorum ait: «Misit Herodes rex manus, ut affligeret quosdam de Ecclesia; occidit autem Iacobum, fratrem Ioannis, gladio.»
][
  / praeceptum _-i, n._: command
  / civitas _-atis, f._: city
  / commigro _-are_: move away
  / ob _+ acc._: because of
  / confessio _-onis, f._: confession
  / assertio _-onis, f._: declaration, defence
  / subeo _-ire, -ii_: undergo; go onto
  / martyrium _-ii, n._: martyrdom
  / affligo _-ere_: strike, harm
][
  - Hierosolymis: “in Jerusalem”. James stays there: this text has no preaching in Spain. In one of the two Madrid copies a later hand has added that he preached in Spain too.
  - Misit … gladio: Acts 12:1–2. manus mittere: “lay hands on”.
]

// 20
#passage()[
  Cuius quidem beatissimi Apostoli corpus venerandum Iudaei, malevolentia et invidia ducti, nec sepelire voluerunt, nec a Christianis, qui tunc temporis Hierosolymis conversabantur, sepeliri permiserunt; sed, sicut Leo Papa in epistola, quam de eius passione et ipsius corporis in Hispaniam translatione ad Hispanos destinavit, affirmat, integrum corpus cum capite extra civitatem proiicientes, canibus, avibus atque feris devorandum consumendumque exposuerunt.
][
  / malevolentia _-ae, f._: ill will
  / invidia _-ae, f._: envy
  / conversor _-ari_: live, stay
  / permitto _-ere, -misi_: allow
  / papa _-ae, m._: pope
  / destino _-are_: send
  / affirmo _-are_: declare
  / proiicio _-ere_: throw (out)
  / canis _-is, m._: dog
  / avis _-is, f._: bird
  / fera _-ae, f._: wild beast
  / devoro _-are_: devour
  / consumo _-ere, -sumpsi, -sumptum_: consume
  / expono _-ere, -posui_: put out, leave
][
  - None of the versions of Leo’s letter in this booklet says that the body was thrown to the dogs.
]

// 21
#passage()[
  Sed illius discipuli, ab illo vivente praemoniti quatenus corpus suum in Hispaniam regionem transferrent tumulandum, totum corpus cum capite, teste Leone Papa, nocturno tempore accipientes, littus ad usque maris citato calle pervenerunt. Cumque ibi de navigio, quo in Hispaniam transmearent, soliciti essent, navim sibi divinitus apparatam in littore maris invenerunt; quam, Deo gratias unanimiter referentes, sacratissimo corpore imposito, ovanter conscenderunt,
][
  / praemoneo _-ere, -ui, -itum_: instruct beforehand
  / testis _-is, m._: witness
  / nocturnus _-a, -um_: of the night
  / citatus _-a, -um_: quick
  / callis _-is, m. or f._: path
  / transmeo _-are_: cross
  / solicitus _-a, -um_: worried (sollicitus)
  / apparo _-are_: prepare
  / gratias refero _-ferre, -tuli_: give thanks
  / unanimiter: with one mind
  / sacratus _-a, -um_: sacred
  / impono _-ere, -posui, -positum_: put on, load
  / ovanter: rejoicing
  / conscendo _-ere, -i_: go aboard
][
  - teste Leone Papa: ablative absolute without a participle, “Pope Leo being the witness”.
  - littus ad usque maris: for usque ad littus maris, “as far as the seashore”.
]

// 22
#passage(name: "arcubus")[
  et Scylla cum Charybdi atque periculosis syrtibus, manu Domini gubernante, devitatis, primum ad Iriensem portum felici navigio pervenerunt. Deinde venerabile corpus ad locum qui tunc Liberum Donum vocabatur, nunc autem Compostella dicitur, deferentes, ipsum corpus sub marmoreis arcubus ecclesiastico more ibidem sepelierunt.
][
  / periculosus _-a, -um_: dangerous
  / syrtis _-is, f._: sandbank
  / devito _-are_: avoid
  / venerabilis _-e_: venerable
  / defero _-ferre, -tuli_: carry (down)
  / arcus _-us, m._: arch, vault
  / ecclesiasticus _-a, -um_: of the church
  / mos _moris, m._: custom; character
][
  - Scylla and Charybdis are the monster and the whirlpool of the _Odyssey_, placed in the strait of Messina. The Syrtes are the feared sandbanks off Libya. Together they stand for the dangers of the sea.
]

#section[5. An account from Marchiennes][Cuperus found this story in a copy of an old manuscript from the abbey of Marchiennes, in northern France, and printed it instead of the longer account by a monk of Fleury. Here James has preached in Spain, and we meet Lupa (AS 12–13).]

// 23
#passage()[
  #fol[AS 12] Iacobus, frater Ioannis Evangelistae, traditur in Hispania praedicasse, de qua cum reverteretur circa diem Paschalem Hierusalem visitare ecclesiam, invenit eam a duobus magis, Hermogene et Phileto, graviter infestari; quorum fallaciam signis et praedicationibus detexit, et gregem Domini a lupis invasum ad verum Pastorem reduxit; insuper et ipsos magos, magistros erroris, cum multis aliis ad veram fidem convertit, et nobiles doctores Ecclesiae fecit.
][
  / trado _-ere, -didi_: hand over; hand down, tell
  / revertor _-verti, -versus_: return
  / Paschalis _-e_: of Passover, of Easter
  / visito _-are_: visit
  / magus _-i, m._: magician
  / graviter: heavily
  / infesto _-are_: attack, trouble
  / fallacia _-ae, f._: deceit
  / signum _-i, n._: sign; miracle
  / detego _-ere, -texi_: uncover
  / grex _gregis, m._: flock
  / lupus _-i, m._: wolf
  / invado _-ere, -vasi, -vasum_: attack
  / pastor _-oris, m._: shepherd
  / insuper: on top of that
  / error _-oris, m._: error; straying
  / doctor _-oris, m._: teacher
][
  - visitare: infinitive of purpose, “to visit the church”.
  - The story of Hermogenes and Philetus is told at length in the Latin Passion of James.
]

// 24
#passage(name: "josias")[
  Unde Iudaei, zelo accensi, seditionem concitant, Iacobum furibundi rapiunt, ad praetorium Herodis filii Aristobuli ducunt, dataque ab Herode sententia damnationis, ad locum, quo decollandus erat, protrahunt; qui in itinere paralyticum sanavit, et scribam, eum cum fune ad martyrium trahentem, convertit; is enim, qui obtulerat eum ad martyrium, Iacobum scilicet, motus poenitentia etiam ipse confessus est se esse Christianum.
][
  / zelus _-i, m._: jealousy; zeal
  / accendo _-ere, -i, accensum_: set on fire
  / seditio _-onis, f._: riot
  / concito _-are_: stir up
  / furibundus _-a, -um_: furious
  / rapio _-ere_: seize, carry off
  / praetorium _-ii, n._: official residence
  / sententia _-ae, f._: sentence; thought
  / damnatio _-onis, f._: condemnation
  / protraho _-ere_: drag away
  / paralyticus _-i, m._: paralysed man
  / sano _-are_: heal
  / scriba _-ae, m._: scribe
  / funis _-is, m._: rope
  / poenitentia _-ae, f._: repentance
  / confiteor _-eri, confessus_: confess
][
  - qui in itinere … sanavit: qui is James.
  - The scribe is called Josias in other versions (passage 1).
]

// 25
#passage(name: "pax")[
  Quamobrem, missa relatione ad Herodem, ducti sunt ambo ad supplicium; et cum ducerentur in via, rogavit Iacobum dare sibi remissionem. At ille parumper deliberans: «Pax tibi», inquit, et osculatus est eum. Deinde rogavit sibi afferri aquam, et baptizavit eum, et ita simul cum eo capite plexus est;
][
  / quamobrem: for that reason
  / relatio _-onis, f._: report
  / ambo _-ae, -o_: both
  / supplicium _-ii, n._: execution
  / remissio _-onis, f._: forgiveness
  / parumper: for a moment
  / delibero _-are_: think over
  / osculor _-ari_: kiss
  / affero _-ferre_: bring
][
  - rogavit Iacobum dare: the scribe is the subject; classical Latin has ut daret. In rogavit sibi afferri the subject is James.
  - The story is very old. Eusebius (_Church History_ 2.9) has it from Clement of Alexandria, but without the baptism.
]

// 26
#passage()[
  cuius corpus ab Hermogene et Phileto aliisque discipulis suis rapitur, navi imponitur, ut aliquo loco abscondatur, donec largiente Domino condigne sepeliatur. In navim ingressi obdormierunt, et in crastinum evigilantes invenerunt se in Hispania, ubi primum praedicaverat. Corpus itaque efferentes super lapidem ponunt, quod mox in eumdem lapidem mergi conspiciunt, velut liquidum elementum.
][
  / abscondo _-ere_: hide
  / donec: until
  / largior _-iri_: grant
  / condigne: worthily
  / obdormio _-ire, -ii_: fall asleep
  / in crastinum: the next day
  / evigilo _-are_: wake up
  / effero _-ferre_: carry out
  / mergo _-ere_: sink, plunge
  / conspicio _-ere, -spexi_: see
  / velut: as, as if
  / liquidus _-a, -um_: liquid
  / elementum _-i, n._: element
][
  - cuius: of James.
  - velut liquidum elementum: the body sinks into the stone “as into a liquid”. The stone becomes its coffin.
]

// 27
#passage(name: "lupa")[
  Erat eo tempore in illis partibus praepotens femina, et nomine et actione Lupa, totius provinciae primatum tenens. Quibusdam igitur cum corpore relictis, alii ad hanc dominam pergunt, rogantes ut sibi locus sepulturae #fol[AS 13] traderetur, ut, cuius vivi doctrinam suscipere recusaverat, saltem mortui corpus, sibi a Deo missum, reciperet. Tunc illa comprehensos homines misit crudelissimo regi puniendos.
][
  / partes _-ium, f._: parts; region
  / praepotens _-entis_: very powerful
  / actio _-onis, f._: doing, behaviour
  / primatus _-us, m._: first place
  / pergo _-ere_: go on
  / suscipio _-ere_: take up, accept
  / recuso _-are_: refuse
  / saltem: at least
  / recipio _-ere_: receive
  / comprehendo _-ere, -i, -hensum_: seize
  / crudelis _-e_: cruel
  / punio _-ire_: punish
][
  - et nomine et actione Lupa: a “she-wolf” in name and behaviour.
  - cuius vivi … mortui corpus: “so that she might receive at least the body of him when dead, whose teaching she had refused when he was alive”.
]

// 28
#passage()[
  Rex vero iussit eos in ima carceris recipi, donec cogitaret qua morte interficerentur. Post haec, rege ad convivium discumbente, ab angelo de carcere producuntur, et populo inspectante civitatem egrediuntur. Sublata autem mensa, rex ad carcerem ministros misit, et inclusos produci iussit; ministri vero carcerem aperientes neminem invenerunt.
][
  / imus _-a, -um_: lowest; ima _-orum, n._: the depths
  / carcer _-eris, m._: prison
  / convivium _-ii, n._: banquet
  / discumbo _-ere_: recline at table
  / produco _-ere_: lead out
  / inspecto _-are_: look on
  / minister _-tri, m._: servant
  / includo _-ere, -clusi, -clusum_: shut in
  / aperio _-ire, -ui, apertum_: open; explain
][
  - sublata mensa: “when the table had been cleared”.
  - The angel and the prison recall Acts 5:19 and 12:7–10.
]

// 29
#passage()[
  Cumque iussu regis ubique perquirerentur, et aliqui dicerent se peregrinos vidisse per civitatem transire, mittuntur velociter qui eos insequantur; sed rupto ponte, quem transibant, gurgiti immerguntur. Unde rex et sui pavore perterriti viros cum honore revocant, fidem Christi et baptisma suscipiunt.
][
  / perquiro _-ere_: search for
  / peregrinus _-i, m._: stranger; pilgrim
  / velociter: quickly
  / insequor _-sequi_: pursue
  / rumpo _-ere, rupi, ruptum_: break, burst
  / gurges _-itis, m._: whirlpool; deep water
  / immergo _-ere_: plunge into
  / pavor _-oris, m._: fear
  / perterreo _-ere, -ui, -itum_: frighten thoroughly
  / baptisma _-atis, n._: baptism
][
  - mittuntur … qui insequantur: “men are sent to pursue them”. It is the pursuers who drown.
  - sui: “his people”.
]

// 30
#passage()[
  Deinde ad Lupam reversi petunt sibi dari locum sepulturae; illa vero dolens eos non solum evasisse saevitiam regis, sed et ipsum regem cum omnibus suis Christo adquisisse, tentat eos aliquo ingenio perdere. Habebat illa tunc ingentes boves silvestres nimis feroces atque indomitos; praecepit itaque ut hos boves sub iugo mitterent, et corpus Magistri plaustro impositum veherent, cogitans quod a bobus discerperentur.
][
  / doleo _-ere, -ui_: be sorry, be upset
  / evado _-ere, -vasi_: escape
  / saevitia _-ae, f._: cruelty
  / adquiro _-ere, -quisivi_: win
  / tento _-are_: try
  / perdo _-ere, -didi, -ditum_: destroy
  / bos _bovis, m., abl. plur._ bobus _or_ bubus: ox
  / silvester _-tris, -tre_: wild
  / nimis: here: very
  / indomitus _-a, -um_: untamed
  / iugum _-i, n._: yoke
  / plaustrum _-i, n._: wagon
  / veho _-ere_: carry
  / discerpo _-ere_: tear to pieces
][
  - cogitans quod … discerperentur: “thinking that they would be torn to pieces”.
]

// 31
#passage()[
  Ipsi autem, facto signo crucis, boves ut agnos iungunt, corpus Magistri plaustro imponunt; boves autem indomiti corpus Apostoli recto itinere duxerunt in palatium Lupae longe inde positum; quod illa videns, Christo credidit, palatium suum in ecclesiam consecrari fecit, in qua sanctum Apostolum sepelivit, cui etiam multas possessiones et alia ornamenta contulit.
][
  / crux _crucis, f._: cross
  / agnus _-i, m._: lamb
  / iungo _-ere_: join; yoke
  / palatium _-ii, n._: palace
  / consecro _-are_: consecrate
  / possessio _-onis, f._: property
  / ornamentum _-i, n._: ornament, treasure
  / confero _-ferre, -tuli_: bestow
][
  - longe inde positum: “which lay a long way from there”.
]

// 32
#passage()[
  Ibi miracula multa facta sunt, et multi ad fidem conversi. Passus vero est idem Apostolus sub Herode Agrippa tempore Paschali; sed eius memoria solennizatur VIII Kalendas Augusti, quando translatus est et sepultus, caelestibus signis glorificatus.
][
  / patior _pati, passus_: suffer
  / solennizo _-are_: celebrate
  / Kalendae _-arum, f._: the first day of the month
  / caelestis _-e_: heavenly
  / glorifico _-are_: glorify
][
  - VIII Kalendas Augusti: the eighth day before 1 August, counting both ends: 25 July. The Codex Calixtinus puts the transfer on 30 December (passage #see("cal-title")).
]

#section[6. The feast of James, by Johannes Beleth][Beleth was a theologian in Paris in the 12th century. This is chapter 140 of his handbook on the church year, the _Rationale divinorum officiorum_. He tells the same story in more detail and in better Latin. Lupa is now a queen (LF 204–205).]

// 33
#passage()[
  #fol[LF 204] _De festo sancti Iacobi._ Festum hoc Iacobi est Maioris, fratris Ioannis Evangelistae, et filii Zebedaei. Huius corpus quiescit in Compostella, quae Hispaniae pars est. Missus enim fuit ut Hispanis verbum Dei concionaretur. Sed propter malitiam et duritiam principum extra unum ad fidem Christi neminem convertere potuit. Quod cum videret vir sanctus, Hierosolymam rediit, ut conspiceret an illi quos isthic reliquerat etiamnum satis essent in Christi fide confirmati,
][
  / festum _-i, n._: feast
  / Maior _-oris_: “the Greater”, to tell him from the other James
  / quiesco _-ere, -evi_: rest
  / concionor _-ari_: preach
  / malitia _-ae, f._: wickedness
  / duritia _-ae, f._: hardness
  / princeps _-ipis, m._: ruler
  / extra _+ acc._: outside; except
  / isthic: there
  / etiamnum: even now
  / confirmo _-are_: strengthen; confirm
][
  - In the legend of Our Lady of the Pillar, James makes one convert at Oviedo and eight at Saragossa.
]

// 34
#passage()[
  et invenit multos in ea errantes, imo qui iam fere omnino eam deseruerant propter Hermogenem et Philetum, qui magicis artibus quasi miracula faciebant, quibus homines misere decipiebant. Verum hos magos aggrediens Apostolus ad fidem convertit, populumque ad cultum Dei reduxit.
][
  / erro _-are_: go astray
  / imo: or rather, indeed (immo)
  / omnino: entirely
  / magicus _-a, -um_: magic
  / decipio _-ere_: deceive
  / verum: but
  / aggredior _-gredi_: go up to; tackle
  / cultus _-us, m._: worship
][
  - in ea: in fide.
]

// 35
#passage()[
  Deinde vero quum ad Herodem duceretur, in via paralyticum quemdam sanavit, et qui ipsum ducebat ad fidem convertit ac baptizavit. Tandem ab ipso Herode fuit obtruncatus. Tum magi illi, qui iam eius facti erant discipuli, cum aliis tribus eiusdem discipulis cum corpore in navim ascenderunt, et sese sine rectore mari commiserunt, ut ei divina providentia sepulturae locum tribueret. Tandem navis illa Hispaniae applicuit ad regnum Lupae.
][
  / quum: cum
  / obtrunco _-are_: cut down, behead
  / committo _-ere, -misi_: entrust
  / providentia _-ae, f._: providence
  / tribuo _-ere_: give
][
  - et qui ipsum ducebat: “and the man who was leading him”.
]

// 36
#passage()[
  Erat autem tum temporis regina quaedam in Hispania isthoc nomine, cuius vita et mores nomini plane conveniebant. Ad hanc ergo reginam discipuli aliqui exierunt, et illi dixerunt hoc pacto: «Dominus Iesus Christus misit ad vos corpus sui discipuli, ut quod recusastis vivum, saltem mortuum recipiatis.» Ac narravit illi totum illud miraculum, quo pacto illuc appulissent.
][
  / isthoc nomine: isto nomine
  / plane: clearly, entirely
  / convenio _-ire + dat._: fit
  / pactum _-i, n._: agreement; way; quo pacto: how
  / illuc: to that place
  / appello _-ere, -puli, -pulsum_: bring to land; land
][
  - recusastis: for recusavistis.
  - narravit: singular, although several disciples are speaking.
]

// 37
#passage()[
  Quod cum audisset Lupa, misit eos ad crudelissimum quendam virum, qui eos in carcerem detrusit. Sed cum hic pranderet, Angelus Domini eos e carcere eduxit, qui civitatem exeuntes velut peregrini, populo vidente ac nemine impediente, ad suos redierunt socios. Absoluto prandio, tyrannus ille ad se captivos adduci iussit.
][
  / detrudo _-ere, -trusi_: push down, throw into
  / prandeo _-ere_: have a meal
  / educo _-ere, -duxi_: lead out
  / impedio _-ire_: hinder
  / absolvo _-ere, -i, -solutum_: finish
  / prandium _-ii, n._: (midday) meal
  / captivus _-i, m._: prisoner
][

]

// 38
#passage()[
  #fol[LF 205] Sed cum venissent ad carcerem qui illuc missi erant, invenerunt carcerem apertum, nec in eo captivos; quod domino suo retulerunt, qui ira percitus extemplo famulis praecepit ut eos insequerentur. Verum quum hi a civibus passim duos tales viros sibi visos fuisse, et pontem civitatis transiisse intellexissent, et ad eos impetu quodam cucurrissent, pons fractus est, et in aqua submersi sunt.
][
  / refero _-ferre, rettuli_: bring back; report
  / percitus _-a, -um_: excited, hurried
  / extemplo: at once
  / famulus _-i, m._: servant
  / passim: on all sides
  / impetus _-us, m._: rush, attack
  / frango _-ere, fregi, fractum_: break
  / submergo _-ere, -mersi, -mersum_: sink, drown
][
  - Order: quum hi a civibus intellexissent duos tales viros sibi visos fuisse: “when they had learned from the citizens that they had seen two such men”. sibi is a dative of agent.
]

// 39
#passage()[
  Quod quidem simul atque audivisset princeps, et sibi et suis timens, motus poenitentia, alium misit, qui sanctos illos viros rogaret ut ad se securi redirent, promittens quodcumque eis placeret se facturum. Illi autem redierunt, et populum civitatis ad fidem Christi converterunt. Quod factum Lupa regina summopere doluit, et redeuntibus ad se discipulis non ausa aperte eis nocere, fraudem verbis dissimulans ait:
][
  / simul atque: as soon as
  / securus _-a, -um_: safe, without fear
  / summopere: very much
  / audeo _-ere, ausus_: dare
  / aperte: openly
  / noceo _-ere + dat._: harm
  / fraus _fraudis, f._: deceit
  / dissimulo _-are_: hide
][
  - timens _+ dat._: “fearing for himself and his people”.
]

// 40
#passage()[
  «Accipite boves quos habeo, et plaustro eos iungite, et quo placuerit corpus Domini vestri abducite.» Dicebat autem istud animo plane malevolo. Noverat enim boves esse indomitos, ac fieri non posse ut vel iungerentur, vel currui applicarentur; aut certe, si posset, ut currerent nunc horsum, nunc illorsum, atque eos ita dissiparent et occiderent, ac corpus ipsum caderet. Sed nulla est sapientia adversus Dominum.
][
  / quo: to where
  / abduco _-ere_: take away
  / malevolus _-a, -um_: spiteful
  / fieri potest ut: it is possible that
  / currus _-us, m._: wagon, chariot
  / horsum … illorsum: this way … that way
  / dissipo _-are_: scatter
  / occido _-ere, -i, -cisum_: kill
  / sapientia _-ae, f._: wisdom
  / adversus _+ acc._: against
][
  - nulla … Dominum: Proverbs 21:30.
]

// 41
#passage()[
  Discipuli enim posteaquam crucis signum fecerunt, statim boves mansueti velut agni facti sunt, nec hominis contrectationem veriti. Hi ergo Apostoli corpus in grandi saxo posuerunt, quod ita se corpori aptum reddidit, quasi humana opera ad id fuisset confectum, sepulchrumque corpori praebuit.
][
  / posteaquam: after
  / mansuetus _-a, -um_: tame
  / contrectatio _-onis, f._: touch, handling
  / vereor _-eri, veritus_: fear
  / saxum _-i, n._: rock
  / aptus _-a, -um_: fitting
  / opera _-ae, f._: work, effort
  / conficio _-ere, -feci, -fectum_: make
  / praebeo _-ere, -ui_: provide
][
  - quod ita … confectum: the stone takes the shape of the body, as in passage 26.
]

// 42
#passage()[
  Quod cum ita simul cum corpore currui imposuissent, boves sine aliquo rectore recta ad palatium Lupae currum advexerunt, nec quieverunt donec ad ipsius palatii medium pervenerunt. Qua re stupefacta regina, et tanto miraculo exterrita, ad fidem conversa est, et ex suo palatio sancto dedicavit ecclesiam, omniaque ornamenta quae possidebat isthic ad cultum ecclesiae consecravit, ac felicissima tandem morte obiit.
][
  / recta: straight (adverb)
  / adveho _-ere, -vexi_: bring to
  / stupefactus _-a, -um_: stunned
  / exterreo _-ere, -ui, -itum_: frighten
  / dedico _-are_: dedicate
  / possideo _-ere_: own
][
  - sancto: “to the saint”.
]

// 43
#passage()[
  Colitur autem festum beati Iacobi octavo calendas Augusti, non quod tunc obierit (passus enim est circa Pascha, ut liquido in huius diei Epistola constat: «Misit Herodes rex», etc.), sed quod hoc die ei sit dedicata ecclesia in Compostella. Nec vero habet ieiunium institutionis festum hoc, ea ratione qua supra ostensum.
][
  / colo _-ere_: honour; celebrate
  / Pascha _-ae, f. or -atis, n._: Passover, Easter
  / liquido: clearly
  / constat: it is certain, it is clear
  / ieiunium _-ii, n._: fast
  / institutio _-onis, f._: regulation
  / ratio _-onis, f._: reason
  / ostendo _-ere, -i, -tensum_: show
][
  - Epistola: the reading of the day, Acts 12:1 and the following verses.
  - ieiunium institutionis: probably a prescribed fast on the day before. The reason was given in an earlier chapter of Beleth’s book.
]

#section[7. The Transfer in the Codex Calixtinus][Book III, chapter 1 of the Codex Calixtinus: the full story, with Luparia, the king, the bridge, the dragon and the bulls. The Latin is ornate, full of rare and poetic words, and the sentences often rhyme (_peracto … caelo … imo_). Take the main verbs first. An unknown reader has compared the scanned copy of the book with a manuscript and has written in corrections. Nine of these have been taken over here (LF 186–190).]

// 44
#passage(name: "cal-title")[
  #fol[LF 186] _Translatio sancti Iacobi apostoli, fratris sancti Iohannis apostoli et evangelistae, quae III Kalendas Ianuarii celebratur; qualiter ab Iherosolimis translatus in Gallaeciam._
][
  / III Kalendas Ianuarii: 30 December
][
  - With translatus supply est.
]

// 45
#passage()[
  Post Salvatoris nostri passionem, eiusdemque gloriosissimum resurrectionis tropheum, mirabilemque ascensionem, qua paternum usque scandit ad solium, necnon et Paracliti pneumatis flammivomam super apostolos effusionem, sapientiae radio irradiati ac caelesti gratia illustrati, passim gentibus nationibusque, quos idem elegerat, Christi nomen sua praedicatione patefecerunt discipuli.
][
  / tropheum _-i, n._: victory (tropaeum)
  / scando _-ere_: climb
  / solium _-ii, n._: throne
  / necnon et: and also
  / Paraclitus _-i, m._: the Comforter, the Holy Spirit
  / pneuma _-atis, n._: spirit (Greek)
  / flammivomus _-a, -um_: spewing flames
  / effusio _-onis, f._: pouring out
  / radius _-ii, m._: ray
  / irradio _-are_: shine upon
  / illustro _-are_: light up
  / natio _-onis, f._: nation
  / eligo _-ere, -legi_: choose
  / patefacio _-ere, -feci_: open; make known
][
  - The core comes at the end: discipuli, quos idem elegerat, … Christi nomen … patefecerunt.
  - flammivomam … effusionem: Pentecost, Acts 2:1–4.
]

// 46
#passage()[
  Quorum praecluenti numero mirae virtutis sanctus extitit Iacobus, vita beatus, virtute mirificus, ingenio clarus, sermone luculentus, cuius uterinus Iohannes habetur evangelista et apostolus. Huic nempe gratia fuit tanta concessa divinitus, ut etiam idem inaestimabilis gloriae Dominus incomparabili claritate coram eius visibus super montem Thabor transfigurari non sit dedignatus, adstantibus cum #fol[LF 187] eo Petro et Iohanne veridicis testibus.
][
  / praecluens _-entis_: glorious
  / mirus _-a, -um_: wonderful
  / existo, exto _-ere, extiti_: be
  / mirificus _-a, -um_: marvellous
  / luculentus _-a, -um_: brilliant
  / uterinus _-i, m._: brother by the same mother
  / nempe: certainly
  / concedo _-ere, -cessi, -cessum_: grant
  / inaestimabilis _-e_: beyond price
  / claritas _-atis, f._: brightness
  / coram _+ abl._: before, in the presence of
  / visus _-us, m._: sight; _plur._ eyes
  / transfiguro _-are_: transform
  / dedignor _-ari_: disdain
  / adsto _-are_: stand by
  / veridicus _-a, -um_: truthful
][
  - Quorum … numero: “among their glorious number”.
  - For the mountain see Matthew 17:1–2. The Gospel does not name it.
]

// 47
#passage()[
  Hic vero, aliis diversa cosmi climata adeuntibus, nutu Dei Hesperiae horis appulsus, hominibus ibi degentibus patriamque incolentibus verbum Dei praedicando disserit intrepidus. Ubi dum parva seges, quae tunc excoli vellet, inter spinas fructifica inveniretur, paululum commoratus, fertur septem clientulos praeelegisse, Christo subnixus, quorum nomina haec sunt: Torquatus, Secundus, Endalecius, Tissephons, Eufrasius, Cecilius, Ysicius;
][
  / cosmus _-i, m._: world (Greek)
  / clima _-atis, n._: region
  / adeo _-ire, -ii_: go to
  / Hesperia _-ae, f._: the West, Spain
  / ora _(here_ hora_) -ae, f._: coast
  / dego _-ere_: live
  / incolo _-ere_: inhabit
  / dissero _-ere_: discuss, explain
  / intrepidus _-a, -um_: fearless
  / seges _-etis, f._: field of grain
  / spina _-ae, f._: thorn
  / fructificus _-a, -um_: fruitful
  / paululum: for a little while
  / commoror _-ari_: stay
  / praeeligo _-ere, -legi_: choose beforehand
  / subnixus _-a, -um + abl._: relying on
][
  - parva … inveniretur: Spain as a small field of good grain among the thorns, as in the parable of the sower (Matthew 13).
  - In other texts the apostles in Rome send these seven men to Spain as its first bishops.
]

// 48
#passage()[
  quorum collegio lolium evellendo extirparet radicitus, verbique semina telluri diu sterili permanenti committeret propensius. Cumque diei immineret supremus, Iherosolimam tendit festinus, a cuius contubernali solacio praedictorum vernularum nullus extat subtractus.
][
  / collegium _-ii, n._: company
  / lolium _-ii, n._: darnel, weeds
  / evello _-ere_: pull out
  / extirpo _-are_: root out
  / radicitus: by the roots
  / semen _-inis, n._: seed
  / sterilis _-e_: barren
  / permaneo _-ere_: remain
  / propense, _compar._ propensius: willingly
  / immineo _-ere_: be near
  / supremus, suppremus _-a, -um_: last
  / tendo _-ere_: stretch; go towards; lay (a trap)
  / festinus _-a, -um_: hurrying
  / contubernalis _-e_: of a companion
  / solacium _-ii, n._: comfort
  / vernula _-ae, m._: servant
  / subtraho _-ere, -traxi, -tractum_: withdraw
][
  - quorum … extirparet: purpose, “with whose company he would root out the weeds” (Matthew 13:24–30).
  - Cumque diei … supremus: “when his last day was near”. The grammar is not clear; one expects dies.
  - a cuius: from James’s. None of the seven left his company.
]

// 49
#passage()[
  Quam saducea ac pharisaica dum stipat manus improba, antiqua serpentis illecta versutia, innumera opponit de Christo problemata. Verum, sancti Spiritus debriatus gratia, eius eloquentia a nemine est superata; unde eorum fremens ira furit in eum acrius incitata.
][
  / saduceus, pharisaicus _-a, -um_: of the Sadducees, of the Pharisees
  / stipo _-are_: crowd round
  / manus _-us, f._: here: band
  / improbus _-a, -um_: wicked
  / serpens _-entis, m._: snake
  / illicio _-ere, -lexi, -lectum_: lure
  / versutia _-ae, f._: cunning
  / innumerus _-a, -um_: countless
  / oppono _-ere_: put before, object
  / problema _-atis, n._: problem, question
  / debriatus _-a, -um_: drunk
  / supero _-are_: overcome
  / fremo _-ere_: growl
  / furo _-ere_: rage
  / acriter, _compar._ acrius: fiercely
  / incito _-are_: spur on
][
  - Quam: grammatically Jerusalem. One expects quem, James.
  - debriatus hangs loose: “he was drunk with the grace of the Holy Spirit, and his eloquence was overcome by no one”. Compare Acts 2:13 and 6:10.
]

// 50
#passage()[
  Quae in tantum stimulante invidiae zelo succenditur atque baccatur, uti importunitate saeva violentorum impetu caperetur, Herodisque praesentiae necem percepturus traderetur. Qui capitali ac digladiabili sententia plexus, rosei quoque cruoris sui unda perfusus, triumphali martirio coronatus, ad caelum evolat inmarcessibili laurea laureatus.
][
  / in tantum: so much
  / stimulo _-are_: goad
  / succendo _-ere_: set on fire
  / baccor _-ari_: rave (bacchor)
  / uti: ut
  / importunitas _-atis, f._: ruthlessness
  / saevus _-a, -um_: savage
  / violentus _-a, -um_: violent
  / praesentia _-ae, f._: presence
  / nex _necis, f._: violent death
  / percipio _-ere, -cepi, -ceptum_: receive
  / capitalis _-e_: of death
  / digladiabilis _-e_: by the sword
  / roseus _-a, -um_: rose-red
  / cruor _-oris, m._: blood
  / perfundo _-ere, -fudi, -fusum_: drench
  / triumphalis _-e_: triumphal
  / evolo _-are_: fly up; rush out
  / inmarcessibilis _-e_: unfading
  / laurea _-ae, f._: laurel wreath
][
  - Quae: eorum ira. The subject of caperetur and traderetur is James.
  - inmarcessibili laurea: compare 1 Peter 5:4, “the unfading crown of glory”.
]

// 51
#passage()[
  Exanime vero corpus magistri sui discipuli furtim arripientes, summo cum labore et percita festinatione ad littora deveunt, navim sibi paratam inveniunt, quam ascendentes alto pelago committunt, atque die septima ad portum Hiriae, qui est in Gallaecia, perveniunt, remisque desiderabile solum carpunt.
][
  / exanimis _-e_: lifeless
  / furtim: secretly
  / arripio _-ere_: snatch up
  / festinatio _-onis, f._: haste
  / deveho _(here_ deveo_) -ere_: carry down
  / pelagus _-i, n._: sea
  / remus _-i, m._: oar
  / desiderabilis _-e_: longed for
  / solum _-i, n._: ground
  / carpo _-ere_: pluck; here: gain
][

]

// 52
#passage()[
  Nec est haesitandum rerum Auctori tunc temporis copiosissimas grates ac digna persolvisse praeconia, tum pro tanto munere sibi a Deo concesso, tum eo quoniam nunc piratarum insidias, nunc vitabundas scopulorum allisiones, nunc hyantium caecas vorticum absque ullius detrimento transegerant fauces.
][
  / auctor _-oris, m._: creator
  / copiosus _-a, -um_: abundant
  / grates _f. plur._: thanks
  / praeconium _-ii, n._: praise
  / tum … tum: both … and
  / eo quoniam: because
  / pirata _-ae, m._: pirate
  / insidiae _-arum, f._: ambush, trap
  / vitabundus _-a, -um_: here: to be avoided
  / scopulus _-i, m._: rock
  / allisio _-onis, f._: crash
  / hio _(here_ hyo_) -are_: gape
  / caecus _-a, -um_: blind; dark
  / vortex _-icis, m._: whirlpool
  / absque _+ abl._: without
  / detrimentum _-i, n._: loss, harm
  / transigo _-ere, -egi_: pass through
  / fauces _-ium, f._: jaws
][
  - Nec est haesitandum: “there is no doubt that they”. Supply eos.
  - Order of the end: nunc caecas fauces hyantium vorticum transegerant.
]

// 53
#passage()[
  Igitur tanto ac tali subnixi patrono, ad cetera suis usibus profutura animos intendunt, quemque suo martiri requiescendi locum Dominus praeelegerit explorare pertemptant. Itaque itinere ad orientem directo, in cuiusdam matronae Luparia nomine praediolum, fere quinque miliariis ab urbe semotum, sacratum comportant atque deponunt loculum.
][
  / patronus _-i, m._: protector, patron
  / prosum _prodesse, profui + dat._: be useful
  / intendo _-ere_: direct
  / martir _-iris, m._: martyr
  / exploro _-are_: find out
  / pertempto _-are_: try hard
  / oriens _-entis, m._: east
  / dirigo _-ere, -rexi, -rectum_: direct; send
  / matrona _-ae, f._: (married) lady
  / semotus _-a, -um_: removed, distant
  / comporto _-are_: carry together
  / loculus _-i, m._: coffin
][
  - quemque … locum: the question “and which place the Lord had chosen for his martyr to rest in”.
  - ab urbe: from Iria.
]

// 54
#passage()[
  Quis autem illius fundi possessor habeatur sciscitantes, quorumdam cum provincialium ostensu #box[compe#fol[LF 188]riunt], suaeque indaginis compotes effici vehementissime atque ardentissime gestiunt. Demum quippe feminam adeuntes collocutum, narrantesque per ordinem rei eventum, sibi impendi quoddam expetunt delubrum, ubi ad adorandum statuerat simulacrum, atque illic devio quoque gentilitatis errore frequentabatur phanum.
][
  / fundus _-i, m._: estate
  / possessor _-oris, m._: owner
  / sciscitor _-ari_: inquire
  / provincialis _-is, m._: inhabitant of the country
  / ostensus _-us, m._: showing
  / comperio _-ire, -i, compertum_: find out
  / indago _-inis, f._: search
  / compos _-otis + gen._: in possession of, succeeding in
  / gestio _-ire_: long
  / demum: at last
  / quippe: indeed
  / eventus _-us, m._: outcome, event
  / impendo _-ere_: spend; here: give
  / expeto _-ere_: ask for
  / delubrum _-i, n._: shrine
  / simulacrum _-i, n._: image, idol
  / devius _-a, -um_: off the road, straying
  / gentilitas _-atis, f._: paganism
  / frequento _-are_: visit often
  / phanum _-i, n._: temple (fanum)
][
  - feminam adeuntes collocutum: collocutum is a supine of purpose, “going to the woman to speak with her”.
  - atque illic …: “and a temple there was thronged through the straying error of paganism too”.
]

// 55
#passage()[
  Quae clarissimis natalibus orta, hac etiam supprema interveniente sorte viro viduata, tam et si sacrilegae fuisset superstitioni dedita, non suae nobilitatis oblita, iuxta nobilium et ignobilium sese appetentium abdicaret coniugium, ne tamquam scortum priorem pollueret maritalem thorum.
][
  / natales _-ium, m._: birth, descent
  / orior _-iri, ortus_: rise, spring from
  / intervenio _-ire_: come between, happen
  / sors _sortis, f._: lot, fate
  / viduatus _-a, -um_: robbed, widowed
  / tam et si: although (tametsi)
  / sacrilegus _-a, -um_: impious
  / deditus _-a, -um_: given to
  / obliviscor _-sci, oblitus + gen._: forget
  / iuxta: here: equally
  / ignobilis _-e_: of low birth
  / appeto _-ere_: seek; court
  / abdico _-are_: refuse
  / coniugium _-ii, n._: marriage
  / scortum _-i, n._: prostitute
  / polluo _-ere_: defile
  / thorus _-i, m._: bed (torus)
][
  - Order: coniugium nobilium et ignobilium iuxta sese appetentium abdicaret. The main verb is abdicaret; one expects abdicabat.
  - hac etiam: probably for ac etiam. supprema sors: death.
]

// 56
#passage()[
  Haec quidem eorum petitionem et verba saepius revolvendo, priusquam responsum daret ullomodo, cogitat cordis in imo quonam modo eos traderet ferali exterminio, ac tandem sermonem reciprocat saeviens in dolo: «Ite», inquit, «petite regem qui moratur in Dugio, locumque postulate ab eo in quo vestro sepulturam paretis mortuo.»
][
  / petitio _-onis, f._: request
  / revolvo _-ere_: turn over
  / ullomodo: in any way
  / quisnam, quonam: who then, what then
  / feralis _-e_: deadly
  / exterminium _-ii, n._: destruction
  / reciproco _-are_: give back, return
  / saevio _-ire_: rage
  / dolus _-i, m._: trick, guile
  / moror _-ari_: stay
  / Dugium _-ii, n._: probably Duio, near Cape Finisterre
  / postulo _-are_: ask for
][
  - vestro … mortuo: “for your dead man”.
]

// 57
#passage()[
  Cuius dictis parendo, pars exequiarum ritu apostolicum corpus uno excubat in loco, parsque ocissime ad regale palatium calle pervenit citato, anteque eius ducti praesentiam, eum quidem more salutant regio, qui et unde sint et quamobrem advenerint aperiunt narrando.
][
  / pareo _-ere + dat._: obey
  / exequiae _-arum, f._: funeral
  / ritus _-us, m._: rite
  / excubo _-are_: keep watch (over)
  / ocissime: very quickly
  / saluto _-are_: greet
  / regius, regalis: royal
][
  - pars … parsque: the disciples split into two groups.
]

// 58
#passage()[
  Rex autem, licet in exordicionis inicio libenter eorum averteret assercionem attentus atque benivolus, tamen incredibili stupore attonitus, esitans quid sit acturus, daemoniaco iaculo iaculatus, clam insidias tendi atque Christicolas necari iubet admodum efferus.
][
  / licet _+ subj._: although
  / exordicio _-onis, f._: beginning (of a speech)
  / inicium _-ii, n._: initium
  / libenter: gladly
  / averto: here for adverto: turn one’s attention to
  / assercio: assertio
  / attentus _-a, -um_: attentive
  / benivolus _-a, -um_: kind
  / stupor _-oris, m._: amazement
  / attonitus _-a, -um_: thunderstruck
  / esito: haesito
  / daemoniacus _-a, -um_: of a demon
  / iaculum _-i, n._: javelin
  / iaculor _-ari_: throw; here: hit
  / clam: secretly
  / Christicola _-ae, m._: worshipper of Christ
  / neco _-are_: kill
  / admodum: very
  / efferus _-a, -um_: savage
][

]

// 59
#passage()[
  Ast enimvero, hoc velle Dei comperto, clanculum divertendo propere abscedunt fugitando. Ut autem regi est intimatum de eorum fuga, acerrima commotus ira, rabbidi quidem leonis imitatus ferociam, cum his qui in eius erant curia fugientium deicolarum pertinaciter insequitur vestigia.
][
  / ast: but
  / enimvero: indeed
  / clanculum: secretly
  / diverto _-ere_: turn aside
  / propere: hurriedly
  / abscedo _-ere_: go away
  / fugito _-are_: flee
  / intimo _-are_: announce
  / fuga _-ae, f._: flight
  / commoveo _-ere, -movi, -motum_: stir, move
  / rabbidus _-a, -um_: raging (rabidus)
  / imitor _-ari_: imitate
  / ferocia _-ae, f._: fierceness
  / deicola _-ae, m._: worshipper of God
  / pertinaciter: stubbornly
  / vestigium _-ii, n._: footstep, track
][
  - hoc velle Dei comperto: velle is used as a noun, “when this will of God had become known”.
]

// 60
#passage()[
  Cumque iam ad id foret ventum, quo paene crudelium manibus caederentur, cuiusdam fluminis isti trepidantes, illi confidentes, una subeunt pontem, uno eodemque momento cum, subito Dei omnipotentis iudicio, quem gradiebantur pons dissolvitur caemento ac funditus diruitur in imum ab alto.
][
  / foret: esset
  / caedo _-ere_: cut down
  / trepido _-are_: tremble
  / confido _-ere_: be confident
  / una: together
  / iudicium _-ii, n._: judgement
  / gradior _-i_: step, walk
  / dissolvo _-ere_: loosen, break up
  / caementum _-i, n._: masonry
  / funditus: to the bottom, completely
][
  - ad id foret ventum quo: “when it had come to the point that”.
  - isti … illi: the pursued and the pursuers go onto the bridge at the same moment.
  - quem gradiebantur pons: pons, quem gradiebantur.
]

// 61
#passage()[
  Sicque decrevit deliberata iudicis aeterni Regis censura, quatinus ex omni insecutorum turba ne unus quidem superesset, qui ea quae fuerunt gesta renuntiaret regis in aula. Sancti autem ad armorum lapidumve corruentium sonitum sua vertentes capita Dei praeconanda insonant magnalia, prospectando magnatum corpora equosque et militaria #fol[LF 189] arma miserabiliter rotata sub fluminis unda, aut secus quam quondam in plebe exercitus acceperat Canopica.
][
  / decerno _-ere, -crevi_: decide
  / iudex _-icis, m._: judge
  / censura _-ae, f._: judgement
  / insecutor _-oris, m._: pursuer
  / supersum _-esse_: be left
  / renuntio _-are_: report
  / aula _-ae, f._: hall, court
  / corruo _-ere_: collapse
  / sonitus _-us, m._: sound
  / praecono _-are_: proclaim
  / insono _-are_: sound forth
  / magnalia _-ium, n._: mighty deeds
  / prospecto _-are_: look out at
  / magnates _-um, m._: great men
  / roto _-are_: whirl round
  / secus quam: otherwise than
  / Canopicus _-a, -um_: of Canopus, Egyptian
][
  - aut secus: for haud secus, “just as”. Pharaoh’s army drowned in the Red Sea (Exodus 14:23–31).
  - acceperat is hard to construe. Perhaps acciderat, “had happened”, is meant (my guess).
]

// 62
#passage()[
  Igitur Dei auxiliatrice dextera adiuti atque erepti, ac re animati ac accensi, salubrem usque ad praefatae matronae domum peragunt callem, edocentque quem admodum regis sententia exasperata eos perditum ire voluerit in necem, et quid Deus in eum egerat ad sui ulcionem. Insuper efflagitando instant, uti domum praedictam daemoniis dicatam Deo concedat dicandam.
][
  / auxiliatrix _-icis_: helping
  / dextera _-ae, f._: right hand
  / adiuvo _-are, -iuvi, -iutum_: help
  / eripio _-ere, -ui, ereptum_: rescue
  / animo _-are_: encourage
  / perago _-ere_: complete
  / quem admodum: how
  / exasperatus _-a, -um_: embittered
  / ulcio _-onis, f._: vengeance (ultio)
  / efflagito _-are_: demand, beg
  / insto _-are_: insist
  / daemonium _-ii, n._, daemon _-onis, m._: demon
  / dico _-are_: dedicate
][
  - perditum ire: “go to destroy” (supine), that is, set out to destroy.
  - dicatam … dicandam: the house once “dedicated” to demons is “to be dedicated” to God.
]

// 63
#passage()[
  Idola manufacta, quae nec sibi prodesse nec aliis possunt obesse, quaeque oculis non videre, nec auribus sermonem audire, non naribus odorare, et quae penitus nullo membrorum officio utuntur, respuat hortari insistere.
][
  / manufactus _-a, -um_: made by hand
  / obsum _-esse + dat._: harm
  / auris _-is, f._: ear
  / nares _-ium, f._: nose
  / odoro _-are_: smell
  / penitus: wholly, thoroughly
  / membrum _-i, n._: limb
  / officium _-ii, n._: duty; function
  / utor _uti + abl._: use
  / respuo _-ere_: spit out, reject
  / hortor _-ari_: urge
  / insisto _-ere_: press on, insist
][
  - Start at the end: insistere hortari (ut) idola … respuat: “they kept urging her to reject the idols”. insistere is a historical infinitive, used as a past tense.
  - quaeque … odorare: Psalm 113:12–14 (modern 115:4–6).
]

// 64
#passage()[
  Cuius mens, quoniam in regis dimersione de propinquorum aut affinium morte verebatur, commota, ideoque salubris consilii, uti saepe fieri in humanis solitum est rebus, ignara, longe aliter quam dicebantur fraudulenti ac frivola machinabatur machinatione cassa.
][
  / dimersio _-onis, f._: drowning
  / propinquus _-i, m._: relative
  / affinis _-is, m._: relative by marriage
  / ideo: for that reason
  / ignarus _-a, -um + gen._: not knowing
  / fraudulentus _-a, -um_: deceitful
  / frivolus _-a, -um_: worthless
  / machinor _-ari_: plot
  / machinatio _-onis, f._: scheme
  / cassus _-a, -um_: empty, vain
][
  - Order: cuius mens commota, … salubris consilii ignara, … machinabatur fraudulenti ac frivola (et) cassa machinatione. fraudulenti is for fraudulenta.
  - longe aliter quam dicebantur: “far otherwise than was being said to her”.
]

// 65
#passage()[
  Dum vero adhuc vehementius eam urgerent precibus, ut vel praedioli aliquantulum ad sacratissimi viri membra praeberet humanda, nova et inusitata meditata proelia, putans eos aliquo posse interire dolo, huiuscemodi sententiam est exorsa:
][
  / vehementer, _compar._ vehementius: strongly
  / urgeo _-ere_: press
  / vel: here: at least
  / aliquantulum _-i, n._: a little bit
  / humo _-are_: bury
  / inusitatus _-a, -um_: unusual
  / meditor _-ari_: think up
  / intereo _-ire_: perish
  / huiuscemodi: of this kind
  / exordior _-iri, -orsus_: begin
][

]

// 66
#passage()[
  «Quandoquidem», inquit, «vestram tam efficaciter intentionem ad hoc cerno intentam fore, nec quando ab ea vos desipere velle: sunt michi domiti boves quodam in monte, quos euntes assumite, et quicquid vobis maioris visum fuerit utilitatis, quae necessaria erunt cum eis deferentes, aedificate. Si quid victus defuerit, propense vobis et illis impertire curabo.»
][
  / quandoquidem: since
  / efficaciter: effectively
  / intentio _-onis, f._: purpose
  / cerno _-ere_: see
  / nec quando: and never
  / desipio _-ere_: be foolish; here: give up
  / domitus _-a, -um_: tame
  / assumo _-ere_: take along
  / utilitas _-atis, f._: usefulness
  / aedifico _-are_: build
  / victus _-us, m._: food
  / desum _-esse, defui_: be lacking
  / impertio _-ire_: give a share of
  / curo _-are_: take care, see to it
][
  - michi: mihi.
  - quicquid … utilitatis: “whatever seems to you more useful”.
]

// 67
#passage(name: "dragon")[
  Hoc apostolici viri audientes, neque muliebria figmenta perpendentes, gratanter adeunt, ad montem usque perveniunt; at aliud quam non merebantur cernunt. Dum enim montis confinia gressibus calcant, ex improviso ingens draco, cuius frequenti incursu villarum habitacula circum circa vicina eadem tempestate agebantur deserta, proprio digrediens ab antro, in sanctos Dei flammivomos ignes emovendo, quasi impetum facturus evolat, exicium minando.
][
  / muliebris _-e_: of a woman
  / figmentum _-i, n._: invention
  / perpendo _-ere_: weigh, see through
  / gratanter: joyfully
  / confinia _-ium, n._: borders
  / gressus _-us, m._: step; (power of) walking
  / calco _-are_: tread
  / ex improviso: suddenly
  / frequens _-entis_: repeated
  / incursus _-us, m._: attack
  / villa _-ae, f._: village
  / habitaculum _-i, n._: dwelling
  / circum circa: all around
  / vicinus _-a, -um_: neighbouring
  / tempestas _-atis, f._: time
  / digredior _-gredi_: come away
  / antrum _-i, n._: cave
  / emoveo _-ere_: here: send out
  / exicium _-ii, n._: ruin (exitium)
  / minor _-ari_: threaten
][
  - aliud quam non merebantur: “something else than …”. Perhaps rebantur is meant: “other than they expected” (my guess).
]

// 68
#passage()[
  Quem contra fidei dogmata recolendo, impavide crucis munimina intentando, illum propulsant resistendo; Dominicique signum stigmatis ferre non valens, ventris rumpitur medio. Quo bello peracto, oculorum figentes lumina caelo, Regi summo vota reddunt cordis ab imo. Demum ut daemonum frequentia illinc omnino esset explosa, aquam exorcizant, quam totum super montem undique aspergunt.
][
  / dogma _-atis, n._: teaching
  / recolo _-ere_: call to mind
  / impavide: fearlessly
  / munimen _-inis, n._: protection
  / intento _-are_: hold out against
  / propulso _-are_: drive off
  / dominicus _-a, -um_: of the Lord
  / stigma _-atis, n._: mark; here: the cross
  / valeo _-ere_: be able
  / venter _-tris, m._: belly
  / figo _-ere_: fix
  / lumen _-inis, n._: light; eyesight
  / votum _-i, n._: vow, prayer
  / frequentia _-ae, f._: crowd
  / illinc: from there
  / explodo _-ere, -plosi, -plosum_: drive out
  / exorcizo _-are_: bless against demons
  / undique: on all sides
  / aspergo _-ere, -spersi, -spersum_: sprinkle
][
  - Quem contra: contra quem.
  - The dragon bursts (rumpitur) as in Daniel 14:26.
]

// 69
#passage(name: "illicinus")[
  Is autem #fol[LF 190] mons, antea vocitatus Illicinus, quasi diceretur illiciens, quod plures ante id temporis mortalium male illecti ibi ritum daemonis exibebant, ab his Mons Sacer, id est, mons sacratus, appellatus est. Inde quoque boves dolose sibi pollicitos perlustrando habeuntes, procul contemplantur indomitos ac mugientes, cornibus summa fronte aggerem ventilantes, pedumque ungulis fortiter terram terentes.
][
  / antea: formerly
  / exibeo _-ere_: show, perform (exhibeo)
  / appello _-are_: call
  / dolose: deceitfully
  / polliceor _-eri, pollicitus_: promise
  / habeuntes: abeuntes
  / contemplor _-ari_: look at
  / mugio _-ire_: bellow
  / cornu _-us, n._: horn
  / frons _frontis, f._: forehead
  / agger _-eris, m._: heap of earth
  / ventilo _-are_: toss in the air
  / ungula _-ae, f._: hoof
  / tero _-ere_: rub, paw
][
  - Illicinus … illiciens: the author explains the old name as “the luring mountain”, because people were lured there to worship a demon. It is now called Pico Sacro.
  - pollicitos: “promised”, passive.
]

// 70
#passage()[
  Quos sese per montis devexa imitando et mortis crudelitatem cursu infestissimo minitando, tanta extimplo lenitatis irrepsit mansuetudo, ut qui prius praecipites atroci ferocitate ad inferendam cladem properabant currendo, submissi colla sanctorum manibus cornua deponunt ultro.
][
  / devexa _-orum, n._: slopes
  / crudelitas _-atis, f._: cruelty
  / cursus _-us, m._: running
  / infestus _-a, -um_: hostile
  / minitor _-ari_: threaten
  / extimplo: extemplo
  / lenitas _-atis, f._: gentleness
  / irrepo _-ere, -repsi_: creep into
  / mansuetudo _-inis, f._: tameness
  / praeceps _-cipitis_: headlong
  / atrox _-ocis_: terrible
  / ferocitas _-atis, f._: wildness
  / clades _-is, f._: disaster
  / propero _-are_: hurry
  / submissus _-a, -um_: lowered
  / collum _-i, n._: neck
  / ultro: of one’s own accord
][
  - Quos … irrepsit: “into them, as they were racing each other down the slopes, … there crept so great a tameness”. sese imitando: “imitating each other”, perhaps for incitando, “spurring each other on” (my guess).
  - submissi colla: “lowered as to their necks”, with lowered necks (accusative of respect).
]

// 71
#passage()[
  Sancti vero corporis delatores, mulcendo animalia ex immitibus mitia facta, absque mora superimponunt iuga, ac recta incedendo semita, iugatis bubus intrant mulieris palacia. Illa quidem stupefacta, mira agnoscens miracula, his tribus evidentibus signis excita, eorum obtemperans petitioni, ex proterva obediens facta, illis domuncula tradita, et trino fidei nomine regenerata, sua cum familia Christi nominis efficitur credula.
][
  / delator _-oris, m._: bearer
  / mulceo _-ere_: stroke
  / immitis _-e_: wild
  / mitis _-e_: gentle
  / mora _-ae, f._: delay
  / superimpono _-ere_: put on top
  / incedo _-ere_: walk
  / iugo _-are_: yoke
  / evidens _-entis_: clear
  / excitus _-a, -um_: roused
  / obtempero _-are + dat._: obey
  / protervus _-a, -um_: shameless
  / obediens _-entis_: obedient
  / trinus _-a, -um_: threefold
  / regenero _-are_: give new birth
  / familia _-ae, f._: household
  / credulus _-a, -um + gen._: believing in
][
  - tribus … signis: the bridge, the dragon and the bulls.
  - trino fidei nomine regenerata: baptised in the name of the Trinity.
]

// 72
#passage()[
  Sicque, inspirante Deo, fidei dogmate imbuta, quae prius fantastico errore delusa efflagitarat humilis et prona, super erecta proterit ac frangit simulacra, quaeque sub eius fuerant dominatu funditus diruit phana. Quibus obrutis atque minutatim in pulverem redactis, cavato in altum solo, construitur sepulcrum miro opere lapideo, ubi apostolicum reconditur corpus artificiali ingenio.
][
  / inspiro _-are_: inspire
  / imbuo _-ere, -ui, -utum_: steep; instruct
  / fantasticus _-a, -um_: imaginary
  / deludo _-ere, -lusi, -lusum_: deceive
  / pronus _-a, -um_: bent forward
  / erectus _-a, -um_: upright
  / protero _-ere_: trample
  / dominatus _-us, m._: rule
  / obruo _-ere, -ui, -utum_: overthrow
][
  - simulacra, quae prius … efflagitarat humilis et prona, super erecta proterit: what she once begged humbly, bent to the ground, she now tramples, standing upright over it.
  - From here on the text follows Leo’s letter: compare passages #see("leo-tomb") and #see("leo-harvest") to #see("leo-end").
]

// 73
#passage()[
  Cuius quantitatis ecclesia eodem superaedificatur in loco, quae altari ornata divo felicem devoto pandit aditum populo. Post aliquantum vero temporis, ab eiusdem Apostoli alumpnis fidei agnitione plebibus edoctis, scalentibus prius campis caelesti rore roratis, brevi adolevit fecunda ac Deo multiplicata messis.
][
  / scaleo _-ere_: be rough, lie barren (squaleo)
  / ros _roris, m._: dew
  / roro _-are_: bedew
][
  - Cuius quantitatis: “of the same size”, as large as the tomb. Leo’s letter has quantitate minima.
]

// 74
#passage()[
  Duo autem magistri pedissecae, pro reverentia illius, dum summo cum affectu praefatum sepulcrum pervigiles indesinenter pervigilarent, definito dubio termino vitae, naturae debitum persolventes, felici excessu spiritum exalarunt, caelisque animas gaudendo intulerunt.
][
  / pedisseca _-ae, m._: attendant (pedissequus)
  / dubius _-a, -um_: uncertain
][

]

// 75
#passage()[
  Quos praeceptor non deserens egregius caelo terraque secum collocari obtinuit divinitus, stolaque purpurea purpuratus in aetherea curia suis cum asseclis micat redimitus corona, miseris se deposcentibus invicto suffragio patrocinaturus, auxiliante Domino ac Salvatore nostro Iesu Christo, cuius regnum et imperium cum Patre et sancto Spiritu perhenniter manet in saecula saeculorum. Amen.
][
  / purpuratus _-a, -um_: dressed in purple
  / aethereus _-a, -um_: heavenly
  / assecla _-ae, m._: follower
  / mico _-are_: shine
  / redimitus _-a, -um_: crowned
][

]

#section[8. The pilgrim and the twenty coins][From the prologue to the same book III: how a copy of the story was paid for (LF 191).]

// 76
#passage()[
  #fol[LF 191] Sed quid de libello huius translationis circa quemdam beati Iacobi peregrinum nostris temporibus accidit, nobis est dicendum. Clericus quidam michi notus, sancti Iacobi amator et peregrinus, hanc translationem cum quibusdam aliis Apostoli miraculis volens secum ad patriam suam deferre, cuidam Fredernando scriptori in urbe eiusdem Apostoli scribere fecit, et viginti rothomagenses in precium impertiit.
][
  / libellus _-i, m._: little book
  / circa _+ acc._: around; here: concerning
  / accido _-ere, -i_: happen
  / clericus _-i, m._: cleric; clerk
  / notus _-a, -um_: known
  / amator _-oris, m._: lover
  / scriptor _-oris, m._: scribe
  / rothomagensis _-is, m._: coin of Rouen
  / precium _-ii, n._: price
][
  - cuidam Fredernando … scribere fecit: “he had a certain Fernando write it”.
]

// 77
#passage()[
  Qui cum libellum dato precio acciperet et in apostolica baselica angulo quodam secrete solus legeret, super gremium suum tot nummos, quot scriptori dederat, repperit, quos a nullo mortali, sed ab Apostolo divinitus imposuisse credidit. Quapropter beatus Apostolus largissimus remunerator esse creditur donis caelestibus, qui tam cito servum suum terrenis remuneravit muneribus.
][
  / baselica, basilica _-ae, f._: basilica, church
  / angulus _-i, m._: corner
  / secrete: in private
  / gremium _-ii, n._: lap
  / nummus _-i, m._: coin
  / tot … quot: as many … as
  / reperio _-ire, repperi_: find
  / quapropter: therefore
  / largus _-a, -um_: generous
  / remunerator _-oris, m._: rewarder
  / cito: quickly
  / terrenus _-a, -um_: earthly
  / remunero _-are_: reward
][
  - a nullo … imposuisse: a mixture of two constructions. One expects impositos esse, “had been put there”.
]

#part[II. The Tomb]

#section[9. The discovery, in the _Historia Compostellana_][The sequel to text 4. For centuries nobody knows of the tomb. Then, in the time of Charlemagne and of King Alfonso II the Chaste, lights are seen in the wood (AS 16).]

// 78
#passage()[
  #fol[AS 16] Floruerat autem antiquitus in illo loco inter catholicae fidei cultores Christiana religio, sed tempore persecutionis ingruente, et superba paganorum tyrannide Christiani nominis dignitatem conculcante, totus fere Christianae religionis cultus longo iam tempore ibidem evanuerat.
][
  / floreo _-ere, -ui_: flower
  / antiquitus: in ancient times
  / cultor _-oris, m._: worshipper; keeper
  / religio _-onis, f._: religion
  / persecutio _-onis, f._: persecution
  / ingruo _-ere_: break in
  / superbus _-a, -um_: proud
  / tyrannis _-idis, f._: tyranny
  / dignitas _-atis, f._: dignity
  / conculco _-are_: trample on
  / evanesco _-ere, -nui_: vanish
][

]

// 79
#passage()[
  In toto igitur tempore Saracenorum et longo etiam tempore post restitutionem fidelium, veneranda Apostoli tumba, nullius Christiani accessu frequentata, fruticum silvarumque spissitudine mansit diutissime cooperta, nullique usque ad tempus Theodomiri Iriensis episcopi fuit revelata aut cognita.
][
  / Saraceni, Sarraceni _-orum, m._: Saracens, Muslims
  / restitutio _-onis, f._: restoration
  / fideles _-ium, m._: the faithful
  / accessus _-us, m._: approach
  / frutex _-icis, m._: shrub
  / spissitudo _-inis, f._: thickness
  / cooperio _-ire, -ui, -pertum_: cover
  / revelo _-are_: reveal
][
  - restitutionem fidelium: the return of Christian rule.
]

// 80
#passage()[
  Sed quando omnipotenti Deo placuit Ecclesiam suam laborantem visitare et eius adversitatem in prosperitatis tranquillitatem misericorditer convertere, tempus statim suo potenti imperio mutavit, regnum Hispaniae transtulit, et gentili superstitione per regionem Hispanicam conculcata et prorsus annullata, Christi sui nomen atque fidem inibi suscitavit.
][
  / omnipotens _-entis_: almighty
  / laboro _-are_: work; suffer
  / adversitas _-atis, f._: misfortune
  / prosperitas _-atis, f._: good fortune
  / misericorditer: in mercy
  / muto _-are_: change
  / gentilis _-e_: pagan
  / superstitio _-onis, f._: superstition
  / prorsus: wholly
  / annullo _-are_: wipe out
  / inibi: in that place
  / suscito _-are_: awaken
][
  - gentilis superstitio here means Islam.
]

// 81
#passage()[
  Ante autem pestis illius expulsionem Myro bonae memoriae rex, divina dispensatione regni sceptra suscipiens, primus pontificales sedes per Hispaniae provincias iuxta Romanae ecclesiae normam, divina gratia inspirante, constituit, et Andream in episcopum eligens Iriensi cathedra sublimavit.
][
  / pestis _-is, f._: plague
  / expulsio _-onis, f._: driving out
  / dispensatio _-onis, f._: providence, arrangement
  / sceptrum _-i, n._: sceptre
  / pontificalis _-e_: of a bishop
  / sedes _-is, f._: seat; see
  / norma _-ae, f._: rule
  / constituo _-ere, -ui, -utum_: set up
  / cathedra _-ae, f._: (bishop’s) chair, see
  / sublimo _-are_: raise, honour with
][
  - Myro: Miro, king of the Suebi in Galicia in the 6th century.
]

// 82
#passage()[
  Huic equidem hos inferius subscriptos ordine successisse legimus (quorum nullam profecto praeter nomina habemus notitiam): Dominicum, Samuelem, Gotomarum, Vincibilem, Felicem, Hildiulfum, Selvam, Theodesindum, Bemilam, Romanum, Augustinum, Honoratum, Hindiulphum.
][
  / equidem: indeed
  / inferius: below
  / subscribo _-ere, -scripsi, -scriptum_: write below
  / succedo _-ere, -cessi + dat._: follow
  / profecto: certainly
  / notitia _-ae, f._: knowledge
][
  - Huic: to Andrew. Cuperus notes that the names differ from copy to copy.
]

// 83
#passage()[
  Praenotatis autem episcopis fertur successisse Theodomirus, eadem cathedra, divina disponente gratia, sublimatus; in cuius tempore divinae Maiestatis omnipotentia Occidentalem ecclesiam, sepulcro tanti Apostoli revelato, visitare et illuminare dignata est. Qualiter autem ei revelatum fuit, sequens pagina patefacit.
][
  / praenotatus _-a, -um_: noted above
  / dispono _-ere_: arrange
  / maiestas _-atis, f._: majesty
  / omnipotentia _-ae, f._: almighty power
  / illumino _-are_: enlighten
  / dignor _-ari_: deign, think fit
  / pagina _-ae, f._: page
][

]

// 84
#passage()[
  Quidam namque personati et magnae auctoritatis viri praefato episcopo retulerunt se luminaria in nemore, quod super beati Iacobi tumbam diuturna vetustate excreverat, nocturno tempore ardentia multoties vidisse, ibique angelos sibi frequenter apparuisse. Quo audito, ipsemet ad eum locum, ubi se talia vidisse asserebant, accessit, et luminaria in praedicto loco ardentia propriis oculis procul dubio aspexit.
][
  / personatus _-a, -um_: of rank
  / auctoritas _-atis, f._: authority
  / luminare _-is, n._: light
  / nemus _-oris, n._: wood
  / diuturnus _-a, -um_: long-lasting
  / vetustas _-atis, f._: age, antiquity
  / excresco _-ere, -crevi_: grow up
  / ardeo _-ere_: burn
  / multoties: many times
  / appareo _-ere, -ui_: appear
  / ipsemet: he himself
  / assero _-ere_: declare
  / accedo _-ere, -cessi_: go to
  / procul dubio: without doubt
  / aspicio _-ere, -spexi_: see
][

]

// 85
#passage()[
  Divina igitur inspiratus gratia praefatum nemusculum festinate adiit, et diligentius circumspiciens, quamdam domunculam, marmoream tumbam intra se continentem, inter silvas et frutices invenit. Qua inventa, Deo gratias referens, Casti regis Adefonsi, qui tunc in Hispania regnabat, praesentiam incunctanter adivit, eique rem, ut audierat et propriis oculis viderat, veraciter notificavit.
][
  / nemusculum _-i, n._: little wood
  / festinate: hurriedly
  / diligenter, _compar._ diligentius: carefully
  / contineo _-ere_: contain
  / castus _-a, -um_: chaste
  / regno _-are_: reign
  / incunctanter: without delay
  / veraciter: truthfully
  / notifico _-are_: make known
][
  - domunculam: the little house is in Leo’s letter too (passage #see("evora-tomb")).
]

// 86
#passage()[
  Ipse vero tantae audientiae gaudio diffusus citato calle has partes intravit, et ad honorem tanti Apostoli ecclesiam restaurans, episcopum Iriensis sedis in hunc locum, qui Compostella dicitur, multorum episcoporum ac Dei servorum nobiliumque virorum auctoritate atque regali privilegio commutavit. Hoc autem sub tempore Caroli Magni factum fuisse, multis referentibus, audivimus.
][
  / audientia _-ae, f._: hearing; here: news
  / diffundo _-ere, -fudi, -fusum_: pour out; gladden
  / restauro _-are_: restore
  / privilegium _-ii, n._: privilege
  / commuto _-are_: change; here: move
  / Carolus Magnus _-i, m._: Charlemagne
][
  - Charlemagne died in 814. The bishop’s see moves from Iria to Compostela.
]

// 87
#passage()[
  Theodomirus vero episcopus tanto fidentius oculos mentis ad caelestis patriae considerationem erigebat, quanto frequentius beatum Iacobum post basilicam sibi factam miraculis et virtutibus coruscare conspiciebat. Spe ergo caelestium praeditus, aliquanto interiecto tempore, vitam securus effudit, finali sorte interveniente.
][
  / tanto … quanto: by so much … as
  / fidenter, _compar._ fidentius: confidently
  / consideratio _-onis, f._: contemplation
  / corusco _-are_: flash, shine
  / praeditus _-a, -um + abl._: endowed with
  / interiicio _-ere, -ieci, -iectum_: put between
  / effundo _-ere, -fudi_: pour out
  / finalis _-e_: last
][

]

#section[10. Charter of Alfonso II the Chaste][The king gives the bishop the land for three miles around the new-found tomb. Cuperus took the text from Mauro Castellá Ferrer, who had printed it from the archive of Compostela (AS 17).]

// 88
#passage()[
  #fol[AS 17] Adefonsus rex. Per hanc nostrae serenitatis iussionem damus et concedimus huic beato Iacobo apostolo, et tibi patri nostro Teodomiro episcopo, tria millia in giro tumbae ecclesiae beati Iacobi apostoli; huius enim beatissimi Apostoli pignora, sanctissimum videlicet corpus, revelatum est in nostro tempore.
][
  / serenitas _-atis, f._: serenity, a royal title
  / iussio _-onis, f._: command
  / girus _-i, m._: circle; in giro _+ gen._: round
  / pignus _-oris, n._: pledge; _plur._ relics
][
  - pignora … revelatum est: the verb agrees with corpus.
]

// 89
#passage()[
  Quod ego audiens, cum magna devotione et supplicatione ad adorandum et venerandum tam pretiosum thesaurum cum maioribus nostri palatii cucurrimus, et eum sicut patronum et dominum totius Hispaniae cum lacrymis et precibus multis adoravimus, et supradictum munusculum ei voluntarie concessimus, et in honorem eius ecclesiam construi iussimus, et Iriensem sedem cum eodem loco sancto coniunximus pro anima nostra et parentum nostrorum; quatenus haec omnia deserviant tibi et successoribus tuis per saecula cuncta.
][
  / devotio _-onis, f._: devotion
  / supplicatio _-onis, f._: prayer
  / thesaurus _-i, m._: treasure
  / maiores _-um, m._: here: the great men
  / lacryma _-ae, f._: tear (lacrima)
  / munusculum _-i, n._: small gift
  / voluntarie: of one’s own will
  / coniungo _-ere, -iunxi_: join
  / deservio _-ire + dat._: serve
  / successor _-oris, m._: successor
][
  - ego audiens … cucurrimus: the king goes over from “I” to the royal “we”.
]

// 90
#passage()[
  Facta scriptura testamenti in aera DCCCLXVII, pridie Nonas Septembris. Ego Adefonsus rex hoc meum factum confirmo. Ranemirus confirmo. Sanctius confirmo. Suero confirmo. Brandila presbyter confirmo. Ascarius abbas confirmo. Urrenaridus confirmo.
][
  / scriptura _-ae, f._: writing, document
  / testamentum _-i, n._: will; here: deed of gift
  / aera _-ae, f._: era
  / pridie: the day before
  / Nonae _-arum, f._: 5th or 7th of the month
  / factum _-i, n._: deed
  / presbyter _-eri, m._: priest
  / abbas _-atis, m._: abbot
][
  - aera DCCCLXVII: the Spanish era runs 38 years ahead of ours, so 867 is the year 829. Other copies have 873 (835) or 863 (825).
  - pridie Nonas Septembris: 4 September.
]

#section[11. Letter of Alfonso III to the clergy of Tours][The clergy of Saint Martin’s at Tours had asked whose tomb it was that people honoured in Galicia. The letter is dated 906. Cuperus doubted parts of it. The copyist has damaged the text in places. Words in square brackets are additions by Cuperus, who also suggested the corrections in the notes (AS 18).]

// 91
#passage()[
  #fol[AS 18] In Dei nomine Adefonsus, pro Christi nutu atque potentia Hispaniae rex, Christianissimo gregi et cultoribus tumuli beati confessoris Christi Martini Turonensis ecclesiae, in Christo et per Christum aeternam salutem.
][
  / potentia _-ae, f._: power
  / confessor _-oris, m._: confessor, a saint who was not a martyr
  / Turonensis _-e_: of Tours
  / salus _-utis, f._: salvation; greeting
][

]

// 92
#passage()[
  De cetero quod conquaeritis, cuius Apostoli tumulus hic penes nos habetur, certissime pernoscite: Iacobi apostoli, [filii] Zebedei, Bonargis, qui ab Herode decollatus est, sepulcrum habemus in archis Marmaricis [in] provincia Galaeciae; manu enim Domini gubernante, ut multae veridicae continent historiae, usque ibidem per ratem corpus eius perlatum est atque sepultum.
][
  / de cetero: as for the rest
  / conquaero _-ere_: ask (conquiro)
  / penes _+ acc._: with, in the keeping of
  / pernosco _-ere_: know well
  / historia _-ae, f._: history, story
  / perfero _-ferre, -tuli, -latum_: carry all the way
][
  - Bonargis: for Boanerges, “sons of thunder”, the name that Jesus gives James and John (Mark 3:17).
  - archis Marmaricis: arcis marmoricis, “in a marble chest” (see passage #see("arcis")).
]

// 93
#passage()[
  Cuius sepulcrum multis claret hactenus mirabilibus (lancinantur daemones, caecis redditur lumen, claudis gressus, surdis auditus, mutis eloquium) multisque et aliis mirabilibus, quae cognovimus et vidimus, et pontifices et cleri ipsius narraverunt nobis. Nam quomodo in Ierosolima ab Herode decollatus est, et huc sportatus atque sepultus, vel quo tempore vel quomodo, evidenter manifestum [est] omnibus, et veridicae nostrorum archiepiscoporum epistolae, et patrum historiae, et multorum testantur eloquia.
][
  / clareo _-ere_: be bright, be famous
  / hactenus: until now
  / mirabilia _-ium, n._: wonders
  / lancino _-are_: tear, torment
  / claudus _-a, -um_: lame
  / surdus _-a, -um_: deaf
  / auditus _-us, m._: hearing
  / mutus _-a, -um_: dumb
  / eloquium _-ii, n._: speech, word
  / clerus _-i, m._: clergy
  / sporto _-are_: carry off (asporto)
  / evidenter: clearly
  / manifestus _-a, -um_: plain
  / archiepiscopus _-i, m._: archbishop
  / testor _-ari_: bear witness
][
  - caecis … eloquium: compare Matthew 11:5.
  - archiepiscoporum: one reason for doubting the letter. Compostela had no archbishop yet.
]

// 94
#passage()[
  Quod si ad singula modo voluerimus ea vobis narrare, in longius vexetur stilus, quo modum excedemus epistolae iuxta, imo festinationem gerulorum, qui noluerunt remorari. Sed opitulante Deo, dum vestri ad nos devenerint clerici, omnia liquidius et enocleata, nullaque lucubratione retenta; sed quod a sanctis patribus accepimus et tenemus in scripta vobis dirigere non denegamus. Deo annuente, et amota omni haesitatione, certe credatis quod rectum et iustum tenemus.
][
  / singuli _-ae, -a_: one by one; ad singula: point by point
  / vexo _-are_: harass
  / stilus _-i, m._: pen
  / modus _-i, m._: measure
  / excedo _-ere_: go beyond
  / gerulus _-i, m._: bearer
  / remoror _-ari_: wait
  / opitulor _-ari_: help
  / devenio _-ire, -veni_: come to
  / liquide, _compar._ liquidius: clearly
  / enocleatus _-a, -um_: laid bare (enucleatus)
  / lucubratio _-onis, f._: work by lamplight, effort
  / retineo _-ere, -ui, -tentum_: hold back
  / denego _-are_: refuse
  / annuo _-ere_: nod, consent
  / amoveo _-ere, -movi, -motum_: remove
  / haesitatio _-onis, f._: doubt
][
  - vexetur: perhaps vertetur, “the pen will turn to greater length”. iuxta: perhaps iustae, with epistolae: “the measure of a proper letter”.
  - The sentence Sed opitulante … has no main verb. The sense is: when your clergy come to us, we shall send you everything more clearly, sparing no effort. in scripta: in writing.
]

// 95
#passage(name: "miles")[
  Quod autem exquisistis, quantum ab oceano mari eminus distat eius tumulus, pernoscite: usque ad locum ubi, Domino gubernante, [inter] duos fluvios, quos antiqua vetustas nominavit Voliam et Sarem, in locum qui dicitur Bifria, vestrae sedis Irriensis ecclesiae sanctae Eolaliae, habentur millia X, et exinde usque ad gloriosum eius sepulcrum habentur millia XII.
][
  / exquiro _-ere, -quisivi_: ask
  / oceanus _-i, m._: ocean
  / eminus: at a distance
  / exinde: from there
  / gloriosus _-a, -um_: glorious
][
  - After gubernante supply appulit, “he landed”. vestrae: perhaps veteris, “of the old see of Iria”.
  - Bifria: Bisria in López Ferreiro’s version and in passage #see("ulla"). Volia is probably the Ulla.
  - The way from the sea to the tomb is thus 10 and 12 miles, 22 in all.
]

#section[12. Bishop Sisnando on the Sacred Mountain][From the charter of 914 by which Bishop Sisnando I founded a monastery on the mountain of the dragon and the bulls (LF 186).]

// 96
#passage()[
  #fol[LF 186] Labore nostro et expensa nostra in monte, quod quondam Illicinus dictus est, post adventum sancti Iacobi Mons Sacer est appellatus, qui a septem pontificibus, discipulis beati Iacobi, aspersus sacramento salis et aquae, et ab omni spurcitia diaboli et flatu pestiferi draconis purgatus. In ipsius ergo montis cacumine aedificamus monasterium sub norma sancta.
][
  / expensa _-ae, f._: expense
  / sacramentum _-i, n._: sacrament
  / sal _salis, m._: salt
  / spurcitia _-ae, f._: filth
  / diabolus _-i, m._: devil
  / pestifer _-era, -erum_: deadly
  / purgo _-are_: cleanse
  / cacumen _-inis, n._: top
  / monasterium _-ii, n._: monastery
][
  - quod: for qui. With aspersus and purgatus supply est.
  - The story is told in passages #see("dragon") to #see("illicinus").
]

#section[13. Almanzor at Compostela][In 997 Almanzor, the general who ruled Muslim Spain, plundered Compostela. Three writers tell that he left the tomb alone. The first is Rodrigo, archbishop of Toledo in the 13th century, _De rebus Hispaniae_ 5.16 (AS 17).]

// 97
#passage()[
  #fol[AS 17] Igitur anno XIII Almanzor, resumpto exercitu, ingressus est per eam partem Gallaeciae quae dicitur Portugale, munitiones et civitates hostiliter devastando. Cumque ad maritima pervenisset, etiam civitatem et ecclesiam beati Iacobi devastavit; sed fulgure territus ab eo loco, ubi esse corpus Apostoli credebatur, abstinuit; quod tamen proposuerat violare.
][
  / resumo _-ere, -sumpsi, -sumptum_: take up again
  / Portugale _-is, n._: Portugal (adj. Portugalensis)
  / munitio _-onis, f._: fortification
  / hostiliter: as an enemy
  / devasto _-are_: lay waste
  / maritima _-orum, n._: the coast
  / fulgur _-uris, n._: lightning
  / terreo _-ere, -ui, -itum_: frighten
  / abstineo _-ere, -ui_: keep away
  / propono _-ere, -posui_: intend
  / violo _-are_: violate
][
  - credebatur: “was believed”. Cuperus prints the word in capitals. He thinks that Rodrigo wrote so cautiously out of rivalry with Compostela.
]

// 98
#passage()[
  Nihilominus tamen campanas minores in signum victoriae secum tulit, et in mesquita Cordubensi pro lampadibus collocavit, quae longo tempore ibi fuerunt. Almanzor autem cum suo exercitu percussus a Domino pro scelere sacrilegii dignam sustinuit ultionem: nam qui sanctum locum Apostoli profanarat, immunda sui plaga, scilicet dysenteria, fere totus exercitus est consumptus; reliqui morte subitanea perierunt.
][
  / nihilominus: nevertheless
  / campana _-ae, f._: bell
  / mesquita _-ae, f._: mosque
  / Cordubensis _-e_: of Córdoba
  / lampas _-adis, f._: lamp
  / percutio _-ere, -cussi, -cussum_: strike
  / scelus _-eris, n._: crime
  / sacrilegium _-ii, n._: sacrilege
  / sustineo _-ere, -ui_: undergo
  / ultio _-onis, f._: vengeance
  / profano _-are_: desecrate
  / immundus _-a, -um_: foul
  / plaga _-ae, f._: blow, affliction
  / dysenteria _-ae, f._: dysentery
  / subitaneus _-a, -um_: sudden
  / pereo _-ire, -ii_: perish
][
  - nam qui … profanarat: the sentence changes course: “for, because he had desecrated the place, almost his whole army was consumed”. profanarat: for profanaverat.
]

// 99
#passage(head: [The same raid in the _Historia Compostellana_ (AS 17–18)])[
  Interea Rudericus Velasqui et pater praefati episcopi cum ceteris consulibus terrae huius Sarracenos cum duce eorum Almezor in partes istas duxit; qui Compostellam venientes maiorem partem parietis beati Iacobi ecclesiae, praeter eius sacratissimum altare, penitus destruxerunt. Igitur beatissimus Iacobus, volens ne ab ecclesia sua, quam ipsi tantae superbiae calce oppresserant, impune evaderent, tanto dysenteriae morbo eos percussit, quod, mortuis eorum quampluribus, perpauci ad propria redierunt.
][
  / interea: meanwhile
  / consul _-ulis, m._: here: count
  / paries _-etis, m._: wall
  / superbia _-ae, f._: pride
  / calx _calcis, f._: heel
  / opprimo _-ere, -pressi_: crush
  / impune: unpunished
  / morbus _-i, m._: disease
  / quamplures, quamplurimi: very many
  / perpauci _-ae, -a_: very few
][
  - praefati episcopi: Bishop Pelagius of Compostela (10th century), says Cuperus. A Christian count leads the Saracens in.
  - volens ne … evaderent: classical nolens eos evadere.
  - tanto … quod: tanto … ut.
]

// 100
#passage()[
  Cumque dux eorum Almezor interna #fol[AS 18] consideratione tantae ultionis periculo suos acrius concuti conspiceret, quisnam esset ille, cuius aula eorum impetu iam fere destructa esset, sui itineris ductores fertur consuluisse; quorum nimirum responsione Iacobum scilicet, unum ex discipulis filii Mariae virginis (cuius nomen apud eos ebni Mariae nuncupatur), ibidem certissime tumulari comperiens,
][
  / internus _-a, -um_: inward
  / concutio _-ere_: shake
  / ductor _-oris, m._: guide
  / consulo _-ere, -ui_: consult, ask
  / nimirum: of course
  / responsio _-onis, f._: answer
  / nuncupo _-are_: call
][
  - Order: ductores sui itineris consuluisse fertur, quisnam esset ille.
  - ebni Mariae: Arabic ibn Maryam, “son of Mary”, the name of Jesus in the Qur’an.
]

// 101
#passage()[
  ac tantae audaciae poenitudinem gerens, fugam obstinate iniit, et in fugiendo repentino languore percussus, apud Metinam Celim, ubi sepultus est, animam suam sinui Mahometino infeliciter commendavit.
][
  / audacia _-ae, f._: daring
  / poenitudo _-inis, f._: repentance
  / gero _-ere_: carry; here: feel
  / obstinate: stubbornly
  / repentinus _-a, -um_: sudden
  / languor _-oris, m._: weakness, illness
  / Metina Celim: Medinaceli, in Castile
  / sinus _-us, m._: bosom
  / Mahometinus _-a, -um_: of Muhammad
  / infeliciter: unhappily
  / commendo _-are_: commend, entrust
][
  - Almanzor died in 1002, five years after the raid.
]

// 102
#passage(head: [The same raid, perhaps, in the chronicle of Sampiro of Astorga (AS 18)])[
  Interim rex Alcorexi cum multis agminibus Agarenorum per Portugalensem terram intravit Gallaeciam, et Compostellam venit, et totam ipsam terram depopulavit. Ad ecclesiam ergo sive et sepulcrum beati Iacobi cum magna audacia accedere voluit; sed Deo annuente territus rediit. Sed Rex noster caelestis non est oblitus Christianam plebem; misit in Agarenis infirmitatem ventris, et nemo ex eis unus remansit, qui rediret in patriam unde venerat.
][
  / interim: meanwhile
  / agmen _-inis, n._: army, troop
  / Agareni _-orum, m._: Hagarenes, descendants of Hagar: Arabs
  / depopulo _-are_: lay waste
  / infirmitas _-atis, f._: weakness, illness
][
  - Alcorexi: Cuperus thinks that this is Almanzor under another name, or that a copyist has garbled the name.
  - sive et: the margin of the printing suggests sive ad.
]

#section[14. Pope John X writes to the bishop][From the _Annals_ of Cardinal Baronius, under the year 918. He retells the “Acts of Compostela” in his own, classical Latin (AS 18).]

// 103
#passage()[
  Eadem Compostellana Acta docent quod Ioannes Papa, ut qui ex pluribus delictis conscientia sauciatus animi dolore languesceret, inter alia salutis suae remedia illud excogitavit, ut nomine suo legatum mitteret Compostellam ad venerandum corpus Iacobi apostoli. Cum et literas dedit ad dictum eiusdem loci episcopum sanctum Sisenandum, ut iuges preces pro se funderet apud eumdem sanctum Apostolum, ut propitius sibi esset in hac vita, et in hora obitus sui.
][
  / delictum _-i, n._: sin
  / conscientia _-ae, f._: conscience
  / saucio _-are_: wound
  / languesco _-ere_: grow weak
  / remedium _-ii, n._: remedy
  / excogito _-are_: think out
  / legatus _-i, m._: envoy
  / literae _-arum, f._: letter (litterae)
  / iugis _-e_: unceasing
  / fundo _-ere_: pour out
  / propitius _-a, -um_: gracious
][
  - ut qui … languesceret: “since he was languishing”.
  - Cum et: perhaps for Tum et, “then he also” (my guess).
  - propitius sibi: the Apostle is to be gracious to the pope.
]
