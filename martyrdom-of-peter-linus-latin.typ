// The Martyrdom of Peter ascribed to Linus: reading text with vocabulary.
// Compile with: typst compile martyrdom-of-peter-linus-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Latin: ° after a word that differs from Lipsius's text.

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Martyrdom of Peter ascribed to Linus", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number in Lipsius's edition, at the place where the new page starts.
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
      // ° after a word: the word differs from Lipsius's text.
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

// What Lipsius prints, where this text differs from it: first among the notes.
#let ms(it) = text(fill: quiet)[Lipsius’s text: #it]


#align(center)[
  #text(size: 17pt)[The Martyrdom of Peter ascribed to Linus] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Latin text after Lipsius, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[2] show where a new page of Lipsius’s edition starts. Where a word is divided between two pages, the number follows the word.

  *What this text is.* A long Latin account of Peter’s last days in Rome and of his death. Most of the manuscripts say that Linus, by tradition Peter’s successor as bishop of Rome, wrote it in Greek for the churches of the East. Its editor, Lipsius, holds that this Latin was not written in Greek: it was made from an old Latin version of a Greek book, the _Acts of Peter_, with many additions and changes, “the work of a paraphrast rather than a translator”. The opening chapter and the story of the jailers in chapter V are such additions. Lipsius notes that Ambrose, in the 4th century, already used a Latin version of this longer form of the story. The Greek Martyrdom in `acts-of-peter-30-41-greek.pdf` tells the same story, from Agrippa’s concubines to Nero’s vision, much more briefly; Lipsius held that this shorter form had been cut down from a longer one. The two differ most in Peter’s speeches from the cross. Peter’s meeting with Christ at the gate of Rome, _Domine, quo uadis?_, is in chapter VI.

  *The text.* Richard Adelbert Lipsius, _Acta apostolorum apocrypha_ I (Leipzig, 1891), pp. 1–22. Claude transcribed it and checked the doubtful spots on the page images; it has not been proofread line by line. The transcription is in `martyrdom-of-peter-linus-latin.md`, with Lipsius’s notes on the manuscripts; the scan pages are in `source-pages/martyrdom-of-peter-linus-latin-scans.pdf`. Claude also wrote the vocabulary and notes.

  *The witnesses.* Lipsius used seven manuscripts of the 12th and 13th centuries, five in Paris and two in London, and the first printed edition (Paris, 1512) of Jacques Lefèvre d’Étaples (Faber Stapulensis), who “emended the text hundreds of times” to suit the taste of his age. One manuscript, A (Paris, lat. 9737), gives the best text; Lipsius follows it unless all the others agree against it. The notes name some of their readings.

  #colbreak()
  *Changes made here.*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a word where this text follows what Lipsius says he would prefer, not what he prints: celauit#text(size: 12pt)[°]. His text is in the notes. There are two such places, both in chapters XI–XII.
  - Capitals at the start of a sentence, and quotation marks, are added; speeches are in « », words quoted within them in “ ”. Lipsius prints a capital only at the start of some speeches and sentences.
  - The punctuation is made easier to follow: about 80 commas are added, a few are taken away, and some points become semicolons, colons or question marks. Lipsius’s own punctuation is in the transcription.
  - Lipsius’s spelling is kept, with _u_ for consonantal _v_ (_uenit_) and _V_ as the capital (_Vos_). He keeps the spellings on which the manuscripts agree, “not because I thought such forms preferable, but because the agreement of the manuscripts moved me”.

  *Where this Latin differs from classical Latin.* Partly after Lipsius’s own list:
  - Spelling: _fidutia_ (fiducia), _dampno_ (damno), _tempto_, _quatinus_ (quatenus), _iccirco_ (idcirco), _caeteri_ (ceteri), _scema_ (schema), _Symon_ (Simon), _thorus_ (torus); and the name _Xandips_, acc. _Xandippem_, for Xanthippe.
  - _quod_, _quia_ and _quoniam_ introduce reported statements where classical Latin has the accusative and infinitive: _uidens quia beatus expirauit apostolus_.
  - Some words have later meanings: _siquidem_ “indeed”, _modo_ “now”, _melius_ “rather”, _parum_ “for a little while”, _ut quid?_ “why?”, _alterutrum_ “with one another”, _nimius_ “very great”.
  - _noscuntur_ with an infinitive means little more than “are”: _stabilienda noscuntur_, “are to be strengthened”.
  - The Bible is quoted in Latin versions close to the Vulgate.
]
#v(2mm)

#block(width: 100%, breakable: false, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / Agrippa _-ae, m._: Agrippa, the prefect of Rome
  / Albinus _-i, m._: Albinus, a friend of the emperor
  / apostolus _-i, m._: apostle
  / apparitor _-oris, m._: attendant of a magistrate, officer
  / beatus _-a, -um_: blessed; beatus Petrus: Saint Peter
  / carnifex _-icis, m._: executioner
  / castitas _-atis, f._, castimonia _-ae, f._: chastity
  / Christus _-i, m._: Christ
  / crux _crucis, f._: cross
  / crucifigo _-ere, -fixi, -fixum_: crucify
  / dominus _-i, m._: lord; the Lord
  / fides _-ei, f._: faith
  ], glosses[
  / frater _-tris, m._: brother; fratres: the brethren, the Christians
  / Iesus _-u, m._: Jesus (gen., dat., abl. Iesu, acc. Iesum)
  / lacrima _-ae, f._: tear
  / Marcellus _-i, m._: Marcellus, a disciple of Peter
  / mysterium _-ii, n._: mystery, hidden meaning
  / Nero _-onis, m._: Nero, the emperor; also called Caesar
  / passio _-onis, f._: suffering; the martyr’s death
  / praefectus _-i, m._: prefect, governor of the city
  / Symon _-onis, m._: Simon (the magician)
  / thorus _-i, m._: bed, marriage bed (classical torus)
  / Xandips _-ippis, f._: Xanthippe, wife of Albinus
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "la", weight: "bold", hyphenate: false)[
  Martyrium beati Petri apostoli a Lino episcopo conscriptum
]))
#v(3mm)

// 1
#passage(head: [Chapter I])[
  #fol[1] Post multimoda et multifaria uiae uitaeque salutaris documenta et eximia atque celeberrima miraculorum ostenta, seu aduersa immo diuersa cum Symone mago aliisue quam plurimis antichristi praeconibus pro nomine ueri Christi certamina; post passionum quoque multiplicium et flagellorum acerbitatem et carcerum squalorem horrificum, cum esset exultans in domino beatus Petrus et gratias agens nocte ac die cum fratribus, in turba uenientium ad fidem domini nostri Iesu Christi, intentus orationibus et doctrinae caeterisque diuinae pietatis officiis, praecipue caritatis et castitatis gratiam audientium pectoribus inserebat, adhortans credentes in Christum ut #fol[2] pudice et continenter se gererent.
][
  / multimodus _-a, -um_: of many kinds
  / multifarius _-a, -um_: manifold
  / documentum _-i, n._: lesson, teaching
  / eximius _-a, -um_: outstanding
  / ostentum _-i, n._: wonder, portent
  / aduersus _-a, -um_: hostile; here: against (Simon)
  / magus _-i, m._: magician
  / antichristus _-i, m._: antichrist
  / praeco _-onis, m._: herald
  / certamen _-inis, n._: contest
  / flagellum _-i, n._: whip, scourge
  / acerbitas _-atis, f._: bitterness, harshness
  / squalor _-oris, m._: filth
  / exulto _-are_: rejoice
  / intentus _-a, -um + dat._: intent on
  / officium _-ii, n._: duty, service
  / insero _-ere_: plant in, implant
  / adhortor _-ari_: urge
  / pudice, continenter: chastely, with self-control
][
  - One sentence: two phrases with post (“after the teachings … and the contests …; after the sufferings …”), then cum esset … (“while Peter was …”), then the main verb inserebat.
  - seu aduersa immo diuersa … certamina: “or rather, the hostile, indeed various contests”: a play on aduersa and diuersa.
  - aliisue quam plurimis: “or with very many others”; quam with a superlative, as in quam plurimi.
]

// 2
#passage()[
  Nimis enim abundanter et supereminenter urbs orbi praelata, mente se in fastum elationis extulerat et iccirco, ut solet in opulentia et inerti securitate, indecenti fluxu dominabatur. Persaepe namque ubi est elatio mentis sequitur contumelia carnis.
][
  / nimis: too much; very
  / supereminenter: surpassingly
  / praefero _-ferre, -tuli, -latum_: set before, prefer
  / fastus _-us, m._: pride, arrogance
  / elatio _-onis, f._: exaltation; pride
  / effero _-ferre, extuli_: lift up; se efferre: grow proud
  / iccirco: classical idcirco, therefore
  / opulentia _-ae, f._: wealth
  / iners _-ertis_: idle
  / fluxus _-us, m._: flowing; laxness, dissipation
  / dominor _-ari_: rule; here: hold sway
  / contumelia _-ae, f._: insult; disgrace
][
  - urbs orbi praelata: “the city set over the world”, Rome.
  - ut solet: “as is usual”.
]

// 3
#passage()[
  Vnde factum est ut beati Petri sermonibus magnus pudicitiae apud multas diuersae aetatis ac potestatis seu nobilitatis feminas amor exarserit, ita ut pleraeque etiam Romanorum matronae a commixtione uirilis thori seruare munda corda simul et corpora, quantum ex ipsis erat, diligerent.
][
  / pudicitia _-ae, f._: chastity, modesty
  / potestas _-atis, f._: power, rank
  / exardesco _-ere, -arsi_: flare up
  / plerique _-aeque, -aque_: very many
  / matrona _-ae, f._: married woman, lady
  / commixtio _-onis, f._: mingling; union
  / uirilis _-e_: of a man, of a husband
  / mundus _-a, -um_: clean, pure
  / diligo _-ere_: love; here: choose, prefer to
][
  - quantum ex ipsis erat: “as far as it lay with them”.
]

// 4
#passage(head: [Chapter II])[
  Sed cum iam tempus appropinquaret quo fides beati apostoli et labores remunerari deberent, praeueniens perditionis caput, scilicet antichristus Nero, consummata iniquitas, artari eum et in custodia squalidissima compedibus uinciri iussit.
][
  / appropinquo _-are_: draw near
  / remuneror _-ari_: reward; here passive: be rewarded
  / praeuenio _-ire_: come first, anticipate
  / perditio _-onis, f._: ruin, perdition
  / consummo _-are_: complete
  / iniquitas _-atis, f._: wickedness
  / arto _-are_: confine
  / squalidus _-a, -um_: filthy
  / compes _-edis, f._: fetter
  / uincio _-ire_: bind
][
  - perditionis caput … consummata iniquitas: Nero is “the head of perdition, wickedness made complete”; compare 2 Thessalonians 2:3, “the son of perdition”.
]

