// The old Spanish (Mozarabic) liturgy of St James: reading text with vocabulary.
// Compile with: typst compile mozarabic-james-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Old Spanish Liturgy of St James", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number of the printing, at the place where the new page starts.
#let fol(it) = box(text(size: 7.5pt, fill: quiet, baseline: -0.35em)[\[#it\]])

// Bold first letter of a line, for the hidden prayer in the last hymn.
#let ini(it) = strong(it)

// Marks for the verse and the answer of a chant.
#let ver = text(size: 0.72em, fill: quiet)[V.]
#let ans = text(size: 0.72em, fill: quiet)[R.]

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
  #text(size: 17pt)[The Old Spanish Liturgy of St James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Chants, prayers and hymns for his feast in the Mozarabic rite, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. The texts run from easy to hard: chants from the Bible, then prose prayers, then two hymns. The last hymn is the hardest, and the most important for James and Spain. The prayers and hymns allude to the _Latin Passion of James_, so it helps to have read that first.

  *The Mozarabic rite* is the old liturgy of Spain. Toledo kept it after the rest of the country had changed to the Roman rite. It has the feast of James on 30 December, after that of his brother John.

  *What to look for.* The prayers retell scenes from the Passion. They also take James son of Zebedee for the writer of the New Testament Letter of James, and quote that letter as his teaching. Only the last hymn speaks of Spain. No text here mentions the transfer of his body or his tomb.

  #colbreak()
  *The texts* are transcribed by Claude, who also wrote the vocabulary and notes. Small numbers show the pages of the printings:
  - #fol[AS 99] _Acta Sanctorum_, July VI, the treatise of J. Pinius: chants of Vespers and the Mass. Proofread twice.
  - #fol[BG 1308] _Breviarium Gothicum_, in Migne, _Patrologia Latina_ 86: Matins.
  - #fol[F 72] M. Férotin, _Le Liber mozarabicus sacramentorum_ (1912): the prayers of the Mass, from a manuscript in Toledo that he dates to the 9th century.
  - #fol[AH 185] C. Blume, _Analecta hymnica_ XXVII (1897): the hymns.
  The last three were proofread once. The manuscripts make sense in many places where the printed service books do not. The other readings are in `mozarabic-james-latin.md`.

  *Left out:* closing formulas, refrains when they return, and prayers that are the same every day.

  *Spelling.* As in the other booklets: _ae_ and _oe_, _v_ for the consonant, _i_ for _j_, modern punctuation. #ver marks the verse of a chant, #ans the answer.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / aeternus _-a, -um_: eternal; in aeternum: for ever
  / apostolus _-i, m._: apostle
  / daemon _-onis, m._, daemonium _-ii, n._: demon
  / doctrina _-ae, f._: teaching
  / fides _-ei, f._: faith
  / Iacobus _-i, m._: James
  / iustus _-a, -um_: just, righteous
  ], glosses[
  / martyrium _-ii, n._: martyrdom
  / passio _-onis, f._: suffering, death of a martyr
  / saeculum _-i, n._: age; world; _pl._ eternity
  / sanctus _-a, -um_: holy; _as noun:_ saint
  / sequor _sequi, secutus_: follow
  / virtus _-utis, f._: power
  / Zebedaeus _-i, m._: Zebedee, father of James and John
  ])
]

#pagebreak(weak: true)
#section[1. Chants of the office and the Mass][Nearly all the words come from the Bible, but often not in the wording of the Vulgate. They are meant for any apostle or martyr, not only for James. Psalm numbers are those of the Vulgate.]

// 1
#passage(head: [Vespers, the evening office])[
  #fol[AS 99] Exortum est in tenebris lumen rectis corde. #ans Misericors et miserator et iustus Dominus. #ver Directam fecit viam iustorum, et praeparavit iter sanctorum.
][
  / exorior _-iri, -ortus_: rise
  / tenebrae _-arum, f. pl._: darkness
  / lumen _-inis, n._: light
  / rectus _-a, -um_: straight, upright
  / cor _cordis, n._: heart
  / misericors _-cordis_: merciful
  / miserator _-oris, m._: one who shows pity
  / directus _-a, -um_: straight
  / praeparo _-are_: make ready
][
  - rectis corde: “for the upright in heart”.
  - Ps 111:4. For the verse, compare Isa 26:7.
]

// 2
#passage()[
  Iustorum animae in manu Dei sunt, et non tanget illos tormentum mortis. Alleluia. #ver Visi sunt oculis insipientium mori, et aestimata est malitia exitus illorum; illi autem sunt in pace.
][
  / anima _-ae, f._: soul; life
  / tango _-ere_: touch
  / tormentum _-i, n._: torture, torment
  / insipiens _-entis_: foolish
  / morior _mori_: die
  / aestimo _-are_: judge, think
  / malitia _-ae, f._: badness, misfortune
  / exitus _-us, m._: departure, death
][
  - Wis 3:1–3.
  - visi sunt … mori: “they seemed to die”.
  - aestimata est malitia: “was thought a misfortune”. The Vulgate has afflictio.
]

// 3
#passage()[
  Dabo sanctis meis regnum in Hierusalem: lignum enim vitae in odorem unguenti. Et non laborabunt, neque fatigabuntur. #ver Qui confidunt in Domino, sicuti mons Syon: non commovebitur in aeternum, qui habitat in Hierusalem.
][
  / lignum _-i, n._: wood, tree
  / odor _-oris, m._: scent, fragrance
  / unguentum _-i, n._: ointment
  / laboro _-are_: toil, suffer
  / fatigo _-are_: tire out
  / confido _-ere_: trust
  / Syon: Zion, the hill of Jerusalem
  / commoveo _-ere_: shake
][
  - The first two sentences are from 4 Ezra 2:10–12, an apocryphal book.
  - in odorem unguenti: “to give the fragrance of ointment”.
  - The verse is Ps 124:1.
]

// 4
#passage()[
  Sanguinem sanctorum requiram, dicit Dominus. Et habitabo cum eis in regno meo. Alleluia, alleluia. #ver Fidelis Dominus in verbis suis, et sanctus in omnibus operibus suis.
][
  / sanguis _-inis, m._: blood
  / requiro _-ere_: ask back, call to account for
  / fidelis _-e_: faithful
  / opus _-eris, n._: work, deed
][
  - sanguinem … requiram: “I will ask for an account of the blood”, from those who shed it.
  - The verse is Ps 144:13.
]

