// The legend of Our Lady of the Pillar: reading text with vocabulary.
// Compile with: typst compile pillar-legend-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Legend of Our Lady of the Pillar", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number of the printing, at the place where the new page starts.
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

#align(center)[
  #text(size: 17pt)[The Legend of Our Lady of the Pillar] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Mary appears to James at Saragossa: Latin text from the #emph[Acta Sanctorum], July VI, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[116] show where a new page of the printing starts, and the numbers with § are the paragraphs of the printing.

  *The text.* Guilielmus Cuperus printed the legend in his treatise on James in the _Acta Sanctorum_, July, vol. VI (Palmé reprint), pp. 115–116. In 1722 he had seen it at Saragossa, at the end of a parchment manuscript in the archive of Santa María del Pilar, which he thought was written around the 13th century. After the legend come five shorter texts that he quotes in his commentary (pp. 117 and 124): an undated prayer and four texts from 1456 to 1723. Claude transcribed them all, proofread them twice against the page images, corrected five misprints and odd forms, and added modern punctuation, paragraphs and the English headings. The transcription and the list of corrections are in `pillar-legend-latin.md`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *Where this Latin differs from classical Latin*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - The ablative of the gerund often does the work of a present participle: _venit ad Hispanias praedicando_, “he came to Spain, preaching”.
  - _quatenus_ with the subjunctive means “that”, like classical _ut_ after verbs of asking and ordering. _qualiter_ means “how”.
  - _praefatus_, _praedictus_, _supradictus_, _praelibatus_ and _dictus_ all mean “the aforesaid”, as in legal documents.
  - _ipse_ is often no more than “he”, “she” or “the”.
  - _existere_ can stand for _esse_: _existit_ for _est_, _extitit_ for _fuit_.
  - The style is ornate: an adjective may stand far from its noun, and Mary is called by many titles.
  - Spelling is that of the printing, with _j_ and _v_, but with _ae_ and _oe_ for _æ_ and _œ_: _seculum_ (saeculum), _lacryma_ (lacrima), _concio_ (contio).
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / aedifico _-are_: build
  / angelus _-i, m._: angel
  / beatus _-a, -um_: blessed; as a title: Saint
  / Caesaraugusta _-ae, f._: Saragossa (Zaragoza); Caesaraugustanus: of Saragossa
  / capella, cappella _-ae, f._: chapel
  / chorus _-i, m._: choir
  / columna _-ae, f._: column, pillar
  / Deipara _-ae, f._: she who bore God, Mother of God
  / ecclesia _-ae, f._: church
  / fideles _-ium, m._: the faithful, believers
  ], glosses[
  / Genitrix _-icis, f._: mother; Dei Genitrix: Mother of God
  / Iberus _-i, m._: the Ebro, the river of Saragossa
  / Jacobus Major _Jacobi Majoris, m._: James the Greater, son of Zebedee
  / nuncupo _-are_: call, name
  / oratio _-onis, f._: prayer
  / pilare _-is, n._: pillar (medieval); sancta Maria de Pilari: Our Lady of the Pillar
  / praedico _-are_: proclaim, preach
  / signum _-i, n._: sign; miracle
  / Virgo _-inis, f._: the Virgin (Mary)
  ])
]

#v(3mm)

// 1
#passage(head: [§ 559. Prologue])[
  #fol[115] Ad laudem et gloriam summae Trinitatis, Patris et Filii et Spiritus sancti, qui est verus Deus, trinus et unus, et ad promulganda beneficia et praeconia Advocatae humani generis, Filii Altissimi Genitricis, annuntiamus fidelibus universis narratione veridica et fideli qualiter ab exordio Christianae religionis camera seu basilica sanctae Mariae de Pilari civitatis Caesaraugustanae et ecclesia ejusdem adorsa fuerit fundamentum.
][
  / trinus _-a, -um_: threefold, three in one
  / promulgo _-are_: make public
  / praeconium _-ii, n._: praise; fame
  / advocata _-ae, f._: advocate, protectress
  / Altissimus _-i, m._: the Most High
  / annuntio _-are_: announce, tell
  / veridicus _-a, -um_: truthful
  / exordium _-ii, n._: beginning
  / camera _-ae, f._: vault, chamber; here: chapel
  / seu: or
  / civitas _-atis, f._: city
  / adordior _-iri, -orsus_: begin
][
  - ad promulganda beneficia et praeconia: gerundive, “to make known the benefits and the praises”.
  - Filii Altissimi Genitricis: in apposition to Advocatae, “Mother of the Son of the Most High”.
  - adorsa fuerit fundamentum: “made a beginning of its foundation”, that is, came to be founded. The subjunctive is that of an indirect question after qualiter.
]