// 5
#passage()[
  Vbi coeperunt frequentare illum quatuor concubinae praefecti Agrippae, quarum erant uocabula Agrippina, Eucharia, Eufemia et Dionis. Quae audientes ab eo castitatis sermonem et omnia domini nostri Iesu Christi mandata, tabescebant et molestabantur esse sub thoro Agrippae. Vnde castitati se deuouentes pactum consilii alterutrum inierunt, et confortatae a domino Iesu Christo nullo modo ei obsequio concubitus adquiescere ulterius decreuerunt.
][
  / frequento _-are_: visit often
  / quatuor: four (quattuor)
  / concubina _-ae, f._: concubine
  / uocabulum _-i, n._: name
  / mandatum _-i, n._: command
  / tabesco _-ere_: waste away; be sick at heart
  / molestor _-ari_: be troubled
  / deuoueo _-ere_: vow, dedicate
  / pactum _-i, n._: agreement
  / alterutrum: with one another
  / conforto _-are_: strengthen
  / obsequium _-ii, n._: compliance, service
  / concubitus _-us, m._: lying together
  / adquiesco _-ere + dat._: consent to
][
  - pactum consilii … inierunt: “made a compact of counsel with one another”.
]

// 6
#passage()[
  Subtrahentibus autem se isdem non solum #fol[3] a complexu, uerum et ab omnimoda coniunctione Agrippae, coepit idem super hoc ualde taedere et maestus esse; mittensque sollicitos ac sollertes exploratores didicit eas studiosissime ad beatum Petrum prorumpere.
][
  / subtraho _-ere_: draw away; se subtrahere: withdraw
  / isdem: abl. pl. of idem (iisdem)
  / complexus _-us, m._: embrace
  / omnimodus _-a, -um_: of every kind
  / coniunctio _-onis, f._: union
  / taedet: it wearies; here personal: taedere, be disgusted
  / maestus _-a, -um_: sad
  / sollers _-ertis_: skilful, clever
  / explorator _-oris, m._: spy
  / prorumpo _-ere_: burst forth; rush (to)
][
  - non solum … uerum et: “not only … but also”.
  - coepit idem … taedere: “he (Agrippa) began to be vexed”; taedere is used as a personal verb.
]

// 7
#passage()[
  Quibus ad se reductis dixit, uehementissima amoris captus insania: «Scio unde uenitis. Ille Christianus uos docuit mecum non coire et a debito thoro subtrahere. Sed certus sum quia suis magicis artibus amorem erga me uestrum non poterit infirmare.»
][
  / reduco _-ere, -duxi, -ductum_: lead back
  / uehemens _-entis_: violent
  / insania _-ae, f._: madness
  / coeo _-ire_: come together; sleep with
  / debitus _-a, -um_: owed, due
  / magicus _-a, -um_: magic
  / infirmo _-are_: weaken
][
  - uehementissima is printed with a v, the only one in Lipsius’s text.
  - certus sum quia … non poterit: “I am sure that he will not be able”; quia for the accusative and infinitive.
]

// 8
#passage()[
  Quae multis blanditiis delinitae nec uerbo amatorio adquieuerunt, nec intento oculo libidinis fomitem respexerunt, quia apostolico sermone fundatae erant.
][
  / blanditiae _-arum, f._: flattery, caresses
  / delinio _-ire_: soothe, coax (delenio)
  / amatorius _-a, -um_: of love
  / libido _-inis, f._: desire, lust
  / fomes _-itis, m._: tinder, kindling
  / respicio _-ere, -spexi_: look back at; heed
  / fundo _-are_: found, establish
][
  - multis blanditiis delinitae: “though coaxed with many caresses”.
  - intento oculo … fomitem respexerunt: “they did not look with fixed eye at the kindling of desire”.
]

// 9
#passage()[
  Videns autem Agrippa praefectus quod Petri doctrinam sequentes libidinem eius unanimiter spernerent et ipsius blanditiis minime adquiescerent, coepit eis minas intentare horrificas, iurans quod et illas uiuas incendio concremaret et Petrum grauissimis afflictum suppliciis ab hominum de sub caelo memoria perderet.
][
  / unanimiter: with one mind
  / sperno _-ere_: scorn
  / minae _-arum, f._: threats
  / intento _-are_: hold out, threaten
  / horrificus _-a, -um_: dreadful
  / iuro _-are_: swear
  / incendium _-ii, n._: fire
  / concremo _-are_: burn up
  / affligo _-ere, -flixi, -flictum_: strike; afflict
  / supplicium _-ii, n._: punishment, torture
][
  - iurans quod … concremaret … perderet: “swearing that he would burn … and destroy”; quod with the subjunctive for the accusative and infinitive.
  - ab hominum de sub caelo memoria: “from the memory of men under heaven”; de sub, a double preposition.
]

// 10
#passage()[
  Sed numquam potuit eas ad inquinamentum commixtionis inflectere, dicentes amabilius sibi esse omnibus tormentis pro castitate succumbere, quam Christum, cui deuouerant castimoniam, recusare. Indignabatur itaque Agrippa praefectus maxime in apostolum et fremebat super eum dentibus, quaerens occasionem ut eum quasi rationabiliter potuisset occidere.
][
  / inquinamentum _-i, n._: defilement
  / inflecto _-ere_: bend
  / amabilis _-e_: lovable; amabilius: more desirable
  / tormentum _-i, n._: torture
  / succumbo _-ere_: give way; here: submit to
  / recuso _-are_: refuse; reject
  / indignor _-ari_: be indignant
  / fremo _-ere_: roar; fremere dentibus: gnash the teeth
  / occasio _-onis, f._: opportunity, pretext
  / rationabiliter: reasonably; with a show of reason
][
  - dicentes: the women; the construction changes from eas to the nominative.
  - ut … potuisset: pluperfect subjunctive where classical Latin has the imperfect posset; Lipsius notes this in his preface.
]

// 11
#passage(head: [Chapter III])[
  #fol[4] Interea uxor Albini, Caesaris amicissimi, nomine Xandips, cum aliis pluribus nobilissimis matronis uenit ad Petrum. A quo uerbum percipiens castae uitae, repudiauit non modo uirile conubium, quin etiam et omne uitae huius delectamentum.
][
  / Caesar _-aris, m._: the emperor
  / percipio _-ere_: take in, receive
  / castus _-a, -um_: chaste
  / repudio _-are_: reject
  / conubium _-ii, n._: marriage
  / delectamentum _-i, n._: delight, pleasure
][
  - Xandips: Xanthippe; Lipsius keeps this “barbarous nominative” because the manuscripts agree on it.
  - non modo … quin etiam: “not only … but even”.
]

// 12
#passage()[
  Qua de re Albinus nimio maerore affectus comminabatur multa se Petro illaturum tormenta, Xandippem uero uxorem suam uerbis iniuria plenis indeque delinimentis a coepto conamine refragari temptabat. Mittensque ad Agrippam praefectum, sibi amicitia copulatum, mandauit ei omnia quae agente Petro de uxore sua patiebatur, deprecans ut, si ei secundum suam fidutiam esset amicus, ulcisceretur eum de Petro: alioquin ipse se uindicaret.
][
  / maeror _-oris, m._: grief
  / comminor _-ari_: threaten
  / infero _-ferre, -tuli, illatum_: bring upon
  / iniuria _-ae, f._: wrong; insult
  / delinimentum _-i, n._: soothing word, blandishment
  / conamen _-inis, n._: attempt, effort
  / refrago _-are_: oppose; here: turn back
  / tempto _-are_: try
  / copulo _-are_: join
  / mando _-are_: send word, report
  / deprecor _-ari_: beg
  / fidutia _-ae, f._: trust (fiducia)
  / ulciscor _-i_: avenge
  / alioquin: otherwise
  / uindico _-are_: avenge; se uindicare: take revenge himself
][
  - Xandippem … a coepto conamine refragari temptabat: “he tried to turn Xanthippe back from the attempt she had begun”.
  - agente Petro: “through Peter’s doing”.
  - secundum suam fidutiam: “as he trusted”.
]

// 13
#passage()[
  Agrippa quoque reddidit ei mandatum, se eadem, adhuc etiam duriora per eum pati. Vnde factum est ut, cum Albinus cubitum iret et Xandippem sibi adduci fecisset, suaeque delectationis commixtionem apud eam nec blanditiis nec terroribus obtinere potuisset, consiliaretur quatinus una cum Agrippae manu uelut auem laqueo Petrum caperet et ut maleficum pessumdaret.
][
  / mandatum reddere: send back word
  / cubitum ire: go to bed
  / delectatio _-onis, f._: pleasure
  / terror _-oris, m._: fright, threat
  / obtineo _-ere_: obtain
  / consilior _-ari_: plan
  / quatinus: how (quatenus)
  / laqueus _-i, m._: snare
  / maleficus _-i, m._: evildoer; sorcerer
  / pessumdo _-are_: ruin, destroy
][
  - se eadem … pati: the reply in the accusative and infinitive: “that he suffered the same, and even worse, through him (Peter)”.
]

// 14
#passage()[
  Xandips autem, Albini uxor, haec audiens misit fidelissimum nuntium ad Petrum, ut Roma exiret et insidias paene ineuitabiles declinaret. Marcello nihilominus, Marci praefecti filio, qui postquam Symonis magi pestiferam doctrinam auerterat, apostolo fideliter et utiliter in cunctis adhaeserat, #fol[5] seu et fratribus conspirationem uiri sui et praefecti Agrippae innotuit.
][
  / nuntius _-ii, m._: messenger
  / insidiae _-arum, f._: plot, ambush
  / ineuitabilis _-e_: unavoidable
  / declino _-are_: turn aside; avoid
  / nihilominus: nevertheless; here: also
  / pestifer _-era, -erum_: pestilent
  / auerto _-ere, -uerti_: turn away; here: turn away from
  / adhaereo _-ere, -haesi + dat._: cling to
  / seu et: and also
  / conspiratio _-onis, f._: plot
  / innotesco _-ere, -notui + dat._: become known; here: make known to
][
  - Marcello … seu et fratribus … innotuit: “she also made the plot known to Marcellus … and to the brethren”. Usener suspected sicut et, “as also”.
  - Marcellus is the senator of the _Acts of Peter_ who had first followed Simon.
]

// 15
#passage()[
  In crastina quoque surrexerunt quidam ex senatoribus in conuentu senatus et dixerunt: «Suggerimus amplitudini uestrae, nobiles uiri, quod ad peruersionem urbis aeternae Petrus conubia diuortiis mancipat, uxores nostras a nobis disiungit, et nescimus quam nobis nouam et inauditam legem inducit.» Et haec dicentes incitabant etiam alios ad tumultum et appellationem.
][
  / crastinus _-a, -um_: of tomorrow; in crastina (die): the next day
  / conuentus _-us, m._: meeting
  / suggero _-ere_: suggest; inform
  / amplitudo _-inis, f._: greatness; as a title: your excellency
  / peruersio _-onis, f._: overturning, corruption
  / diuortium _-ii, n._: divorce
  / mancipo _-are_: hand over, make over (to)
  / disiungo _-ere_: separate
  / inauditus _-a, -um_: unheard of
  / incito _-are_: stir up
  / appellatio _-onis, f._: appeal, complaint
][
  - conubia diuortiis mancipat: “hands marriages over to divorce”.
]

