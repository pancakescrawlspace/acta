// The monk of Fleury on the transfer of James: reading text with vocabulary.
// Compile with: typst compile transfer-fleury-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Monk of Fleury on the Transfer of James", author: ())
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
  #text(size: 17pt)[The Monk of Fleury on the Transfer of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    A festal account from Fleury (Saint-Benoît-sur-Loire), perhaps of about 1005, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[LF 193] show where a new page of the printing starts.

  *The text* was first printed by Jean du Bois (_Bibliotheca Floriacensis_, part II), and from there by A. López Ferreiro (LF), _Historia de la Santa A. M. Iglesia de Santiago de Compostela_ I (1898), pp. 192–202. The writer does not give his name. F. Fita thought of the monk Aimoin and the year 1005. Claude transcribed López Ferreiro’s text, proofread it twice against the page images, corrected misprints, and added modern punctuation, passages and headings. The transcription and the list of corrections are in `transfer-of-james-latin.md`. Claude also wrote the vocabulary and notes.

  *What is different here.* This account does not say that James ever preached in Spain. It gives the leading part to Ctesiphon, whom the apostles send there as bishop. The voyage takes six days. Then the body flies through the air to its tomb, and the king is killed by the fall of a vaulted fountain, not of a bridge.

  #colbreak()
  *Reading this Latin.* The grammar is mostly classical, but the sentences are long and full of participles.
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - Find the main verb first. It often stands in the middle, with a noun after it: _direxerunt viros_.
  - An adjective can stand far from its noun: _apostolica … interveniente … gratia_.
  - Superlatives are very frequent: _sanctissimus_ is often no more than “holy”.
  - Ablatives absolute follow one another. Translate them with “when” or “after”.
  - _quatenus_ and _quo_ can mean “so that”. _quod_ and _quia_ can introduce a reported statement, “that”.
  - The ablative of the gerund often stands for a present participle: _orando_, “praying”.
  - The writer quotes the Bible all the time, mostly from memory. The notes give the places, with the modern numbers of the Psalms in brackets.

  *Spelling.* As in the other booklets on the transfer: _ae_ and _oe_, _v_ for the consonant, _i_ for _j_. Other spellings are kept, such as _ocyus_ (ocius) and _solicite_ (sollicite).
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / apostolus _-i, m._: apostle; apostolicus: of the apostle
  / beatus _-a, -um_: blessed; as a title: Saint
  / caelestis _-e_: heavenly
  / claritas _-atis, f._: brightness, glory
  / Ctesiphon _-ontis, m._: the leader of the seven first bishops of Spain
  / discipulus _-i, m._: disciple
  / etenim, namque, quippe, siquidem: for, indeed
  / fides _-ei, f._: faith; fideles _-ium, m._: the faithful
  / Gallaecia _-ae, f._: Galicia
  / gloriosus _-a, -um_: glorious
  / Iacobus _-i, m._: James
  ], glosses[
  / Luparia, Lupa _-ae, f._: the lady who owns the land
  / mirus, mirandus, mirabilis: wonderful
  / munus _-eris, n._: gift
  / omnipotens _-entis_: almighty
  / pius _-a, -um_: kind; devout; pietas: kindness, mercy
  / praedicatio _-onis, f._: preaching
  / salus _-utis, f._: health; salvation
  / signum _-i, n._: sign; miracle
  / translatio _-onis, f._: transfer
  / venerabilis, venerandus: venerable
  / virtus _-utis, f._: power; virtue; miracle
  ])
]

#pagebreak(weak: true)
#section[1. The apostle’s death][LF 192–193.]

// 1
#passage()[
  #fol[LF 192] Igitur post admirandam et adorandam Domini nostri Iesu Christi in caelos ascensionem, antequam sancti Apostoli praedicationis gratia secundum Domini Iesu praeceptum dispergerentur in mundum, Deo dilectus apostolus Iacobus, omnium Apostolorum primus, velut athleta fortissimus, martyrii coronam suscepit promptissimus, ab Herode nequissimo rege interemptus.
][
  / admiror _-ari_: wonder at
  / adoro _-are_: worship
  / ascensio _-onis, f._: ascension
  / gratia _-ae, f._: grace; _gen. + _ gratia: for the sake of
  / secundum _+ acc._: according to
  / praeceptum _-i, n._: command
  / dispergo _-ere_: scatter
  / dilectus _-a, -um_: beloved
  / velut: as, like
  / athleta _-ae, m._: champion
  / martyrium _-ii, n._: martyrdom
  / suscipio _-ere, -cepi, -ceptum_: receive
  / promptus _-a, -um_: ready, eager
  / nequissimus _-a, -um_: very wicked (nequam)
  / interimo _-ere, -emi, -emptum_: kill
][
  - James dies before the apostles go out into the world. So in this account he cannot have preached in Spain.
]

// 2
#passage()[
  Qui non multo post, angelo Dei percutiente, ad nihilum est redactus. Periit ergo eius memoria cum nomine; iustus autem est in commemoratione sempiterna, et laus eius in ecclesia sanctorum et congregatione.
][
  / percutio _-ere_: strike
  / nihilum _-i, n._: nothing
  / redigo _-ere, -egi, -actum_: reduce
  / pereo _-ire, -ii_: perish
  / commemoratio _-onis, f._: remembrance
  / sempiternus _-a, -um_: everlasting
  / laus _laudis, f._: praise
  / congregatio _-onis, f._: assembly
][
  - Qui: Herod. His death is told in Acts 12:23.
  - iustus … sempiterna: Psalm 111:7 (112:6). laus eius …: Psalm 149:1.
]

// 3
#passage()[
  De cuius Apostoli sanctissimi effusione sanguinis, quia iam latius et lucidius tractatum est a viris eloquentibus, nos omnino supprimimus; translationisque ipsius tenorem, quem scribere disposuimus, nunc adoriemur.
][
  / effusio _-onis, f._: pouring out, shedding
  / lucidus _-a, -um_: clear
  / tracto _-are_: treat
  / eloquens _-entis_: eloquent
  / omnino: entirely
  / supprimo _-ere_: hold back, say nothing
  / tenor _-oris, m._: course, content
  / dispono _-ere, -posui_: arrange, plan
  / adorior _-iri_: set about
][
  - De cuius … effusione sanguinis: “about the shedding of his blood”.
]

// 4
#passage()[
  Ordine quo diximus, Dei dilecto Iacobo calice passionis Iesu Christi Domini potato, atque gloria et honore a Deo iusto retributore coronato, beati discipuli sui sanctissimum thesaurum, illorum magistri videlicet corpus, prout res tempusque exegit, terrae occuluerunt latebris, maerentes ad tempus de absentia pii Doctoris, laetaturi postmodum unanimiter in praesentia egregii Pastoris.
][
  / ordo _-inis, m._: order, way
  / calix _-icis, m._: cup
  / passio _-onis, f._: suffering, Passion
  / poto _-are_: drink
  / retributor _-oris, m._: one who repays
  / corono _-are_: crown
  / thesaurus _-i, m._: treasure
  / videlicet: namely
  / prout: as
  / exigo _-ere, -egi_: demand
  / occulo _-ere, -ui_: hide
  / latebra _-ae, f._: hiding place
  / maereo _-ere_: mourn
  / absentia _-ae, f._: absence
  / doctor _-oris, m._: teacher
  / laetor _-ari_: rejoice
  / postmodum: afterwards
  / unanimiter: with one mind
  / praesentia _-ae, f._: presence
  / egregius _-a, -um_: excellent
][
  - Iacobo … potato: “when James had drunk the cup”. Jesus foretold that James and John would drink it (Mark 10:39).
  - gloria et honore … coronato: Psalm 8:6 (8:5).
  - ad tempus: “for a time”.
]

// 5
#passage()[
  Siquidem benignissima Creatoris et reformatoris omnium, Dei omnipotentis, miseratio, ne clarissimum mundi lumen diutius terrae absconderetur in antro, incomprehensibili sua sapientia, quam #fol[LF 193] nemo principum huius mundi cognoscere potuit, fidelibus suis innotescere voluit quo ordine tantae lucis claritas saeculi huius irradiaret tenebras.
][
  / benignus _-a, -um_: kind
  / creator _-oris, m._: creator
  / reformator _-oris, m._: renewer
  / miseratio _-onis, f._: mercy
  / lumen _-inis, n._: light
  / abscondo _-ere, part._ absconditus _or_ absconsus: hide
  / antrum _-i, n._: cave
  / incomprehensibilis _-e_: beyond understanding
  / sapientia _-ae, f._: wisdom
  / princeps _-ipis, m._: ruler
  / innotesco _-ere_: become known; here: make known
  / saeculum _-i, n._: age, world
  / irradio _-are_: light up
  / tenebrae _-arum, f._: darkness
][
  - The core: miseratio fidelibus suis innotescere voluit, quo ordine …
  - quam nemo …: 1 Corinthians 2:8.
]

// 6
#passage()[
  Mirabilis itaque in sanctis suis Deus mirabiliter mirabilem hunc Iacobum apostolum pusillis corde, se metuentibus, hoc revelavit modo.
][
  / pusillus _-a, -um_: small
  / metuo _-ere_: fear
  / revelo _-are_: reveal
][
  - Mirabilis … Deus: Psalm 67:36 (68:35).
  - se metuentibus: LF prints re metuentibus. The correction is mine.
]

#section[2. Ctesiphon and his companions][The apostles send seven bishops to Spain, and these decide to take the body with them (LF 193). The seven were honoured as the founders of the Spanish church.]