// 5
#passage()[
  #fol[AS 100] Redemptorem mundi, Dominum nostrum Iesum Christum, cum omni supplicatione rogemus, ut per gratiam ipsius, et per intercessionem sanctae Mariae virginis et genitricis suae, et per intercessionem sancti martyris sui Iacobi apostoli, nobis remissionem peccatorum et pacem propitius donare dignetur.
][
  / redemptor _-oris, m._: redeemer
  / supplicatio _-onis, f._: entreaty
  / rogo _-are_: ask, ask for
  / gratia _-ae, f._: grace, favour
  / intercessio _-onis, f._: intercession, pleading
  / genitrix _-icis, f._: mother
  / remissio _-onis, f._: forgiveness
  / peccatum _-i, n._: sin
  / propitius _-a, -um_: gracious
  / dono _-are_: give
  / dignor _-ari_: be so good as to
][
  - A prayer, not a chant. It is the only text of Vespers besides the hymn that names James and does not come back in the Mass.
  - propitius: translate as an adverb, “graciously”.
]

// 6
#passage()[
  Gaudium sempiternum super caput sanctorum. Laus et iucunditas apprehendet eos. Alleluia, alleluia. #ver Beati qui custodiunt iustitiam, et faciunt iudicium in omni tempore.
][
  / gaudium _-ii, n._: joy
  / sempiternus _-a, -um_: everlasting
  / laus _laudis, f._: praise
  / iucunditas _-atis, f._: gladness
  / apprehendo _-ere_: take hold of
  / custodio _-ire_: guard, keep
  / iudicium _-ii, n._: judgement, justice
][
  - Compare Isa 35:10. The verse is Ps 105:3.
]

// 7
#passage(head: [Matins, the night office])[
  #fol[BG 1308] Dedit eis Dominus potentiam regni adversus eos qui persequebantur illos. Et fuit illis in velamento diei, et in luce stellarum tota nocte. #ver Misit verbum suum, et sanavit eos, et eripuit eos de interitu eorum.
][
  / potentia _-ae, f._: power
  / adversus _+ acc._: against
  / persequor _-sequi_: pursue, persecute
  / velamentum _-i, n._: covering, shelter
  / stella _-ae, f._: star
  / sano _-are_: heal
  / eripio _-ere, -ripui_: snatch away, rescue
  / interitus _-us, m._: ruin, destruction
][
  - From Wis 10:14 and 17, on Joseph and on Israel in the desert. There the subject is Wisdom.
  - in velamento diei: “as a shelter by day”.
  - The verse is Ps 106:20.
]

// 8
#passage(name: "rosae")[
  Venite ad me, omnes sancti mei, dicit Dominus: vindemiate fructum laborum vestrorum, germen iustitiae. Cuius odor est magnus, sicut odor liliorum et rosarum in tempore suo. #ver Venite, filii, audite me: timorem Domini docebo vos.
][
  / vindemio _-are_: gather (grapes)
  / fructus _-us, m._: fruit
  / labor _-oris, m._: toil
  / germen _-inis, n._: shoot, crop
  / lilium _-ii, n._: lily
  / timor _-oris, m._: fear
][
  - in tempore suo: “in their season”.
  - The verse is Ps 33:12.
]

// 9
#passage(name: "ossa")[
  Sanctorum ossa germinabunt de loco suo. Et nomina eorum sicut lilia munda floruerunt. #ver O Domine, salvos nos fac; o Domine, bona prosperare.
][
  / os _ossis, n._: bone
  / germino _-are_: sprout
  / mundus _-a, -um_: clean, pure
  / floreo _-ere, -ui_: bloom
  / salvum facio: save
  / prosperor _-ari_: give success
][
  - Compare Sir 46:14–15, on the judges of Israel.
  - The verse is Ps 117:25. prosperare is an imperative.
]

// 10
#passage()[
  #fol[BG 1309] Sancti qui certamen habuerunt pro fide, inimicus in eis potestatem non habebit, quia clamaverunt una voce dicentes: Sanctus Deus, Sanctus fortis, exaudi nos; Sanctus immortalis, miserere nobis. #ver Vidi in caelo turbam magnam, quam dinumerare nullus poterat, et clamabant voce magna dicentes.
][
  / certamen _-inis, n._: contest, struggle
  / inimicus _-i, m._: enemy
  / potestas _-atis, f._: power
  / exaudio _-ire_: hear (a prayer)
  / immortalis _-e_: immortal
  / misereor _-eri_: have mercy
  / turba _-ae, f._: crowd
  / dinumero _-are_: count
][
  - Sancti qui … in eis: “The saints who …: in them the enemy will have no power”.
  - Sanctus Deus … nobis is an old Greek prayer, the Trisagion.
  - The verse is from Rev 7:9–10. After dicentes, Sanctus Deus is sung again.
]

// 11
#passage(head: [The Mass])[
  #fol[AS 100] Haec dicit Dominus: Ego tuli te, et fui tecum. Alleluia. Et interfeci omnes inimicos tuos. Alleluia. Fecique tibi nomen grande. Alleluia, alleluia. #ver Beatus vir, qui timet Dominum: in mandatis eius cupit nimis.
][
  / interficio _-ere, -feci_: kill
  / beatus _-a, -um_: blessed, happy
  / timeo _-ere_: fear
  / mandatum _-i, n._: command
  / cupio _-ere_: desire
  / nimis: too much; _here:_ greatly
][
  - 2 Sam 7:8–9, God to David. The printing has sui for fui.
  - The verse is Ps 111:1.
  - in mandatis … cupit: “has his delight in his commands”.
]

// 12
#passage()[
  Posuisti, Domine, super caput eius coronam de lapide pretioso. #ver Super salutare tuum, Domine, exsultabit vehementer. Desiderium animae eius tribuisti ei, et voluntate labiorum eius non fraudasti eum.
][
  / corona _-ae, f._: crown
  / lapis _-idis, m._: stone
  / pretiosus _-a, -um_: precious
  / salutare _-is, n._: help, salvation
  / exsulto _-are_: rejoice
  / vehementer: greatly
  / desiderium _-ii, n._: longing
  / tribuo _-ere, -ui_: give
  / voluntas _-atis, f._: will, wish
  / labium _-ii, n._: lip
  / fraudo _-are_: cheat, deprive
][
  - Ps 20:2–4.
  - Sung between the readings. They are Wis 4:7–15; Acts 11:27–12:4, with the death of James; and Mark 10:32–45, where James and John ask to sit beside Christ.
  - fraudasti = fraudavisti.
]