// 16
#passage()[
  Tunc Agrippa gratulatus est, quia quod de Petro optauit sub occasione senatus inuenit. Sed et hoc Petrum et fratres non latuit: innotuerant siquidem hoc eis celeri nuntio qui fuerant ex senatoribus illuminati per Petrum a domino.
][
  / gratulor _-ari_: rejoice
  / opto _-are_: wish for
  / lateo _-ere + acc._: escape the notice of
  / siquidem: indeed, for
  / celer _-eris, -ere_: swift
  / illumino _-are_: enlighten; in Christian Latin: convert, baptize
][
  - quod de Petro optauit … inuenit: “he found what he wanted against Peter under the pretext of the senate”.
  - innotuerant … qui fuerant … illuminati: “those senators who had been enlightened by the Lord through Peter made it known to them”.
]

// 17
#passage(head: [Chapter IV])[
  Quapropter Marcellus et fratres deprecabantur Petrum ut secederet. Petrus uero ait: «Non oportet, fratres et filii, fugere propter Christum dominum passiones, cum ipse se ultro pro nostra salute morti obtulerit.» Marcellus autem et fratres nimio cum fletu aiunt: «Miserere, pater misericors, iuuenum et eorum qui sunt in fide rudes: ne nos ac illos inter infidelium turbines destitutos relinquas.»
][
  / quapropter: therefore
  / secedo _-ere_: withdraw
  / ultro: of one’s own accord
  / offero _-ferre, obtuli_: offer
  / fletus _-us, m._: weeping
  / misereor _-eri + gen._: have pity on
  / rudis _-e_: raw, inexperienced
  / infidelis _-e_: unbelieving
  / turbo _-inis, m._: whirlwind, storm
  / destituo _-ere, -ui, -utum_: forsake
][
  - nimio cum fletu: “with great weeping”; nimius for “very great”.
]

// 18
#passage()[
  Tunc Petrus rogantibus se ait: «Fugiendum suadetis, et iuuenum atque infirmorum cordibus exemplo nostro metum passionis incutere, cum uerbum dei constanter debeamus asserere et sancta castimoniae fundamenta quae iecimus conseruare? Fugiendum putatis ut mortem declinemus, quam multis suspiriis et gemitibus diuturnis ut ingressum uitae expetimus, qua etiam secundum illius reuelationem dominum clarificare debemus?»
][
  / suadeo _-ere_: advise
  / infirmus _-a, -um_: weak
  / metus _-us, m._: fear
  / incutio _-ere_: strike into
  / constanter: steadfastly
  / assero _-ere_: declare, maintain
  / fundamentum _-i, n._: foundation
  / iacio _-ere, ieci_: throw; lay (a foundation)
  / suspirium _-ii, n._: sigh
  / gemitus _-us, m._: groan
  / diuturnus _-a, -um_: long-lasting
  / ingressus _-us, m._: entrance
  / expeto _-ere_: long for
  / clarifico _-are_: glorify
][
  - The question marks are added: Peter answers with indignant questions.
  - quam … ut ingressum uitae expetimus: “(death,) which we long for as the entrance to life”.
  - secundum illius reuelationem: compare John 21:19, “by what death he would glorify God”.
]

// 19
#passage()[
  Fratres uero haec audientes #fol[6] leuauerunt planctum dicentes: «O pater ueracissime, ubi sunt uerba modo quibus dicebas, quoniam pro uita nostra morti esses paratus succumbere? Et nunc impetrare non possumus ut pro nostra salute, donec corroboremur, patiaris aliquantulum uiuere!»
][
  / planctus _-us, m._: lamentation
  / ueracissimus _-a, -um_: most truthful
  / modo: just now
  / impetro _-are_: obtain by asking
  / corroboro _-are_: strengthen
  / aliquantulum: a little while
][
  - dicebas, quoniam … esses paratus: “you used to say that you were ready”; quoniam for the accusative and infinitive.
]

// 20
#passage()[
  Adolescentes quoque, quos ipse sollicite custodiens in fide et castitate sedulo educabat, manus protendentes in caelum et porrecti ante faciem illius uelut subito mortui, cadentes in terram uociferabantur, nimio eiulatu clamantes: «O bone Petre, pater et pastor, post tuum dominum in clementia singularis, cur nos, affectu materno nouiter per sacrum fontem domino peperisti, quos tam immaturo solatio et animo crudeli, qui te numquam antea attigerat, immanissimorum morsibus luporum exponis?»
][
  / adolescens _-entis, m._: young man
  / sollicite: anxiously, carefully
  / sedulo: diligently
  / educo _-are_: bring up
  / protendo _-ere_: stretch out
  / porrigo _-ere, -rexi, -rectum_: stretch out; porrecti: lying stretched out
  / uociferor _-ari_: cry out
  / eiulatus _-us, m._: wailing
  / clementia _-ae, f._: mercy
  / affectus _-us, m._: feeling, love
  / nouiter: newly
  / fons _fontis, m._: spring; the font of baptism
  / pario _-ere, peperi_: give birth to
  / immaturus _-a, -um_: untimely
  / solatium _-ii, n._: comfort
  / attingo _-ere, -tigi_: touch
  / immanis _-e_: savage
  / morsus _-us, m._: bite
][
  - cur nos … peperisti, quos … exponis: “why did you give us birth … if you now expose us …”; the relative clause carries the reproach.
  - tam immaturo solatio: “with comfort cut off so soon”.
]

// 21
#passage()[
  Clamabant autem et matronae, puluere conspersis capitibus: «Haeccine est misericordia quam de saluatore tuo praedicare solebas, qui tuis lacrimis se, quem ad tempus negaueras, in aeternum pietate motus indulserat? Et tu tantis lacrimarum fluminibus te uel paruo tempore non concedis, praesertim cum et domino possis ministrare in carne, et tibi reseruatam coronam adipisci perpetuam?»
][
  / puluis _-eris, m._: dust
  / conspergo _-ere, -spersi, -spersum_: sprinkle
  / haeccine: haec + -ce + -ne, is this …?
  / nego _-are_: deny
  / pietas _-atis, f._: devotion; mercy
  / indulgeo _-ere, -dulsi_: grant, give
  / flumen _-inis, n._: river; flood
  / concedo _-ere_: yield; grant
  / praesertim: especially
  / ministro _-are + dat._: serve
  / reseruo _-are_: keep back, reserve
  / adipiscor _-i_: obtain
][
  - qui tuis lacrimis se … indulserat: “who, moved by pity, had given himself to you for ever because of your tears, though you had denied him for a time”: Peter’s denial and tears (Matthew 26:75).
  - te … non concedis: “you do not grant yourself to so many floods of tears”.
]

// 22
#passage(head: [Chapter V])[
  Sed et custodes carceris, Processus et Martinianus, cum reliquis magistrianis et ex officio iunctis postulabant eum, dicentes: «Domine, quo uis abscede, quia imperatorem oblitum tui iam credimus. Sed iste iniquissimus Agrippa pelicum amore et intemperantia suae libidinis inflammatus perdere te festinat. Si enim regis iussio te impeteret, Paulini, uiri clarissimi, cui te commendatum nos custodiendum suscepimus, de tua nece sententiam haberemus.
][
  / custos _-odis, m._: guard
  / carcer _-eris, m._: prison
  / magistrianus _-i, m._: officer, agent of the court
  / officium _-ii, n._: here: the staff of an official
  / postulo _-are_: ask, entreat
  / abscedo _-ere_: go away
  / obliuiscor _-i, oblitus + gen._: forget
  / pelex _-icis, f._: concubine (paelex)
  / intemperantia _-ae, f._: lack of restraint
  / inflammo _-are_: set on fire
  / iussio _-onis, f._: command
  / impeto _-ere_: attack, assail
  / clarissimus: a title of senators, “most noble”
  / nex _necis, f._: violent death
][
  - Processus and Martinianus are venerated in Rome as martyrs. Lipsius thinks this story of the jailers is an addition to the old text.
  - ex officio iunctis: “those attached to the office”; Usener suspected cunctis, “all those of the office”.
  - Paulini … sententiam haberemus: “we would have the sentence about your death from Paulinus, to whom you were entrusted”.
]

// 23
#passage()[
  Nam postquam nos credentes in hac uicina Mamertini custodia, fonte precibus et ammirabili signo crucis de #fol[7] rupe producto, in sanctae trinitatis nomine baptizasti, licentiose quo libuerat perrexisti, et nemo tibi fuit molestus; nec modo esset, nisi incendium daemoniale, quod urbem stimulat, Agrippam acrius peruasisset.
][
  / uicinus _-a, -um_: neighbouring
  / Mamertinus _-a, -um_: Mamertine, the old state prison by the Forum
  / prex _precis, f._: prayer
  / ammirabilis _-e_: wonderful (admirabilis)
  / rupes _-is, f._: rock
  / produco _-ere, -duxi, -ductum_: bring forth
  / trinitas _-atis, f._: the Trinity
  / baptizo _-are_: baptize
  / licentiose: freely
  / libet _-ere, libuit_: it pleases
  / pergo _-ere, perrexi_: go on, go
  / molestus _-a, -um_: troublesome
  / daemonialis _-e_: demonic
  / stimulo _-are_: goad
  / peruado _-ere, -uasi_: pervade, seize
][
  - nec modo esset: “nor would anyone be (troublesome to you) now”; modo for nunc.
  - In legend Peter brought out a spring in the Mamertine prison to baptize his jailers.
]

// 24
#passage()[
  Quapropter oramus te, salutis nostrae minister, hanc nobis digneris recompensare uicissitudinem, ut, quia nos a peccatorum et daemonum uinculis absoluisti, a carcerali et compedum nexibus, quorum nobis est commissa immanitas, nostra non tantum permissione quam deprecatione liber in saluationem tantae plebis abscedas.
][
  / minister _-tri, m._: servant; agent
  / dignor _-ari + inf._: deign
  / recompenso _-are_: pay back
  / uicissitudo _-inis, f._: exchange, return
  / uinculum _-i, n._: bond, chain
  / absoluo _-ere, -solui_: release
  / carceralis _-e_: of a prison
  / nexus _-us, m._: bond
  / immanitas _-atis, f._: cruelty, harshness
  / permissio _-onis, f._: permission
  / deprecatio _-onis, f._: entreaty
  / saluatio _-onis, f._: salvation
  / plebs _plebis, f._: people
][
  - oramus te … digneris: ut is left out before digneris.
  - quorum nobis est commissa immanitas: “whose harshness has been entrusted to us”: they are the jailers.
  - non tantum permissione quam deprecatione: “not so much with our permission as at our entreaty”.
]