// 7
#passage()[
  Cum totus mundus iugo daemoniacae servitutis teneretur depressus tenebrisque ignorantiae suae esset obcaecatus, sanctissimi Apostoli, iuxta Domini Salvatoris edictum, eum a suae perfidiae squalore eruere cupientes, universis mundi partibus in fide Christi fortissimos et lege sancta doctissimos, evangelizare divini verbi gratiam, direxerunt viros.
][
  / iugum _-i, n._: yoke
  / daemoniacus _-a, -um_: of demons
  / servitus _-utis, f._: slavery; service
  / deprimo _-ere, -pressi, -pressum_: press down
  / ignorantia _-ae, f._: ignorance
  / obcaeco _-are_: blind
  / iuxta _+ acc._: according to; next to
  / salvator _-oris, m._: saviour
  / edictum _-i, n._: command
  / perfidia _-ae, f._: unbelief
  / squalor _-oris, m._: filth
  / eruo _-ere_: rescue
  / universus _-a, -um_: whole, all
  / evangelizo _-are_: preach
  / dirigo _-ere, -rexi_: send, direct
][
  - eum: the world.
  - Order: viros, fortissimos … et … doctissimos, universis mundi partibus direxerunt evangelizare. The infinitive gives the purpose.
]

// 8
#passage()[
  Unde factum est ut prudentissimum omnique militia spiritali instructum eligerent virum, Ctesiphontem sanctissimum, quem ordinaverunt episcopum, adiunctis sibi coepiscopis sociis, in hoc opere satis strenuissimis. Hi missi Domini ad Hispanias delegantur, quo barbarae gentis saxea corda unguine Sancti Spiritus delibuta mollescerent, gratiam Christi susceptura.
][
  / prudens _-entis_: wise
  / militia _-ae, f._: military service
  / spiritalis, spiritualis _-e_: spiritual
  / instruo _-ere, -struxi, -structum_: equip
  / eligo _-ere_: choose
  / ordino _-are_: ordain
  / episcopus _-i, m._: bishop; coepiscopus: fellow bishop
  / adiungo _-ere, -iunxi, -iunctum_: join, add
  / strenuus _-a, -um_: energetic
  / delego _-are_: send, appoint
  / barbarus _-a, -um_: barbarian
  / saxeus _-a, -um_: of stone
  / unguen _-inis, n._: ointment
  / delibutus _-a, -um_: anointed
  / mollesco _-ere_: grow soft
][
  - strenuissimis: LF prints stremussimis.
  - missi: here a noun, “envoys”.
  - quo … mollescerent: “so that … might grow soft”.
]

// 9
#passage()[
  Qui verissimi et rectissimi Christi famuli, iniunctam sibi praedicationis gratiam ocyus implere cupientes, navali evectione illuc properare satagunt. Aptata itaque navicula et quae sibi videbantur necessariis impositis, subito, divinae dispensationis munere sibi collato, consilium ineunt ut corpus sanctissimi Iacobi secum deveherent,
][
  / rectus _-a, -um_: upright
  / famulus _-i, m._: servant
  / iniungo _-ere, -iunxi, -iunctum_: lay upon
  / ocyus: quickly (ocius)
  / impleo _-ere, -evi, -etum_: fulfil
  / navalis _-e_: by ship
  / evectio _-onis, f._: carrying out, voyage
  / illuc: to that place
  / propero _-are_: hurry
  / satago _-ere_: be busy, try hard
  / apto _-are_: fit out, prepare
  / navicula _-ae, f._: small ship
  / necessarius _-a, -um_: necessary
  / impono _-ere, -posui, -positum_: put on, load
  / dispensatio _-onis, f._: providence, plan
  / confero _-ferre, -tuli, collatum_: bring, grant
  / consilium inire: make a plan
  / deveho _-ere_: carry away
][
  - quae … impositis: “after loading what they thought necessary”.
]

// 10
#passage()[
  quatenus, dum ipsi praedicationis officio solicitius intenderent, sancto resplendente miraculis Apostolo, efferae nationis hominum mentes ad baptismatis fidem suscipiendam paulatim mansuescerent. Quod et factum est, ut patefacient sequentia.
][
  / quatenus: so that
  / officium _-ii, n._: duty
  / solicite: carefully (sollicite)
  / intendo _-ere + dat._: apply oneself to
  / resplendeo _-ere_: shine
  / efferus _-a, -um_: savage
  / natio _-onis, f._: people
  / baptisma _-atis, n._: baptism
  / paulatim: gradually
  / mansuesco _-ere_: grow tame
  / patefacio _-ere_: make clear
][
  - sequentia: “what follows”, neuter plural.
]

// 11
#passage()[
  Etenim beatus Ctesiphon cum sociis ad sepulchrum properans gloriosi Apostoli, cum ingenti devotionis honore et tremore inaestimabilis pretii pretiosissimam margaritam a loco terrae humili sustollentes, cum magno et spirituali gaudio in hymnis piae iubilationis conlaudantes Dominum, decenter in navi composuerunt sua.
][
  / sepulchrum _-i, n._: tomb
  / devotio _-onis, f._: devotion
  / tremor _-oris, m._: trembling
  / inaestimabilis _-e_: beyond price
  / pretium _-ii, n._: price
  / pretiosus _-a, -um_: precious
  / margarita _-ae, f._: pearl
  / humilis _-e_: low, humble
  / sustollo _-ere_: lift up
  / hymnus _-i, m._: hymn
  / iubilatio _-onis, f._: rejoicing
  / conlaudo _-are_: praise together
  / decenter: fittingly
  / compono _-ere, -posui_: lay down
][
  - margaritam: the pearl of great price (Matthew 13:46) is the body.
  - sustollentes, composuerunt: plural after Ctesiphon cum sociis.
]

#section[3. The voyage][LF 193–194.]

// 12
#passage()[
  Ergo absque remige, absque naucleri iuvamine, inscii rectores, mari, eo tantum conscio cuius vectabant ossa, se credentes, sola Dei manu ductrice, sex dierum circuitione per marinas procellas usque ad locum a Deo sibi ante mundi constitutionem praeelectum navis eorum ferebatur certissime.
][
  / absque _+ abl._: without
  / remex _-igis, m._: rower
  / nauclerus _-i, m._: shipmaster (Greek ναύκληρος)
  / iuvamen _-inis, n._: help
  / inscius _-a, -um_: not knowing
  / rector _-oris, m._: helmsman
  / conscius _-a, -um_: knowing, aware
  / vecto _-are_: carry
  / os _ossis, n._: bone
  / ductrix _-icis_: guiding
  / circuitio _-onis, f._: going round, journey
  / marinus _-a, -um_: of the sea
  / procella _-ae, f._: storm
  / constitutio _-onis, f._: founding
  / praeeligo _-ere, -legi, -lectum_: choose beforehand
][
  - The sentence begins with the disciples (rectores … credentes) and ends with another subject, navis.
  - mari … se credentes: “trusting themselves to the sea”. eo tantum conscio: only James knew the way.
  - marinas: LF prints marianas.
]

// 13
#passage()[
  O mira Dei potentia! O mira arcanae virtutis eius mysteria! Ecce etenim rediviva prioris saeculi exoriuntur miracula! Qui enim dudum super undas diluvii arcam, ne mergeretur, #box[gu#fol[LF 194]bernavit], mirabilis in altis Dominus, inter mirabiles elationes maris in translatione sui dilecti Iacobi navem, sanctissimum ferentem thesaurum, ne marinis absorberetur fluctibus, excelso suo brachio protexit et mirabiliter, quo voluit, exposuit.
][
  / potentia _-ae, f._: power
  / arcanus _-a, -um_: secret
  / mysterium _-ii, n._: mystery
  / redivivus _-a, -um_: alive again
  / prior _-ius_: former
  / exorior _-iri, -ortus_: arise
  / miraculum _-i, n._: miracle
  / dudum: long ago
  / unda _-ae, f._: wave
  / diluvium _-ii, n._: flood
  / arca _-ae, f._: chest; here: Noah’s ark
  / mergo _-ere_: sink
  / guberno _-are_: steer
  / elatio _-onis, f._: rising, swell
  / absorbeo _-ere_: swallow
  / fluctus _-us, m._: wave
  / excelsus _-a, -um_: high
  / brachium _-ii, n._: arm
  / protego _-ere, -texi, -tectum_: protect
  / expono _-ere, -posui_: put ashore
][
  - mirabilis … elationes maris: after Psalm 92:4 (93:4).
  - Order: Qui … arcam gubernavit, … navem … protexit.
]

// 14
#passage()[
  At vero mirandum satis erat tam immensum profundi abyssi pelagus, tam infinita aequoris spatia ab ignaris sub brevissimi temporis spatio pervolata fuisse, nisi quod ille qui mensus est pugillo aquas et molem terrae tribus digitis adpendit, hoc implevit meritis Iacobi apostoli.
][
  / immensus _-a, -um_: immeasurable
  / profundus _-a, -um_: deep; profundum _-i, n._: depth
  / abyssus _-i, m. or f._: abyss
  / pelagus _-i, n._: sea
  / infinitus _-a, -um_: endless
  / aequor _-oris, n._: sea
  / spatium _-ii, n._: space
  / ignarus _-a, -um_: not knowing
  / pervolo _-are_: fly across
  / metior _-iri, mensus_: measure
  / pugillus _-i, m._: hollow of the hand
  / moles _-is, f._: mass
  / digitus _-i, m._: finger
  / adpendo _-ere, -i_: weigh
  / meritum _-i, n._: merit
][
  - mirandum satis erat … nisi quod: “it would have been astonishing enough …, were it not that”.
  - qui mensus est …: Isaiah 40:12.
]

// 15
#passage()[
  Ne denique memoria ipsius solummodo dilataretur in terris, constituit quod etiam mare illi praeberet testimonium, ut, quem sibi dilectissimum fecerat iam in caelis gloriosum, miraculis coruscantibus terra marique redderet honoratum.
][
  / denique: finally; in short
  / solummodo: only
  / dilato _-are_: spread
  / constituo _-ere, -ui_: decide
  / praebeo _-ere_: give, offer
  / testimonium _-ii, n._: testimony
  / corusco _-are_: flash, shine
  / reddo _-ere, -didi_: give back; make
][
  - constituit quod … praeberet: constituit ut.
]

#section[4. Six days and a seventh][The writer looks for the meaning of the number. Then the body is carried through the air (LF 194–195).]