// 13
#passage()[
  Alleluia. #ver Ecce servus meus, suscipiam eum; electus meus, complacuit sibi in illo anima mea.
][
  / ecce: see, here is
  / suscipio _-ere, -cepi_: take up, support
  / electus _-a, -um_: chosen; outstanding
  / complaceo _-ere, -ui_: please
][
  - Isa 42:1. complacuit sibi in illo: “has taken delight in him”.
]

// 14
#passage()[
  Fulgebit iustus sicut splendor firmamenti, et sicut stellae caeli dantes claritatem lucis, ita et iustus splendebit. #ver In perpetua aeternitate.
][
  / fulgeo _-ere_: shine
  / splendor _-oris, m._: brightness
  / firmamentum _-i, n._: vault of heaven
  / claritas _-atis, f._: clearness
  / splendeo _-ere_: shine
  / perpetuus _-a, -um_: unbroken, endless
  / aeternitas _-atis, f._: eternity
][
  - After Dan 12:3. Sung while the bread and wine are brought.
]

#section[2. Prayers of the Mass][In this rite nearly every prayer of the Mass changes with the feast. These nine were written for James. Their sentences are long: find the main verb first. Each prayer is headed by its name and its place in the Mass.]

// 15
#passage(head: [Missa, the call to prayer])[
  #fol[F 72] Vocantem nos ad se Iesum, dilectissimi, agnoscentes, qui beatissimum Iacobum apostolum retia componentem in navi ad se vocans, eiusdem nos postmodum spiritualibus doctrinis admonet atque docet, ut postulantes in fide nihil haesitemus:
][
  / dilectus _-a, -um_: beloved
  / agnosco _-ere_: recognise, acknowledge
  / rete _-is, n._: net
  / compono _-ere_: put in order, mend
  / navis _-is, f._: ship, boat
  / postmodum: afterwards
  / spiritualis _-e_: spiritual
  / admoneo _-ere_: urge
  / postulo _-are_: ask
  / haesito _-are_: hesitate, doubt
][
  - The main verb comes in the next passage. Begin: agnoscentes Iesum, vocantem nos ad se, “recognising Jesus, who calls us to himself”.
  - The call by the lake is from Mark 1:19–20.
  - eiusdem: James’s. The teaching is Jas 1:6, postulet autem in fide nihil haesitans.
]

// 16
#passage()[
  omni mentis intentione cum lacrimis eundem Dominum flagitemus, ut #fol[F 73] postulatio nostra apud eum ea nobis obtineat adimplere, quae ipso apostolo cognovimus edocente.
][
  / mens _mentis, f._: mind
  / intentio _-onis, f._: attention, effort
  / lacrima _-ae, f._: tear
  / flagito _-are_: beg, demand
  / postulatio _-onis, f._: request
  / obtineo _-ere_: obtain
  / adimpleo _-ere_: fulfil
  / cognosco _-ere, -novi_: get to know
  / edoceo _-ere_: teach (fully)
][
  - flagitemus: “let us beg”, the main verb.
  - ea nobis obtineat adimplere: “may obtain for us that we carry out those things”.
  - ipso apostolo … edocente: “from the teaching of the apostle himself”.
]

// 17
#passage(new-paragraph: true, head: [Alia, a second prayer])[
  Christe, cuius virtus atque potentia tantum in apostolo tuo Iacobo emicuit, ut in nomine tuo emissis ad se daemoniorum catervis potentialiter meruerit imperare:
][
  / emico _-are, -ui_: flash out, shine
  / emitto _-ere, -missus_: send out
  / caterva _-ae, f._: band, horde
  / potentialiter: with power
  / mereo, mereor _-ere, -eri_: deserve, be allowed
  / impero _-are + dat._: command
][
  - catervis: dative with imperare. In the Passion the magician Hermogenes sends demons to fetch James, but they have to obey James.
  - ad se: “to him”. The printed books have a se, “by him”.
  - Vespers has this prayer too.
]

// 18
#passage()[
  tu ecclesiam tuam ab adversantium impugnatione defende; ut virtute Spiritus exsuperando adversa, illius doctrinam opere compleat, cuius hodie exemplum piae passionis honorat.
][
  / adversor _-ari_: oppose
  / impugnatio _-onis, f._: attack
  / exsupero _-are_: overcome
  / adversa _-orum, n. pl._: adversity
  / compleo _-ere_: fulfil
  / exemplum _-i, n._: example
  / pius _-a, -um_: devout
  / honoro _-are_: honour
][
  - The subject of compleat and honorat is the church.
  - illius … cuius: “the teaching of him whose example … it honours today”.
  - opere: “in deed”. Compare Jas 1:22, “be doers of the word”.
]

// 19
#passage(head: [Post nomina, after the names of the living and the dead])[
  Suscipe, Iesu bone, in hoc natale Iacobi apostoli tui offerentium votum, et refrigerium praesta spiritibus defunctorum: ut eo apud te intercedente, et viventibus et defunctis tuae pietatis gratia impendatur, cuius doctrina duodecim tribuum commonitione edocetur.
][
  / natale _-is, n._: birthday
  / votum _-i, n._: vow, prayer, offering
  / refrigerium _-ii, n._: coolness, relief
  / praesto _-are_: grant
  / defunctus _-a, -um_: dead
  / intercedo _-ere_: plead for someone
  / pietas _-atis, f._: kindness, mercy
  / impendo _-ere_: spend, give
  / tribus _-us, f._: tribe
  / commonitio _-onis, f._: admonition
][
  - natale: the day on which a martyr dies is his birthday in heaven.
  - eo … intercedente, cuius: “while he pleads, whose teaching …”.
  - duodecim tribuum commonitione: “in his admonition to the twelve tribes”. The Letter of James is written “to the twelve tribes” (Jas 1:1). In the printed missal these words are spoilt.
]