// 25
#passage()[
  Viduae quoque et orphani ac senio ualde affecti, capillos sibi trahentes genasque scindentes et pectora denudantes, dicebant: «Alios, quorum ministerio fouebamur, a diuersis languoribus sanasti et de ipsa etiam morte resuscitasti, et te nobis, pater piissime, subtrahis? Vel ante te nos omnes praemitte, ne tuae institutionis doctrina destitutae animae pereant, et corpora ministrationis tuae solatio desolata intereant; et sic, quo ire desideras, accelera festinare, ne uitam nostram post dominum mori uidentes, remanentes in uita miseri moriamur.»
][
  / uidua _-ae, f._: widow
  / orphanus _-i, m._: orphan
  / senium _-ii, n._: old age
  / capillus _-i, m._: hair
  / gena _-ae, f._: cheek
  / scindo _-ere_: tear
  / denudo _-are_: lay bare
  / ministerium _-ii, n._: service
  / foueo _-ere_: keep warm; care for
  / languor _-oris, m._: sickness
  / resuscito _-are_: raise again
  / praemitto _-ere_: send ahead
  / institutio _-onis, f._: instruction
  / ministratio _-onis, f._: service, care
  / desolo _-are_: leave alone, forsake
  / accelero _-are_: hurry
][
  - Alios … sanasti: “you have healed others, by whose service we were cared for”.
  - uitam nostram … mori uidentes: “seeing our life die”: Peter is their life.
]
// 26
#passage(head: [Chapter VI])[
  Tunc Petrus haec undique audiens, qui ultra humanum modum misericors lacrimas afflictorum sine lacrimis umquam praeterire non poterat, deuictus tantis fletibus ait: «Nemo uestrum ueniat mecum; ego solus mutato scemate pergam.» Proxima namque nocte, celebrata oratione, ualedicens fratribus et cum benedictione illos deo commendans, profectus est solus.
][
  / undique: from all sides
  / misericors _-cordis_: merciful
  / praetereo _-ire_: pass by
  / deuinco _-ere, -uici, -uictum_: overcome
  / scema _-atis, n._: form, dress (schema)
  / celebro _-are_: celebrate, hold
  / ualedico _-ere + dat._: say farewell to
  / benedictio _-onis, f._: blessing
  / commendo _-are_: entrust
  / proficiscor _-i, -fectus_: set out
][
  - mutato scemate: “with changed dress”, in disguise.
]

// 27
#passage()[
  Et dum pergeret, ceciderunt illi fasciamenta ex crure demolita a compede. Vt autem portam ciuitatis uoluit egredi, uidit sibi Christum occurrere. Et adorans eum ait: «Domine, quo uadis?» Respondit ei Christus: «Romam uenio iterum crucifigi.» #fol[8] Et ait ad eum Petrus: «Domine, iterum crucifigeris?» Et dixit ad eum dominus: «Etiam, iterum crucifigar.» Petrus autem dixit: «Domine, reuertar et sequar te.» Et his dictis dominus ascendit in caelum.
][
  / fasciamentum _-i, n._: bandage
  / crus _cruris, n._: leg
  / demolior _-iri, -itus_: wear away, destroy
  / porta _-ae, f._: gate
  / egredior _-i_: go out of
  / occurro _-ere + dat._: run to meet
  / adoro _-are_: worship
  / uado _-ere_: go
  / etiam: here: yes
][
  - The bandages had been worn through by the fetter: Peter has come from prison.
  - Romam uenio iterum crucifigi: the infinitive of purpose, “I am coming to be crucified”.
]

// 28
#passage()[
  Petrus autem prosecutus est eum multo intuitu atque dulcissimis lacrimis; et post haec rediens in se ipsum intellexit de sua dictum passione, quod in eo dominus esset passurus, qui patitur in electis misericordiae compassione et glorificationis celebritate.
][
  / prosequor _-i, -secutus_: follow, escort
  / intuitus _-us, m._: gaze
  / redeo in se: come to oneself
  / electi _-orum, m._: the chosen
  / compassio _-onis, f._: suffering with
  / glorificatio _-onis, f._: glorification
  / celebritas _-atis, f._: festival; solemnity
][
  - quod in eo dominus esset passurus: “that the Lord would suffer in him”.
  - qui patitur in electis: “who suffers in his chosen, with the compassion of mercy and the solemnity of glory”.
]

// 29
#passage(head: [Chapter VII])[
  Conuersusque in urbem rediit cum gaudio, glorificans deum et narrans fratribus quod ei obuius fuisset dominus, et declarasset ei quod in ipso esset iterum crucifigendus. Qui cum manifestasset passionem suam, fletum omnes et ululatum emiserunt.
][
  / conuerto _-ere, -uerti, -uersum_: turn; conuersus: turning back
  / glorifico _-are_: glorify
  / obuius _-a, -um + dat._: meeting, in the way
  / declaro _-are_: make clear
  / manifesto _-are_: make known
  / ululatus _-us, m._: howling, wailing
  / emitto _-ere, -misi_: send out, utter
][
  - in ipso esset iterum crucifigendus: “that he (the Lord) was to be crucified again in him (Peter)”.
]

// 30
#passage()[
  Dolebant enim uniuersi et lacrimas profundebant dicentes: «Considera oues tuas, pastor bone; sustenta eos quorum fides infirmior tuo expetit roborari sermone. Considera corda titubantia, quae per te stabilienda noscuntur.»
][
  / profundo _-ere_: pour out
  / ouis _-is, f._: sheep
  / sustento _-are_: hold up, support
  / expeto _-ere + inf._: ask, need
  / roboro _-are_: strengthen
  / titubo _-are_: stagger, waver
  / stabilio _-ire_: make firm
][
  - quae per te stabilienda noscuntur: “which must be made firm by you”; noscuntur is almost “are”.
]

// 31
#passage()[
  Quibus Petrus ait: «Facile est domino ut seruorum suorum corda etiam sine meae humilitatis ammonitione corroboret. Quos enim plantauit, ad hoc faciet adolescere ut et alios possint plantare. #fol[9] Ego autem quasi seruus necesse est ut domini exequar uoluntatem. Quapropter, si me adhuc in carne morari disponit propter uos, non contradico; et si me pati pro nomine suo decreuerit, et per passionem meam dignatur suscipere, exulto et laetor in gratia ipsius.»
][
  / humilitas _-atis, f._: lowliness
  / ammonitio _-onis, f._: admonition (admonitio)
  / planto _-are_: plant
  / adolesco _-ere_: grow up
  / exequor _-i_: carry out (exsequor)
  / moror _-ari_: stay
  / dispono _-ere_: arrange, decide
  / contradico _-ere_: speak against
  / decerno _-ere, -creui_: decide
  / suscipio _-ere_: take up, receive
][
  - meae humilitatis: “of my lowliness”, a humble way of saying “my”.
  - quasi seruus: “as a servant”.
]

// 32
#passage(head: [Chapter VIII])[
  Cum igitur his et aliis multis uerbis fratrum animos consolaretur, et illi lacrimas tenere non possent, superuenit Hieros cum quatuor apparitoribus et aliis decem uiris, qui eum comprehendentes rapuerunt de medio fratrum et statuerunt uinctum Agrippae praefecti urbis obtutibus.
][
  / consolor _-ari_: comfort
  / superuenio _-ire, -ueni_: come upon, arrive
  / comprehendo _-ere_: seize
  / rapio _-ere, rapui_: snatch away
  / statuo _-ere, -ui_: set, place
  / obtutus _-us, m._: gaze; obtutibus: before the eyes of
][
  - Hieros: so Lipsius, after Faber; the manuscripts have ieros or leros, and E sacerdos deorum, “a priest of the gods”. The Greek has only “four soldiers”; Lipsius suggests that it too once named Hieros, with ten servants.
]

// 33
#passage()[
  Cui ait Agrippa: «Multa tibi est fidutia, scelerate, in plebibus quas circumuenis, atque in feminis quae tua persuasione a maritali thoro discedunt. Ausus es etiam in deorum iniuriam nescio quem Christum inducere, et contra sanctum ritum Romanum et contra urbis aeternae deuotionem nescio quae inepta et uana docere.»
][
  / sceleratus _-a, -um_: wicked
  / circumuenio _-ire_: surround; deceive
  / persuasio _-onis, f._: persuasion
  / maritalis _-e_: of a husband, marital
  / audeo _-ere, ausus sum_: dare
  / iniuria _-ae, f._: here: insult
  / ritus _-us, m._: rite, custom
  / deuotio _-onis, f._: devotion, worship
  / ineptus _-a, -um_: foolish
][
  - fidutia … in plebibus: “confidence in the crowds”.
  - nescio quem Christum: “some Christ or other”.
]

// 34
#passage()[
  Tunc facta est facies apostoli sicut sol splendida, et aperiens os suum dixit ad eum: «Video quo tendis, dux libidinum, amator pollutionis, atrocitatis inuentor, innocentium persecutor, deceptorum fautor, fallaciae conditor, habitaculum satanae. #fol[10] Ignoras namque gloriam in qua glorior, et ideo dicis quod in uiris et mulieribus sit mihi fidutia.»
][
  / splendidus _-a, -um_: shining
  / tendo _-ere_: aim at
  / pollutio _-onis, f._: defilement
  / atrocitas _-atis, f._: cruelty
  / inuentor _-oris, m._: deviser
  / fautor _-oris, m._: supporter
  / fallacia _-ae, f._: deceit
  / conditor _-oris, m._: founder, maker
  / habitaculum _-i, n._: dwelling
  / satanas _-ae, m._: Satan
  / glorior _-ari_: boast, glory
][
  - facta est facies … sicut sol: compare the Transfiguration, Matthew 17:2.
  - deceptorum fautor: “patron of the deceived”; Faber has decipientium, “of deceivers”.
  - gloriam in qua glorior: gloriari in, “to glory in”, a Greek turn (καυχᾶσθαι ἔν τινι), Lipsius notes.
]

// 35
#passage()[
  Et ait ad eum Agrippa: «Quia scis me ignorare in quo gloriaris, fac cito me nosse.» Et ait ad eum Petrus: «Nulla sit mihi gloria nisi crux domini mei Iesu Christi, cuius ego sum seruus.» Et ait Agrippa: «Vis ergo ut crucifigaris sicut deus tuus est crucifixus?» Petrus quoque respondit: «Non sum dignus recta cruce mundum testem facere passionis meae; sed per quaelibet supplicia opto et desidero eius sequi uestigia passionis.»
][
  / nosco _-ere_: get to know
  / rectus _-a, -um_: straight, upright
  / testis _-is, m._: witness
  / quilibet _quaelibet, quodlibet_: any you like
  / uestigium _-ii, n._: footstep
][
  - Nulla sit mihi gloria nisi crux …: Galatians 6:14.
  - fac cito me nosse: Lipsius’s own reading; the manuscripts have facito me nosse or fac me cito nosse.
  - Non sum dignus recta cruce mundum testem facere: “I am not worthy to make the world a witness of my suffering on an upright cross”; dignus with the infinitive. This prepares the crucifixion head downwards.
]