// 2
#passage()[
  Consequenter notitiae fidelium tradere disponimus pauca quaedam quae de mirabilibus multis ad nostram notitiam pervenerunt, operante Virginis Filio, precibus et meritis Genitricis ipsius, cappellae de praelibato Pilari devotis.
][
  / consequenter: after that, next
  / notitia _-ae, f._: knowledge
  / dispono _-ere_: arrange; intend
  / mirabilia _-ium, n._: wonders
  / operor _-ari_: work, be at work
  / preces _-um, f._: prayers
  / meritum _-i, n._: merit
  / devotus _-a, -um + dat._: devoted to
][
  - operante Virginis Filio: ablative absolute, “through the working of the Virgin’s Son”.
  - devotis is probably dative: the wonders were done “for those devoted to the chapel of the aforesaid Pillar”. Those wonders are not told in the printed text.
]

// 3
#passage(head: [§ 560. The apostles leave Judea])[
  Post passionem et resurrectionem Salvatoris Domini nostri Jesu Christi, ac ipsius in caelum aureo volatu ascensum, remansit piissima Virgo virgini commissa Joanni. Crescente vero discipulorum numero in Judaea, ad apostolorum praedicationem et signa fremuerunt quorumdam corda Judaeorum perfida, magnamque adversus Christi Ecclesiam persecutionem saevissimam commovendo, lapidantes Stephanum, diversosque nihilominus trucidando.
][
  / passio _-onis, f._: suffering, Passion
  / Salvator _-oris, m._: Saviour
  / volatus _-us, m._: flight
  / ascensus _-us, m._: going up, ascension
  / piissimus _-a, -um_: most loving, most holy
  / committo _-ere, -misi, -missum_: entrust
  / cresco _-ere_: grow
  / fremo _-ere, -ui_: growl, rage
  / perfidus _-a, -um_: faithless
  / persecutio _-onis, f._: persecution
  / saevus _-a, -um_: cruel, savage
  / commoveo _-ere_: stir up
  / lapido _-are_: stone
  / diversi _-ae, -a_: various (people)
  / nihilominus: no less; also
  / trucido _-are_: slaughter
][
  - Virgo virgini commissa Joanni: “the Virgin entrusted to John, himself a virgin”. On the cross Jesus gives his mother into John’s care (John 19:26–27).
  - ad … praedicationem et signa: “at the preaching and miracles”.
  - commovendo, lapidantes, trucidando: two gerunds and a participle with the same sense, “stirring up, stoning, slaughtering”. They all depend on fremuerunt. For Stephen and the persecution see Acts 7:57–8:1.
]

// 4
#passage()[
  Propterea dixerunt ad eos apostoli: «Vobis quidem primum oportebat praedicare verbum Dei; sed quia repulistis illud, et indignos vos judicastis aeternae vitae, ecce convertimur ad gentes.» Sicque euntes per mundum universum, juxta Christi mandatum praedicaverunt Euangelium omni creaturae, unusquisque in sorte sua. Cum autem egrederentur de Judaea, unusquisque accipiebat congerium et benedictionem ab ipsa gloriosa Virgine benedicta.
][
  / propterea: for that reason
  / oportet _oportuit_: it is right, one ought
  / repello _-ere, reppuli, repulsum_: push away, reject
  / indignus _-a, -um + gen._: unworthy of
  / convertor _-verti_: turn (oneself)
  / gentes _-ium, f._: the peoples, the gentiles
  / juxta _+ acc._: according to
  / mandatum _-i, n._: command
  / creatura _-ae, f._: creature
  / unusquisque: each one
  / sors _sortis, f._: lot; share, allotted region
  / egredior _-gredi_: go out, leave
  / congerium _-ii, n._: leave to go (see note)
  / benedictio _-onis, f._: blessing
][
  - Vobis … gentes: the words of Paul and Barnabas in Acts 13:46. repulistis is the Vulgate’s spelling of reppulistis.
  - euntes … omni creaturae: Mark 16:15.
  - congerium: Cuperus explains it in the margin as licentia abeundi, “permission to leave”. Perhaps a Latin form of the word that is _congé_ in French, from commeatus (a guess).
]