// 20
#passage(head: [Ad pacem, before the kiss of peace])[
  Vivant in nobis, Iesu Domine, apostoli tui Iacobi praedicamenta doctrinae, quibus docemur illum esse beatum, qui inlatas tentationes valuerit supportare: quo dum praesentia mala patientissime toleraverimus, in pace et caritate, et nunc et in aeternum tecum sine fine vivamus.
][
  / praedicamentum _-i, n._: preaching
  / infero _-ferre, inlatus_: bring upon
  / tentatio _-onis, f._: trial, temptation
  / valeo _-ere, -ui_: be able
  / supporto _-are_: endure
  / praesens _-entis_: present
  / malum _-i, n._: evil, misfortune
  / patientissime: most patiently
  / tolero _-are_: bear
  / caritas _-atis, f._: love
][
  - Vivant: “may they live”.
  - Jas 1:12, “Blessed is the man who endures temptation”.
  - quo … vivamus: “so that we may live”.
]

// 21
#passage(head: [Inlatio, the great thanksgiving])[
  Dignum et iustum est nos tibi semper gratias agere, Domine sancte, Pater aeterne, omnipotens Deus, per Iesum Christum Filium tuum Dominum nostrum: in cuius nomine electus Iacobus, cum ad passionem traheretur, paralyticum ad se clamantem curavit,
][
  / dignus _-a, -um_: worthy, fitting
  / gratias ago: give thanks
  / omnipotens _-entis_: almighty
  / traho _-ere, tractus_: drag
  / paralyticus _-i, m._: paralysed man
  / curo _-are_: heal
][
  - Inlatio is what the Roman Mass calls the preface.
  - The healing on the way to the execution is in the Passion.
]

// 22
#passage(name: "compunxit")[
  atque hoc miraculo cor inludentis sibi ita compunxit, ut eum sacramentis instructum fidei faceret ad gloriam pervenire martyrii.
][
  / miraculum _-i, n._: miracle
  / inludo _-ere + dat._: mock
  / compungo _-ere, -punxi_: prick, move to repentance
  / sacramentum _-i, n._: sacrament
  / instruo _-ere, -structus_: equip, instruct
  / pervenio _-ire_: arrive, reach
][
  - inludentis sibi: “of the man who mocked him”. This must be the scribe Josias. In the Passion he puts the rope round James’s neck, is baptised by him, and is beheaded with him.
  - eum … faceret … pervenire: “made him reach”.
]

// 23
#passage(name: "occubuit")[
  Sicque ipse post #fol[F 74] in confessionem Filii tui capite desecto interemptus occubuit, perveniens ad eum in pace, pro quo hanc sustinuit passionem. Ipse est enim unigenitus Filius tuus, qui dedit animam suam redemptionem pro multis. Per quem nostris tu, Deus Pater, iubeas parcere iam delictis.
][
  / confessio _-onis, f._: profession of faith
  / deseco _-are, -sectus_: cut off
  / interimo _-ere, -emptus_: kill
  / occumbo _-ere, -cubui_: fall, die
  / sustineo _-ere, -ui_: bear, undergo
  / unigenitus _-a, -um_: only-begotten
  / redemptio _-onis, f._: ransom
  / parco _-ere + dat._: spare, forgive
  / delictum _-i, n._: offence, sin
][
  - post: here an adverb, “afterwards”.
  - dedit animam suam …: Mark 10:45, from the Gospel of this Mass. It is how Christ ends his answer to the sons of Zebedee.
  - iubeas parcere: “be pleased to forgive”.
]

// 24
#passage(name: "sanctus", head: [Post Sanctus, after the “Holy, holy, holy”])[
  Vere sanctus, vere benedictus Dominus noster Iesus Christus Filius: quem Iacobus relicto Zebedaeo patre ita secutus est, ut eum obnixe diligendo fieret electus in vita, mundus in conscientia, probabilis in doctrina.
][
  / vere: truly
  / benedictus _-a, -um_: blessed
  / relinquo _-ere, relictus_: leave
  / obnixe: with all one’s strength
  / diligo _-ere_: love
  / conscientia _-ae, f._: conscience
  / probabilis _-e_: approved, sound
][
  - sanctus, benedictus: supply est.
  - relicto … patre: Matt 4:22.
]

// 25
#passage(name: "truncato")[
  Postremo ita scientiam commendans ex opere, ut pro eo truncato interierit capite, quem pro se vel omnibus noverat animam posuisse.
][
  / postremo: finally
  / scientia _-ae, f._: knowledge
  / commendo _-are_: recommend, prove
  / trunco _-are_: cut off
  / intereo _-ire, -ii_: die
][
  - Order: ut truncato capite pro eo interierit, quem noverat pro se vel omnibus animam posuisse.
  - vel: here “and”. animam ponere: “lay down one’s life”.
]

// 26
#passage(head: [Post pridie, after the words of institution])[
  Subiuga, Deus, nostras tuo iugo cervices: ut onus tuum quod amantibus leve est, ita optabili devotione feramus, sicut Iacobus apostolus tuus innexa collo suo fune ad passionem tractus est laetabundus; ut sanctificans haec quae tibi offerimus, nos ipsos benedicas perceptione hostiae huius.
][
  / subiugo _-are_: bring under the yoke
  / iugum _-i, n._: yoke
  / cervix _-icis, f._: neck
  / onus _-eris, n._: burden
  / levis _-e_: light
  / optabilis _-e_: welcome; _here:_ willing
  / devotio _-onis, f._: devotion
  / innecto _-ere, -nexus_: tie round
  / collum _-i, n._: neck
  / funis _-is, m. and f._: rope
  / laetabundus _-a, -um_: full of joy
  / sanctifico _-are_: make holy
  / perceptio _-onis, f._: receiving
  / hostia _-ae, f._: offering, host
][
  - Matt 11:30, “my yoke is easy and my burden light”. The yoke on our necks answers to the rope round James’s neck.
  - amantibus: “for those who love”.
  - Vespers has the first half of this prayer, followed by passages #see("compunxit")–#see("occubuit").
]

// 27
#passage(head: [Ad orationem dominicam, before the Our Father])[
  Apostolo tuo Iacobo, Domine, edocente praemonemur ut si quis nostrum indiget sapientia, postulet a te, qui das omnibus affluenter et non improperas.
][
  / praemoneo _-ere_: advise beforehand
  / indigeo _-ere + abl._: lack
  / sapientia _-ae, f._: wisdom
  / affluenter: abundantly
  / impropero _-are_: reproach
][
  - Jas 1:5, almost word for word.
  - nostrum: “of us”.
]