// 36
#passage()[
  Tunc praefectus, morbo incontinentiae suae praetendens superstitionis accusationem, crucifigi iussit apostolum.
][
  / morbus _-i, m._: disease
  / incontinentia _-ae, f._: lack of self-control
  / praetendo _-ere_: hold before; put forward as a pretext
  / superstitio _-onis, f._: superstition; a foreign cult
  / accusatio _-onis, f._: charge
][
  - morbo incontinentiae suae praetendens …: “putting forward the charge of superstition before (to cover) the disease of his own lust”.
]

// 37
#passage(head: [Chapter IX])[
  Et ecce ingens subito concursus factus est diuersae aetatis et sexus, diuitum, pauperum, uiduarum, pupillorum, imbecillium atque potentum, qui summa uoce clamabant: «Vt quid occiditur Petrus? Quid admisit criminis? In quo laesit urbem? Nec innocentem dampnare fas est. Nonne timendum est, ne talis ac tanti uiri necem deus uindicet et nos omnes perire praecipiat?»
][
  / ingens _-entis_: huge
  / concursus _-us, m._: running together, crowd
  / pupillus _-i, m._: orphan, ward
  / imbecillis _-e_: weak
  / potens _-entis_: powerful; gen. pl. potentum
  / ut quid?: why?
  / admitto _-ere, -misi_: commit
  / crimen _-inis, n._: crime
  / laedo _-ere, laesi_: harm
  / dampno _-are_: condemn (damno)
  / fas _n., indecl._: right, lawful
][
  - quid admisit criminis: “what crime has he committed?”; partitive genitive.
]

// 38
#passage()[
  Et coeperunt in Agrippam saeuire populi, #fol[11] molientes illaesum rapere et conseruare Petrum; et inconditis uocibus plebis innumerae confundebatur Roma.
][
  / saeuio _-ire_: rage
  / molior _-iri_: attempt
  / illaesus _-a, -um_: unharmed
  / inconditus _-a, -um_: disorderly
  / innumerus _-a, -um_: countless
  / confundo _-ere_: confuse, throw into disorder
][

]

// 39
#passage()[
  Tunc Petrus restitit modicum, et ascendens editiorem locum nutuque ad silentium prouocans populum ait: «O uiri et fideles dei, qui Christo militatis! O omnes, qui in Christo speratis! Si caritas uestra in me uera est et uiscera integra in me pietatis ostenditis, nolite reuocare euntem ad dominum, nolite impedire properantem ad Christum. State ergo quieti, gaudentes et laeti, ut hostiam meam cum hilaritate domino offeram. Hilarem enim datorem diligit deus.»
][
  / resisto _-ere, -stiti_: stand still
  / modicum: a little while
  / editus _-a, -um_: high; editior: higher
  / nutus _-us, m._: nod, sign
  / prouoco _-are_: call
  / milito _-are + dat._: serve as a soldier
  / uiscera _-um, n._: inward parts; heart, affection
  / reuoco _-are_: call back
  / propero _-are_: hurry
  / quietus _-a, -um_: quiet
  / hostia _-ae, f._: sacrifice, victim
  / hilaritas _-atis, f._: cheerfulness
  / dator _-oris, m._: giver
][
  - Hilarem enim datorem diligit deus: 2 Corinthians 9:7.
]

// 40
#passage()[
  Et his dictis uix est sedata seditio et praefecti disceptatio. Poterant enim, et inhianter optabant multi populi, praefectum euertere; sed timebant apostolum contristare, qui magistri sui sequebatur exemplum dicentis: “Possum mihi nunc, si uolo, plus quam duodecim legiones angelorum exhibere.”
][
  / sedo _-are_: calm
  / seditio _-onis, f._: riot
  / disceptatio _-onis, f._: dispute; here: the quarrel with the prefect
  / inhianter: greedily, eagerly
  / euerto _-ere_: overturn
  / contristo _-are_: sadden
  / legio _-onis, f._: legion
  / exhibeo _-ere_: produce, bring forth
][
  - Possum mihi nunc … exhibere: after Matthew 26:53.
]

// 41
#passage(head: [Chapter X])[
  Peruenit denique una cum apostolo et apparitoribus populus infinitus ad locum qui uocatur Naumachiae, iuxta obeliscum #fol[12] Neronis in montem. Illic enim crux posita erat.
][
  / peruenio _-ire, -ueni_: arrive
  / infinitus _-a, -um_: countless
  / Naumachia _-ae, f._: a basin for mock sea battles
  / iuxta _+ acc._: next to
  / obeliscus _-i, m._: obelisk
][
  - Naumachiae: the place by the Vatican where Nero’s obelisk stood (it now stands in St Peter’s Square); the old tradition places Peter’s death there, “between the two goals”. in montem: for in monte, “on the hill”.
]
// 42
#passage()[
  Et respiciens flentem populum et iterum seditionem excitare uolentem, ait uoce clara: «Nolite, obsecro uos, fratres, oblationem meam impedire, nolite aduersus Agrippam saeuire et amaro animo in eum esse. Ille enim minister est alienae operationis. Nam dampnationis meae secundum corporis qualitatem diabolus auctor est, dominica abutens permissione, quia dolet uasa contumeliae per me sibi sublata esse et facta esse diuersoria continentiae, templa Christi, domicilia honoris et gratiae.
][
  / respicio _-ere_: look back at, look at
  / excito _-are_: stir up
  / obsecro _-are_: beseech
  / oblatio _-onis, f._: offering
  / amarus _-a, -um_: bitter
  / alienus _-a, -um_: belonging to another
  / operatio _-onis, f._: working, activity
  / dampnatio _-onis, f._: condemnation
  / qualitas _-atis, f._: nature, condition
  / diabolus _-i, m._: the devil
  / dominicus _-a, -um_: of the Lord
  / abutor _-i + abl._: misuse
  / uas _uasis, n._: vessel
  / diuersorium _-ii, n._: lodging, inn
  / domicilium _-ii, n._: dwelling
][
  - minister … alienae operationis: “the servant of another’s working”, the devil’s.
  - secundum corporis qualitatem: “as far as the body is concerned”.
  - uasa contumeliae: “vessels of dishonour” (Romans 9:21–22): the women, once Agrippa’s, now “lodgings of continence, temples of Christ”.
]

// 43
#passage()[
  Itaque, fratres mei et filii, obedientes estote, quia per reuelationem a domino Iesu Christo proditum est mihi quod ita esset uenturum. Non ergo est discipulus super magistrum, nec seruus super dominum suum. Festino itaque ut carne exutus assigner domino. Nunc enim tempus est in quo et meam offeram hostiam.
][
  / obediens _-entis_: obedient
  / reuelatio _-onis, f._: revelation
  / prodo _-ere, -didi, -ditum_: hand down; reveal
  / festino _-are_: hurry
  / exuo _-ere, -ui, -utum_: strip off; carne exutus: rid of the flesh
  / assigno _-are_: hand over, consign
][
  - Non … est discipulus super magistrum: Matthew 10:24.
  - estote: imperative plural of esse, “be”.
]

// 44
#passage()[
  Mementote signorum et prodigiorum atque sanitatum, quae Christo operante et me ministrante uidistis et sensistis. Ideo enim plurimorum infirmitates curatae sunt ut omnium animae saluarentur. Ideo mortua corpora suscitata sunt ut animae mortuae #fol[13] reuiuiscerent. Sed quid iam moras patior et non appropinquo cruci? Valete, fratres, et patientes estote et seruate quae audistis. Commendo uos domino Iesu Christo.»
][
  / memini _-isse_: remember; imperative mementote
  / signum _-i, n._: sign, miracle
  / prodigium _-ii, n._: wonder
  / sanitas _-atis, f._: health; here: healing
  / operor _-ari_: work
  / infirmitas _-atis, f._: sickness
  / curo _-are_: heal
  / saluo _-are_: save
  / reuiuisco _-ere_: come to life again
  / moras pati: allow delay
  / patiens _-entis_: patient
][

]

// 45
#passage(head: [Chapter XI])[
  Accedens autem et astans cruci dixit: «O nomen crucis, occultum mysterium! O gratia ineffabilis! In nomine enim crucis pax. O crux, quae deo hominem coniunxisti, et a dominio diabolicae captiuitatis magnifice segregasti! O crux, quae humano generi passionem saluatoris mundi et redemptionem captiuitatis humanae, uera comitante fide, semper repraesentas incolumem!
][
  / accedo _-ere_: come near
  / asto _-are + dat._: stand by (adsto)
  / occultus _-a, -um_: hidden
  / ineffabilis _-e_: unspeakable
  / coniungo _-ere, -iunxi_: join
  / dominium _-ii, n._: lordship, power
  / diabolicus _-a, -um_: of the devil
  / captiuitas _-atis, f._: captivity
  / segrego _-are_: separate
  / saluator _-oris, m._: saviour
  / redemptio _-onis, f._: redemption, ransom
  / comitor _-ari_: accompany
  / repraesento _-are_: make present
  / incolumis _-e_: unharmed, whole
][
  - The speech to the cross has its parallel in the Greek, chapter 37, but it is much longer here, in the high style of Latin prayers.
  - uera comitante fide: “when true faith goes with it”.
]

// 46
#passage()[
  O crux, quae cotidie carnes immaculati agni fidelibus diuidis populis, et dira serpentis uenena poculo salutari depellis, atque rumphaeam paradisi ignitam credentibus sine intermissione restinguis! O crux, quae pacem cotidie terrenis cum caelestibus operaris, et mediatoris mortem, qui a mortuis resurrexit et iam non moritur, aeterno patri, ecclesia pro filiis agente, sedulo reparas et legatione felicissima renouas et reformas!
][
  / cotidie: daily
  / caro _carnis, f._: flesh
  / immaculatus _-a, -um_: spotless
  / agnus _-i, m._: lamb
  / diuido _-ere + dat._: distribute to
  / dirus _-a, -um_: dreadful
  / serpens _-entis, m._: serpent
  / uenenum _-i, n._: poison
  / poculum _-i, n._: cup
  / salutaris _-e_: saving, healing
  / depello _-ere_: drive away
  / rumphaea _-ae, f._: sword (Greek ῥομφαία)
  / igneus, ignitus _-a, -um_: fiery
  / intermissio _-onis, f._: pause
  / restinguo _-ere_: quench
  / terrenus _-a, -um_: earthly
  / caelestis _-e_: heavenly
  / mediator _-oris, m._: mediator
  / reparo _-are_: renew
  / legatio _-onis, f._: embassy
][
  - carnes immaculati agni … poculo salutari: the eucharist, the flesh of the Lamb and the cup of salvation.
  - rumphaeam paradisi ignitam: the flaming sword that guards paradise (Genesis 3:24), now quenched for believers.
  - qui a mortuis resurrexit et iam non moritur: Romans 6:9.
  - mediatoris mortem … aeterno patri … reparas: “you renew to the eternal Father the death of the Mediator”, as the Church intercedes for her children: the mass.
]