// 5
#passage(head: [§ 561. James is sent to Spain])[
  Interea, revelante Spiritu sancto, beatus Jacobus Major, frater Joannis, filius Zebedaei, mandatum accepit a Christo quatenus ad partes Hispanas verbum Dei praedicaturus accederet. Ipse vero, statim pergens ad Virginem, osculatis manibus licentiam et benedictionem piis lacrymis postulabat.
][
  / interea: meanwhile
  / revelo _-are_: reveal
  / partes _-ium, f._: parts; region
  / accedo _-ere_: go to
  / pergo _-ere_: go on, go straight to
  / osculor _-ari_: kiss
  / licentia _-ae, f._: permission, leave
  / lacryma _-ae, f._: tear (lacrima)
  / postulo _-are_: ask for
][
  - praedicaturus: the future participle expresses purpose, “in order to preach”.
  - osculatis manibus: “having kissed her hands”. The participle of the deponent osculari is used here in a passive sense.
]

// 6
#passage()[
  Ad quem Virgo: «Vade», inquit, «fili; imple mandatum Magistri tui; et per ipsum te precor quatenus in una civitate Hispaniae, ubi majorem numerum hominum ad fidem converteris, ibi ecclesiam in mei memoriam, prout te monstravero, facias.»
][
  / vado _-ere_: go
  / impleo _-ere_: fill; carry out
  / precor _-ari_: pray, beg
  / converto _-ere, -verti_: turn; convert
  / prout: just as
  / monstro _-are_: show
][
  - converteris and monstravero are future perfects: “where you will have converted”, “as I shall have shown”.
  - in mei memoriam: “in memory of me”. te stands for tibi.
]

// 7
#passage()[
  Progrediens autem beatus Jacobus ex Hierusalem, venit ad Hispanias praedicando. Inde pertransiens per Asturias, devenit in civitatem Oveti, ubi unum ad fidem convertit. Sicque Galliciam intrans, Patronum civitatem alloquitur; inde properans in Castellam, quae major Hispania nuncupatur, tandem venit in minorem Hispaniam, quae Aragonia dicitur, in regione illa quae Celtiberia nuncupatur, ubi sita est Caesaraugustana civitas ad Iberi fluvii ripam.
][
  / progredior _-gredi_: go forward, set out
  / pertranseo _-ire_: pass through
  / Asturiae _-arum, f._: Asturias, in the north of Spain
  / devenio _-ire, -veni_: arrive at
  / Ovetum _-i, n._: Oviedo
  / Gallicia _-ae, f._: Galicia
  / Patronum _-i, n._: Padrón, in Galicia
  / alloquor _-loqui_: speak to
  / propero _-are_: hurry
  / Castella _-ae, f._: Castile
  / Aragonia _-ae, f._: Aragon
  / Celtiberia _-ae, f._: land of the Celtiberians, in inland Spain
  / situs _-a, -um_: situated
  / ripa _-ae, f._: bank
][
  - alloquitur: “he addresses the city”. Cuperus’s margin explains: “that is, he preaches there”.
  - in regione illa: classical Latin would have in regionem illam.
]

// 8
#passage(head: [§ 562. The vision by the river])[
  Ibi igitur beatus Jacobus, multis diebus praedicans, viros octo convertit ad Christum, cum quibus quotidie tractans de regno Dei, exibat ex parte noctis ad ripam fluminis quietis causa, in loco ubi paleae jactabantur. Ibi namque post soporem orationi vacantes, turbationes hominum et molestias gentilium declinabant.
][
  / quotidie: daily
  / tracto _-are_: handle; discuss
  / exeo _-ire_: go out
  / quies _-etis, f._: rest, quiet
  / palea _-ae, f._: chaff
  / jacto _-are_: throw (away)
  / sopor _-oris, m._: sleep
  / vaco _-are + dat._: have time for, devote oneself to
  / turbatio _-onis, f._: disturbance
  / molestia _-ae, f._: annoyance
  / gentilis _-is, m._: gentile, pagan
  / declino _-are_: turn aside; avoid
][
  - ex parte noctis: “for part of the night”.
  - The verb changes from singular (exibat) to plural (declinabant): now the eight converts are included.
]