// 16
#passage()[
  Nec hoc sine mysterii intellectu. Senarius numerus in sacris Scripturis aerumnas et fluctuationes huius saeculi crebro signat. Septimum vero sacra Pagina requietioni donat. Sex diebus summi Opificis manus, quicquid creatum fuit et est decenter et ornate instituens, varia donorum et bonorum suorum munera nobis conferens, septimum sacravit requiei suae.
][
  / intellectus _-us, m._: meaning
  / senarius _-a, -um_: sixfold; senarius numerus: the number six
  / Scriptura _-ae, f._: Scripture
  / aerumna _-ae, f._: hardship
  / fluctuatio _-onis, f._: tossing
  / crebro: often
  / signo _-are_: signify
  / pagina _-ae, f._: page; sacra Pagina: the Bible
  / requietio _-onis, f._, requies _-ei, f._: rest
  / dono _-are_: give
  / opifex _-icis, m._: maker
  / creo _-are_: create
  / ornate: beautifully
  / instituo _-ere_: set up, make
  / sacro _-are_: make holy, dedicate
][
  - Supply est in the first sentence.
  - The subject of sacravit is manus, “the hand”. See Genesis 2:2–3.
]

// 17
#passage()[
  Cessantibus diluvii aquis, columba per fenestram emissa septima die, ramusculum paciferae rostro ferens olivae, placatum Dominum et terris pacem datam denuntiat.
][
  / cesso _-are_: stop
  / columba _-ae, f._: dove
  / fenestra _-ae, f._: window
  / emitto _-ere, -misi, -missum_: send out
  / ramusculus _-i, m._: small branch
  / pacifer _-era, -erum_: bringing peace
  / rostrum _-i, n._: beak
  / oliva _-ae, f._: olive tree
  / placo _-are_: calm, reconcile
  / denuntio _-are_: announce
][
  - See Genesis 8:10–11.
]

// 18
#passage()[
  Sexta aetate, in qua nunc laborantes, ducente Deo, tendimus ad requiem perfectae beatitudinis, donec occurramus in gloria resurrectionis Domini nostri Iesu Christi, mirabilia demonstravit Deus servis suis, dum corpus transferretur Iacobi apostoli et martyris.
][
  / aetas _-atis, f._: age
  / laboro _-are_: work, suffer
  / tendo _-ere_: strive
  / perfectus _-a, -um_: perfect
  / beatitudo _-inis, f._: blessedness
  / donec: until
  / occurro _-ere_: meet
  / resurrectio _-onis, f._: resurrection
  / demonstro _-are_: show
  / transfero _-ferre, -tuli, -latum_: carry over
  / martyr _-yris, m._: martyr
][
  - Sexta aetate: medieval writers divided history into six ages. The sixth runs from Christ to the end of the world, and the seventh is eternal rest.
]

// 19
#passage()[
  Senario denique dierum numero in mari, ut dictum est, fluctuantes eius discipuli, septimo, dextera Dei gubernante, requieverunt in portu qui Birivus nuncupatur, eo quod inibi in mare bini profluant rivi, ubi ostendit Deus futuris saeculis quanti apud se Apostolus suus haberetur meriti.
][
  / fluctuo _-are_: be tossed about
  / dextera _-ae, f._: right hand
  / requiesco _-ere, -evi_: rest
  / nuncupo _-are_: call
  / eo quod: because
  / inibi: in that place
  / bini _-ae, -a_: two
  / profluo _-ere_: flow out
  / rivus _-i, m._: stream
  / futurus _-a, -um_: coming
][
  - Birivus, as if from bis and rivus, is the port of Iria, between the Sar and the Ulla. Pope Leo’s letter calls it Bisria.
  - quanti … meriti: “of how great merit he was held to be”.
]

// 20
#passage()[
  Subito namque a conspectibus intuentium sublatus, atque usque ad poli centrum splendore igneo rutilatus, est elevatus et ad locum suae tumulationis proximum, propitia Divinitate sibi concessum, inenarrabili claritate conspicuus devenit.
][
  / conspectus _-us, m._: sight
  / intueor _-eri_: look at
  / tollo _-ere, sustuli, sublatum_: lift, take away
  / polus _-i, m._: sky
  / centrum _-i, n._: centre
  / splendor _-oris, m._: brightness
  / igneus _-a, -um_: fiery
  / rutilo _-are_: make glow red
  / elevo _-are_: raise
  / tumulatio _-onis, f._: burial; tumulo _-are_: bury
  / propitius _-a, -um_: gracious
  / divinitas _-atis, f._: godhead
  / concedo _-ere, -cessi, -cessum_: grant
  / inenarrabilis _-e_: beyond words
  / conspicuus _-a, -um_: visible, striking
  / devenio _-ire, -veni_: arrive
][
  - The subject is James, that is, his body.
]

// 21
#passage()[
  Nec hoc incredibile cuiquam debet videri. Qui enim theologum Ioannem, praerogativa singularis devotionis sibi unitum, miro, quo voluit, modo etiam corpore in caelos assumpsit, potuit et fratris eius sanctissimam glebam indicibili virtute sua de loco uno ad alterum transvehere locum. O Dei et Domini #fol[LF 195] nostri mira et admiranda virtus! Mira dispensatio! Mira operatio! Qui omnia, quaecumque voluit, fecit in caelo, mari et terra.
][
  / incredibilis _-e_: unbelievable
  / theologus _-i, m._: theologian; one who speaks of God
  / praerogativa _-ae, f._: privilege
  / singularis _-e_: unique
  / unio _-ire_: unite
  / assumo _-ere, -sumpsi_: take up
  / gleba _-ae, f._: clod of earth; here: body
  / indicibilis _-e_: unspeakable
  / transveho _-ere_: carry across
  / operatio _-onis, f._: working
][
  - Ioannem: a legend said that the Apostle John was taken up to heaven with his body. Theologus is his title in the Greek church.
  - quaecumque voluit, fecit: Psalm 134:6 (135:6).
]

// 22
#passage()[
  Beatus autem Ctesiphon cum sociis, parentes tanto carere caelitus sibi collato dono, flentes et maerentes atque Dei piissimi misericordiam semper orantes, ad locum tumulationis Apostoli Dei, angelico ductu, utpote ignari locorum, propere accedunt, duodecim millibus distantem ab ipso maris freto.
][
  / careo _-ere + abl._: be without, miss
  / caelitus: from heaven
  / donum _-i, n._: gift
  / fleo _-ere_: weep
  / misericordia _-ae, f._: mercy
  / oro _-are_: pray, ask
  / angelicus _-a, -um_: of an angel
  / ductus _-us, m._: guidance
  / utpote: as being
  / propere: hurriedly
  / accedo _-ere_: go to
  / millia _-ium, n._: thousands; miles (milia)
  / disto _-are_: be distant
  / fretum _-i, n._: sea, strait
][
  - parentes gives no good sense. Perhaps paventes, “afraid”, is meant: “afraid to lose so great a gift” (my guess).
]

#section[5. Luparia][LF 195.]

// 23
#passage()[
  Degebat eo loci, in extremis videlicet Gallaeciae finibus, gentilis et nobilis matrona, quae erat multae familiae et amplissimi fundi possessor et domina. Haec in idolio suo multa simulacra daemoniorum recondita habebat, quae saepissime adorabat, quia Factorem et Creatorem suum Dominum verum ignorabat, quem nec nominare hactenus audierat.
][
  / dego _-ere_: live
  / eo loci: in that place
  / extremus _-a, -um_: farthest
  / gentilis _-e_: pagan
  / matrona _-ae, f._: lady
  / familia _-ae, f._: household
  / amplus _-a, -um_: large
  / fundus _-i, m._: estate
  / possessor _-oris, m._: owner
  / idolium _-ii, n._: temple of idols
  / simulacrum _-i, n._: image
  / daemonium _-ii, n._: demon
  / recondo _-ere, -didi, -ditum_: store away
  / factor _-oris, m._: maker
  / ignoro _-are_: not know
  / nomino _-are_: name
  / hactenus: until now
][

]

// 24
#passage()[
  Haec secundum proprietatem linguae ferocissimae gentis suae feralis et rabido atque superbo vocabatur nomine; nam Luparia dicebatur. Nec immerito; nam, sicut beatum Paulum ex tribu Beniamin exortum, qui prius Saulus dictus est, saepius in sacris voluminibus lupi cognomine ob nimiam in Christianos crudelitatem invenimus descriptum (prius enim circumcisus exstitit superbus, postea autem baptizatus humilis est factus),
][
  / proprietas _-atis, f._: peculiar nature
  / ferox _-ocis_: fierce
  / feralis _-e_: deadly, like a beast
  / rabidus _-a, -um_: raging
  / superbus _-a, -um_: proud
  / immerito: undeservedly
  / tribus _-us, f._: tribe
  / volumen _-inis, n._: book
  / cognomen _-inis, n._: surname
  / nimius _-a, -um_: excessive
  / crudelitas _-atis, f._: cruelty
  / describo _-ere, -scripsi, -scriptum_: describe
  / circumcido _-ere, -cidi, -cisum_: circumcise
  / exsisto _-ere, -stiti_: be
  / baptizo _-are_: baptise
][
  - Luparia comes from lupa, “she-wolf”. feralis et: perhaps ferali et, with nomine (my guess).
  - Paul was from the tribe of Benjamin (Romans 11:1), and “Benjamin is a ravening wolf” (Genesis 49:27). Church fathers applied that verse to him.
]

// 25
#passage()[
  sic et haec gentilis mulier, prius superbiendo desipiens et secundum vocabulum sui Christi servos ore rabido exsecrando vehementer deterrens, postea autem Spiritus Sancti inspiratione illuminata, ferocitatem belluinam trucis deponens animi, lota lavacro salutari, ubi omnes veterem hominem deponentes novum induuntur, agnarum Christi est sociata collegio.
][
  / superbio _-ire_: be proud
  / desipio _-ere_: be foolish
  / vocabulum _-i, n._: name
  / exsecror _-ari_: curse
  / vehementer: violently
  / deterreo _-ere_: frighten off
  / inspiratio _-onis, f._: inspiration
  / illumino _-are_: enlighten
  / ferocitas _-atis, f._: fierceness
  / belluinus _-a, -um_: of a beast; bellua: beast
  / trux _trucis_: savage
  / depono _-ere_: lay down
  / lavo _-are, lavi, lotum_: wash
  / lavacrum _-i, n._: bath
  / salutaris _-e_: saving
  / induo _-ere_: put on
  / agna _-ae, f._: ewe lamb
  / socio _-are_: join
  / collegium _-ii, n._: company
][
  - secundum vocabulum sui: “as her name suggests”.
  - lavacro: baptism. veterem hominem … novum: Ephesians 4:22–24.
]