// 47
#passage()[
  Vim patior tui causa, et iam nunc, in finitima absolutione existens, non quiescam manifestare de cruce occultum dei mysterium, quod olim celauit° anima mea. O qui in Christum creditis, non istud sit uobis crux quod apparet; aliud enim quiddam est mysticum in hoc quod apparet uobis.
][
  / uim pati: suffer violence
  / causa _+ gen._ (after its noun): for the sake of; tui causa: for your sake
  / finitimus _-a, -um_: neighbouring, near
  / absolutio _-onis, f._: release; here: death
  / exsisto _-ere_: be
  / quiesco _-ere + inf._: cease from
  / manifesto _-are_: reveal
  / celo _-are_: hide
  / mysticus _-a, -um_: mystical, secret
][
  - #ms[clamauit, “cried out”. Lipsius: “instead of clamauit I should prefer celauit”, “hid”; L has exclamauit. The Greek supports celauit: “the mystery of the cross, long shut up in my soul and hidden”.]
  - et iam nunc: Usener prefers etiam nunc, “even now”.
  - non istud sit uobis crux quod apparet: “let not that which you see be the cross for you”. The Greek has “let not the cross be for you this thing which appears”.
]

// 48
#passage()[
  Et nunc maxime, qui potestis audire, in nouissima hora uitae huius existente me, omnes sensus segregate et animas uestras ab omni quod apparet, ad illud quod inuisibile est! Et scietis quod in Christo per crucem factum est salutis mysterium. Debitum est tibi, Petre, reddere terrae corpus acceptum per eos quibus est corpus occidere proprium.»
][
  / nouissimus _-a, -um_: last
  / sensus _-us, m._: sense
  / inuisibilis _-e_: invisible
  / debitum est _+ inf._: it is due, it is time
  / proprius _-a, -um_: one’s own; proprium est _+ dat. and inf._: it belongs to
][
  - in nouissima hora … existente me: ablative absolute, “now that I am in the last hour of this life”.
  - segregate … ad illud quod inuisibile est: “separate … (and turn them) to that which is invisible”; A adds admouete, “move (them) to”, Faber auocate.
  - quibus est corpus occidere proprium: “whose business it is to kill the body”: the executioners. Peter speaks to himself.
]

// 49
#passage(head: [Chapter XII])[
  #fol[14] Ait autem ad magistros carnificum: «Quid est quod tricatis? Quid, apparitores, innecti moras mihi patimini? Implete quod uobis est iussum. Exuite me mortali tunica, ut spiritu adhaeream domino.»
][
  / magister _-tri, m._: master; here: the chiefs
  / tricor _-ari_ (here active, tricatis): make difficulties, delay
  / innecto _-ere_: tie on; moras innectere: weave in delays
  / impleo _-ere_: fill; carry out
  / mortalis _-e_: mortal
  / tunica _-ae, f._: tunic
][
  - Quid est quod tricatis?: “why is it that you hesitate?”
  - mortali tunica: the body, a garment to be taken off.
  - magistros carnificum: Lipsius notes that the chiefs here and the “servants of the executioners” in the next sentence are kept apart; A has magistros in both places.
]

// 50
#passage()[
  Petiit sane et ita ministros carnificum alloquens exorauit: «Precor uos, boni salutis meae ministri, ut crucifigentes me caput deorsum ponatis et pedes sursum. Non enim decet me seruum ultimum ita crucifigi, ut dominus uniuersitatis pro salute totius mundi dignatus est pati, quem passione mea constat glorificari. Est etiam ut mysterium crucis intento uultu semper possim conspicere, quo facilius quod° inde dixero a circumstantibus possit audiri.»
][
  / sane: indeed
  / alloquor _-i_: address
  / exoro _-are_: entreat
  / precor _-ari_: pray, beg
  / deorsum: downwards
  / sursum: upwards
  / decet _-ere_: it is fitting
  / ultimus _-a, -um_: last, lowest
  / uniuersitas _-atis, f._: the universe
  / constat: it is agreed, it is certain
  / conspicio _-ere_: look at
  / quo _+ comparative and subj._: so that the more …
  / circumsto _-are_: stand around
][
  - quem passione mea constat glorificari: “who, it is certain, is glorified by my death”.
  - Est etiam ut …: “there is this too, that I may …”, a second reason.
  - #ms[quid inde dixero, “whatever I say from there”. quod is in A, and Lipsius says it “seems preferable”.]
]

// 51
#passage(new-paragraph: true)[
  Quod cum factum fuisset, adorsus est Petrus flentem populum de cruce consolari et alloqui mirabiliter dicens: «Grande et profundum est mysterium crucis, et ineffabile atque inseparabile uinculum caritatis. #fol[15] Per crucem ad se trahit omnia deus. Hoc est lignum uitae, quo destructum est mortis imperium. Hoc mihi tu aperuisti, domine; aperi et omnium istorum oculos, ut uideant consolationem uitae aeternae.»
][
  / adorior _-iri, adorsus_: set about, begin
  / mirabiliter: wonderfully
  / profundus _-a, -um_: deep
  / inseparabilis _-e_: inseparable
  / caritas _-atis, f._: love
  / traho _-ere_: draw
  / lignum _-i, n._: wood; tree; the cross
  / destruo _-ere, -struxi, -structum_: destroy
  / imperium _-ii, n._: rule
  / aperio _-ire, -ui_: open; reveal
  / consolatio _-onis, f._: comfort
][
  - Per crucem ad se trahit omnia: compare John 12:32, “I will draw all men to myself”.
  - lignum uitae: the tree of life of paradise (Genesis 2:9), here the cross.
]

// 52
#passage()[
  Et his dictis aperuit deus oculos eorum qui lugebant et lacrimas fundebant in passione eius, et uiderunt angelos stantes cum coronis de floribus rosarum et liliorum, et in uertice crucis erectae stantem Petrum, et librum a Christo accipientem et ea uerba quae loquebatur inde legentem.
][
  / lugeo _-ere_: mourn
  / fundo _-ere_: pour
  / corona _-ae, f._: crown, garland
  / flos _floris, m._: flower
  / rosa _-ae, f._: rose
  / lilium _-ii, n._: lily
  / uertex _-icis, m._: top
  / erigo _-ere, -rexi, -rectum_: raise, set upright
][
  - in uertice crucis: so L and Faber; the other manuscripts have in uirtute, “in the power”. The vision is not in the Greek.
  - Peter, hanging head down on the cross, is seen standing on top of it.
]

// 53
#passage()[
  Quod uidentes ita coeperunt laetari et gaudere in domino, ut illi ipsi increduli et carnifices, uidentes eos exultare et laetari quos prius tristes uiderant et plangentes, subito delitescerent et uelut fumus euanescerent.
][
  / laetor _-ari_: be glad
  / incredulus _-a, -um_: unbelieving
  / tristis _-e_: sad
  / plango _-ere_: beat the breast, lament
  / delitesco _-ere_: hide oneself
  / fumus _-i, m._: smoke
  / euanesco _-ere_: vanish
][
  - The unbelievers slink away “like smoke”; Faber softens it: contabescerent animo, “lost heart”.
]

// 54
#passage(head: [Chapter XIII])[
  Videns autem Petrus quod demonstrata esset multis antea flentibus gloria eius, gratias egit domino Iesu Christo dicens: «Digne tu solus, domine, in altum porrecto uertice #fol[16] crucifixus es, qui totum mundum a peccato redemisti. Te imitari etiam in passione optaui; sed rectus crucifigi non usurpaui, quia nos ex Adam puri homines et peccatores nati sumus, tu uero ex deo deus, et lux uera de uero lumine ante omnia saecula, in fine saeculorum pro hominibus homo sine contagione hominis fieri dignatus, redemptor hominis gloriosus existis.
][
  / demonstro _-are_: show
  / gratias agere: give thanks
  / digne: worthily, fittingly
  / altum _-i, n._: the height
  / porrigo _-ere, -rexi, -rectum_: stretch out; raise
  / uertex _-icis, m._: here: the head
  / redimo _-ere, -emi_: redeem
  / imitor _-ari_: imitate
  / usurpo _-are_: claim, presume
  / purus _-a, -um_: pure; here: mere
  / contagio _-onis, f._: contact; taint
  / redemptor _-oris, m._: redeemer
][
  - gloria eius: “his (Peter’s) glory”, in the vision.
  - in altum porrecto uertice: “with your head raised up”, upright on the cross, as against Peter, head down.
  - ex deo deus, et lux uera de uero lumine: language of the creed (Nicaea, 325): “God from God, light from light”.
  - existis: “you are”; exsistere is often a mere “to be” in this text.
]

// 55
#passage()[
  Tu semper rectus, tu semper excelsus, tu semper altus. Nos secundum carnem primi hominis filii sumus, qui principale suum demersit in terram. Cuius lapsus significatur specie generationis humanae: sic enim nascimur ut proni uideamur in terram effundi, et quod ad dexteram est hoc ad sinistram sit, et quod ad sinistram hoc ad dexteram fiat, eo quod in auctoribus huius uitae mutata conditio est.
][
  / excelsus _-a, -um_: lofty
  / principale _-is, n._: the ruling part; the head
  / demergo _-ere, -mersi_: plunge, sink
  / lapsus _-us, m._: fall
  / significo _-are_: signify
  / species _-ei, f._: appearance, form
  / generatio _-onis, f._: birth; race, generation
  / pronus _-a, -um_: face downwards, headlong
  / effundo _-ere_: pour out
  / dextera _-ae, f._: the right hand
  / sinistra _-ae, f._: the left hand
  / eo quod: because
  / conditio _-onis, f._: condition, state
][
  - principale suum: “his ruling part”, his head. In the Greek, chapter 38, the first man throws “his own beginning” (τὴν ἀρχήν), or “head”, to the earth.
  - sic … nascimur ut proni …: we are born head first, as the first man fell head first: so right and left are reversed.
  - in auctoribus huius uitae: “in the founders of this life”, Adam and Eve.
]

// 56
#passage()[
  Hoc enim putat mundus iste dextrum quod est sinistrum, in quo tu nos, domine, sicut Niniuitas inuenisti, et perituros tua sancta praedicatione liberasti.
][
  / dexter _-tra, -trum_: right
  / sinister _-tra, -trum_: left
  / Niniuitae _-arum, m._: the Ninevites
  / pereo _-ire, fut. part. periturus_: perish
  / praedicatio _-onis, f._: preaching
][
  - sicut Niniuitas: the people of Nineveh, saved from destruction by Jonah’s preaching (Jonah 3).
]

// 57
#passage(head: [Chapter XIV])[
  Vos uero, fratres, quibus est proprium audire, aures cordis apponite, et nunc quae annuntianda sunt uobis cognoscite, #fol[17] scilicet omnis naturae mysterium et omnis factae constitutionis initium. Nam primus homo, cuius genus in specie ego habeo, misso deorsum capite ostendit olim perditam generationem. Mortua enim erat generatio eius et nec uitalem habebat motum.
][
  / auris _-is, f._: ear
  / appono _-ere_: put to, apply
  / annuntio _-are_: announce
  / scilicet: namely
  / constitutio _-onis, f._: arrangement, creation
  / initium _-ii, n._: beginning
  / uitalis _-e_: of life
  / motus _-us, m._: movement
][
  - aures cordis: “the ears of the heart”.
  - cuius genus in specie ego habeo: “whose kind I bear in my figure”: Peter, hanging head down, is an image of the first man.
  - misso deorsum capite: “with his head thrown down”.
]