// 9
#passage()[
  Et ecce, post dies aliquot, media nocte lustrante, stabat beatus Jacobus cum fidelibus supradictis, contemplatione et orationibus fatigatis. Ceteris igitur sopore deditis, in hora ipsa mediae noctis audivit beatus apostolus voces angelorum cantantium «Ave Maria, gratia plena», quasi suavi invitatorio matutinale Virginis inchoando officium.
][
  / aliquot: some, a few
  / lustro _-are_: go round; pass by
  / contemplatio _-onis, f._: contemplation
  / fatigo _-are_: tire out
  / deditus _-a, -um_: given over to
  / suavis _-e_: sweet
  / invitatorium _-ii, n._: the chant that opens matins
  / matutinalis _-e_: of the morning; officium matutinale: matins, the prayers said at night or before dawn
  / inchoo _-are_: begin
][
  - media nocte lustrante: “as midnight was passing”.
  - fatigatis goes with fidelibus; sopore deditis is for sopori deditis.
  - Ave Maria, gratia plena: the angel’s greeting in Luke 1:28. Here it serves as invitatory: “beginning, as it were, the Virgin’s matins with a sweet opening chant”.
]

// 10
#passage()[
  Qui statim flectens genua sua, vidit Virginem matrem Christi inter duos choros millium angelorum super pilare quoddam marmoreum residentem. Concentus igitur caelestis militiae angelorum matutinale Virginis cum versu «Benedicamus Domino» compleverunt.
][
  / flecto _-ere_: bend
  / genu _-us, n._: knee
  / mille _pl._ milia _(here_ millia_)_: thousand
  / marmoreus _-a, -um_: of marble
  / resideo _-ere_: sit
  / concentus _-us, m._: singing together, harmony
  / caelestis _-e_: heavenly
  / militia _-ae, f._: army, host
  / compleo _-ere, -evi_: finish
][
  - Qui is James.
  - Concentus is plural here, as the verb shows: “the voices in harmony”.
  - Benedicamus Domino, “let us bless the Lord”: the verse that closes the service. The angels sing matins from beginning to end.
]

// 11
#passage(head: [§ 563. Mary speaks to James])[
  Quo finito, piissimus vultus beatae Virginis Mariae apostolum sanctum ad se quam dulciter evocavit: «Ecce», inquit, «Jacobe fili, locus signatus meoque honori deputatus, in quo in mei memoriam tua industria mea ecclesia construatur. Conspice quinimo pilare hoc in quo sedeo: nam Filius meus, magister tuus, per manus angelorum illud transmisit ex alto, circa cujus situm capellae altare locabis.
][
  / vultus _-us, m._: face
  / dulciter: sweetly
  / evoco _-are_: call
  / signo _-are_: mark
  / deputo _-are_: assign, destine
  / industria _-ae, f._: effort
  / construo _-ere_: build
  / conspicio _-ere_: look at
  / quinimo: indeed, what is more (quin immo)
  / transmitto _-ere, -misi, -missum_: send across; send
  / situs _-us, m._: position, place
  / altare _-is, n._: altar
  / loco _-are_: place
][
  - quam dulciter: “how sweetly!”, or simply “very sweetly”.
  - in quo … construatur: subjunctive of purpose, “where my church is to be built”.
]

// 12
#passage()[
  In quo praesertim loco, precibus ac reverentia mea, signa et mirabilia Altissimi virtus operabitur admiranda, illis nimirum qui in suis necessitatibus meum auxilium implorabunt; eritque pilare illud in loco isto usque in finem mundi, et Christum colentes numquam ex hac urbe deficient.»
][
  / praesertim: especially
  / reverentia _-ae, f._: respect
  / virtus _-utis, f._: power
  / admirandus _-a, -um_: wonderful
  / nimirum: that is, of course
  / necessitas _-atis, f._: need
  / imploro _-are_: beg for
  / colo _-ere_: honour, worship
  / deficio _-ere_: fail, be lacking
][
  - precibus ac reverentia mea: “through my prayers and out of reverence for me”.
  - Subject of operabitur is Altissimi virtus; signa et mirabilia … admiranda is the object.
]