// 28
#passage()[
  Sed quia ad te pervenire cupimus, per Christum, qui est virtus tua et sapientia, id agere praeoptamus: poscentes clementiam tuam, ut per eum, qui apud te advocatus factus est noster, et pervenire nos ad te facias, et orationem quam ipso Domino instruente didicimus, ad te introire permittas, proclamantes e terris: Pater …
][
  / praeopto _-are_: prefer, choose
  / posco _-ere_: ask, beg
  / clementia _-ae, f._: mercy
  / advocatus _-i, m._: advocate
  / oratio _-onis, f._: prayer
  / disco _-ere, didici_: learn
  / introeo _-ire_: enter
  / permitto _-ere_: allow
  / proclamo _-are_: call out
][
  - virtus tua et sapientia: 1 Cor 1:24. advocatus: 1 John 2:1.
  - et … facias, et … permittas: “both make us reach you and allow the prayer … to enter”.
  - Pater is the beginning of the Our Father.
]

// 29
#passage(head: [Benedictio, the blessing])[
  #fol[F 75] Christus Deus, Dei Patris Filius, quem Iacobus relicto patre in nave tota secutus est devotione cordis, indesinenter vos faciat suis inhaerere vestigiis. Amen.
][
  / indesinenter: without ceasing
  / inhaereo _-ere + dat._: cling to, keep to
  / vestigium _-ii, n._: footstep
][
  - faciat: “may he make you”.
  - The same blessing closes Vespers.
]

// 30
#passage()[
  Quique per hunc apostolum suum cultores daemonum convertit ad fidem, concedat vobis vana saeculi respuendo se in veritate diligere. Amen. Ut eius remuneremini praesidiis, cuius hodie triumphum excolitis passionis. Amen.
][
  / cultor _-oris, m._: worshipper
  / converto _-ere, -verti_: turn, convert
  / concedo _-ere_: grant
  / vanus _-a, -um_: empty, vain
  / respuo _-ere_: spit out, reject
  / veritas _-atis, f._: truth
  / remunero _-are_: reward
  / praesidium _-ii, n._: protection, help
  / triumphus _-i, m._: triumph
  / excolo _-ere_: celebrate
][
  - Quique = et qui, “and may he who …”.
  - se … diligere: “to love him”, Christ.
  - eius … cuius: James. Order: cuius passionis triumphum hodie excolitis.
]

#section[3. Two prayers of Matins][These stand in the breviary after the second and third antiphons, passages #see("rosae") and #see("ossa"). Much in them comes from the prayers of the Mass.]

// 31
#passage()[
  #fol[BG 1308] Sancte et misericors Deus, qui glorificaris in concilio sanctorum, magnusque metuendus super omnes gentes potentialiter exsistens; quem Iacobus relicto Zebedaeo patre ita secutus est, ut obnixe diligendo fieret electus in vita, mundus in conscientia, probabilis in doctrina;
][
  / glorifico _-are_: glorify
  / concilium _-ii, n._: assembly
  / metuendus _-a, -um_: to be feared
  / gens _gentis, f._: people, nation
  / exsisto _-ere_: be
][
  - glorificaris in concilio sanctorum: after Ps 88:8.
  - From quem on, compare passages #see("sanctus")–#see("truncato").
]

// 32
#passage()[
  postremo ita scientiam commendans ex opere, ut pro te truncato interierit capite, quem pro se vel omnibus noverit animam posuisse: tu, Domine, precibus nostris eius obtentu fave placatus, ut veniam nostrorum mereamur apud te obtinere delictorum.
][
  / prex _precis, f._: prayer
  / obtentus _-us, m._: pleading, intercession
  / faveo _-ere + dat._: favour, be kind to
  / placatus _-a, -um_: gentle, reconciled
  / venia _-ae, f._: forgiveness
][
  - pro te … quem: “for you, who, as he knew, laid down your life”.
  - eius obtentu: “through his intercession”.
  - Order: ut mereamur apud te obtinere veniam nostrorum delictorum.
]

// 33
#passage(new-paragraph: true)[
  Pretiosa est tuo, Domine, in conspectu mors sanctorum tuorum: qui ad te vocans Iacobum #fol[BG 1309] apostolum utique tuum in navi retia componentem, spiritualibusque doctrinis populos ut erudiret, elegisti, et pro effusione sui sanguinis laetaretur in caelo; petimus omnipotentiam tuam, ut, dum praesentia mala patientissime toleraverimus, et nunc et in aeternum in pace et caritate tecum sine fine vivamus.
][
  / conspectus _-us, m._: sight
  / utique: indeed
  / erudio _-ire_: teach
  / eligo _-ere, -legi_: choose
  / effusio _-onis, f._: shedding
  / laetor _-ari_: rejoice
  / peto _-ere_: ask, beg
  / omnipotentia _-ae, f._: almighty power
][
  - Ps 115:15, “Precious in the sight of the Lord is the death of his saints”.
  - Order: qui … elegisti, ut populos erudiret et laetaretur in caelo. petimus is the main verb.
  - omnipotentiam tuam: addressing God by his power, like “your majesty”.
]

#section[4. Hymn of Lauds][Lauds is the morning office. The hymn tells the story of the Passion: the magician Hermogenes has sent demons against James, but an angel has bound them in fiery chains. Blume knew it only from the breviary printed in 1502, where verses are missing and others are damaged. This is his corrected text. Each stanza has three lines of eleven syllables and one of five, like the Sapphic stanza of Horace, but without regard to long and short.]

// 34
#passage()[
  #fol[AH 185] Gaudeat cuncta pia plebs alumna, \
  resultet voce simul et canora, \
  pacis tenorem semper Christum roget \
  #h(1.5em) laudis honore.

  Veritas, vita, spes semper tranquilla \
  in tui almi Iacobique sancti \
  #text(fill: quiet)[. . .]
][
  / gaudeo _-ere_: rejoice
  / cunctus _-a, -um_: all, whole
  / plebs _plebis, f._: people
  / alumnus _-a, -um_: raised, taught by someone
  / resulto _-are_: resound
  / canorus _-a, -um_: tuneful
  / tenor _-oris, m._: unbroken course
  / honor _-oris, m._: honour
  / spes _-ei, f._: hope
  / tranquillus _-a, -um_: calm
  / almus _-a, -um_: kindly
][
  - plebs alumna: “the people, his pupils”.
  - Christum roget has two objects: “ask Christ for lasting peace”. The breviary has pacis fenore, “with the interest of peace”.
  - canora: the breviary has cruore, “with blood”.
  - After sancti at least one stanza is lost. It must have told how the demons came to James.
]