#section[6. The king][LF 195–196.]

// 26
#passage()[
  Comperta itaque praedicti venerabiles viri huius nobilissimae mulieris amplissima fama, multa Dei fiducia fisi, adeunt illam oraturi ut in fundo quem tenebat facultas sibi concederetur ossa tumulandi Apostoli beati. Quos illa, rigidae mentis vesania acerbissime exsecrans et exsecrando refutans, insani furoris typho repleta, ad regem terrae illos, talia petituros, properare ocyus iubet.
][
  / comperio _-ire, -i, compertum_: find out
  / praedictus _-a, -um_: aforesaid
  / fiducia _-ae, f._: trust
  / fido _-ere, fisus_: trust
  / adeo _-ire_: go to
  / facultas _-atis, f._: opportunity
  / rigidus _-a, -um_: hard
  / vesania _-ae, f._: madness
  / acerbe: bitterly
  / refuto _-are_: reject
  / insanus _-a, -um_: mad
  / furor _-oris, m._: rage
  / typhus _-i, m._: arrogance (Greek τῦφος)
  / repleo _-ere, -evi, -etum_: fill
][
  - Comperta … fama: ablative absolute around the subject, viri.
]

// 27
#passage()[
  Qui nil cunctati, ut mandatum eis erat, solicite perquirere regem satagunt. Quo reperto, proponunt illi de fide sancta sermonem, simulque orando satis ingeminant preces dari sibi locum apostolici corporis sepulturae aptum.
][
  / cunctor _-ari_: hesitate
  / mando _-are_: order; mandatum: command
  / perquiro _-ere_: search for
  / reperio _-ire, repperi, repertum_: find
  / propono _-ere_: put before
  / sermo _-onis, m._: speech, sermon
  / ingemino _-are_: redouble
  / preces _-um, f._: prayers
  / sepultura _-ae, f._: burial
  / aptus _-a, -um_: suitable
][
  - preces dari sibi: “requests that they be given”.
]

// 28
#passage()[
  Ergo rex truculentus, gentilitatis errori deditus, venerabilium virorum auditis verbis et precibus, cognoscens eos christicolas esse (iam enim Iesu Christi Domini #fol[LF 196] nomen in totam mundi latitudinem diffusum erat), exacerbatus nimium, cupiens vindicare in ipsis, non solum quae petebant praestare noluit, verum pravo corde, malo ore, perversa actione interimi eos iussit, nesciens miser imminere sibi velocius vindictam solius regis, Dei.
][
  / truculentus _-a, -um_: cruel
  / gentilitas _-atis, f._: paganism
  / error _-oris, m._: error
  / deditus _-a, -um_: given to
  / christicola _-ae, m._: worshipper of Christ
  / latitudo _-inis, f._: breadth
  / diffundo _-ere, -fudi, -fusum_: spread
  / exacerbo _-are_: embitter
  / vindico _-are_: take revenge
  / praesto _-are_: grant
  / pravus _-a, -um_: wicked
  / perversus _-a, -um_: perverse
  / actio _-onis, f._: action
  / immineo _-ere_: threaten, be near
  / velox _-ocis_: quick
  / vindicta _-ae, f._: vengeance
][
  - non solum … verum: “not only … but”.
  - solius regis: “of him who alone is king”.
]

// 29
#passage()[
  Sanctitatis autem ministri, fragilitate carnis adducti, fugam capesserunt, inscii mirandae virtutis Dei, quae in ipsis per ipsum, apostolica interveniente, declaranda erat, gratia. Nec mirum vero si carnales carnaliter metuebant, cum Patres multos instantiam legamus devitasse gladii, non timore perculsi passionis, sed ad meliora se servantes, gratia praedicationis ac roborandae fidei.
][
  / sanctitas _-atis, f._: holiness
  / minister _-tri, m._: servant
  / fragilitas _-atis, f._: weakness
  / caro _carnis, f._: flesh
  / adduco _-ere, -duxi, -ductum_: lead to
  / fugam capesso _-ere_: take to flight
  / intervenio _-ire_: come between, intercede
  / declaro _-are_: make clear
  / carnalis _-e_: of flesh
  / instantia _-ae, f._: threat
  / devito _-are_: avoid
  / percello _-ere, -culi, -culsum_: strike
  / roboro _-are_: strengthen
][
  - apostolica … gratia: “the Apostle’s grace coming to their aid”.
  - Order: cum legamus multos Patres instantiam gladii devitasse. After the infinitive the writer goes on with nominatives, perculsi and servantes.
]

// 30
#passage()[
  Haec vero omnia agebantur ut amplior magnificentia apostolicae dignitatis claresceret adhuc per impiam impiissimi regis temeritatem; nempe maerentium consolator Deus, qui contritis corde medetur, cuius oculi sunt super eos ut eruat eos a morte, super iniustos autem ut disperdat eos de terra, certo ostendit quia non aliquando salvatur rex fidens in multitudine virtutis suae.
][
  / magnificentia _-ae, f._: greatness
  / dignitas _-atis, f._: dignity
  / claresco _-ere_: become bright, famous
  / impius _-a, -um_: godless
  / temeritas _-atis, f._: recklessness
  / nempe: indeed
  / consolator _-oris, m._: comforter
  / contritus _-a, -um_: crushed, broken
  / medeor _-eri + dat._: heal
  / iniustus _-a, -um_: unjust
  / disperdo _-ere_: destroy
  / certo: certainly
  / non aliquando: never
  / salvo _-are_: save
  / multitudo _-inis, f._: great number, greatness
][
  - A string of Psalms: contritis … medetur 146:3 (147:3); cuius oculi … a morte 32:18–19 (33:18–19); ut disperdat … 33:17 (34:16); non … salvatur rex 32:16 (33:16).
  - quia: “that”.
]

#section[7. The fountain at Nicraria][The king’s men are not drowned at a bridge here, but crushed in a vaulted fountain (LF 196–197).]

// 31
#passage()[
  Denique sancti illi, per viam qua venerant revertentes, devenerunt ad fluvium Thare (Tamare) dictum, in portum Nicrariae, iuxta quem erat fons amplissimus, arcuato opere, saxeo ambitu circumseptus, penes quem publica via discurrebat; quem, delitescere cupientes, introgressi sunt. Sed repente, mutato consilio, ut pleniorem magnificentiae gloriam gloriosus in servis suis demonstraret Iacobus apostolus, praesago spiritu inde egressi sunt.
][
  / revertor _-i_: return
  / fluvius _-ii, m._: river
  / fons _fontis, m._: spring, fountain
  / arcuatus _-a, -um_: arched
  / ambitus _-us, m._: enclosure
  / circumsepio _-ire, -sepsi, -septum_: fence round
  / penes _+ acc._: beside
  / publica via: public road
  / discurro _-ere_: run, run about
  / delitesco _-ere_: hide
  / introgredior _-i, -gressus_: go into
  / repente: suddenly
  / muto _-are_: change
  / praesagus _-a, -um_: foreseeing
  / egredior _-i, -gressus_: go out
][
  - Thare (Tamare): the river Tambre. The bracket is in LF.
  - Nicrariae: Negreira, on the Tambre, according to LF.
]

// 32
#passage()[
  Ut vero cognovit pestifer rex sub umbra alarum protectionis Dei sanctos clam effugisse, dum sitit sanctorum sanguinem, non valens ferocitatem pravissimi leniri animi, collecta militari manu, sicut equus effraenis ruens, iusto se Dei prosequente iudicio, non destitit donec in praecipitium sempiternum cum suis omnibus caderet.
][
  / pestifer _-era, -erum_: deadly
  / umbra _-ae, f._: shadow
  / ala _-ae, f._: wing
  / protectio _-onis, f._: protection
  / clam: secretly
  / sitio _-ire_: thirst, thirst for
  / lenio _-ire_: soothe
  / colligo _-ere, -legi, -lectum_: gather
  / militaris manus: band of soldiers
  / effraenis _-e_: unbridled
  / ruo _-ere_: rush
  / prosequor _-i_: pursue, follow
  / iudicium _-ii, n._: judgement
  / desisto _-ere, -stiti_: stop
  / praecipitium _-ii, n._: abyss, steep fall
][
  - sub umbra alarum: Psalm 16:8 (17:8).
  - leniri: we expect the active lenire, “unable to soothe the fierceness”.
]

// 33
#passage()[
  Aestimans enim iustos in praescripto fonte absconsos, cum suis comitibus ingressus est intus. Ecce vero multiplici Dei virtute, cuius immensae fortitudinis et sapientiae non est finis, qui reprobat consilia principum et deducit consilia eorum in finem stultum, egregio orante Iacobo apostolo, omne illud aedificium criptae huius, quod in tanta perstiterat saeculorum soliditate, miro modo subito corruit.
][
  / aestimo _-are_: think
  / praescriptus _-a, -um_: mentioned above
  / comes _-itis, m._: companion
  / ingredior _-i, -gressus_: enter
  / intus: inside
  / multiplex _-icis_: manifold
  / fortitudo _-inis, f._: strength
  / reprobo _-are_: reject
  / deduco _-ere, -duxi_: lead
  / stultus _-a, -um_: foolish
  / aedificium _-ii, n._: building
  / cripta _-ae, f._: vault (crypta)
  / persto _-are, -stiti_: last, stand firm
  / soliditas _-atis, f._: firmness
  / corruo _-ere, -ui_: collapse
][
  - qui reprobat …: Psalm 32:10 (33:10). deducit …: Job 12:17.
]