// 13
#passage()[
  Tunc Jacobus apostolus, hilaratus laetitia multa, innumeras gratias Christo referens, easdem retulit Genitrici. Et ecce, subito caelestis illa concio angelorum, Dominam caelorum suscipiens, ad Hierosolymam urbem reduxit et in suam cellulam collocavit. Hic est enim exercitus ille millium angelorum quem Deus misit ad Virginem in hora qua Christum concepit, ut illam servarent et viis omnibus sociarent, et illaesum puerum custodirent.
][
  / hilaro _-are_: make glad
  / laetitia _-ae, f._: joy
  / innumerus _-a, -um_: countless
  / gratias refero _-ferre, rettuli_: give thanks
  / concio _-onis, f._: gathering (contio)
  / suscipio _-ere_: take up
  / reduco _-ere, -duxi_: bring back
  / cellula _-ae, f._: little room
  / colloco _-are_: place, settle
  / concipio _-ere, -cepi_: conceive
  / socio _-are_: here: accompany
  / illaesus _-a, -um_: unharmed
][
  - retulit: for rettulit. Mary is taken back to Jerusalem because she is still alive.
  - servarent … sociarent … custodirent: plural, because exercitus means many angels.
]

// 14
#passage(head: [§ 564. James builds the church])[
  Beatus autem Jacobus, de tanta visione et consolatione congaudens, continuo coepit ibi aedificare ecclesiam, juvantibus, quos ad fidem converterat, supradictis. Capit autem praefata basilica octo quasi passus latitudinis et sexdecim longitudinis, habens pilare praedictum in capite versus Iberum cum altari.
][
  / visio _-onis, f._: vision
  / consolatio _-onis, f._: comfort
  / congaudeo _-ere_: rejoice (at)
  / continuo: immediately
  / capio _-ere_: here: take up, measure
  / passus _-us, m._: pace
  / latitudo _-inis, f._: width
  / sexdecim: sixteen
  / longitudo _-inis, f._: length
  / versus _+ acc._: towards
][
  - juvantibus … supradictis: ablative absolute, “with the help of the aforesaid men, whom he had converted to the faith”.
  - in capite: at the “head” of the church, the end where the altar stands.
]

// 15
#passage()[
  In cujus ecclesiae servitium unum de praedictis in presbyterum, quasi magis idoneum, beatus Jacobus ordinavit. Consecrans vero praedictam ecclesiam, et ipsos Christicolas in pace dimittens, reversus est in Judaeam, verbum Domini praedicando. Intitulavit autem ipsam ecclesiam Sanctam Mariam de Pilari.
][
  / servitium _-ii, n._: service
  / presbyter _-eri, m._: priest
  / idoneus _-a, -um_: suitable
  / ordino _-are_: ordain
  / consecro _-are_: consecrate
  / Christicola _-ae, m._: worshipper of Christ, Christian
  / dimitto _-ere_: send away, leave
  / revertor _-verti, -versus_: return
  / intitulo _-are_: give a title to, name
][
  - quasi magis idoneum: “as being the most suitable”.
]

// 16
#passage()[
  Haec est enim pri#fol[116]ma mundi ecclesia in honore Virginis apostolicis manibus dedicata. Haec enim angelica camera [in] primordiis Ecclesiae fabricata. Haec est aula sacratissima saepius per Virginem visitata, in qua cum angelicis choris visa est saepius Dei Genitrix matutinos psallere psalmos. In hac siquidem obtentu Virginis plurimis praestantur beneficia et operantur insignia multa, praestante Domino nostro Jesu Christo, qui cum Patre et Spiritu sancto vivit et regnat per infinita secula. Amen.
][
  / dedico _-are_: dedicate
  / primordia _-orum, n._: first beginnings
  / fabrico _-are_: make, build
  / aula _-ae, f._: hall, court
  / sacratus _-a, -um_: sacred
  / matutinus _-a, -um_: of the morning
  / psallo _-ere_: sing (psalms)
  / psalmus _-i, m._: psalm
  / siquidem: indeed
  / obtentus _-us, m._: pleading, intercession
  / praesto _-are_: grant; bring about
  / insigne _-is, n._: sign; here: remarkable deed
  / seculum _-i, n._: age (saeculum); per secula: for ever
][
  - The printing has [in] in square brackets: an addition to the text. With the second Haec supply est.
  - saepius: “quite often”, weaker than a real comparative.
  - operantur has a passive sense here: “are worked”.
]