// 35
#passage()[
  “Iam cruciamur, ignibus cremamur, \
  #h(1.5em) catenis magnis.”

  “Magnus,” hic ait, “Dominusque noster, \
  dira resolve ignea catena; \
  nihil nocentes mihi nunc adferte \
  #h(1.5em) magum iniquum.”
][
  / crucio _-are_: torment
  / ignis _-is, m._: fire
  / cremo _-are_: burn
  / catena _-ae, f._: chain
  / ait: he says, said
  / dirus _-a, -um_: dreadful
  / resolvo _-ere_: release
  / igneus _-a, -um_: fiery
  / noceo _-ere + dat._: harm
  / adfero _-ferre_: bring
  / magus _-i, m._: magician
  / iniquus _-a, -um_: wicked, hostile
][
  - The demons speak first. In the Passion they say: angelus dei sanctus cathenis igneis religavit nos.
  - hic: James. First he prays: “Great one and our Lord, release them from …”. Then he speaks to the demons: adferte.
  - magum iniquum: Hermogenes. _Acta Sanctorum_ has magnum by mistake.
]

// 36
#passage()[
  Ad cuius iussum protinus currerunt, \
  eum iam vinctum ante pedes sistunt, \
  ut dimicetur, atque vindicentur, \
  #h(1.5em) et crucietur.
][
  / iussum _-i, n._: command
  / protinus: at once
  / vincio _-ire, vinctus_: bind
  / sisto _-ere_: place, set
  / dimico _-are_: fight
  / vindico _-are_: avenge
][
  - cuius: James’s. eum: Hermogenes.
  - currerunt = cucurrerunt.
  - dimicetur is impersonal: “that there may be a fight, and they be avenged, and he be tormented”. That is what the demons want. In the Passion James does not allow it, and has him untied.
]

// 37
#passage()[
  “Respice post hinc te habere patrem \
  quamquam iniquum generi humano; \
  Christum, quem negas creatorem esse, \
  #h(1.5em) verum agnosce.”

  “Verum agnosco,” ait, “salvatorem \
  teque exposco, sancte intercessor, \
  veniam credo Domino favente \
  #h(1.5em) te dare posse.”
][
  / respicio _-ere_: look, consider
  / posthinc, post hinc: from now on, after this
  / quamquam: although
  / genus _-eris, n._: race, kind
  / nego _-are_: deny
  / creator _-oris, m._: creator
  / salvator _-oris, m._: saviour
  / exposco _-ere_: beg
  / intercessor _-oris, m._: one who pleads for others
][
  - James, then Hermogenes.
  - te habere patrem: “that you have a father”, the devil. In the Passion James calls him inimicus generis humani, “the enemy of the human race”.
  - Order: credo te Domino favente veniam dare posse.
]

// 38
#passage()[
  Sustulit posthinc ferientis ulcus. \
  At collo fune tractus colligatur, \
  sic ab Herode, capite pectetur, \
  #h(1.5em) sic ordinatur.

  Et ducunt vinctum transeuntem vicum: \
  claudus ab eo quaerit alimentum, \
  cuius virtute surgit rectus, sanus \
  #h(1.5em) pergit ad horam.
][
  / tollo _-ere, sustuli_: take up, bear
  / ferio _-ire_: strike
  / ulcus _-eris, n._: sore, wound
  / colligo _-are_: tie up
  / pecto _-ere_: pay _(late Latin)_
  / ordino _-are_: order
  / transeo _-ire_: go through
  / vicus _-i, m._: street, village
  / claudus _-a, -um_: lame
  / quaero _-ere_: ask, seek
  / alimentum _-i, n._: food
  / surgo _-ere_: get up
  / sanus _-a, -um_: healthy
  / pergo _-ere_: go on
][
  - ferientis ulcus: “the wound from one who struck him”.
  - The second and third lines are uncertain. capite pectetur: “he must pay with his head”. Cardinal Lorenzana’s edition has plectitur, “is punished”.
  - In the Passion it is a paralysed man, who asks to be healed. The lame man who asks for alms is like the one in Acts 3:1–8.
  - ad horam: “at that moment”.
]

// 39
#passage()[
  Cum cernit tortor claudo gressum datum, \
  sic est adfatus: “Christus collaudetur, \
  cuius virtute aegris salus datur \
  #h(1.5em) per suos sanctos.”

  #fol[AH 186] Gloriam psallat chorus et resultet, \
  gloriam dicat, canat et revolvat, \
  nomine trino, deitate soli \
  #h(1.5em) sidera clament.
][
  / cerno _-ere_: see
  / tortor _-oris, m._: torturer
  / gressus _-us, m._: step, walking
  / adfor _-ari, -fatus_: speak to
  / collaudo _-are_: praise
  / aeger _-gra, -grum_: sick
  / salus _-utis, f._: health, salvation
  / psallo _-ere_: sing
  / chorus _-i, m._: choir
  / revolvo _-ere_: repeat
  / trinus _-a, -um_: threefold
  / deitas _-atis, f._: godhead
  / sidus _-eris, n._: star
][
  - tortor: he must be the scribe Josias of the Passion.
  - soli: dative. “To him who is threefold in name, one alone in godhead, let the stars cry out”.
]

#section[5. Hymn of Vespers, _O Dei verbum_][A poem of the years 783–788. It gives Spain to James as his part of the world, and calls him the country’s “golden head” and patron. Nearly every line has twelve syllables, with a pause after the fifth. The text is Blume’s, from manuscripts of the 10th and 11th centuries and the breviary of 1502. The language is difficult, and in stanzas 6–9 the manuscripts are so damaged that he often had to guess. The notes there give one possible meaning. The bold first letters form a hidden prayer, passage #see("acrostic").]