// 34
#passage()[
  Et qui simplices et innoxios opprimere moliebantur, tanta ruina oppressi, in profundum abyssi sunt demersi, #fol[LF 197] ut patenter innotesceret condolere venerandum Apostolum Iacobum contumeliis servorum suorum.
][
  / simplex _-icis_: simple; simplicitas _-atis, f._: simplicity
  / innoxius _-a, -um_: harmless
  / opprimo _-ere, -pressi, -pressum_: crush
  / molior _-iri_: plan, undertake
  / ruina _-ae, f._: collapse
  / demergo _-ere, -mersi, -mersum_: sink
  / patenter: openly
  / condoleo _-ere + dat._: feel pain with
  / contumelia _-ae, f._: insult
][

]

// 35
#passage()[
  Tunc liberati sublimi Christi potentia discrimine tanto, isti novelli filii Israel, transito quasi altero mari Rubro, repedarunt alacres, carmen illud mosaicum Deo decantantes, qui excelsum dudum Pharaonem et exercitum eius demersit in mare.
][
  / libero _-are_: set free
  / sublimis _-e_: lofty
  / discrimen _-inis, n._: danger
  / novellus _-a, -um_: new
  / transeo _-ire, -ii, -itum_: cross
  / ruber _-bra, -brum_: red
  / repedo _-are_: go back
  / alacer _-cris, -cre_: cheerful
  / carmen _-inis, n._: song
  / mosaicus _-a, -um_: of Moses
  / decanto _-are_: sing
  / Pharao _-onis, m._: Pharaoh
  / exercitus _-us, m._: army
][
  - The song of Moses after the crossing of the Red Sea is in Exodus 15.
]

#section[8. The lady’s cattle and the sacred mountain][LF 197.]

// 36
#passage()[
  Sed sanctorum a bonae actionis certitudine deviare nescius est animus. Nam a Spiritu Sancto praemoniti praescriptam rursus adeunt mulierem, solicite eam praemonentes de tumulatione venerabilis Apostoli. At illa, necdum verbis eorum credula, sed adhuc impoenitens, et more elati Pharaonis obduratum cor habens, donec mens sua ampliori gratia apostolicorum signorum reverberaretur, conspiciens eos flentes, dixit illis:
][
  / certitudo _-inis, f._: certainty
  / devio _-are_: turn aside
  / nescius _-a, -um + inf._: unable to
  / praemoneo _-ere, -ui, -itum_: warn, advise
  / rursus: again
  / necdum: not yet
  / credulus _-a, -um_: believing
  / impoenitens _-entis_: unrepentant
  / mos _moris, m._: custom; _gen. + _ more: in the manner of
  / elatus _-a, -um_: haughty
  / obduro _-are_: harden
  / reverbero _-are_: beat back
  / conspicio _-ere_: see
][
  - Pharaoh’s hard heart: Exodus 7:13 and elsewhere.
]

// 37
#passage()[
  “In monte hoc proximo, qui Illicinus dicitur, armenta nostra pascuntur.” Erat enim ipsa more gentis suae pollens copiosa animalium multitudine, quae passim per lati soli marginem absque pastore, utpote agrestia, quo libebat discurrebant. “Euntes ergo illuc, quotquot cupitis tollite et, quo vobis corde fuerit, ducite, et in ipsis laborantes operam impendite aptari domum, ut dicitis, Apostoli vestri.”
][
  / armentum _-i, n._: herd, cattle
  / pasco _-ere_: feed; _pass._ graze
  / polleo _-ere + abl._: be rich in
  / copiosus _-a, -um_: plentiful
  / animal _-alis, n._: animal
  / passim: everywhere
  / solum _-i, n._: ground
  / margo _-inis, m. or f._: edge
  / pastor _-oris, m._: herdsman
  / agrestis _-e_: wild
  / libet _-ere_: it pleases
  / quotquot: however many
  / operam impendo _-ere_: give one’s effort
][
  - quo vobis corde fuerit: “where your heart wishes”.
  - aptari domum: “so that a house may be prepared”. The domus is the tomb.
]

// 38
#passage()[
  Haec dixit, diffidens illos ea agere posse, ignara virtutis Dei, qua omnia creata subiecit sub pedibus metuentium se. Contiguus est mons sanctissimo et venerabili totique orbi summae devotionis plenitudine excolendo loco, in quo caelestis thesaurus, corpus sanctissimi Iacobi, decenter et honeste in marmoreo mausoleo conditum est.
][
  / diffido _-ere_: not trust, doubt
  / subicio _-ere, -ieci_: put under
  / contiguus _-a, -um_: next to
  / orbis _-is, m._: circle; world
  / plenitudo _-inis, f._: fullness
  / excolo _-ere_: honour
  / honeste: honourably
  / marmoreus _-a, -um_: of marble
  / mausoleum _-i, n._: tomb
  / condo _-ere, -didi, -ditum_: lay to rest
][
  - omnia … sub pedibus: Psalm 8:8 (8:6).
  - toti orbi … excolendo: dative of the agent, “which the whole world must honour”. LF prints sumae for summae.
]

// 39
#passage()[
  Vocatus est autem ante mons Illicinus, nunc vero Sacer dicitur ob glorificationem apostolicorum signorum, quae Dominus per excellentissimum Apostolum Iacobum fidelibus suis declarare dignatus est.
][
  / sacer _-cra, -crum_: holy
  / glorificatio _-onis, f._: glory
  / excellens _-entis_: outstanding
  / dignor _-ari_: think worthy, deign
][
  - The mountain is now called Pico Sacro.
]

#section[9. The dragon][LF 197–198.]

// 40
#passage()[
  Praesumpserat enim sibi plurimam partem supradicti montis, quasi in possessionem, immanissimus draco, qui omnes circum se positos pagos horrendo et horribili flatus sui anhelitu exinaniverat, omnes extinxerat, animantia deglutierat et reliqua omnia protriverat.
][
  / praesumo _-ere, -sumpsi_: take for oneself
  / supradictus _-a, -um_: above-mentioned
  / possessio _-onis, f._: possession
  / immanis _-e_: huge, monstrous
  / draco _-onis, m._: dragon
  / pagus _-i, m._: village, district
  / horrendus, horribilis: dreadful
  / flatus _-us, m._: breath
  / anhelitus _-us, m._: panting, breath
  / exinanio _-ire_: empty
  / extinguo _-ere, -tinxi_: kill, put out
  / animans _-antis_: living creature
  / deglutio _-ire_: swallow
  / reliquus _-a, -um_: remaining
  / protero _-ere, -trivi_: trample down
][

]

// 41
#passage()[
  Gradiebantur itaque sancti illi per ascensum montis, donec ad locum devenirent quo illa sanguinaria et trucissima iacebat bellua. Quos praesentiens, elevato capite, impetum direxit in eos, cum multo stridore insibilans.
][
  / gradior _-i, gressus_: walk
  / ascensus _-us, m._: way up
  / sanguinarius _-a, -um_: bloodthirsty
  / praesentio _-ire_: notice beforehand
  / impetus _-us, m._: attack
  / stridor _-oris, m._: shrill noise
  / insibilo _-are_: hiss at
][

]

// 42
#passage()[
  Tunc apostolici discipuli, fide Dei firmi, nihil haesitantes et absque terrore permanentes, munimine armati invictissimi vexilli salutiferae crucis, apostolica defensoris #fol[LF 198] sui protecti gratia, invocata maiestate Iesu Christi, beatae signum Crucis obtutibus opponunt adversarii. At ille, non ferens vim virtutis Dei et Iacobi apostoli gloriosi, velut fumus periit a facie terrae.
][
  / firmus _-a, -um_: firm
  / haesito _-are_: hesitate
  / terror _-oris, m._: terror
  / permaneo _-ere_: remain
  / munimen _-inis, n._: defence
  / armo _-are_: arm
  / invictus _-a, -um_: unconquered
  / vexillum _-i, n._: banner
  / salutifer _-era, -erum_: bringing salvation
  / crux _crucis, f._: cross
  / defensor _-oris, m._: defender
  / invoco _-are_: call upon
  / maiestas _-atis, f._: majesty
  / obtutus _-us, m._: gaze, eyes
  / oppono _-ere_: hold against
  / adversarius _-ii, m._: enemy
  / fumus _-i, m._: smoke
  / facies _-ei, f._: face
][
  - velut fumus: compare Psalm 67:3 (68:2).
]

// 43
#passage()[
  Et nec mirum si a conspectibus quaerentium Deum fugatus est draco, quia ipse pollicitus est ipsos fore super serpentes et scorpiones impune gradituros.
][
  / quaero _-ere, quaesivi, quaesitum_: seek
  / fugo _-are_: put to flight
  / polliceor _-eri, pollicitus_: promise
  / serpens _-entis, m._: snake
  / scorpio _-onis, m._: scorpion
  / impune: without harm
][
  - fore … gradituros: “that they would walk”. Luke 10:19.
]

// 44
#passage()[
  Erepti itaque ab imminente tantae cladis exitio, liberatori suo omnipotenti Deo magnificas grates, protectori suo Iacobo apostolo devotas laudes reddiderunt unanimes.
][
  / eripio _-ere, -ui, ereptum_: snatch away
  / clades _-is, f._: disaster
  / exitium _-ii, n._: ruin
  / liberator _-oris, m._: liberator
  / magnificus _-a, -um_: splendid
  / grates _f. pl._: thanks
  / protector _-oris, m._: protector
  / devotus _-a, -um_: devout
  / unanimis _-e_: of one mind
][

]

// 45
#passage()[
  Ex hinc factus est mons ille, ante funestus, mons Dei, mons sanctus, mons sanctificationis pinguedine inexhausti olei, operae scilicet misericordiae indeficientis, mons in quo placuit Deo inhabitare, quia Deus noster, qui perforavit maxillam Leviatham, operatus est salutem in medio terrae suae, confringendo caput draconis antiqui.
][
  / ex hinc: from then on
  / funestus _-a, -um_: deadly
  / sanctificatio _-onis, f._: making holy
  / pinguedo _-inis, f._: fatness, richness
  / inexhaustus _-a, -um_: inexhaustible
  / oleum _-i, n._: oil
  / opera _-ae, f._: work
  / scilicet: that is
  / indeficiens _-entis_: unfailing
  / inhabito _-are_: live in
  / perforo _-are_: pierce
  / maxilla _-ae, f._: jaw
  / operor _-ari_: work, bring about
  / confringo _-ere, -fregi, -fractum_: break
][
  - mons Dei … inhabitare: Psalm 67:16–17 (68:15–16). The word pinguis, “fat”, in that psalm leads the writer to oil, and oil stands for mercy.
  - Leviatham: the sea monster of Job 40. perforavit maxillam: Job 40:21 (41:2). salutem … draconis: Psalm 73:12–14 (74:12–14).
]