// 17
#passage(head: [Later texts \ § 571. Prayer from an old Mass of the dedication of the church])[
  #fol[117] Omnipotens aeterne Deus, qui sacratissimam Virginem matrem tuam inter choros angelorum super columna marmorea, a te ab alto emissa, venire dum adhuc viveret dignatus es, ut basilica de Pilari in ejus honorem a protomartyre apostolorum Jacobo suisque sanctissimis discipulis aedificaretur: praesta, quaesumus, ejus meritis et intercessione fiat impetrabile quod fida mente poscimus. Qui vivis et regnas, etc.
][
  / omnipotens _-entis_: almighty
  / emitto _-ere, -misi, -missum_: send out
  / dignor _-ari_: deign, think fit
  / protomartyr _-yris, m._: first martyr
  / quaesumus: we ask, please
  / intercessio _-onis, f._: intercession
  / impetrabilis _-e_: that can be obtained
  / fidus _-a, -um_: trusting, faithful
  / posco _-ere_: ask for
][
  - Cuperus knew this prayer from an old Mass printed in Gothic type. It was still sung every day in his time.
  - Virginem … venire … dignatus es: “who saw fit that the Virgin should come”.
  - The prayer speaks to Christ: hence matrem tuam. James is the first martyr among the apostles (Acts 12:2).
  - praesta … fiat: supply ut, “grant that”.
]

// 18
#passage(head: [§ 574. Pope Callixtus III, from an indulgence of 1456])[
  … in qua dicta beata Maria Virgo, antequam ad caelos assumeretur, cum Jesu Christo filio suo ac domino nostro, beato Jacobo Majori in columna marmorea apparuit, et ob hoc ipsa ecclesia nomen beatae Mariae de Pilari assumpsit, ac inibi quamplurima et infinita miracula divina permissione dietim fiunt;
][
  / assumo _-ere, -sumpsi, -sumptum_: take up; take on
  / appareo _-ere, -ui_: appear
  / ob _+ acc._: because of
  / inibi: in that very place
  / quamplurimi _-ae, -a_: very many
  / infinitus _-a, -um_: endless, countless
  / permissio _-onis, f._: permission
  / dietim: daily
][
  - in qua: in the church of the Pillar. The pope grants an indulgence to those who visit it.
  - Here Christ appears together with his mother. The legend does not say that.
]

// 19
#passage()[
  nec non Christi fideles cum magna devotione et veneratione imaginem ejusdem beatae Mariae et ejus Filii in quadam cappella ipsius ecclesiae, quae de mandato beatae Mariae per dictum beatum Jacobum fabricata, et camera angelica Dei Genitricis de Pilari nuncupata et appellata existit, colunt et venerantur, et cum magna devotione visitare non cessant.
][
  / nec non: and also
  / devotio _-onis, f._: devotion
  / veneratio _-onis, f._: reverence
  / imago _-inis, f._: image
  / appello _-are_: call
  / veneror _-ari_: venerate
  / visito _-are_: visit
  / cesso _-are_: stop
][
  - Main line: Christi fideles … imaginem … colunt et venerantur. The quae-clause describes the chapel.
  - fabricata … nuncupata et appellata existit: existit for est, “was built and is called”.
]

// 20
#passage(head: [§ 573. King John II of Aragon, from a privilege of 1459])[
  … ecclesiae quae inter ecclesias alias Hispaniae divinis mysteriis et miraculis refulget, et de illius institutione et aedificatione, testante historia, multa miraculosa referuntur; et principaliter illud mirabile, quod in vita ipsius beatae ac gloriosae Virginis, ejusque jussu, a beato Jacobo Majori apostolo constructa et aedificata extitit, in cujus capite ipsa beata Virgo pilare marmoreum, quod sibi e caelo transmissum habuerat, et supra quod eidem beato apostolo apparuit, firmari et collocari jussit.
][
  / mysterium _-ii, n._: mystery; sacred rite
  / refulgeo _-ere_: shine
  / institutio _-onis, f._: founding
  / aedificatio _-onis, f._: building
  / testor _-ari_: bear witness
  / miraculosus _-a, -um_: miraculous
  / refero _-ferre_: here: report, tell
  / principaliter: above all
  / mirabilis _-e_: wonderful
  / jussu _+ gen._: by order of
  / firmo _-are_: make firm, fix
][
  - illud mirabile, quod: “this marvel, that the church was built in the lifetime of the Virgin”. The subject of extitit (for fuit) is the church.
  - transmissum habuerat: “had had sent”. In Spanish _haber_ with a participle became the normal perfect.
]