// 58
#passage()[
  Sed tractum misericordia sua principium uenit in mundum per corporalem substantiam ad eum quem iusta sententia in terram proiecerat, et suspensum in cruce per speciem huius honorandae uocationis, uidelicet crucis, restituit, et constituit nobis ea quae antea hominum iniquo errore immutata fuerunt, praesentia uidelicet pro sinistra, et quae pro sinistra ducebantur aeterna.
][
  / principium _-ii, n._: beginning; the Beginning, the Word
  / corporalis _-e_: bodily
  / substantia _-ae, f._: substance, being
  / sententia _-ae, f._: sentence, verdict
  / proicio _-ere, -ieci_: throw down
  / suspendo _-ere, -pendi, -pensum_: hang
  / honorandus _-a, -um_: to be honoured
  / uocatio _-onis, f._: calling; here: name
  / uidelicet: namely
  / restituo _-ere, -ui_: restore
  / iniquus _-a, -um_: unjust, wicked
  / immuto _-are_: change
  / duco _-ere_: lead; consider, count
][
  - A hard sentence. My reading: “But the Beginning, drawn by his mercy, came into the world in bodily form to the one whom a just sentence had thrown to the earth; and, hung on the cross, … he restored (him), and set right for us what had been reversed by men’s wicked error: namely (that) the present (counts) as the left, and (that) what was counted as the left (is) eternal.”
  - tractum: BCDL have tactum, “touched”. honorandae is in E and Faber; the others have horrendae, “dreadful”.
  - Faber makes the last part plain: praesentia uidelicet ut aeterna et aeterna ducebantur ut praesentia, “the present was counted as eternal and the eternal as present”.
]

// 59
#passage()[
  Siquidem dextera glorificans omnia signa ad propriam mutauit naturam, sicut bona intellegens quae non putabantur bona, et reuera benigna quae maligna aestimabantur. Vnde dominus in mysterio dixerat: “Si non feceritis dexteram sicut sinistram et sinistram sicut dexteram, et quae sursum sunt sicut deorsum, et quae ante sicut quae retro, non cognoscetis regnum dei.”
][
  / propria natura: its own, its true nature
  / intellego _-ere_: understand; regard
  / reuera: in truth
  / benignus _-a, -um_: kind, good
  / malignus _-a, -um_: wicked, bad
  / aestimo _-are_: think, value
  / in mysterio: in a hidden saying
  / retro: behind
][
  - dextera glorificans: “glorifying the right”. In the Greek, chapter 38, the first man “showed the right as left and the left as right, and changed all the signs of their nature”. One Greek manuscript has “glorified” for “showed”, and Lipsius thinks it should perhaps be preferred, because this Latin and the Vercelli Latin agree with it.
  - Si non feceritis …: a saying of the Lord not in the gospels. Lipsius traces it to the Gospel of the Egyptians; it has parallels in the Gospel of Thomas, saying 22.
]

// 60
#passage()[
  Istam ergo sententiam in me produxi, fratres; et haec est figura qua me pendentem oculi carnales conspiciunt. Scema est enim primi hominis. Vos uero, dilecti mei, haec audientes et quae auditis ad perfectionem conuertendo et conuersando ducentes, sicut de primo uestro errore ad certissimam fidei stationem redistis, ita perseuerate currentes et ad quietem supernae uocationis tendite bene conuersantes.
][
  / sententia _-ae, f._: here: saying
  / produco _-ere, -duxi_: bring out; here: carry out, show forth
  / figura _-ae, f._: shape, figure
  / pendeo _-ere_: hang
  / carnalis _-e_: of the flesh
  / scema _-atis, n._: figure (schema)
  / perfectio _-onis, f._: completion
  / conuersor _-ari_: live, conduct oneself
  / statio _-onis, f._: standing place, post
  / perseuero _-are_: persist
  / quies _-etis, f._: rest
  / supernus _-a, -um_: on high, heavenly
][
  - sententiam: so A and L; the other manuscripts have scientiam, “knowledge”.
  - conuertendo et conuersando: a play on words, “by turning (to God) and by living (well)”; the same pair comes back at the end of chapter XIV.
  - ad quietem supernae uocationis: compare Philippians 3:14, “the prize of the high calling”.
]

// 61
#passage()[
  Via enim qua illuc iter agere debetis, Christus est. Oportet igitur cum Iesu Christo deo uero superascendere crucem, qui est constitutus nobis sermo unus et solus. Vnde et spiritus dicit: “Christus est uerbum et uox dei.”
][
  / iter agere: travel
  / superascendo _-ere_: climb up on
  / constituo _-ere, -ui, -utum_: establish, appoint
  / sermo _-onis, m._: word
][
  - Via … Christus est: compare John 14:6.
  - Christus est uerbum et uox dei: Lipsius: “where these words come from we do not know”.
]

// 62
#passage()[
  Verbum siquidem significat istud rectum #fol[18] lignum in quo crucifigor; et quia uox proprie corporis est, quod liniamenta recipit quae diuinitati non imputantur, lateralia crucis humanam praetendere noscuntur naturam, quae immutationis errorem in primo homine passa est, sed per deum et hominem ueram intelligentiam recuperauit. Ipsa namque disciplinae clauis in medio astricta est, conuersione uidelicet et conuersatione atque cum fide paenitentia hominis.
][
  / proprie: properly
  / liniamenta _-orum, n._: lines, features (lineamenta)
  / diuinitas _-atis, f._: divinity
  / imputo _-are + dat._: ascribe to
  / lateralia _-ium, n._: the side parts; the crossbeam
  / praetendo _-ere_: show, represent
  / immutatio _-onis, f._: change
  / intelligentia _-ae, f._: understanding
  / recupero _-are_: recover
  / disciplina _-ae, f._: teaching
  / clauis _-is, f._: key; here perhaps for clauus, nail
  / astringo _-ere, -strinxi, -strictum_: bind fast
  / paenitentia _-ae, f._: repentance
][
  - The upright beam is the Word, the crossbeam human nature: the voice belongs to the body.
  - praetendere noscuntur: “represent”; see the front matter on noscuntur.
  - disciplinae clauis: the Greek at this place has ἧλος, “the nail” that holds the upright and the crossbeam together, “the conversion and repentance of man”. The Latin has clauis, “key”; my guess is that it rendered clauus, “nail”.
]

// 63
#passage(head: [Chapter XV])[
  Et haec dicens alacri uultu et facie serena sic exclamauit, in orationem erumpens: «Ista tu mihi, domine Iesu Christe, uerbum uitae, nota fecisti, et reuelanti tibi quae dixeram de ligno a me praedicato gratias ago.
][
  / alacer _-cris, -cre_: eager, cheerful
  / serenus _-a, -um_: calm, bright
  / exclamo _-are_: cry out
  / oratio _-onis, f._: prayer
  / erumpo _-ere_: break out
  / notus _-a, -um_: known; notum facere: make known
  / reuelo _-are_: reveal
][
  - reuelanti tibi quae dixeram: “to you, who revealed what I have said”.
]

// 64
#passage()[
  Non corde, cui saepe indecens quiddam subrepit, non labiis istis confixis, nec lingua per quam uerum et falsum procedit, neque uerbo articulata et materiali natura producto, sed illa uoce gratias ago tibi, rex bone, quae per silentium intellegitur, quae non in manifesto auditur, quae non per organa oris corruptibilis procedit, quae non carnales aures percutit, quae non a natura corruptibili percipitur, quae nec est terrea nec in terra dimittitur, quae in libris materialibus non scribitur, neque quemquam materialiter patitur moueri, neque materialiter existit.
][
  / indecens _-entis_: unseemly
  / subrepo _-ere + dat._: creep in
  / labium _-ii, n._: lip
  / configo _-ere, -fixi, -fixum_: nail fast
  / lingua _-ae, f._: tongue
  / procedo _-ere_: come forth
  / articulatus _-a, -um_: articulate
  / materialis _-e_: material
  / silentium _-ii, n._: silence
  / in manifesto: openly
  / organum _-i, n._: instrument, organ
  / corruptibilis _-e_: perishable
  / percutio _-ere_: strike
  / terreus _-a, -um_: of earth
  / dimitto _-ere_: send away; let fall
  / materialiter: materially
][
  - labiis istis confixis: “with these lips nailed (to the cross)”.
  - The Greek, chapter 39, has the same chain: “not with lips nailed fast, nor with the tongue, through which truth and falsehood come forth … but with that voice … which is understood through silence”.
  - patitur moueri is Lipsius’s correction, perhaps with D: “nor does it allow anyone to be moved materially”. A has patitur mori, E, G and L monet, Faber mouet.
]

// 65
#passage()[
  Illo, inquam, spiritu, Iesu Christe, domine et magister meus, gratias ago tibi, quo te credo, quo te intellego, quo te diligo, quo te teneo, et uoce qua te alloquor, qua te interpello, quia tu toto et modesto #fol[19] tantum spiritu intellegibilis es.
][
  / inquam: I say
  / interpello _-are_: call upon, entreat
  / totus _-a, -um_: whole
  / modestus _-a, -um_: moderate; humble
  / intellegibilis _-e_: that can be understood
][
  - quo te credo: “by which I believe you”; credere with the accusative.
  - tu toto et modesto tantum spiritu intellegibilis es: “you can be understood only by a whole and humble spirit”.
]

// 66
#passage()[
  Tu mihi, domine, pater et amicus, auctor et perfector salutis, tu desiderium, tu refrigerium et tu satietas. Tu mihi omnia es, et omnia mihi in te sunt. Tu mihi totum es, et totum quod est tu mihi es. Tu es enim mihi omnia. In te uiuimus, mouemur et sumus.
][
  / perfector _-oris, m._: completer, perfecter
  / desiderium _-ii, n._: longing, desire
  / refrigerium _-ii, n._: refreshment
  / satietas _-atis, f._: fullness
][
  - In te uiuimus, mouemur et sumus: Acts 17:28.
]

// 67
#passage()[
  Et ideo te ut omnia habere debemus, ut tu des nobis illa quae promisisti, quae nec oculus uidit nec auris audiuit nec in cor hominis ascenderunt, quae praeparasti his qui diligunt te. Haec custodi seruis tuis, haec tribue atque largire, quia tu es pastor aeternus et summe bonus, uerus filius dei.
][
  / promitto _-ere, -misi_: promise
  / praeparo _-are_: prepare
  / custodio _-ire_: keep, guard
  / tribuo _-ere_: give
  / largior _-iri_: bestow generously
  / summe: supremely
][
  - te ut omnia habere: “to have you as all things”.
  - quae nec oculus uidit …: 1 Corinthians 2:9.
  - pastor … summe bonus: compare John 10:11, “I am the good shepherd”.
]