// 46
#passage()[
  Sic impleta est Scriptura dicens: “Quia in cubilibus draconum animalia Dei requiescent. Quia non habitabit ibi amplius mala bestia; et qui liberati fuerint, venient in monte Sion laudantes Dominum.”
][
  / cubile _-is, n._: den, lair
  / habito _-are_: live
  / amplius: any more
  / bestia _-ae, f._: wild animal
  / laudo _-are_: praise
][
  - Isaiah 35:7–10, quoted freely. LF prints laudandes.
]

#section[10. The bulls][LF 198–199.]

// 47
#passage()[
  Exinde bonae voluntatis affectu coeptum prosequentes iter, tandem diu quaesita reperiunt animalia. Quae dum comprehendere nisi essent, effugiendo manus eorum a conspectibus ipsorum delapsa sunt: indomita quippe erant.
][
  / exinde: from there, then
  / voluntas _-atis, f._: will
  / affectus _-us, m._: feeling, desire
  / coepio _-ere, coepi, coeptum_: begin
  / iter _itineris, n._: journey
  / comprehendo _-ere_: catch
  / nitor _-i, nisus_: try
  / effugio _-ere, -fugi_: escape
  / delabor _-i, -lapsus_: slip away
  / indomitus _-a, -um_: untamed
][

]

// 48
#passage()[
  Aestimaverat saepe scripta mulier, infidelitatis adhuc caligine obtenebratum habens cor, servos Christi se decipere posse, donec Omnipotens, qui in sanctis suis semper gloriosus permanet, ostenderet illi quod nulla adversus eum praevaleat fortitudo, nullum sit utile consilium.
][
  / infidelitas _-atis, f._: unbelief
  / caligo _-inis, f._: darkness
  / obtenebro _-are_: darken
  / decipio _-ere_: deceive
  / adversus _+ acc._: against
  / praevaleo _-ere_: be stronger, prevail
][
  - saepe scripta: “often mentioned”.
  - infidelitatis, suis: LF prints infidelitates and tuis.
  - nulla … consilium: Proverbs 21:30.
]

// 49
#passage()[
  Deridetur enim, ut propheta denuntiat resurrectionis, iusti simplicitas, lampas contempta apud cogitationes principum, parata ad tempus statutum.
][
  / derideo _-ere_: laugh at
  / propheta _-ae, m._: prophet
  / lampas _-adis, f._: lamp
  / contemno _-ere, -tempsi, -temptum_: despise
  / cogitatio _-onis, f._: thought
  / statuo _-ere, -ui, -utum_: set, fix
][
  - Job 12:4–5. Job is the “prophet of the resurrection”, probably because of Job 19:25–26.
]

// 50
#passage()[
  Denique sanctorum corda ab amore Dei numquam discrepantia, cum se delusa esse a muliere intellexissent, ad orationum sanctarum solita se convertunt munimenta, pia supplicatione sanctam Dei exorantes maiestatem, simulque patroni sui inclyti Iacobi apostoli gloriosa poscentes suffragia,
][
  / discrepo _-are_: disagree, be out of tune
  / deludo _-ere, -lusi, -lusum_: fool
  / intelligo _-ere, -lexi_: understand
  / oratio _-onis, f._: prayer
  / solitus _-a, -um_: usual
  / converto _-ere_: turn
  / munimentum _-i, n._: defence
  / supplicatio _-onis, f._: humble prayer
  / exoro _-are_: beg
  / patronus _-i, m._: patron
  / inclytus _-a, -um_: famous
  / posco _-ere_: ask for
  / suffragium _-ii, n._: support, intercession
][
  - delusa agrees with corda, the subject.
]

// 51
#passage()[
  ut illam caelestem mirandorum signorum clarificationem, quam hactenus exercuerat, tunc quoque ostendere dignaretur, ne illusio essent gentium dicentium: “Ubi est Deus eorum?”
][
  / clarificatio _-onis, f._: glory; clarifico _-are_: make bright
  / exerceo _-ere, -ui_: practise, use
  / illusio _-onis, f._: mockery
  / gentes _-ium, f._: peoples; pagans
][
  - Ubi est …: Psalm 78:10 (79:10).
]

// 52
#passage()[
  Tunc demum spe caelesti animati et robore fidei christianae confortati, resumentes animi constantiam, rursus ad eadem #box[per#fol[LF 199]quirenda] iumenta se praeparant.
][
  / tunc demum: only then, then at last
  / animo _-are_: encourage
  / robur _-oris, n._: strength
  / conforto _-are_: strengthen
  / resumo _-ere_: take up again
  / constantia _-ae, f._: steadfastness
  / iumentum _-i, n._: draught animal
  / praeparo _-are_: prepare
][

]

// 53
#passage()[
  Confestim Dei omnipotentis, qui prope est se fideliter requirentibus et voluntatem ipsorum perficit largitor promptissimus, prosperante actione, reperta animalia sub manibus eorum sunt edomita, sicque libere, quo voluerunt, deduxerunt, et ad eam quae se miserat gaudentes reversi sunt.
][
  / confestim: at once
  / requiro _-ere_: look for
  / perficio _-ere, -feci, -fectum_: carry out, complete
  / largitor _-oris, m._: generous giver; largior _-iri_: grant
  / prospero _-are_: make succeed
  / edomo _-are, -ui, -itum_: tame
  / libere: freely
][
  - Dei omnipotentis … prosperante actione: ablative absolute with a genitive, “as the working of almighty God gave success”.
  - prope est …: Psalm 144:18–19 (145:18–19).
  - quae se miserat: se for eos, “who had sent them”.
]

#section[11. Luparia’s conversion][LF 199–200.]

// 54
#passage()[
  Interea, visis tot miraculorum signis, ea matrona (non iam Lupa dicenda, quippe ovis Christi mox erat futura atque gregi Ecclesiae socianda), quae ante reniti conabatur praesumptione praevalida, corde et ore est compuncta.
][
  / interea: meanwhile
  / ovis _-is, f._: sheep
  / grex _gregis, m._: flock
  / renitor _-i_: resist
  / praesumptio _-onis, f._: arrogance
  / praevalidus _-a, -um_: very strong
  / compungo _-ere, -punxi, -punctum_: sting with remorse
][
  - Lupa … ovis: the she-wolf turns into a sheep.
]

// 55
#passage()[
  Terrebat eam velox regis sui submersio, pavebat belluae crudelis subitam deiectionem, mirabatur iumentorum suorum emollitam ocyus acerrimam feritatem; moxque omnis illa dubitatio versa est in credulitatem, scandalum in fidelitatem, illusio in admirationem. Et haec omnia fassa est a Deo fieri ad dilecti sui Iacobi declarandam gratiae celsitudinem.
][
  / submersio _-onis, f._: sinking
  / paveo _-ere_: be afraid of
  / crudelis _-e_: cruel
  / subitus _-a, -um_: sudden
  / deiectio _-onis, f._: overthrow
  / emollio _-ire_: soften
  / feritas _-atis, f._: wildness
  / dubitatio _-onis, f._: doubt
  / credulitas _-atis, f._: belief
  / scandalum _-i, n._: offence
  / fidelitas _-atis, f._: faithfulness
  / admiratio _-onis, f._: wonder
  / fateor _-eri, fassus_: confess
  / celsitudo _-inis, f._: height, greatness
][
  - submersio: the king sank “into the depth of the abyss” (passage 34).
]

// 56
#passage()[
  Benigna itaque pietas et indulgentissima clementia misericordissimi Dei, qui ad se illam pertrahere volebat, nigerrimum antrum pectoris eius clarificans et vitiis omnibus purgans, super candorem nivis dealbatam effecit.
][
  / indulgens _-entis_: forgiving; indulgentia: forgiveness
  / clementia _-ae, f._: mercy; clemens _-entis_: merciful
  / misericors _-ordis_: merciful
  / pertraho _-ere_: draw
  / niger _-gra, -grum_: black
  / pectus _-oris, n._: breast
  / vitium _-ii, n._: vice
  / purgo _-are_: clean
  / candor _-oris, m._: whiteness
  / nix _nivis, f._: snow
  / dealbo _-are_: make white
  / efficio _-ere, -feci_: make
][
  - super candorem nivis: Psalm 50:9 (51:7).
]

// 57
#passage()[
  Quae, recto principalique spiritu confirmata, perennis ablutione fontis sanctificata, ismaeliticae nigredinem cutis in candorem omnium conmutavit bonarum virtutum. Vere haec mutatio est dexterae excelsi Dei. Spiritus enim Sanctus quem vult adspirat, et inspiratum salvificat suaque replet gratia. O sanctae misericordiae Dei et immensae pietatis eius novae vocationis mysterium! O mira operatio mirabilium rerum!
][
  / principalis _-e_: princely, guiding
  / confirmo _-are_: strengthen
  / perennis _-e_: everlasting
  / ablutio _-onis, f._: washing
  / sanctifico _-are_: make holy
  / ismaeliticus _-a, -um_: of Ishmael
  / nigredo _-inis, f._: blackness
  / cutis _-is, f._: skin
  / conmuto, commuto _-are_: change, exchange
  / mutatio _-onis, f._: change
  / adspiro _-are_: breathe on
  / inspiro _-are_: breathe into
  / salvifico _-are_: save
  / vocatio _-onis, f._: calling
][
  - recto … spiritu: Psalm 50:12–14 (51:10–12). mutatio … dexterae: Psalm 76:11 (77:10). quem vult adspirat: compare John 3:8.
  - ismaeliticae … cutis: probably from Song of Songs 1:4 (1:5), “I am black … as the tents of Kedar”. Kedar was a son of Ishmael (Genesis 25:13). Black stands here for sin.
]