// 21
#passage(head: [§§ 617–619. Three lessons proposed to Rome in 1723, not accepted])[
  #fol[124] _Lectio IV._ Ex apostolis, qui post admirabilem Christi in caelos ascensum ad docendas omnes gentes, distributis sibi terrarum partibus, profecti sunt, Jacobus, cognomento Major, divino consilio in Hispaniam appulit; ubi cum discipulos nonnullos Christianis mysteriis imbuisset, Caesaraugustae, quae Aragoniae caput et metropolis est, aliquamdiu substitit, ibique a beatissima Virgine Dei Genitrice Maria insigni beneficio dignatus est, cujus memoriam celebri traditione commendatam plurima etiam vetustatis monumenta ad posteros propagarunt.
][
  / lectio _-onis, f._: reading, lesson
  / admirabilis _-e_: wonderful
  / distribuo _-ere, -ui, -utum_: divide, share out
  / proficiscor _-ficisci, -fectus_: set out
  / cognomentum _-i, n._: surname
  / consilium _-ii, n._: plan; counsel
  / appello _-ere, -puli_: land
  / nonnulli _-ae, -a_: some
  / imbuo _-ere, -ui_: steep; instruct in
  / metropolis _-is, f._: chief city
  / aliquamdiu _also_ aliquandiu: for some time
  / subsisto _-ere, -stiti_: stay
  / insignis _-e_: remarkable
  / celeber _-bris, -bre_: well known
  / commendo _-are_: commend; hand down
  / vetustas _-atis, f._: antiquity
  / posteri _-orum, m._: later generations
  / propago _-are_: spread, pass on
][
  - The lessons were meant for matins on the feast. Their Latin is classical again.
  - Caesaraugustae: locative, “at Saragossa”.
  - dignatus est: passive, “was honoured with”.
  - propagarunt: for propagaverunt. Its subject is plurima monumenta.
]

// 22
#passage()[
  _Lectio V._ Apostolo enim, ut ferunt, ad Iberi fluminis ripam una cum discipulis noctu secedere solito, ut rerum divinarum contemplationi liberius vacaret, Deipara adhuc in humanis agens apparuit, ac sese inter angelorum choros columnae insistentem conspiciendam dedit, eique injunxit ut omnipotenti Deo sacellum dedicaret. Quare Jacobus, nihil cunctatus, discipulis opem ferentibus, aediculam Deo in honorem beatae Virginis exstruxit, quae a columna cognomen accepit.
][
  / una cum: together with
  / noctu: by night
  / secedo _-ere_: withdraw
  / soleo _-ere, solitus_: be accustomed
  / insisto _-ere + dat._: stand on
  / injungo _-ere, -junxi + dat._: charge, order
  / sacellum _-i, n._: small shrine, chapel
  / quare: therefore
  / cunctor _-ari_: hesitate
  / ops _opis, f._: help; opem ferre: give help
  / aedicula _-ae, f._: small building, chapel
  / exstruo _-ere, -struxi_: build
  / cognomen _-inis, n._: surname, additional name
][
  - ut ferunt: “as they say”. A careful phrase: the writer reports a tradition.
  - Apostolo … secedere solito: dative with apparuit, “to the apostle, who was accustomed to withdraw”.
  - in humanis agens: “living among human beings”, still alive on earth.
  - sese … conspiciendam dedit: “showed herself”.
]

// 23
#passage()[
  Ac plane mirandum est quod, regione toties a Christiani nominis hostibus, ac Saracenis praesertim, vexata, totque sacris templis aut solo aequatis aut in profanos usus conversis, haec beatae Virginis aedes sarta tecta perpetuo steterit.
][
  / plane: clearly, truly
  / toties: so often
  / Saraceni _-orum, m._: Saracens, Muslims
  / vexo _-are_: harass
  / tot: so many
  / solo aequo _-are_: level with the ground
  / profanus _-a, -um_: not sacred
  / aedes _-is, f._: temple, church
  / sartus tectus _-a, -um_: in good repair (“mended and roofed”)
  / perpetuo: without a break
][
  - regione … vexata and tot templis … aequatis … conversis: ablatives absolute, “although the region was harassed … and so many churches were …”.
]