// 40
#passage()[
  #fol[AH 186] #ini[O] Dei verbum, patris ore proditum, \
  #ini[R]erum creator et verum principium, \
  #ini[A]uctor perennis, lux, origo luminis, \
  #ini[E]nixus alvo gloriosae virginis, \
  #ini[X]riste, tu noster revera Emanuel.
][
  / os _oris, n._: mouth
  / prodo _-ere, -ditus_: bring forth
  / principium _-ii, n._: beginning
  / auctor _-oris, m._: maker, author
  / perennis _-e_: everlasting
  / origo _-inis, f._: source
  / enitor _-niti, -nixus_: give birth to
  / alvus _-i, f._: womb
  / gloriosus _-a, -um_: glorious
  / revera: truly
][
  - enixus: here “born”.
  - Xriste: Christ written with the Greek letter chi, which looks like X.
  - Emanuel: “God with us” (Matt 1:23).
]

// 41
#passage()[
  #fol[AH 187] #ini[R]ex et sacerdos, cui sacri lapides \
  #ini[E]n ter quaterni, onychinus, achates \
  #ini[G]liscunt, beryllus, saphirus, carbunculus \
  #ini[V]el amethystus, sardius, topasius, \
  s#ini[M]aragdus, iaspis, ligurius, chrysolithus.
][
  / sacerdos _-otis, m._: priest
  / sacer _-cra, -crum_: holy
  / en: see
  / quaterni _-ae, -a_: four each, four at a time
  / glisco _-ere_: swell; _here:_ glow
  / onychinus: onyx
  / achates: agate
  / saphirus: sapphire
  / carbunculus: ruby
  / sardius: carnelian
  / topasius: topaz
  / smaragdus: emerald
  / iaspis: jasper
  / ligurius: a precious stone, perhaps amber
][
  - ter quaterni: three times four. The stones on the breastplate of the high priest (Exod 28:17–20) stand for the twelve apostles.
  - vel: “and”.
  - ligurius: so the manuscripts, as in Exodus. Blume prints iacinthus, which fits the verse better.
]

// 42
#passage()[
  #ini[R]iteque gemmis sol-dies duodecim \
  #ini[E]nitens horis, margaritis optimis, \
  #ini[G]liscitque mundo iam fugatis tenebris \
  #ini[E]t candelabro tibi superpositi \
  #ini[M]icant lucernis bis senis apostoli.
][
  / rite: duly, rightly
  / gemma _-ae, f._: jewel
  / eniteo _-ere_: shine
  / margarita _-ae, f._: pearl
  / fugo _-are_: put to flight
  / candelabrum _-i, n._: lampstand
  / superpono _-ere, -positus_: place on
  / mico _-are_: sparkle
  / lucerna _-ae, f._: lamp
  / seni _-ae, -a_: six each, six at a time
][
  - sol-dies: “sunlit day”. It shines with twelve hours as with jewels and pearls. Compare John 11:9, “Are there not twelve hours in the day?”
  - The apostles are twelve lamps on a stand (Matt 5:15). bis senis: two times six.
]

// 43
#passage()[
  #ini[P]etrusque Romam, frater eius Achaiam, \
  #ini[I]ndiam Thomas, Levi Macedoniam, \
  #ini[I]acobus Iebus et Aegyptum Zelotes, \
  #ini[V]artholomaeus tenens Lycaoniam, \
  #ini[M]athias Pontum et Philippus Gallias.
][
  / Achaia: southern Greece
  / Iebus: old name of Jerusalem
  / Lycaonia: region in Asia Minor
  / Pontus _-i, m._: region on the Black Sea
  / Galliae _-arum, f. pl._: Gaul
][
  - tenens: “holding”, for all of them.
  - frater eius: Andrew. Levi: Matthew. Iacobus: the other James. Zelotes: Simon the Zealot.
  - Without Judas (Thaddaeus) there are only eleven. The manuscript from Silos has him, with Edessa: Bartholomaeus Licaon, Iudas Edissae.
]

// 44
#passage()[
  #ini[M]agni deinde filii tonitrui \
  #ini[A]depti fulgent prece matris inclitae \
  #ini[U]trique rite culminis insignia, \
  #ini[R]egens Iohannes dextra solus Asiam, \
  #ini[E]iusque frater potitus Spania.
][
  / deinde: then
  / tonitruus _-i, m._: thunder
  / adipiscor _-ipisci, adeptus_: obtain
  / inclitus _-a, -um_: famous
  / uterque _utraque, utrumque_: each, both
  / culmen _-inis, n._: top, high rank
  / insignia _-ium, n. pl._: marks of honour
  / rego _-ere_: rule
  / dextra _-ae, f._: right hand
  / potior _-iri + abl._: gain
  / Spania _-ae, f._: Spain
][
  - filii tonitrui: Christ’s name for James and John (Mark 3:17).
  - Their mother asked that they should sit on his right and his left (Matt 20:20–23). Here they do: John on the right, in Asia, and James in Spain.
  - Spania: said as Espania, so that the line has twelve syllables.
]

// 45
#passage()[
  #ini[C]lari magistri lateri innoxii \
  #ini[A]sciti, dextram pacis unus foedere \
  #ini[T]ractus, sinistram alter in sententia; \
  #ini[U]trique regno bis electa pignora \
  #ini[M]itrati poli properant ad gloriam.
][
  / clarus _-a, -um_: bright, famous
  / magister _-tri, m._: teacher, master
  / latus _-eris, n._: side
  / innoxius _-a, -um_: innocent
  / ascisco _-ere, ascitus_: admit, take on
  / foedus _-eris, n._: treaty, covenant
  / sinistra _-ae, f._: left hand
  / sententia _-ae, f._: judgement, sentence
  / pignus _-oris, n._: pledge; child
  / mitratus _-a, -um_: crowned
  / polus _-i, m._: heaven
  / propero _-are_: hurry
][
  - “Admitted, innocent, to the side of the glorious master”. Blume guessed lateri and mitrati.
  - John is drawn to the right in peace, James to the left by a sentence of death (my reading).
  - _Acta Sanctorum_ has the senseless Mitridepoli for mitrati poli.
]