// 58
#passage()[
  Ob spem itaque veniae promerendam et salutem perpetuam adipiscendam, iubente iam beata muliere, delubra sunt demolita, simulacra deiecta, idola confracta. Et domus illa, quae ante erat spurcitiae et contaminationis, purgata aspersione hyssopi verae inundationis, templum facta est sanctificationis et in honorem Dei ac venerabilis Iacobi apostoli solemniter est consecrata.
][
  / venia _-ae, f._: pardon
  / promereor _-eri, -meritus_: deserve, earn
  / perpetuus _-a, -um_: everlasting
  / adipiscor _-i_: obtain
  / delubrum _-i, n._: shrine
  / demolior _-iri, -itus_: pull down
  / deicio _-ere, -ieci, -iectum_: throw down
  / idolum _-i, n._: idol
  / spurcitia _-ae, f._: filth
  / contaminatio _-onis, f._: defilement
  / aspersio _-onis, f._: sprinkling
  / hyssopus _-i, f._: hyssop, a herb used to sprinkle
  / inundatio _-onis, f._: flood, washing
  / solemniter: solemnly
  / consecro _-are_: consecrate
][
  - hyssopi: again Psalm 50:9 (51:7).
]

// 59
#passage()[
  O fidele commercium! O felix sanctumque mercimonium, dum pro terreno fragilique palatio aeterniter manens in caelesti Hierusalem commutatur habitatio!
][
  / commercium _-ii, n._: trade
  / mercimonium _-ii, n._: bargain, purchase
  / terrenus _-a, -um_: earthly
  / fragilis _-e_: fragile
  / palatium _-ii, n._: palace
  / aeterniter: for ever
  / Hierusalem _(undeclined)_: Jerusalem
  / habitatio _-onis, f._: dwelling
][
  - She gives her house for the tomb and gets one in heaven.
]

// 60
#passage()[
  Gratuito autem clementissimae miserationis Dei omnipotentis munere fidelibus concessum est ut una eademque die Passionis et Translationis eius sanctissima occurreret solemnitas, ut, duplicato apostolici honoris gaudio, multiplicaretur plenius et credentium #fol[LF 200] devotio.
][
  / gratuitus _-a, -um_: free
  / solemnitas _-atis, f._: feast
  / duplico _-are_: double
  / multiplico _-are_: multiply
][
  - Here the Passion and the transfer are kept on the same day. The Codex Calixtinus has the Passion on 25 July and the transfer on 30 December.
]

// 61
#passage()[
  Tantam praeterea salutiferam immutationem illa sancta conversio gentibus eisdem attribuit ut, praeeunte apostolica gratia, relicto errore simulacrorum, ad agnitionem veritatis unius Dei properare gauderent. In omnibus enim Iberiae finibus diffusa et dilatata est ex tunc a Deo Ecclesia, divinae cognitionis soliditate fundata, ut in plenitudinem gratiae caelestis, eundo de virtute in virtutem, Deo cooperante, quotidie augmentaretur.
][
  / praeterea: besides
  / immutatio _-onis, f._: change
  / conversio _-onis, f._: conversion
  / attribuo _-ere, -ui_: give
  / praeeo _-ire_: go before
  / agnitio _-onis, f._: recognition
  / veritas _-atis, f._: truth
  / Iberia _-ae, f._: Spain
  / ex tunc: from then on
  / cognitio _-onis, f._: knowledge
  / fundo _-are_: found
  / coopero _-are_: work together
  / quotidie: daily
  / augmento _-are_: increase
][
  - de virtute in virtutem: Psalm 83:8 (84:7).
]

// 62
#passage()[
  Omnibus his rite hoc ordine perfectis, vir Dei Ctesiphon et beatissimi socii ipsius sedes sibi, secundum sanctorum Apostolorum, qui eos miserant, praeceptum, ad divini cultus deligunt solemniter ministerium peragendum. Nam ipse in civitate Vergi resedit, caeteris in propriis commeantibus locis, orationi semper et omni sanctitati intenti, donec, expleto laboris sui felici agone, praemium susciperent bene promeritum.
][
  / rite: duly
  / sedes _-is, f._: seat; bishop’s see
  / cultus _-us, m._: worship
  / deligo _-ere_: choose
  / ministerium _-ii, n._: service
  / perago _-ere_: carry out
  / civitas _-atis, f._: city
  / resideo _-ere, -sedi_: settle
  / caeteri _-ae, -a_: the others (ceteri)
  / proprius _-a, -um_: one’s own
  / commeo _-are_: go, travel
  / intentus _-a, -um + dat._: devoted to
  / expleo _-ere, -evi, -etum_: complete
  / agon _-onis, m._: contest (Greek ἀγών)
  / praemium _-ii, n._: reward
][
  - Order: sedes sibi deligunt ad ministerium divini cultus peragendum.
  - Vergi is usually taken to be Berja in Andalusia, at the other end of Spain. intenti goes with all of them.
]

#section[12. Praise of Galicia][LF 200.]

// 63
#passage()[
  Tu autem, inclyta Gallaecia, gaude, quae es ethymologia tui nominis feliciter potita, quia dulcedine caelestis lactis uberius es enutrita; exulta, inquam, et gaude, quia divini gaudii meruisti esse particeps et splendore lucis mundi, amici Dei, reverentissimi Iacobi apostoli es clarificata.
][
  / ethymologia _-ae, f._: origin of a word (etymologia)
  / potior _-iri, potitus + abl._: get, possess
  / dulcedo _-inis, f._: sweetness
  / lac _lactis, n._: milk
  / uber _-eris_: rich; uberius: more richly
  / enutrio _-ire_: nourish
  / exulto _-are_: rejoice
  / mereor _-eri; also_ mereo, merui: deserve
  / particeps _-ipis_: sharing in
  / reverens _-entis_: deserving reverence
][
  - The writer connects Gallaecia with Greek γάλα, γάλακτος, “milk”. This is not the real origin of the name.
]

// 64
#passage()[
  Felix terra tua, tanta felicitate ditata, feliciter apostolico culmine sublimata, felicissimo virtutis Dei robore stabilita. Beata gens tua, quae ad tantam arcem gratiae est elevata ut concessum sit ei a Deo possidere Apostolum proprium, protectorem et specialem patronum.
][
  / felicitas _-atis, f._: happiness
  / dito _-are_: enrich
  / culmen _-inis, n._: summit; high rank
  / sublimo _-are_: raise up
  / stabilio _-ire_: make firm
  / arx _arcis, f._: citadel, height
  / possideo _-ere_: possess
  / specialis _-e_: special
][

]

// 65
#passage()[
  Beatus populus tuus, cui ex sacrosancto provisoris sui tumulo fluunt incessanter caelestia balsama et fragrant suavissime orationum sanctorum non deficientia aromata, ex quibus quotidie reficiendo pascitur et sine tabe saginatur.
][
  / sacrosanctus _-a, -um_: most holy
  / provisor _-oris, m._: one who provides
  / tumulus _-i, m._: tomb
  / fluo _-ere_: flow
  / incessanter: without ceasing
  / balsamum _-i, n._: balm
  / fragro _-are_: smell sweet
  / suavis _-e_: sweet
  / deficio _-ere_: fail
  / aroma _-atis, n._: spice, perfume
  / reficio _-ere_: refresh
  / tabes _-is, f._: decay
  / sagino _-are_: fatten
][
  - orationum sanctorum … aromata: in Revelation 5:8 the prayers of the saints are bowls of incense.
]

#section[13. Prayer to James][LF 200–201.]

// 66
#passage()[
  Ave, beate et beatissime, iuste et iustissime, fili sublimis tonitrui, Iacobe piissime, amice Dei, lux mundi, iudex saeculi, splendor perpetuae lucis, qui salutiferae dispensationis Dei munere cunctas ab Oriente usque in Occidentem, sol orbis terrae, illustras tenebras.
][
  / tonitruum _-i, n._: thunder
  / amicus _-i, m._: friend
  / iudex _-icis, m._: judge
  / cunctus _-a, -um_: all
  / oriens _-entis, m._: east
  / occidens _-entis, m._: west
  / illustro _-are_: light up
][
  - fili … tonitrui: Jesus called James and John “sons of thunder” (Mark 3:17). lux mundi: Matthew 5:14. iudex: Matthew 19:28.
]

// 67
#passage()[
  Quando enim tibi famulata sunt elementa, mare, caelum, terra, tunc illuxerunt divinae claritatis dono coruscationes tuae orbi terrae, dum ex Oriente in Occidentem per mare mirabili potentia divinae operationis vehebaris.
][
  / famulor _-ari + dat._: serve
  / elementum _-i, n._: element
  / illucesco _-ere, -luxi_: shine upon
  / coruscatio _-onis, f._: flash of lightning
  / veho _-ere_: carry
][
  - illuxerunt … orbi terrae: Psalm 76:19 (77:18), a psalm about thunder and the sea.
]

// 68
#passage()[
  O inenarrabilis theologe! Insuperabilis testis perpetuae veritatis! Inexpugnabilis assertor inviolabilis fidei, pretiosissime Iacobe! Tu ante conspectum divinae gloriae inverberatis #fol[LF 201] adstans oculis, in choro sanctorum innocentum inaccessibili splendore refulges, ubi iocundaris perpetua exultatione.
][
  / insuperabilis _-e_: unconquerable
  / testis _-is, m._: witness
  / inexpugnabilis _-e_: not to be taken
  / assertor _-oris, m._: champion
  / inviolabilis _-e_: inviolable
  / inverberatus _-a, -um_: not dazzled
  / adsto _-are_: stand before
  / chorus _-i, m._: choir
  / innocens _-entis_: innocent
  / inaccessibilis _-e_: unapproachable
  / refulgeo _-ere_: shine
  / iocundor _-ari_: be glad
  / exultatio _-onis, f._: rejoicing
][
  - inaccessibili: compare 1 Timothy 6:16.
]