// 68
#passage()[
  Tibi commendo oues quas tradidisti mihi. Tu eas in ouile tuum aggrega et conserua, quia tu ostium ouilis et ostiarius, tu pascua, tu aeternae uitae refectio. Tibi gloria cum patre et spiritu sancto nunc et in omnia saecula saeculorum.»
][
  / trado _-ere, -didi_: hand over
  / ouile _-is, n._: sheepfold
  / aggrego _-are_: gather
  / ostium _-ii, n._: door
  / ostiarius _-ii, m._: doorkeeper
  / pascua _-orum, n._: pasture
  / refectio _-onis, f._: refreshment, food
  / saecula saeculorum: ages of ages, for ever and ever
][
  - ostium ouilis et ostiarius: John 10:3 and 10:9, the door of the sheep and the doorkeeper.
]

// 69
#passage(head: [Chapter XVI])[
  #fol[20] Et mox ut omnis plebs magna uoce amen reddidit, Petrus spiritum tradidit. Statimque Marcellus nullius expectauit sententiam, sed uidens quia beatus expirauit apostolus, propriis manibus deposuit corpus sanctum de cruce, et lauit illud lacte et uino optimo; terensque masticae et aloës minas mille quingentas, et myrrae ac folii atque stacten cum caeteris uariis aromatibus alias minas mille quingentas, condiuit eum diligentissime.
][
  / mox ut: as soon as
  / amen reddere: answer “amen”
  / spiritum tradere: give up the ghost
  / expecto _-are_: wait for (exspecto)
  / expiro _-are_: breathe one’s last (exspiro)
  / depono _-ere, -posui_: take down
  / lauo _-are, laui_: wash
  / lac _lactis, n._: milk
  / tero _-ere_: rub, grind
  / mastice _-es, f._: mastic, a resin
  / aloë _-es, f._: aloe
  / mina _-ae, f._: mina, a weight of about a pound
  / quingenti _-ae, -a_: five hundred
  / myrra _-ae, f._: myrrh
  / folium _-ii, n._: leaf; an aromatic leaf (malabathrum)
  / stacte _-es, f._, acc. stacten: oil of myrrh
  / aroma _-atis, n._: spice
  / condio _-ire_: embalm
][
  - nullius expectauit sententiam: he did not wait for anyone’s decision; the Greek adds “which was not lawful”.
  - The Greek has seven minae of mastic and fifty of the others; the Latin makes it fifteen hundred each.
  - condiuit eum: eum for the neuter corpus, as the sense requires.
]

// 70
#passage()[
  Melle quoque Attico nouum repleuit sarcophagum et in eo corpus aromatibus perlitum collocauit.
][
  / mel _mellis, n._: honey
  / Atticus _-a, -um_: of Attica, Athenian
  / repleo _-ere, -pleui_: fill
  / sarcophagus _-i, m._: stone coffin
  / perlino _-ere, -leui, -litum_: smear all over
  / colloco _-are_: place
][

]

// 71
#passage(new-paragraph: true)[
  In ipsa autem nocte, cum Marcellus ad sepulchrum ipsius uigilaret et ardenti eius desiderio fleret — statuerat enim in uita sua non separari a doctoris sui amantissimi sepultura — uenit ad eum beatus #fol[21] Petrus. Quem uidens Marcellus et contremiscens illi uelociter assurrexit stetitque ante eum.
][
  / sepulchrum _-i, n._: tomb (sepulcrum)
  / uigilo _-are_: keep watch
  / ardens _-entis_: burning
  / statuo _-ere, -ui_: resolve
  / separo _-are_: separate
  / sepultura _-ae, f._: burial; grave
  / contremisco _-ere_: tremble all over
  / assurgo _-ere, -surrexi + dat._: rise before (a person)
][
  - ardenti eius desiderio: “with burning longing for him”.
  - in uita sua: “as long as he lived”.
]

// 72
#passage()[
  Cui ait beatus apostolus: «Frater Marcelle, non audisti uocem domini dicentis: “Relinque mortuos sepelire mortuos suos”?» Et Marcellus ait: «Care magister, audiui.» Tunc Petrus ad eum: «Ne ergo quasi mortuus mortuum uidearis sepelisse et flere, sed quasi uiuus uiuenti et gaudenti melius collaetari, relinque mortuos sepelire mortuos suos. Tu autem, ut per me didicisti, uade, annuntia regnum dei.»
][
  / relinquo _-ere_: leave
  / sepelio _-ire, -iui, -pultum_: bury
  / carus _-a, -um_: dear
  / quasi: as, like
  / collaetor _-ari + dat._: rejoice with
  / disco _-ere, didici_: learn
][
  - Relinque mortuos …: Matthew 8:22, Luke 9:60; uade, annuntia regnum dei: Luke 9:60.
  - Ne … uidearis sepelisse et flere, sed … melius collaetari: “so that you may not seem, as a dead man, to have buried a dead man and to weep, but rather, as a living man, to rejoice with one who lives and rejoices”; melius for potius.
]

// 73
#passage()[
  Quod cum gratia multa cunctis fratribus Marcellus indicauit, et meritis sancti Petri ex omni parte fides credentium a deo patre confirmata est in nomine domini nostri Iesu Christi et in sanctificatione spiritus sancti.
][
  / indico _-are_: make known
  / meritum _-i, n._: merit
  / ex omni parte: in every way
  / confirmo _-are_: strengthen
  / sanctificatio _-onis, f._: sanctification
][
  - Quod cum … indicauit, et …: “when Marcellus told this …, (then) the faith … was strengthened”; cum with the indicative, and et at the start of the main clause.
  - cum gratia multa: A has cum multa gloria, “with great glory”.
]

// 74
#passage(head: [Chapter XVII])[
  Nero autem comperiens beatum Petrum obisse, quem artare, non interficere iusserat, misit ut comprehenderetur Agrippa praefectus, quoniam Petrum non cum sua sententia #fol[22] interfecerat, quem disponebat per uaria punire supplicia.
][
  / comperio _-ire_: find out
  / obeo _-ire, -ii_: die
  / interficio _-ere, -feci_: kill
  / comprehendo _-ere_: arrest
  / sententia _-ae, f._: judgement, consent
  / punio _-ire_: punish
][
  - quem artare, non interficere iusserat: “whom he had ordered to be confined, not killed”.
  - non cum sua sententia: “without his consent”.
]

// 75
#passage()[
  Querebatur enim se ipsius praestigiis desolatum Symone, suae salutis praesule, et dolebat pro tanti amici casu, qui sibi et reipublicae, ut fatebatur, commoda praestabat innumera.
][
  / queror _-i_: complain
  / praestigiae _-arum, f._: tricks, jugglery
  / desolo _-are_: leave alone; desolatus _+ abl._: bereft of
  / praesul _-ulis, m._: protector, patron
  / casus _-us, m._: fall
  / respublica _reipublicae, f._: the state
  / fateor _-eri_: admit, declare
  / commodum _-i, n._: advantage
  / praesto _-are_: provide
  / innumerus _-a, -um_: countless
][
  - se ipsius praestigiis desolatum Symone: “that through his (Peter’s) tricks he had been robbed of Simon”. The Greek says Nero was angry with Peter because some of his household had become Peter’s disciples; the Latin makes Simon Nero’s friend.
]

// 76
#passage()[
  Agrippa uero, interuenientibus amicis, obtinuit ut praefectura carens priuatus et contemptus domo propria degeret. Sicque furorem Caesaris declinauit, sed ultionem diuini iudicii non euasit, quam mox terribiliter expertus interiit.
][
  / interuenio _-ire_: come between, intercede
  / praefectura _-ae, f._: the office of prefect
  / careo _-ere + abl._: be without
  / priuatus _-a, -um_: private; as a private citizen
  / contemno _-ere, -tempsi, -temptum_: despise
  / dego _-ere_: live, spend one’s life
  / furor _-oris, m._: rage
  / ultio _-onis, f._: vengeance
  / euado _-ere, -uasi_: escape
  / experior _-iri, expertus_: experience
  / intereo _-ire, -ii_: perish
][
  - contemptus: so C, E and Faber; A, B, D, G and L have contentus, “content”.
  - In the Greek, Nero only refuses to speak to Agrippa for a long time.
]

// 77
#passage()[
  Denique conuertit crudelissimus Nero animum ad persecutionem eorum quos didicit beato Petro familiarius adhaesisse, ut uel eorum poenis de Petro satiaretur. Beatus uero apostolus fratribus hoc per reuelationem innotuit, et qualiter feram bestiam declinarent insinuauit.
][
  / denique: then, finally
  / persecutio _-onis, f._: persecution
  / familiariter: intimately; familiarius: closely
  / poena _-ae, f._: punishment
  / satio _-are_: satisfy
  / qualiter: how
  / ferus _-a, -um_: wild
  / bestia _-ae, f._: beast
  / insinuo _-are_: make known
][
  - ut uel eorum poenis de Petro satiaretur: “so that he might at least sate (his anger) on Peter by their punishment”.
  - fratribus hoc … innotuit: innotescere, “become known”, used as “make known”, as in chapter III.
]

// 78
#passage()[
  Nero siquidem uidit per uisum sibi sanctum astare Petrum, et dirissime a quodam iussu ipsius flagellatus audiuit: «Contine manus, impiissime, a seruis domini nostri Iesu Christi, quos nunc tenere non poteris.» Vnde parum pauefactus quieuit.
][
  / uisus _-us, m._: vision; per uisum: in a vision
  / dire: dreadfully
  / iussus _-us, m._ (abl. iussu): command
  / flagello _-are_: scourge
  / contineo _-ere_: hold back
  / impius _-a, -um_: wicked; impiissime: most wicked one
  / pauefacio _-ere, -feci, -factum_: terrify
  / quiesco _-ere, quieui_: be quiet, keep still
][
  - a quodam iussu ipsius: “by someone at his (Peter’s) command”.
  - parum: “for a little while”, as Lipsius notes (classical parumper).
]

// 79
#passage(new-paragraph: true)[
  Erant quoque fratres simul laetantes et exultantes in domino, confortati saepe uisione beati Petri apostoli, glorificantes dominum deum patrem omnipotentem et dominum Iesum Christum cum spiritu sancto, cui est gloria, uirtus et adoratio in saecula saeculorum. Amen.
][
  / uisio _-onis, f._: vision
  / omnipotens _-entis_: almighty
  / uirtus _-utis, f._: power
  / adoratio _-onis, f._: worship
][
  - A has a longer doxology: “to whom be honour and power and might and eternity, worship and jubilation, glory and dominion, through the ages of ages of eternity”.
  - At the end Faber prints: “The end of the martyrdom of the blessed apostle Peter, written in Greek by pope Linus, handed down to the churches of the East and afterwards turned into Latin”. Two manuscripts close with “Here ends the martyrdom of the blessed apostle Peter”.
]