// 46
#passage()[
  #ini[A]dvectus, inquam, gloriosus praemio \
  #ini[E]lectus isthinc est absque martyrio, \
  #ini[X]risti vocatus Zebedaei Iacobus \
  #ini[A]postolatus iure implens debita \
  #ini[V]ictorque rapit passionis stigmata.
][
  / adveho _-ere, -vectus_: carry to
  / inquam: I say
  / praemium _-ii, n._: reward
  / isthinc: from there
  / absque _+ abl._: without
  / apostolatus _-us, m._: office of apostle
  / ius _iuris, n._: right, law; iure: rightly
  / impleo _-ere_: fulfil
  / debitum _-i, n._: duty, debt
  / rapio _-ere_: seize
  / stigma _-atis, n._: mark, wound
][
  - The “chosen one” is John, who died without martyrdom. James took the wounds of suffering. est absque is Blume’s guess.
  - Xristi vocatus: “the one called by Christ”. Zebedaei: son of Zebedee.
]

// 47
#passage()[
  #ini[D]ivino quippe obsitus suffragio \
  #ini[I]dem magorum sontes iras, daemonum \
  #ini[C]oercens virus punit aemulantium, \
  #ini[V]ivaxque demum stolido oraculum \
  #ini[I]nsigne datur, paenitens cor credulum.
][
  / quippe: for, indeed
  / obsitus _-a, -um_: covered
  / suffragium _-ii, n._: support
  / sons _sontis_: guilty
  / coerceo _-ere_: restrain
  / virus _-i, n._: poison
  / punio _-ire_: punish
  / aemulor _-ari_: envy, rival
  / vivax _-acis_: full of life
  / demum: at last
  / stolidus _-a, -um_: foolish
  / oraculum _-i, n._: divine word
  / insignis _-e_: remarkable
  / paeniteo _-ere_: repent
  / credulus _-a, -um_: believing
][
  - idem: James. He restrains and punishes the “guilty rage of the magicians, the poison of envious demons”.
  - The “fool” must be Hermogenes. He receives a life-giving word from God: a repentant, believing heart.
]

// 48
#passage()[
  #ini[P]erplexus enim voti compos commoda \
  #ini[R]ite petenti aegro adminicula, \
  #ini[O]ptanti pandit fidei charismata \
  #ini[B]exillo pacis ad salutis copiam \
  #ini[E]nseque functus se communit gloria.
][
  / perplexus _-a, -um_: entangled
  / compos _-potis + gen._: having gained
  / commodus _-a, -um_: useful
  / adminiculum _-i, n._: support, help
  / opto _-are_: wish
  / pando _-ere_: spread out, open
  / charisma _-atis, n._: gift of grace
  / vexillum _-i, n._: banner
  / copia _-ae, f._: plenty
  / ensis _-is, m._: sword
  / fungor _-i, functus_: complete; _here:_ die
  / communio _-ire_: strengthen, arm
][
  - perplexus: tied with the rope (my guess).
  - pandit has two objects. To the sick man he opens helpful support, to the man who wishes it the gifts of faith. The second must be Josias, who was baptised on the way.
  - bexillo = vexillo, for the hidden prayer.
  - ense functus: “killed by the sword”.
]

// 49
#passage()[
  #ini[O] vere digne sanctior apostole, \
  #ini[C]aput refulgens aureum Spaniae \
  #ini[T]utorque nobis et patronus vernulus, \
  #ini[V]itando pestem esto salus caelitus, \
  #ini[O]mnino pelle morbum, ulcus, facinus.
][
  / digne: deservedly
  / refulgeo _-ere_: shine brightly
  / aureus _-a, -um_: golden
  / tutor _-oris, m._: protector
  / patronus _-i, m._: patron
  / vernulus _-a, -um_: native, of the house
  / vito _-are_: avoid; _here:_ keep away
  / pestis _-is, f._: plague
  / caelitus: from heaven
  / omnino: altogether
  / pello _-ere_: drive away
  / morbus _-i, m._: disease
  / facinus _-oris, n._: crime
][
  - aureum is missing in the printed breviary. Compare Dan 2:38, tu es caput aureum.
  - Spaniae: again said as Espaniae.
  - esto: “be!”
]

// 50
#passage()[
  #fol[AH 188] #ini[A]desto favens gregi pio credito \
  #ini[M]itisque pastor, regi, clero, populo \
  #ini[O]pe superna, ut fruamur gaudia, \
  #ini[R]egna potiti vestiamur gloria, \
  #ini[E]terna per te evadamus tartara.
][
  / adsum _-esse_: be near, help
  / grex _gregis, m._: flock
  / credo _-ere, creditus_: entrust; believe
  / mitis _-e_: gentle
  / pastor _-oris, m._: shepherd
  / clerus _-i, m._: clergy
  / ops _opis, f._: help
  / supernus _-a, -um_: from on high
  / fruor _frui_: enjoy
  / vestio _-ire_: clothe
  / evado _-ere_: escape
  / tartara _-orum, n. pl._: hell
][
  - regi: the king is Mauregatus. He is also in the hidden prayer. So the manuscript from Silos, it seems. The other sources have gregi, “to the flock”.
  - fruor and potior here take an accusative.
  - eterna = aeterna.
]

// 51
#passage()[
  #ini[P]raesta, quaesumus, unica potentia, \
  #ini[R]eplensque globi cunctam solus machinam, \
  #ini[E]terna cui laus et clementia, \
  #ini[B]irtus perennis, ingens adest gloria \
  #ini[E]t honor iugis affatim per saecula.
][
  / quaesumus: we pray
  / unicus _-a, -um_: one, only
  / repleo _-ere_: fill
  / globus _-i, m._: globe, world
  / machina _-ae, f._: structure
  / ingens _-entis_: immense
  / iugis _-e_: continual
  / affatim: amply
][
  - The stanza is addressed to God.
  - cui … adest: “to whom belongs”.
  - birtus = virtus. In Spain _b_ and _v_ sounded alike.
]

// 52
#passage(name: "acrostic", head: [The hidden prayer])[
  O raex regum, regem piium Maurecatum aexaudi, cui probe oc tuo amore prebe.
][
  / Maurecatus _-i, m._: Mauregatus
  / probe: well, kindly
  / praebeo _-ere_: give, grant
][
  - “O King of kings, hear the pious king Mauregatus, and kindly grant him this by your love.” The spelling is that of the time: raex = rex, piium = pium, aexaudi = exaudi, oc = hoc, prebe = praebe.
  - Mauregatus was king of Asturias, in the north of Spain, from 783 to 788. James’s tomb is said to have been found after that, under King Alfonso II (791–842).
]