// 69
#passage()[
  Tu columna es orthodoxae religionis, super quam reclinatorium consistit aureum, ad hoc in fundamento Dei domus super basim Christum consolidata, ut omnium imbecillium in te se inclinantium impossibilitates sustentes et foveas.
][
  / columna _-ae, f._: pillar
  / orthodoxus _-a, -um_: orthodox, right in belief
  / religio _-onis, f._: religion
  / reclinatorium _-ii, n._: back-rest, couch
  / consisto _-ere_: stand
  / aureus _-a, -um_: golden
  / fundamentum _-i, n._: foundation
  / basis _-is, f._: base
  / consolido _-are_: make firm
  / imbecillis _-e_: weak
  / inclino _-are_: lean
  / impossibilitas _-atis, f._: inability
  / sustento _-are_: support
  / foveo _-ere_: cherish
][
  - reclinatorium … aureum: Song of Songs 3:10. basim Christum: compare 1 Corinthians 3:11.
  - ad hoc … ut: “for this purpose, that”.
]

// 70
#passage()[
  Et quia quod nostris meritis adipisci nos apud Dominum posse diffidimus, sancta intercessione assequi confidimus tua, quibus nulla digna est confessio, satisfactio nulla, nulla poenitentia, quippe contrito corde et humiliata mente oramus proni, imploramus cernui viscera amplissimae pietatis tuae:
][
  / intercessio _-onis, f._: intercession
  / assequor _-i_: gain
  / confido _-ere_: trust
  / confessio _-onis, f._: confession
  / satisfactio _-onis, f._: making amends
  / poenitentia _-ae, f._: penance
  / humilio _-are_: humble
  / pronus _-a, -um_: face down
  / imploro _-are_: beg
  / cernuus _-a, -um_: bowed down
  / viscera _-um, n._: inner parts; heart
][
  - quod … diffidimus: “what we do not trust that we can obtain”. The antecedent of quibus is “we”.
  - contrito corde et humiliata mente: Psalm 50:19 (51:17).
]

// 71
#passage()[
  concessa tibi Dominica voce potestate remittendi peccata, male commissa nostra dele, crimina terge, scelerum maculas ablue, exilis servitutis nostrae obsequia suscipe; et quamvis te non augeant nostra praeconia, tamen offerimus, quia supplicatione tua mitissima confidimus posse provenire nobis salutis aeternae remedia.
][
  / dominicus _-a, -um_: of the Lord
  / potestas _-atis, f._: power
  / remitto _-ere_: forgive
  / peccatum _-i, n._: sin
  / committo _-ere, -misi, -missum_: commit
  / deleo _-ere_: wipe out
  / crimen _-inis, n._: guilt, crime
  / tergo _-ere_: wipe away
  / scelus _-eris, n._: crime
  / macula _-ae, f._: stain
  / abluo _-ere_: wash off
  / exilis _-e_: thin, poor
  / obsequium _-ii, n._: service
  / quamvis: although
  / augeo _-ere_: increase
  / praeconium _-ii, n._: praise
  / offero _-ferre_: offer
  / mitis _-e_: gentle
  / provenio _-ire_: come forth
  / remedium _-ii, n._: remedy
][
  - potestate remittendi peccata: John 20:23.
]

// 72
#passage()[
  Praeterea, fisi multimode de sanctae tuae protectionis sanctissima gratia, deposcimus suppliciter ut glorificantes te glorifices, dissidentes, ut filius Dei, discordantibus pacifices, in fide Dei unitatem largiaris, invocantes te protegas et robores, memoriam tui celebrantes tuearis et confortes, requirentes te benignissime respicias et visites, ut, dum memineris nostri in beneplacito tuo, laetemur perpetim sanctis tuis precibus cum Christo.
][
  / multimode: in many ways
  / deposco _-ere_: ask earnestly
  / suppliciter: humbly
  / glorifico _-are_: glorify
  / dissideo _-ere_: be at odds
  / discordo _-are_: disagree
  / pacifico _-are_: make peace
  / unitas _-atis, f._: unity
  / celebro _-are_: celebrate
  / tueor _-eri_: protect
  / respicio _-ere_: look upon
  / visito _-are_: visit
  / memini _-isse + gen._: remember
  / beneplacitum _-i, n._: good pleasure
  / perpetim: for ever
][
  - A row of wishes after ut, each with its object first.
  - ut filius Dei: the peacemakers “shall be called sons of God” (Matthew 5:9).
  - dissidentes … discordantibus: roughly “reconcile those who are at odds with those who disagree with them”.
  - memineris … beneplacito: Psalm 105:4 (106:4).
]

#section[14. The miracles, and a church in Neustria][LF 201–202.]

// 73
#passage()[
  Ecce vero, perfectissime Dei amice Iacobe, excellentissime Dei martyr et apostole, in omnem terram exivit sonus tuus et in fines orbis terrae verba praedicationis tuae. Quia in cunctis terrarum locis, quibus Christi auditum est nomen, tu possides perpetuum honorem. Nam radiis tuae sanctae claritatis etiam ita extimas totius christianitatis perlustrasti partes ut ad sanctissima, cum tremore et honore dicenda, ossa tua fideliter concurrat.
][
  / sonus _-i, m._: sound
  / radius _-ii, m._: ray
  / extimus _-a, -um_: outermost
  / christianitas _-atis, f._: Christendom
  / perlustro _-are_: light up
  / concurro _-ere_: come running together
][
  - in omnem terram …: Psalm 18:5 (19:4).
  - The subject of concurrat is probably christianitas. The line may allude to pilgrims (my reading).
]

// 74
#passage()[
  Siquidem ex honorando et venerabilissimo sepulchro tuo emanat iugiter praelucidissimus fons innumerabilium sanitatum, de quo multimodae species variarum infirmitatum saepissime dilutae curantur. Nec tantum corporaliter, sed et spiritualiter gloriosius, clara ostensione, quotidianis patefacit indiciis pium se dilectoribus suis praebere auditum.
][
  / emano _-are_: flow out
  / iugiter: continually
  / praelucidus _-a, -um_: very bright
  / innumerabilis _-e_: countless
  / sanitas _-atis, f._: health, healing
  / multimodus _-a, -um_: of many kinds
  / species _-ei, f._: kind
  / infirmitas _-atis, f._: illness
  / diluo _-ere, -ui, -utum_: wash away
  / curo _-are_: cure
  / corporaliter: in the body
  / ostensio _-onis, f._: showing
  / quotidianus _-a, -um_: daily
  / indicium _-ii, n._: proof, sign
  / dilector _-oris, m._: one who loves
  / auditus _-us, m._: hearing
][
  - The writer now speaks of James in the third person: “he shows that he gives a kind ear”.
]

// 75
#passage()[
  Dum leprosos, omnium foedatos varietate peccatorum, curat; claudos, a rectitudine viarum Dei exorbitantes, redintegrat; febres vitiorum, diabolico algore torpentes, expellit; surdis, in lege #fol[LF 202] Dei obturatum habentibus auditum, aperit; caecis quoque, claritatem mandatorum Dei intueri non valentibus, lucem restituit; ora, ad Dei pronuncianda magnalia muta, in laudibus Christi reserat.
][
  / leprosus _-i, m._: leper
  / foedo _-are_: make foul
  / varietas _-atis, f._: variety
  / claudus _-a, -um_: lame
  / rectitudo _-inis, f._: straightness
  / exorbito _-are_: leave the track
  / redintegro _-are_: make whole
  / febris _-is, f._: fever
  / diabolicus _-a, -um_: of the devil
  / algor _-oris, m._: cold
  / torpeo _-ere_: be numb
  / expello _-ere_: drive out
  / surdus _-a, -um_: deaf
  / obturo _-are_: stop up
  / aperio _-ire_: open
  / caecus _-a, -um_: blind
  / restituo _-ere_: give back
  / pronuncio _-are_: proclaim
  / magnalia _-ium, n._: great deeds
  / mutus _-a, -um_: dumb
  / resero _-are_: unlock
][
  - Each illness is explained as a sin. The miracles of the Gospel (Matthew 11:5) are the model.
]

// 76
#passage()[
  Sic miris mirandisque praecellentissimi Apostoli virtutibus sperata provenit credentibus indulgentia, quia praestantior est sanitas animarum quam corporum. Et non solum in hoc omni reverentia excolendo, verum in omnibus eius sancto nomini dicatis locis divina haec operatur pietas.
][
  / praecellens _-entis_: outstanding
  / praestans _-antis_: excellent
  / reverentia _-ae, f._: reverence
  / dico _-are_: dedicate
][
  - in hoc … excolendo: supply loco, the place of the tomb.
]

// 77
#passage()[
  Est namque in Neustriae partibus ecclesia sanctae eius memoriae sacrata, in qua ipsius gloriosissimae venerantur reliquiae, Floriacensi sancti Benedicti subdita basilicae, ubi tanta fieri quotidiana operatione novimus miracula, quanta decet tantum operari Apostolum, quae etiam alias in plurimis pretiosorum sufficerent basilicis sanctorum.
][
  / veneror _-ari_: venerate; here passive
  / reliquiae _-arum, f._: relics
  / Floriacensis _-e_: of Fleury
  / subdo _-ere, -didi, -ditum_: put under
  / basilica _-ae, f._: basilica, church
  / decet _-ere_: it is fitting
  / alias: elsewhere
  / sufficio _-ere_: be enough
][
  - Neustria: the north-west of the Frankish kingdom.
  - The abbey of Fleury claimed to have the body of Saint Benedict. The church in Neustria belonged to the abbey, and du Bois found the text in a manuscript of Fleury. So the writer was probably a monk there.
  - in plurimis …: the miracles would be enough for very many other churches.
]

// 78
#passage()[
  Pro his omnibus gratias agimus tibi, sacrum vocabulum maiestatis, sancta Dei Trinitas et Unitas, immensam maiestatis tuae implorantes pietatem, ut cum beato Iacobo apostolo vitam mereamur possidere perpetuam.
][
  / gratias ago _-ere_: give thanks
  / trinitas _-atis, f._: trinity
][

]