// 24
#passage()[
  _Lectio VI._ Inter ipsas autem infelicium temporum clades haec sacra religionis, sanctitatis ac publici consilii ara portusque salutis incolis fidelibus fuit. Sed procedentibus deinde seculis, cum ad eam undique populi confluerent, assiduis prodigiis maxime nobilitata est, ac summorum pontificum regumque privilegiis et largitionibus insignita.
][
  / infelix _-icis_: unhappy
  / clades _-is, f._: disaster
  / sanctitas _-atis, f._: holiness
  / ara _-ae, f._: altar; refuge
  / portus _-us, m._: harbour
  / salus _-utis, f._: safety; salvation
  / incola _-ae, m._: inhabitant
  / procedo _-ere_: go on, advance
  / undique: from all sides
  / confluo _-ere_: stream together
  / assiduus _-a, -um_: constant
  / prodigium _-ii, n._: marvel
  / nobilito _-are_: make famous
  / summus pontifex _-icis, m._: the pope
  / privilegium _-ii, n._: privilege
  / largitio _-onis, f._: generous gift
  / insignio _-ire, -ivi, -itum_: distinguish
][

]

// 25
#passage()[
  Quibus permotus Innocentius XIII pontifex maximus, ad cultum illibatae Virginis amplificandum, benigne concessit ut in ejusdem ecclesiae dedicatione, quarto Idus Octobris, ab omnibus qui in civitate ac dioecesi Caesaraugustana ad horas canonicas tenentur officium solenni ritu recitaretur; qua ipsa die ecclesiae etiam sancti Salvatoris ejusdem metropolitanae dedicatio celebratur.
][
  / permoveo _-ere, -movi, -motum_: move deeply
  / cultus _-us, m._: worship
  / illibatus _-a, -um_: untouched, pure
  / amplifico _-are_: enlarge
  / benigne: kindly
  / concedo _-ere, -cessi_: grant
  / dedicatio _-onis, f._: dedication (feast)
  / dioecesis _-is, f._: diocese
  / horae canonicae _-arum, f._: the fixed hours of prayer
  / teneor _-eri_: be bound to
  / solennis _-e_: solemn (sollemnis)
  / ritus _-us, m._: rite
  / recito _-are_: read aloud, recite
  / metropolitanus _-a, -um_: metropolitan, of the archbishop
][
  - Innocent XIII was pope from 1721 to 1724.
  - quarto Idus Octobris: the fourth day before the Ides (15 October), counting both ends: 12 October. Our Lady of the Pillar is still celebrated on that day.
  - The church of the Saviour (Spanish _La Seo_) is the other cathedral of Saragossa.
]

// 26
#passage(head: [§ 620. The text approved on 7 August 1723])[
  Sane inter cetera sacra loca quae in Hispaniis speciali devotione coluntur, illustri fama ille notissimus est qui, Virginis Matris nomine Caesaraugustae Deo consecratus, a columna cognomen accepit. Ut enim pia et antiqua traditio habet, cum Jacobus apostolus, Major nuncupatus, divino consilio in Hispaniam appulisset, et aliquandiu Caesaraugustae substitisset, ibi a beatissima Virgine insigni beneficio dignatus est:
][
  / sane: certainly
  / specialis _-e_: special
  / illustris _-e_: bright; famous
  / notus _-a, -um_: known
  / traditio _-onis, f._: tradition
][
  - ille: supply locus. The plural is neuter (loca), the singular masculine (locus).
  - Much is taken over from the rejected lessons, but the pillar is now only the source of the church’s name. The text no longer says that Mary stood on it among angels.
]

// 27
#passage()[
  ipsi namque, ut ibidem perhibetur, cum aliquot discipulis noctu ad Iberi fluminis ripam oranti Deipara, adhuc in humanis agens, apparuit, eique injunxit ut sacellum exstrueret. Quare nihil cunctatus apostolus, discipulis opem ferentibus, aediculam Deo in ejusdem Virginis honorem dedicavit. Procedentibus autem seculis augustior accessit ecclesia, cujus dedicatio, atque etiam alterius ecclesiae sancti Salvatoris in civitate et dioecesi Caesaraugustana, quarto Idus Octobris anniversaria solemnitate celebratur.
][
  / ibidem: in the same place
  / perhibeo _-ere_: say, report
  / augustus _-a, -um_: majestic
  / accedo _-ere, -cessi_: here: be added
  / anniversarius _-a, -um_: yearly
  / solemnitas _-atis, f._: solemn celebration
][
  - ipsi … oranti: dative with apparuit, “to him, as he was praying”.
  - augustior accessit ecclesia: “a grander church was added”: apparently the writer means a larger church beside or around the chapel of James.
]
