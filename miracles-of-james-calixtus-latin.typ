// The miracles of St James ascribed to Pope Calixtus II: reading text with vocabulary.
// Compile with: typst compile miracles-of-james-calixtus-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Latin: ° after a word that differs from the printing (see the notes).

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Miracles of St James ascribed to Pope Calixtus II", author: ())
#set page(
  paper: "a4",
  margin: (left: 20mm, right: 16mm, top: 18mm, bottom: 20mm),
  numbering: "1",
)
#set text(font: "Libertinus Serif", size: 10.5pt, lang: "en")
#set par(leading: 0.62em, spacing: 0.9em)

// Page number of the printing, at the place where the new page starts.
#let fol(it) = box(text(size: 7.5pt, fill: quiet, baseline: -0.35em)[\[#it\]])
// Paragraph number of the printing.
#let sec(it) = box(text(size: 8pt, weight: "bold", fill: quiet)[§#h(0.15em)#it])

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

// What the printing has, where this text differs from it: first among the notes.
#let pr(it) = text(fill: quiet)[Printed: #it]

#align(center)[
  #text(size: 17pt)[The Miracles of St James ascribed to Pope Calixtus II] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Latin text from the #emph[Acta Sanctorum], July VI, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[48] show where a new page of the printing starts, and numbers such as #sec[191] are the paragraphs of the printing. The headings are added.

  *What this text is.* A collection of twenty-three miracles of St James, with a prologue, ending with three punishments of people who worked on his feast day. Most happen to pilgrims, on the road to Compostela or at sea, and many are dated, between 1080 and 1135. The collection went under the name of Pope Calixtus II (1119–1124). Its editor in the _Acta Sanctorum_, Guilielmus Cuperus (“G. C.”), does not believe that Calixtus wrote it as it stands: some miracles are dated after his death, and the other manuscript names other authors for several of them. His objections are given in the notes. As far as Claude knows (not checked against an edition), most of them are also in Book II of the _Liber Sancti Jacobi_, the Codex Calixtinus at Compostela.

  *The text.* _Acta Sanctorum_, July, vol. VI (Palmé reprint), pp. 47–58, printed from a manuscript of the abbey of Marchiennes and compared with a manuscript of St Peter’s in Rome (“the other manuscript”) and with Vincent of Beauvais. Claude transcribed it from the page images; it has not been proofread a second time. The transcription, with Cuperus’s notes in full, the margin notes and a summary of his introduction, is in `miracles-of-james-calixtus-latin.md`; the scan pages are in `source-pages/miracles-of-james-calixtus-latin-scans.pdf`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *Changes made here.*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a word that differs from the printing: angustiantibus#text(size: 12pt)[°]. These are misprints; the printed form is given first in the notes.
  - Direct speech is put in « », and the punctuation is lightly changed where it misleads. Cuperus’s note letters are left out.
  - The spelling is that of the printing, with _j_ and _v_, but with _ae_ and _oe_ for _æ_ and _œ_.
  - Where the margin gives another reading (“al.”), the printed text is kept and the other reading is in the notes.

  *Where this Latin differs from classical Latin.*
  - _quod_, _quia_ and _quoniam_ often introduce reported statements where classical Latin has the accusative and infinitive: _datur colligi, quia …_ “it can be gathered that …”.
  - _quatenus_ with the subjunctive means “so that”, “that”. _qualiter_ means “how”.
  - _praefatus_, _praedictus_, _supradictus_, _jam dictus_ all mean “the aforesaid”; _ipse_ is often only “he” or “the”.
  - _existere_ often stands for _esse_: _extitit_ for _fuit_. _nimis_ means “very”, not “too”.
  - The ablative of the gerund often does the work of a present participle: _precedendo perduxit_, “he led them, going ahead”.
  - Dates are by the year of the Incarnation and by the Roman calendar: _octavo Kalendas Augusti_ is 25 July, James’s feast.
  - Spelling: _seculum_ (saeculum), _lacryma_ (lacrima), _charus_ (carus), _charitas_ (caritas), _Galitia_ or _Galetia_ (Gallaecia), _Sarraceni_.
  - The prose of the first miracles is florid, with long chains of ablatives and abstract nouns; the later ones are plainer.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / antistes _-itis, m._: bishop; also praesul _-is, m._
  / Apostolus _-i, m._: the Apostle, here always James
  / basilica _-ae, f._: church; here the church of St James at Compostela
  / beatus _-a, -um_: blessed; as a title: Saint
  / Compostella _-ae, f._: Compostela; Compostellanus, Compostellanensis: of Compostela
  / Dominicae Incarnationis anno: in the year of the Lord’s Incarnation, that is, AD
  / exemplum _-i, n._: example; a story told as an example
  / Galitia, Galetia _-ae, f._: Galicia, in the north-west of Spain
  / hospes _-itis, m._: host, innkeeper; also guest
  / hospitium _-ii, n._: lodging, inn
  / Jacobus _-i, m._: James
  ], glosses[
  / limina _-um, n. pl._: threshold; beati Jacobi limina: the shrine of St James
  / miles _-itis, m._: soldier; knight
  / Moabitae _-arum, m._: the Moabites; here the Muslims of Spain
  / peregrinus _-i, m._: pilgrim; peregrinatio _-onis, f._: pilgrimage
  / Quid plura?: “What more (need I say)?”
  / Sarraceni _-orum, m._: Saracens, Muslims
  / seculum _-i, n._: age, world; in secula seculorum: for ever and ever
  / virtus _-utis, f._: power; a mighty deed, miracle
  / A Domino factum est istud, et est mirabile in oculis nostris: “This was done by the Lord, and it is wonderful in our eyes” (Psalm 117:23 in the Vulgate), said after many of the miracles
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "la", weight: "bold", hyphenate: false)[
  Miracula, auctore, ut fertur, Callixto II Papa
]))
#v(1mm)
#align(center, text(size: 9.5pt, fill: quiet)[Miracles, by Pope Calixtus II, as is said])
#v(3mm)

// 1
#passage(head: [Prologue · § 189])[
  #fol[47] Summopere pretium est beati Jacobi miracula ad decus Domini nostri Jesu Christi scripturae tradere et memoriae aeternaliter commendare: dum enim Sanctorum exempla a peritis narrantur, auditorum corda ad patriae caelestis dulcedinem et amorem excitantur. Quod ego animadvertens, barbaras terras perambulans, quaedam ex his miraculis in Galetia, quaedam in Gallia, quaedam in Teutonica terra, quaedam in Italia, quaedam in Hungaria, quaedam in Dacia, quaedam etiam ultra tria maria, diversa scilicet diversis in locis scripta reperi; quaedam in oris barbaris, quibus beatus Apostolus ea dignatus est operari, narrantibus illis qui ea viderunt aut audierunt, didici; quaedam propriis oculis vidi: quae diligenter ad decus Domini et Apostoli litteris commendavi.
][
  / summopere: in the highest degree
  / pretium est: it is worth while (= operae pretium est)
  / decus _-oris, n._: honour, glory
  / scriptura _-ae, f._: writing; scripturae tradere: put in writing
  / aeternaliter: for ever
  / peritus _-a, -um_: skilled, learned
  / dulcedo _-inis, f._: sweetness
  / animadverto _-ere_: notice, observe
  / perambulo _-are_: walk through, travel through
  / Teutonica terra: Germany
  / Dacia _-ae, f._: Dacia; in medieval Latin often Denmark
  / scilicet: that is, namely
  / reperio _-ire, repperi_: find
  / ora _-ae, f._: shore; region
  / dignor _-ari_: deign, see fit
  / operor _-ari_: work, perform
][
  - Quod ego animadvertens: “seeing this”: quod is a connecting relative.
  - The pope speaks of his own travels. Cuperus notes that no biographer of Calixtus says he travelled so far, and finds the prologue “not a little suspect of fiction”.
  - ultra tria maria: Cuperus guesses Palestine, beyond the Ionian, Cretan and Egyptian seas.
  - quibus … operari: “(regions) in which the blessed Apostle deigned to work them”.
]

// 2
#passage()[
  Quae quanto magis sunt pulchriora, tanto° magis chariora. Nec vero quis me putet omnia, quae audivi de eodem, miracula et exempla scripsisse, sed quae verissimis assertionibus verissimorum hominum vera approbavi fuisse. Si enim miracula omnia, quae de eodem in compluribus locis sub multorum narratione audivi, scriberem, magis deficeret manus studiumque et pergamenum, quam ejus exempla. Quapropter praecipimus, ut codex iste inter veridicos et authenticos codices deputetur, et in ecclesiis et in refectoriis diebus festis ejusdem Apostoli aliisque, si placet, diligenter legatur.
][
  / quanto … tanto: the more … the more
  / charus _-a, -um_: dear (carus)
  / assertio _-onis, f._: statement, testimony
  / approbo _-are_: prove, find to be
  / complures _-ium_: very many
  / deficio _-ere_: fail, give out
  / studium _-ii, n._: zeal, effort
  / pergamenum _-i, n._: parchment
  / quapropter: wherefore
  / praecipio _-ere_: order
  / codex _-icis, m._: book
  / veridicus _-a, -um_: truthful
  / authenticus _-a, -um_: authentic, of full authority
  / deputo _-are_: reckon, count
  / refectorium _-ii, n._: dining hall of a monastery
][
  - #pr[tanta].
  - magis … pulchriora: a double comparative, “the more beautiful”.
  - Nec vero quis me putet: “and let no one think that I …”.
  - sed quae … vera approbavi fuisse: “but (only) those that I found to be true from the most truthful statements of most truthful men”.
  - magis … quam: “my hand would give out sooner than his examples”.
  - praecipimus: the plural of a pope’s command. Cuperus quotes the opening letter of the whole book, in which “Callistus” likewise orders the miracles to be read on James’s feasts.
]

// 3
#passage(head: [Chapter I \ Twenty captives freed at Saragossa · §§ 190–191])[
  Beatus Jacobus apostolus, qui passionis dolorem inter Apostolos primus sustinuit, asperitatem gentium, quam sanctae praedicationis doctrina irrigavit, innumeris signis virtutum funditus eradicare desudavit; et qui tantae virtutis in exilio hujus praesentis vitae operator divinitus extitit, nunc, postquam in aeterna felicitate sui laboris sudorem remunerationis linteo detersit, super eos, qui per affectum importunae petitionis eum quaerere non desistunt, suae virtutis exhibitionem satius infundit. Unde quoddam° miraculum, quod sub veritatis cognitione ipsi didicimus, successorum notitiae hujus scripturae serie enucleatius demonstramus.
][
  / passio _-onis, f._: suffering; martyrdom
  / asperitas _-atis, f._: roughness, harshness
  / gentes _-ium, f._: the peoples, the heathen
  / irrigo _-are_: water
  / signum _-i, n._: sign; miracle
  / funditus: from the roots, utterly
  / eradico _-are_: root out
  / desudo _-are_: toil, labour hard
  / exilium _-ii, n._: exile
  / operator _-oris, m._: worker, doer
  / remuneratio _-onis, f._: reward
  / linteum _-i, n._: linen cloth, towel
  / detergeo _-ere, -tersi_: wipe off
  / affectus _-us, m._: feeling, longing
  / importunus _-a, -um_: insistent
  / exhibitio _-onis, f._: showing, display
  / satius: more fully
  / infundo _-ere_: pour out
  / successores _-um, m._: those who come after
  / series _-ei, f._: course, sequence
  / enucleatius: more clearly, in detail
][
  - #pr[quodam].
  - primus: James was the first of the apostles to die for Christ (Acts 12:2).
  - The image: the doctrine he preached “watered” the peoples; now in heaven he has “wiped the sweat of his labour with the towel of reward”.
  - sub veritatis cognitione: “as known to be true”.
]

// 4
#passage()[
  Cum itaque temporibus regis Adefonsi in Hispaniae partibus Sarracenorum rabies acrius adoleret, quidam comes, nomine Ermengotus, videns Christianorum religionem Moabitarum impetu deprimi, sui exercitus robore circumvallatus ad debellandam eorum saevitiam, quasi sub invincibilis pugnae argumentis, se infestavit. Sed, nostris exigentibus meritis, ejus devicto munimine, triumphi contrarium incurrit.
][
  / Adefonsus _-i, m._: Alfonso, king in Spain
  / rabies _-ei, f._: rage, fury
  / adoleo _-ere_: burn; here: blaze up
  / comes _-itis, m._: count
  / impetus _-us, m._: attack
  / deprimo _-ere_: press down
  / robur _-oris, n._: strength
  / circumvallo _-are_: surround (as with a wall)
  / debello _-are_: subdue, crush in war
  / saevitia _-ae, f._: savagery
  / argumentum _-i, n._: means, resource
  / infesto _-are_: attack (see notes)
  / exigo _-ere_: demand; exigentibus meritis: as (our) deserts required
  / munimen _-inis, n._: defence, protection
  / triumphus _-i, m._: triumph, victory
  / incurro _-ere_: run into, meet with
][
  - se infestavit: Cuperus explains infestare as “to go against, attack”; then se is superfluous, “though it stands in both manuscripts”.
  - nostris exigentibus meritis: “because of our sins”: merita are deserts, good or bad.
  - triumphi contrarium incurrit: “he met with the opposite of triumph”, he was defeated. Cuperus calls it “a strange phrase”.
]

// 5
#passage()[
  Quapropter hostilis feritas, elevationis fastu in voce superbiae elevata, viginti viros unda fidei regeneratos, quorum unus sacerdotali fungebatur officio, sub imperio captivitatis in Caesaraugustam urbem pro victoria duxit; ubi adinstar perpetuae caecitatis inferni sub intolerabili obtenebratione carceris diversorum generum° nexibus obligati, secundum divinam inspirationem beatum Jacobum, admonente presbytero, sic invocare coeperunt: «Jacobe, apostole Dei pretiose, qui sub officio pietatis oppressorum angustiis pie subvenis, tam inauditae captionis gemitibus tuae consolationis manum porrigens, a vinculis, quibus immaniter arctamur, propitius nos libertati redditos evadere accelera.»
][
  / feritas _-atis, f._: savagery
  / elevatio _-onis, f._: lifting up; pride
  / fastus _-us, m._: arrogance
  / unda _-ae, f._: wave, water
  / regenero _-are_: give new birth (by baptism)
  / fungor _-i + abl._: perform, hold (an office)
  / Caesaraugusta _-ae, f._: Saragossa
  / adinstar _+ gen._: like (ad instar)
  / caecitas _-atis, f._: blindness
  / infernus _-i, m._: hell
  / obtenebratio _-onis, f._: darkness
  / nexus _-us, m._: bond, chain
  / obligo _-are_: bind
  / presbyter _-eri, m._: priest
  / pietas _-atis, f._: mercy, kindness
  / angustiae _-arum, f._: straits, distress
  / subvenio _-ire + dat._: come to help
  / captio _-onis, f._: capture, captivity
  / gemitus _-us, m._: groan
  / porrigo _-ere_: hold out, stretch out
  / immaniter: cruelly
  / arcto _-are_: bind tight
  / propitius _-a, -um_: gracious
][
  - #pr[generem].
  - unda fidei regeneratos: “reborn in the water of faith”, that is, baptized Christians.
  - pro victoria: “as (a sign of) victory”.
  - The sentence changes subject: the Saracens lead the captives; then the captives, “bound with chains of many kinds”, begin to call on James.
  - nos libertati redditos evadere accelera: “quickly let us escape, restored to freedom”. The margin gives the other manuscript’s enodare, “untie”, for evadere.
]

// 6
#passage(new-paragraph: true)[
  #sec[191] Quorum irremediabiles pene voces beatus Jacobus exaudiens, in obscuritate carceris sic eos alloquens refulsit: «Ecce adsum, quem vocastis.» Qui, tantae auditionis charitate succincti, ora, quae prae magnitudine doloris in genibus fixa tenebant, erigentes, ad ejus pedes prociderunt. Quibus beatus Jacobus visceretenus condolendo suae virtutis auxilio eorum vincula perfregit. Praeterea, suae potentiae dexterae captivorum manibus conserta, de ergastulo tanti periculi divinitus erepti ad portas civitatis eo duce pervenerunt. Portae vero, facto signo crucis apostolicae reverentiae, egressionem ultronee adeo ministrarunt, quod pristinae adjunctionis rigorem, egressis eis, reformarunt.
][
  / irremediabilis _-e_: past help, hopeless
  / pene: almost (paene)
  / alloquor _-i_: speak to
  / refulgeo _-ere, -fulsi_: shine out
  / auditio _-onis, f._: hearing; what is heard
  / succingo _-ere, -cinxi, -cinctum_: gird; here: filled
  / os _oris, n._: mouth, face
  / genu _-us, n._: knee
  / procido _-ere, -cidi_: fall down
  / visceretenus: from the depths of his heart
  / condoleo _-ere_: feel with, pity
  / perfringo _-ere, -fregi_: break through
  / dextera _-ae, f._: right hand
  / consero _-ere, -serui, -sertum_: join, clasp
  / ergastulum _-i, n._: prison
  / eripio _-ere, -ripui, -reptum_: snatch away, rescue
  / egressio _-onis, f._: going out
  / ultronee: of their own accord
  / ministro _-are_: provide
  / adjunctio _-onis, f._: joining; closure
  / rigor _-oris, m._: stiffness, firmness
  / reformo _-are_: restore
][
  - tantae auditionis charitate succincti: “filled with the love (that came from) so great a message”.
  - suae potentiae dexterae … conserta: ablative absolute, “his mighty right hand clasped to the hands of the captives”.
  - facto signo crucis apostolicae reverentiae: “when the sign of the cross had been made by the revered apostle”, literally “of apostolic reverence”.
  - quod … reformarunt: the gates shut again behind them as firmly as before.
]

// 7
#passage()[
  Quos beatus Jacobus, longo delapso spatio post gallicinium, jam fere resultante lucis spiculo, precedendo #fol[48] ad quoddam castellum, quod sub christianitatis tutamine tenebatur, perduxit. Ubi etiam se ab eis advocari percipiens, caelos visibiliter conscendit. Cujus praeceptione cum magno vocis strepitu eum advocantes, apertis foribus, interius sunt suscepti. Altera autem die egredientes, ad propria redire conantur. Post paucum vero temporis quidam eorum, beati Jacobi limina petens in festivitate ejusdem translationis Apostoli, quae apud nos die tertio Kalendarum Januarii annue celebratur, haec omnia sic facta fuisse, ut scripsimus, omnibus nuntiavit. A Domino factum est istud, et est mirabile in° oculis nostris. Regi ergo supremo sit decus et gloria in secula seculorum. Amen.
][
  / delabor _-i, -lapsus_: slip by
  / gallicinium _-ii, n._: cock-crow
  / resulto _-are_: spring back; here: burst forth
  / spiculum _-i, n._: dart; here: ray
  / castellum _-i, n._: castle, fortified place
  / tutamen _-inis, n._: protection
  / advoco _-are_: call upon
  / percipio _-ere_: perceive
  / visibiliter: visibly
  / conscendo _-ere, -scendi_: climb, go up
  / praeceptio _-onis, f._: command
  / strepitus _-us, m._: noise
  / fores _-ium, f._: door
  / propria _-orum, n._: one’s own home
  / translatio _-onis, f._: transfer (of the body of a saint)
  / annue: every year
][
  - #pr[et oculis]; everywhere else the phrase has in.
  - precedendo (praecedendo): the ablative of the gerund in the sense of a participle, “going ahead of them”.
  - The sense of Ubi … advocari percipiens and eum advocantes is not clear: perhaps they call on James, and at his bidding shout to the guards, who open the gates.
  - die tertio Kalendarum Januarii: 30 December, the feast of the translation of James’s body to Galicia. apud nos, “among us”, made Cuperus think the writer was from Compostela.
]

// 8
#passage(new-paragraph: true, head: [The sinner’s schedule · §§ 192–193])[
  #sec[192.] Temporibus beati Theodemiri, Compostellanensis episcopi, fuit quidam Italicus, qui quoddam magnum facinus, quod inique olim egerat, vix sacerdoti suo et antistiti ausus est confiteri. Quo audito, ejus antistes horrore tanti facinoris pavefactus poenitentiam illi dare non audet. Attamen pietate motus peccatorem cum schedula, eodem delicto scripta, ad sancti Jacobi limina poenitentiae causa dirigit, praecipiens illi ut auxilia beati Apostoli toto corde imploret, et praesulis apostolicae basilicae judicium subintret. Ipse autem sine mora beatum Jacobum in Galitiam adiit, et super altare ejus venerandum, se tantum crimen fecisse poenitens, a Deo et Apostolo veniam postulans lacrymosis singultibus, die festo sancti Jacobi, scilicet octavo Kalendas Augusti, hora prima, reatus sui chirographum posuit.
][
  / Theodemirus _-i, m._: Theodemir, bishop of Iria, who found the tomb of James in the 9th century
  / facinus _-oris, n._: crime
  / inique: wickedly
  / confiteor _-eri_: confess
  / horror _-oris, m._: horror
  / pavefactus _-a, -um_: terrified
  / poenitentia _-ae, f._: penance
  / schedula _-ae, f._: small sheet, slip of parchment
  / delictum _-i, n._: sin, offence
  / dirigo _-ere_: send
  / imploro _-are_: implore, call for
  / subintro _-are_: go under; submit to
  / venerandus _-a, -um_: venerable
  / venia _-ae, f._: pardon
  / singultus _-us, m._: sob
  / reatus _-us, m._: guilt
  / chirographum _-i, n._: handwriting; written bond
][
  - The printing has a point after the number 192.
  - The other manuscript, and Vincent of Beauvais, say that Bede wrote this miracle. Cuperus objects that Bede died in 735, long before Theodemir found the relics.
  - Cuperus also finds it unlikely that a bishop would send a great sinner on so long and dangerous a journey without absolution.
  - octavo Kalendas Augusti: 25 July; hora prima: the first hour, about six in the morning.
  - reatus sui chirographum: the written record of his guilt; compare Colossians 2:14, where Christ blots out “the handwriting of the decree that was against us”.
]

// 9
#passage()[
  #sec[193] Cumque beatus Theodemirus, Compostellanensis sedis praesul, episcopalibus infulis decoratus, ad Missam cantandam ad altare die ipsa hora tertia accederet, schedulam ipsam sub altaris linteamine reperit, sciscitans cur ibi vel a quo posita fuisset. Cui cum poenitens illico occurrisset, facinusque proprium et antistitis sui jussum, quo advenerat, flexis genibus coram eo, cunctis audientibus, non sine lacrymis enarraret, sanctus praesul, aperta schedula, acsi numquam litteris esset conscripta, nihil in ea reperit scriptum. Mira res magnumque gaudium! Magna laus et gloria Deo et Apostolo decantantur dicendo: «A Domino factum est istud, et est mirabile in oculis nostris.»
][
  / sedes _-is, f._: seat; see, bishopric
  / infulae _-arum, f._: headbands; here: vestments
  / Missa _-ae, f._: Mass
  / linteamen _-inis, n._: linen cloth
  / sciscitor _-ari_: ask, inquire
  / illico: at once
  / occurro _-ere, -curri_: come up to
  / jussum _-i, n._: order
  / acsi: as if
  / conscribo _-ere, -scripsi, -scriptum_: write
  / decanto _-are_: sing
][
  - hora tertia: about nine in the morning.
  - quo advenerat: “by which he had come”.
  - dicendo: the gerund in the sense of a participle, “saying”.
]

// 10
#passage()[
  Sanctus vero praesul credens eum° apud Deum meritis Apostoli veniam impetrasse, aliam poenitentiam ei dare noluit de perpetrato crimine, excepto quod sexta feria tantum ex tunc jejunare praecepit, et a delictis cunctis praeteritis absolutum illum ad patriam remisit. Hinc datur colligi, quia quisquis vere poenitens fuerit, et de longinquis oris veniam a Domino et auxilia beati Jacobi postulaturus Galitiam toto corde petierit, procul dubio delictorum ejus chirographum deletum erit in aevum.
][
  / impetro _-are_: obtain (by asking)
  / perpetro _-are_: commit
  / sexta feria: Friday
  / ex tunc: from then on
  / jejuno _-are_: fast
  / absolvo _-ere, -solvi, -solutum_: absolve
  / remitto _-ere, -misi_: send back
  / colligo _-ere_: gather; conclude
  / longinquus _-a, -um_: far off
  / procul dubio: without doubt
  / deleo _-ere, -evi, -etum_: wipe out
  / aevum _-i, n._: age; in aevum: for ever
][
  - #pr[cum].
  - excepto quod: “except that”.
  - Hinc datur colligi, quia …: “from this it may be gathered that …”.
  - postulaturus: the future participle expresses purpose, “to ask for”.
]

// 11
#passage(new-paragraph: true, head: [A son granted, and raised from the dead · §§ 194–197])[
  #sec[194] Anno Dominicae Incarnationis millesimo centesimo octavo in Galliae oris vir quidam spe prolis, ut mos est, uxorem sibi legitime conjunxit. Cum qua longo tempore commorans, peccatis exigentibus, a spe illa frustratus est. Unde graviter dolens quod proprio herede careret, decrevit se beatum Jacobum adire, eumque viva voce filium poscere. Quid plura? Nulla fuit mora, ejusque adiit limina, ibique se ante ejus praesentiam sistens, flens, lacrymans, eumque toto corde deprecans, promereri valuit id unde Dei Apostolum interpellavit. Solito igitur more, completa oratione, quaesita a beato Jacobo licentia, ad patriam incolumis remeavit. Ubi triduum quiescens, facta prece accessit ad mulierem suam; ex qua commixtione mulier ejus effecta gravida, mensibus expletis, filium peperit, cui prae gaudio ejusdem Apostoli nomen imposuit.
][
  / proles _-is, f._: offspring
  / legitime: lawfully
  / conjungo _-ere, -junxi_: join; uxorem sibi conjungere: marry
  / commoror _-ari_: live together
  / frustror _-ari_: disappoint
  / heres _-edis, m._: heir
  / careo _-ere + abl._: lack
  / decerno _-ere, -crevi_: decide
  / posco _-ere_: ask for
  / sisto _-ere_: set, place
  / deprecor _-ari_: pray, beseech
  / promereor _-eri_: earn, win
  / interpello _-are_: appeal to
  / licentia _-ae, f._: leave, permission to go
  / incolumis _-e_: safe
  / remeo _-are_: go back
  / triduum _-i, n._: three days
  / commixtio _-onis, f._: union
  / gravidus _-a, -um_: pregnant
  / pario _-ere, peperi_: give birth to
][
  - 1108.
  - viva voce: “in person”, by his own voice.
  - promereri valuit id unde … interpellavit: “he was able to win what he had appealed to the Apostle for”.
  - quaesita … licentia: pilgrims took leave of the saint before going home.
]

// 12
#passage()[
  #sec[195] Qui postea progrediens, circiter quintum decimum annum habens aetatis, cum patre suo et matre et cum quibusdam parentibus suis beati Jacobi iter aggressus est. Qui etiam cum salute veniens usque ad montem qui vocatur Oqua, ibi gravi morbo puer percussus animam exhalavit. De cujus morte illius parentes, debacchantes more arreptitiorum, totum nemus et villas suis ululatibus clamoribusque repleverunt. Mater tamen, in majorem prorumpens dolorem, quasi extra sensum posita, his vocibus beatum Jacobum allocuta est: «Beate Jacobe, cui tanta a Domino data potentia fuit ut mihi dares filium, nunc illum mihi redde. Redde, inquam, quia potes: si enim hoc non feceris, me statim interficiam, aut vivam cum eo sepeliri faciam.» Interea, cunctis stantibus et pueri funera procurantibus, atque ad sepulturam ducentibus, Dei miseratione et beati Jacobi ad Dominum prece quasi de gravi somno puer excitatus est.
][
  / progredior _-i_: go forward; grow up
  / circiter: about
  / parentes _-um, m._: here: relatives
  / aggredior _-i, -gressus_: set out on
  / salus _-utis, f._: safety; cum salute: safely
  / morbus _-i, m._: illness
  / exhalo _-are_: breathe out
  / debacchor _-ari_: rave
  / arreptitius _-ii, m._: one possessed, a madman
  / nemus _-oris, n._: wood, grove
  / villa _-ae, f._: farm, village
  / ululatus _-us, m._: wailing
  / prorumpo _-ere_: burst out
  / sepelio _-ire_: bury
  / funus _-eris, n._: funeral
  / procuro _-are_: take care of
  / sepultura _-ae, f._: burial
  / miseratio _-onis, f._: mercy
  / excito _-are_: wake up
][
  - montem qui vocatur Oqua: Cuperus describes it as a long range of mountains that runs from the Pyrenees through Cantabria, part of Old Castile, León and Galicia to the Ocean, “commonly called Sierra de Occa”. My note: the pilgrim road crosses the Montes de Oca between Belorado and Burgos.
  - vivam: feminine; the mother speaks, “I shall have myself buried alive with him”.
]

// 13
#passage()[
  #sec[196] De quo tanto miraculo omnes adstantes nimis exultantes Deum laudaverunt. Puer vero ad vitam restitutus cunctis adstantibus enarrare coepit qualiter beatus Jacobus ejus animam a corpore egressam ab hora tertia sextae feriae usque ad horam nonam sabbati in sinu suo, in aeterna videlicet requie, refocillavit, eamque suo corpori, Domino praecipiente, reddidit, et per brachium dextrum illum de funere erigens, ut tramitem Jacobitanum cum parentibus suis velociter incederet, et praecepit; et aiebat adolescens quoniam suavius tunc erat sibi in illa caelesti patria quam nunc in ista miserrima. Demum itaque cum parentibus suis ad beati Jacobi limina profectus est. Quid plura? Ejus precibus fuit creatus, ejus venerabili altario extitit oblatus. A Domino itaque factum est istud, et est mirabile in oculis nostris.
][
  / adsto _-are_: stand by
  / exulto _-are_: rejoice
  / restituo _-ere, -ui, -utum_: restore
  / sabbatum _-i, n._: Saturday
  / sinus _-us, m._: bosom, lap
  / requies _-etis, f._: rest
  / refocillo _-are_: refresh, revive
  / funus _-eris, n._: here: bier
  / erigo _-ere_: raise up
  / trames _-itis, m._: path, road
  / Jacobitanus _-a, -um_: of James
  / incedo _-ere_: walk, go
  / suavis _-e_: sweet, pleasant
  / demum: at last
  / altarium _-ii, n._: altar
  / offero _-ferre, obtuli, oblatum_: offer; dedicate
][
  - ab hora tertia sextae feriae usque ad horam nonam sabbati: from nine in the morning on Friday to three in the afternoon on Saturday.
  - ut … incederet, et praecepit: “and he ordered him to walk on quickly along the road of James with his parents”: the et is out of place.
  - ejus venerabili altario extitit oblatus: “he was offered at his venerable altar”: given to the service of the church of Compostela, it seems.
]

// 14
#passage()[
  #sec[197] Res est nova et inaudita adhuc, quod mortuus mortuum suscitaret. Beatus Martinus adhuc vivens tres mortuos, et Dominus noster Jesus Christus totidem° suscitavit; beatus vero Jacobus mortuus mortuum ad vitam reduxit. Si Dominus noster et beatus Martinus neminem post mortem, sed ante mortem tres tantum mortuos suscitasse leguntur, ergo mortuos non posse suscitare mortuum perhibent ipsi testimonium, sed vivos. Quae propositio ita concluditur: si mortuus mortuum suscitare nequit, sed vivus, ergo beatus Jacobus cum Deo veraciter vivit, quia mortuum mortuus suscitavit. Itaque constat quia et ante mortem et post mortem Sanctus quilibet, Deo donante, mortuum potest suscitare. «Qui credit», inquit Dominus, «in me, opera quae ego facio et ipse faciet, et his majora faciet.» Et alibi: «Omnia possibilia credenti.»
][
  / inauditus _-a, -um_: unheard of
  / suscito _-are_: raise
  / Martinus _-i, m._: St Martin of Tours
  / totidem: as many
  / perhibeo _-ere_: bear (witness)
  / propositio _-onis, f._: proposition, argument
  / concludo _-ere_: conclude, complete
  / nequeo _-ire_: be unable
  / veraciter: truly
  / quilibet _quaelibet, quodlibet_: any (you like)
][
  - #pr[todidem].
  - Christ raised three dead: the daughter of Jairus, the young man of Nain and Lazarus. St Martin raised three in his lifetime, according to his biographer Sulpicius Severus.
  - Cuperus calls the argument “inept and unworthy of Pope Calixtus”, and false besides: Gregory of Tours tells of miracles of the dead St Martin who raised the dead.
  - Qui credit … faciet: John 14:12. Omnia possibilia credenti: Mark 9:22 in the Vulgate (9:23 in modern Bibles).
]

// 15
#passage(head: [Chapter II \ The thirty knights of Lorraine · §§ 198–201])[
  #fol[49] In hoc beati Jacobi, filii Zebedaei, apostoli Galitiae, praesenti miraculo approbatur verum esse quod Scriptura testatur: «Melius est non vovere quam post votum retrorsum redire.» Fertur namque triginta heroes in Lotharingiae oris pietatis devotione se visitaturos beati Jacobi limina in Galitiae partibus anno Incarnationis dominicae millesimo octogesimo proposuisse. Sed quia mens humana quandoque variatur, per multa promittentes fidem inter se mutuae servitutis et conservandae fidelitatis commune officium et pactum subierunt. Verumtamen unus ex illo numero sacramento hujuscemodi se noluit implicare.
][
  / approbo _-are_: prove
  / testor _-ari_: bear witness
  / voveo _-ere, vovi, votum_: vow
  / votum _-i, n._: vow
  / retrorsum: backwards
  / heros _-ois, m._: hero; here: knight, nobleman
  / Lotharingia _-ae, f._: Lorraine
  / devotio _-onis, f._: devotion
  / propono _-ere, -posui_: propose, resolve
  / quandoque: sometimes
  / mutuus _-a, -um_: mutual
  / servitus _-utis, f._: service
  / fidelitas _-atis, f._: faithfulness
  / pactum _-i, n._: agreement
  / subeo _-ire, -ii_: undergo; take on
  / verumtamen: but yet
  / sacramentum _-i, n._: oath
  / hujuscemodi: of this kind
  / implico _-are_: entangle, bind
][
  - Melius est …: after Ecclesiastes 5:4, “it is much better not to vow than, after a vow, not to fulfil what was promised”.
  - Fertur … proposuisse: “It is said that thirty knights … resolved, in the year 1080, to visit …”.
  - per multa promittentes …: “promising one another loyalty by many (oaths), they undertook a common duty and pact of mutual service and of keeping faith”.
  - The other manuscript says this miracle was written by “master Hubert, canon of St Mary Magdalene at Besançon”; Cuperus could not find out who he was.
]

// 16
#passage()[
  Denique hi omnes, propositum iter aggressi, usque ad Guasconicam urbem dictam Portam clausam incolumes venerunt. Ibi vero unus ex illis, infirmitate gravatus, nullo modo ire potuit: quem socii sui, ex pacto fidei promissae, equis et subvectione manuum cum gravi labore usque ad portus Cysere per quindecim dies detulerunt, cum spatium viae hujus ab expeditis quinque diebus soleat expleri.
][
  / propositus _-a, -um_: intended
  / Guasconicus _-a, -um_: Gascon
  / infirmitas _-atis, f._: illness
  / gravo _-are_: weigh down
  / subvectio _-onis, f._: carrying
  / defero _-ferre, -tuli_: carry
  / spatium _-ii, n._: stretch, distance
  / expeditus _-a, -um_: unencumbered, travelling light
  / expleo _-ere_: fill up; complete
][
  - Porta clausa: Cuperus looked for this Gascon town in the geographers in vain.
  - portus Cysere: the margin gives the other manuscript’s portam. Vincent of Beauvais has Risereos. My note: portus is the mountain pass, so this is probably the pass of Cize, the crossing of the Pyrenees to Roncesvalles. Cuperus, noting that a praefatus mons follows, suspects that a mountain was meant.
  - cum … soleat: “although … is usually”.
]

// 17
#passage(new-paragraph: true)[
  #sec[199] Tunc tandem, gravati ac nimio taedio affecti, pactum fidei postponentes, infirmum deseruerunt. Ille autem solus qui fidem ei non dederat opus fidei et pietatis, eum non deserens, debilitato exhibuit, et in proxima sequenti nocte circa eum vigilias in vico sancti Michaelis ad pedem praefati montis exercuit. Mane autem facto, infirmus dixit socio suo quod tentaret montem ascendere, si sibi auxilium secundum vires suas vellet ipse sanus impendere. Cui ille respondit quod non esset eum usque ad mortem deserturus. Itaque cum ad montis fastigium, maximo videlicet cum labore, simul ascendissent, dies clauditur, et infirmi beatissima anima a seculo nequam egreditur, et in paradisiaca requie digne pro meritis, beato Jacobo ducente, collocatur. Quod vivus videns, maxime perterritus tum loci solitudine, tum noctis caligine, tum praesentis mortui horrore, atque in natione barbarae gentis Basclorum, scilicet impiorum, circa portus commorantium, supra modum extimuit.
][
  / taedium _-ii, n._: weariness, disgust
  / postpono _-ere_: put after, disregard
  / desero _-ere, -serui_: abandon
  / debilito _-are_: weaken; debilitatus: the sick man
  / vigiliae _-arum, f._: watch, vigil
  / vicus _-i, m._: village
  / tento _-are_: try
  / impendo _-ere_: spend, give
  / fastigium _-ii, n._: top, summit
  / nequam: worthless, wicked
  / paradisiacus _-a, -um_: of paradise
  / colloco _-are_: place
  / solitudo _-inis, f._: loneliness
  / caligo _-inis, f._: darkness
  / natio _-onis, f._: people; here: territory
  / Basclus _-i, m._: Basque
  / commoror _-ari_: dwell
  / extimesco _-ere, -timui_: be very afraid
][
  - in vico sancti Michaelis: my note: Saint-Michel, at the foot of the climb from Saint-Jean-Pied-de-Port to the pass.
  - quod tentaret …: the sick man said that he would try to climb the mountain, if his healthy companion would help him as far as he could.
  - Basclorum, scilicet impiorum: the Basques, whom the writer calls “godless”. Cuperus explains that he means the people living near the Pyrenees on the borders of France and Spain, or by the Cantabrian sea, “whom the French commonly call Basques”. In his introduction he says that at Toledo in 1722 he read a copy of the book made from the Compostela manuscript, whose advice for pilgrims was so full of nonsense and of insults against the Basques that it moved him “partly to laughter, partly to indignation”.
]

// 18
#passage()[
  #sec[200] Et quoniam a se vel a quolibet homine nullum invenit auxilium, jactans super Dominum cogitatum suum, a beato Jacobo supplici corde expetiit praesidium. Dominus vero, fons pietatis, non deserens sperantes in se, per Apostolum suum dignatus est desolatum visitare. Enimvero beatus Jacobus, quasi miles insidens equo, in angustia posito supervenit, dixitque ei: «Quid hic agis, frater?» «Domine», inquit ille, «sepelire hic meum socium maxime desidero; sed qua ope sepeliatur in hac vastitate non habeo.» Tunc ille: «Porrige», inquit, «mihi hunc mortuum; tu quoque post me super equum, quousque ad locum sepeliendi veniamus, reside.» Sicque agitur.
][
  / jacto _-are_: throw
  / cogitatus _-us, m._: thought, care
  / supplex _-icis_: suppliant, humble
  / expeto _-ere, -ivi_: ask for
  / praesidium _-ii, n._: protection, help
  / desolatus _-a, -um_: forsaken
  / enimvero: and indeed
  / insideo _-ere + dat._: sit on
  / supervenio _-ire, -veni_: come up, arrive
  / ops _opis, f._: help, means
  / vastitas _-atis, f._: wilderness
  / porrigo _-ere_: hand over
  / quousque: until
  / resideo _-ere_: sit
][
  - jactans super Dominum cogitatum suum: Psalm 54:23, “cast your care upon the Lord”.
  - non deserens sperantes in se: compare Judith 13:17, “who does not forsake those who hope in him”.
  - in angustia posito: dative, “to (the man) placed in distress”.
]

// 19
#passage()[
  Defunctum ergo coram se Apostolus in brachiis diligenter accepit, et vivum post se super equum residere fecit. Mira Dei virtus, mira clementia, mira beati Jacobi subsidia! Nocte illa, transcurso intervallo itineris duodecim dierum, ante solis ortum, uno milliario citra monasterium praedicti Apostoli, in monte Gaudii ambos socios ab equo deposuit, intimans vivo ut praefatae basilicae canonicos ad sepeliendum hunc beati Jacobi peregrinum invitaret.
][
  / coram _+ abl._: in front of
  / clementia _-ae, f._: mercy
  / subsidium _-ii, n._: help
  / transcurro _-ere, -curri, -cursum_: run across
  / intervallum _-i, n._: distance
  / milliarium _-ii, n._: mile
  / citra _+ acc._: on this side of, short of
  / monasterium _-ii, n._: monastery; here: the church
  / mons Gaudii: the Mount of Joy
  / depono _-ere, -posui_: set down
  / intimo _-are_: make known, tell
  / canonicus _-i, m._: canon, priest of a cathedral
][
  - transcurso intervallo itineris duodecim dierum: “a distance of twelve days’ journey having been run”, all in one night.
  - in monte Gaudii: Cuperus notes that the place is near Compostela and is named in the Historia Compostellana. My note: it is Monte do Gozo, from which pilgrims first saw the city.
]

// 20
#passage()[
  #sec[201] Deinde adjunxit dicens: «Cum exsequias defuncti tui honorifice expletas videris, et pernoctans in oratione solito more redieris, apud urbem nomine Legionem socios obviam habebis; quibus et dices: “Quoniam circa socium vestrum, deserentes eum, infideliter egistis, Apostolus per me vobis denuntiat vestras preces vestrasque peregrinationes usque ad dignam poenitentiam penitus sibi displicere.”» Tum demum his auditis intelligens ipsum esse Christi Apostolum, ad pedes ejus procidere voluit; sed Dei miles ei non amplius comparuit.
][
  / adjungo _-ere, -junxi_: add
  / exsequiae _-arum, f._: funeral rites
  / honorifice: with honour
  / pernocto _-are_: spend the night
  / Legio _-onis, f._: León
  / obviam: in the way; obviam habere: meet
  / infideliter: faithlessly
  / denuntio _-are_: announce
  / preces _-um, f._: prayers
  / displiceo _-ere + dat._: displease
  / compareo _-ere, -parui_: appear
][
  - Legio is León, “the chief city of the kingdom of that name”, as Cuperus notes.
  - usque ad dignam poenitentiam: “until (you do) fitting penance”.
  - Dei miles: James, who had come as a knight.
]

// 21
#passage()[
  His ita gestis, revertens, socios in urbe praefata invenit; quibus quaecumque sibi a discessu illorum contigerant, quot quantasque minas, de fide in socium non ex integro exhibita, Apostolus intulerat, per ordinem enarravit. Quibus auditis, ultra quam dici fas est mirati sunt, et accepta illico ab antistite urbis #fol[50] Legionis poenitentia, peregrinationis suae iter consummaverunt. Et a Domino quidem factum est istud, et est mirabile in oculis nostris. «Haec enim sunt quae fecit Dominus: exultemus et laetemur in eis.» Sic in hoc miraculo comprobatur quia quidquid Domino vovetur cum hilaritate reddi debet, quatenus, vota digna reddens, veniam a Domino consequatur.
][
  / discessus _-us, m._: departure
  / contingo _-ere, -tigi_: happen
  / minae _-arum, f._: threats
  / ex integro: wholly, fully
  / infero _-ferre, intuli_: bring against
  / per ordinem: in order, in detail
  / fas est: it is right, possible
  / consummo _-are_: complete
  / comprobo _-are_: prove
  / hilaritas _-atis, f._: cheerfulness
  / reddo _-ere_: give back; fulfil (a vow)
  / consequor _-i_: obtain
][
  - quot quantasque minas … Apostolus intulerat: “how many and how great threats the Apostle had made about the faith not fully kept towards their companion”.
  - Haec enim sunt …: an echo of Psalm 117:24, “This is the day which the Lord has made: let us rejoice and be glad in it”.
  - quatenus … consequatur: “so that (whoever) fulfils worthy vows may obtain pardon”.
]

// 22
#passage(new-paragraph: true, head: [The hanged son at Toulouse · §§ 202–204])[
  #sec[202] Memoriae tradendum est quosdam Teutonicos, sub peregrinationis habitu, anno Incarnationis dominicae millesimo nonagesimo ad beati Jacobi limina euntes, Tolosam urbem cum divitiarum suarum copiis devenisse, ibique apud quemdam divitem hospitium habuisse. Qui nequam, sub pelle ovina mansuetudinem ovis simulans, accurate eos suscepit, variisque potibus, quasi sub hospitalitatis gratia, inebriari fraudulenter compulit. Proh caeca avaritia, proh hominis nequam mens in malum prona! Tandem, peregrinis somno et crapula plus solito gravatis, hospes dolosus, spiritu avaritiae exagitatus, quo eos furti reos convinceret, convictorumque pecunias sibi acquireret, scyphum argenteum clam in quadam mantica dormientium abscondit. Quos post galli cantum cum manu armata abeuntes subsecutus est iniquus hospes, inclamitans: «Reddite, reddite subtractam mihi pecuniam!» Cui et illi: «Super quem», inquiunt, «inveneris, pro velle tuo illum condemnabis.»
][
  / Teutonicus _-i, m._: German
  / habitus _-us, m._: dress
  / Tolosa _-ae, f._: Toulouse
  / copiae _-arum, f._: abundance, wealth
  / devenio _-ire, -veni_: come to
  / pellis _-is, f._: skin
  / ovinus _-a, -um_: of a sheep
  / mansuetudo _-inis, f._: gentleness
  / simulo _-are_: pretend
  / accurate: carefully, attentively
  / potus _-us, m._: drink
  / inebrio _-are_: make drunk
  / fraudulenter: deceitfully
  / proh: oh!
  / pronus _-a, -um_: inclined
  / crapula _-ae, f._: drunkenness
  / dolosus _-a, -um_: crafty
  / exagito _-are_: drive, stir up
  / furtum _-i, n._: theft
  / reus _-a, -um + gen._: guilty of
  / convinco _-ere, -vici, -victum_: convict
  / scyphus _-i, m._: cup
  / mantica _-ae, f._: travelling bag
  / inclamito _-are_: shout
  / subtraho _-ere, -traxi, -tractum_: take away
][
  - Teutonicos: Caesarius of Heisterbach, who tells the same story, says they were citizens of Utrecht, “who can be called Lower Germans”; Luis de la Vega, in his Life of St Dominic of the Causeway, says they were French. Cuperus discusses the other versions in his introduction (summed up in the transcription).
  - Tolosam: Cuperus takes it for Toulouse, where Nicolas Bertrand places the miracle, but notes a Tolosa in Guipúzcoa too.
  - sub pelle ovina: a wolf in sheep’s clothing, after Matthew 7:15.
  - quo … convinceret: quo for ut, “in order to convict them”.
  - pro velle tuo: “as you wish”: the infinitive velle used as a noun.
]

// 23
#passage()[
  #sec[203] Facta igitur inquisitione, duos, in quorum mantica scyphum invenit, patrem videlicet et filium, injuste eorum bona rapiens, ad publicum judicium traxit. Judex vero, pietatis gratia motus, alterum dimitti, alterum ad supplicium jubet adduci. O misericordiae viscera! Pater, volens liberare filium, addidit se ad supplicium; filius e contra: «Non est», inquit, «aequum patrem pro filio tradi in mortis periculum; sed pro patre filius indictae poenae subeat excidium.» O venerabile certamen clementiae! Denique proprio voto filius pro liberatione patris dilecti sibi suspenditur; pater vero, flens et moerens, ad sanctum Jacobum progreditur. Visitato autem apostolico altari venerabili, pater revertens inde, transactis jam triginta sex diebus, ad corpus filii sui adhuc pendentis facit diverticulum, exclamans lacrymosis gemitibus et miserandis ejulatibus: «Heu me, fili, ut quid te genui? Ut quid te videns suspensum vivere sustinui?»
][
  / inquisitio _-onis, f._: search
  / rapio _-ere_: seize
  / judicium _-ii, n._: court, trial
  / supplicium _-ii, n._: punishment, execution
  / viscera _-um, n._: bowels; viscera misericordiae: heartfelt mercy
  / e contra: on the other hand
  / aequus _-a, -um_: fair, right
  / indico _-ere, -dixi, -dictum_: declare, impose
  / excidium _-ii, n._: destruction
  / certamen _-inis, n._: contest
  / suspendo _-ere_: hang
  / moereo _-ere_: mourn (maereo)
  / diverticulum _-i, n._: by-way, turning aside
  / ejulatus _-us, m._: wailing
  / ut quid?: why?
  / gigno _-ere, genui_: beget
  / sustineo _-ere_: endure
][
  - alterum … alterum: “one … the other”.
  - sed pro patre filius … subeat: “let the son rather undergo the destruction of the punishment imposed, for his father”.
  - proprio voto: “by his own wish”.
  - te videns suspensum vivere sustinui: “why have I endured to live, seeing you hanged?”.
]

// 24
#passage()[
  #sec[204] Quam magnificata sunt opera tua, Domine! Filius suspensus consolatur patrem, et ait: «Noli, amantissime pater, de mea poena, cum nulla sit, lugere; sed potius gaudeas, quia suavius est mihi nunc quam fuisset antea in tota vita praeterita. Enimvero beatissimus Jacobus, manibus suis me sustentans, omnimoda dulcedine me refocillat.» Quod pater audiens cucurrit in urbem, convocans populum ad tantum Dei miraculum. Qui venientes, et hunc tam longo tempore suspensum adhuc vivere videntes, intellexerunt ex insatiabili hospitis avaritia hunc esse accusatum, sed Dei misericordia salvatum. A Domino plane factum est istud, et est mirabile in oculis nostris. Igitur cum magna gloria a patibulo illum sustulerunt. Hospitem vero, sicuti male promeruerat, ibidem communi examine morti addictum illico suspenderunt. Quapropter quicumque Christiano nomine censentur cum magna solicitudine debent attendere, ne in hospites vel in quoslibet proximos hujusmodi fraudem vel consimile aliquid moliantur facere; sed misericordiam et benignam pietatem peregrinis studeant impendere, quatenus inde praemia aeternae gloriae mereantur a Deo percipere.
][
  / magnifico _-are_: make great
  / consolor _-ari_: comfort
  / lugeo _-ere_: mourn
  / sustento _-are_: hold up
  / omnimodus _-a, -um_: of every kind
  / insatiabilis _-e_: insatiable
  / patibulum _-i, n._: gallows
  / tollo _-ere, sustuli_: lift, take down
  / promereor _-eri_: deserve
  / examen _-inis, n._: judgment
  / addico _-ere, -dixi, -dictum_: sentence, hand over
  / censeo _-ere_: reckon; Christiano nomine censeri: be counted as Christians
  / solicitudo _-inis, f._: care (sollicitudo)
  / proximus _-i, m._: neighbour
  / molior _-iri_: attempt, contrive
  / percipio _-ere_: receive
][
  - Quam magnificata sunt opera tua, Domine!: Psalm 91:6 and 103:24.
  - Cuperus quotes two very similar miracles from an old lectionary of the monastery of Silos, printed by Berganza. In the first the pilgrims wanted to hang the host, but let him live at the pilgrim’s prayers; in the second the host fled and did not dare show himself there again. Neither, he says, can be reconciled with this account.
]

// 25
#passage(new-paragraph: true, head: [The pilgrim from Poitou and the ass · §§ 205–207])[
  #sec[205] Anno Incarnationis dominicae millesimo centesimo instante, Guillelmo Pictavensium comite, Ludovico rege Francorum principante, pestis mortifera gentem Pictavorum miserabiliter invasit, adeo quod paterfamilias cum tota gente sua quandoque sepulturae tradebatur. Tunc temporis heros quidam, hujusmodi clade perterritus, flagellum hoc evitare desiderans, per Hispaniarum partes ad sanctum Jacobum ire disposuit. Qui cum uxore sua propria et duobus puerulis, supra jumentum suum positis, usque urbem Pampiloniam pervenit.
][
  / insto _-are_: be at hand; anno … instante: in the year 1100
  / Pictavenses _-ium_, Pictavi _-orum, m._: the people of Poitou
  / principor _-ari_: rule
  / pestis _-is, f._: plague
  / mortifer _-era, -erum_: deadly
  / adeo quod: so much that
  / paterfamilias _patrisfamilias, m._: head of a household
  / gens _gentis, f._: here: household
  / clades _-is, f._: disaster
  / flagellum _-i, n._: scourge
  / evito _-are_: avoid
  / dispono _-ere, -posui_: plan, decide
  / puerulus _-i, m._: little boy, little child
  / jumentum _-i, n._: beast of burden, horse
  / Pampilonia _-ae, f._: Pamplona
][
  - Cuperus objects that in 1100 the king of France was Philip I, not Louis, who succeeded in 1108: Calixtus, who was alive then, would not have made such a gross mistake. Yet both manuscripts and Vincent give this miracle to Calixtus.
  - quandoque: “sometimes” whole households were buried together.
]

// 26
#passage()[
  Ibi autem, uxore sua defuncta, ejus hospes iniquus substantiam quam vir et uxor secum detulerant nefande retinuit. Ille autem, uxore desolatus et pecunia omnino jumentoque, quo puerulos subvectabat, spoliatus, trahens eos manibus cum gravi vexatione sui iter incepit. Cui, summa in angustia et solicitudine angariato, vir quidam honesto habitu cum validissimo asino in via occurrit. Qui cum, ab illo narrante, quae et quanta contigerant sibi misera adversa audisset, miseratus inquit ei: «Quoniam anxietates tuas maximas considero, hunc meum asinum optimum ad subvectandos pueros tuos usque in Compostellam urbem, unde sum civis, dummodo ibidem restituas, accommodo.»
][
  / defungor _-i, -functus_: die
  / substantia _-ae, f._: property
  / nefande: wickedly
  / retineo _-ere_: keep back
  / spolio _-are_: rob
  / subvecto _-are_: carry
  / vexatio _-onis, f._: hardship
  / angario _-are_: press, oppress
  / honestus _-a, -um_: respectable
  / validus _-a, -um_: strong
  / asinus _-i, m._: ass, donkey
  / adversa _-orum, n._: misfortunes
  / miseror _-ari_: pity
  / anxietas _-atis, f._: anxiety, trouble
  / dummodo: provided that
  / restituo _-ere_: give back
  / accommodo _-are_: lend
][
  - Cui, summa in angustia … angariato: dative, “to him, hard pressed in the greatest distress”.
  - trahens eos manibus: leading the children by the hand.
]

// 27
#passage()[
  #sec[206] Itaque accepto asino, peregrinus ille, desuper positis° puerulis suis, ad beati Jacobi limina usque pervenit. Denique cum in ejus basilica veneranda in quodam angulo secreto de nocte vigilaret, gloriosissimus Apostolus, praeclara veste indutus, apparuit ei simpliciter dicens: «Numquid, frater mi, me nosti?» Cui et ille: «Nequaquam», inquit, «domine.» «Ego sum», inquit, «Christi Apostolus ille, qui in Pampiloniae oris asinum meum tibi angustianti accommodavi. Nunc autem illum deinceps, quousque ad propria revertaris, tibi accommodo; et nefandum hospitem tuum Pampilonensem, eo quod tua injuste spolia retinuit, de proprio solio praecipitandum graviterque moriturum tibi pronuntio; omnesque iniquos hospites in itinere commorantes, qui injuste retinent hospitum suorum aut vivorum aut mortuorum censum, qui ecclesiis et egenis deberet dari pro remediis defunctorum, in aevum damnandos° tibi insinuo.» Mox ut pedes sibi loquentis peregrinus pronus amplecti voluit, reverendissimus Apostolus ab humanis oculis illius disparuit.
][
  / desuper: on top, upon it
  / angulus _-i, m._: corner
  / vigilo _-are_: keep watch, keep vigil
  / praeclarus _-a, -um_: splendid
  / induo _-ere, -dui, -dutum_: dress
  / simpliciter: simply, plainly
  / numquid?: surely … ? (question)
  / nosco _-ere, novi_: get to know; novi: know
  / nequaquam: not at all
  / angustior _-ari_: be in distress
  / deinceps: from now on
  / spolia _-orum, n._: here: goods
  / solium _-ii, n._: here: upper room, upper floor
  / praecipito _-are_: throw down; passive: fall
  / census _-us, m._: property, money
  / egenus _-a, -um_: needy
  / remedium _-ii, n._: remedy; pro remediis defunctorum: for the good of the souls of the dead
  / insinuo _-are_: make known
  / amplector _-i_: embrace
  / dispareo _-ere, -parui_: disappear
][
  - #pr[positus] (desuper positus puerulis suis), and #pr[damnandas].
  - de proprio solio praecipitandum graviterque moriturum: “(I announce that he) will fall from his own upper floor and die a hard death”.
  - The money of pilgrims who died on the way was owed to churches and the poor, to be given for the good of the souls of the dead; innkeepers who kept it are damned.
  - sibi loquentis: “of (the man) speaking to him”.
]

// 28
#passage()[
  #sec[207] Postea vero peregrinus, apostolica visione ac tanta consolatione gavisus, una cum asino et puerulis suis, aurora rutilante, ab urbe Compostellana rediit; et perveniens usque Pampiloniam, hospitem suum de solio domus suae lapsum, collo° confracto, penitus mortuum, ut Apostolus ei praedixerat, reperit. Qui cum ad patriam laetus pervenisset, depositis ab asino puerulis suis, ad introitum domus suae asinus ille ab oculis ejus evanuit. Quod multi, illo narrante, audientes ultra quam dici fas est admirati sunt, dicentes quia aut verus angelus fuit, aut angelus in effigie asini extitit, quem Dominus multoties in circuitu timentium eum, ut eruat eos, emittit. A Domino itaque factum est istud, et est mirabile in oculis nostris. Igitur in hoc miraculo plane ostenditur quod omnes subdoli hospites morte aeternali damnantur qui #fol[51] hospitum suorum vivorum aut defunctorum censum retinent, unde ecclesiis et pauperibus Christi eleemosynae pro mortuorum remediis fieri deberent. Omnem itaque fraudem omnemque damnationem meritis beati Jacobi apostoli ab omnibus credentibus dignetur penitus amovere Jesus Christus Dominus noster.
][
  / gaudeo _-ere, gavisus sum_: rejoice
  / aurora _-ae, f._: dawn
  / rutilo _-are_: glow red
  / labor _-i, lapsus_: fall
  / collum _-i, n._: neck
  / confringo _-ere, -fregi, -fractum_: break
  / introitus _-us, m._: entrance
  / evanesco _-ere, -vanui_: vanish
  / effigies _-ei, f._: likeness, form
  / circuitus _-us, m._: going round; in circuitu: round about
  / eruo _-ere_: rescue
  / subdolus _-a, -um_: sly
  / aeternalis _-e_: eternal
  / eleemosyna _-ae, f._: alms
  / amoveo _-ere_: remove
][
  - #pr[colle]. collo confracto: “with his neck broken”.
  - aut verus angelus fuit, aut angelus in effigie asini extitit: “either it was a real angel, or an angel in the form of an ass”. The margin gives the other manuscript’s reading for the first: verus asinus, “a real ass”. Cuperus prefers that reading, “for it seems too crude to us that an angel should lie hidden in the form of an ass”.
  - quem Dominus … emittit: after Psalm 33:8, “the angel of the Lord shall encamp round about them that fear him, and shall deliver them”.
]

// 29
#passage(head: [Chapter III \ Frisonus and the Saracen Avitus · §§ 208–209])[
  #sec[208] Anno dominicae Incarnationis millesimo centesimo primo, cum quidam nauta, nomine Frisonus, quamdam navim plenam peregrinorum, ad Dominicum sepulcrum Jerosolymitanis partibus causa orationis ire cupiens, per mare navigando duceret, contra eum causa pugnandi quidam Sarracenus, nomine Avitus, venit, volens omnes peregrinos secum in terram Moabitarum ducere captivos. Cumque duae rates, Sarracenorum scilicet et Christianorum, simul convenirent fortiterque debellarent, cecidit Frisonus inter duas naves, lorica ferrea, galea et clypeo indutus, in profundum maris. Qui cum Dei clementia roboratus esset, coepit invocare in corde suo beatum Jacobum, his verbis dicens: «Gloriose et magne Jacobe, et ultra quam dici fas est piissime apostole, cujus ore meo indigno osculatus sum altare, cum omnibus his Christianis tibi commissis liberare me digneris.»
][
  / nauta _-ae, m._: sailor; here: shipmaster
  / navis _-is, f._: ship; acc. navim
  / Dominicum sepulcrum: the Lord’s tomb, the Holy Sepulchre
  / Jerosolymitanus _-a, -um_: of Jerusalem
  / causa orationis: for the sake of prayer, on pilgrimage
  / ratis _-is, f._: raft; ship
  / convenio _-ire_: come together; here: clash
  / debello _-are_: fight it out
  / lorica _-ae, f._: coat of mail
  / ferreus _-a, -um_: of iron
  / galea _-ae, f._: helmet
  / clypeus _-i, m._: shield (clipeus)
  / profundum _-i, n._: the deep
  / roboro _-are_: strengthen
  / osculor _-ari_: kiss
][
  - 1101.
  - quamdam navim plenam peregrinorum … ire cupiens: the participle cupiens agrees with Frisonus, though the sense is that the pilgrims wished to go; the sentence is loose.
  - Avitus: Vincent of Beauvais calls him Auctus; the other manuscript, Avitus Maimon.
  - cujus … osculatus sum altare: “whose altar I have kissed with my unworthy mouth”: he had been to Compostela before.
]

// 30
#passage()[
  #sec[209] Illico beatus Apostolus illi in profundo maris apparuit, et per manum illum arripiens navi incolumem° restituit; et protinus, cunctis audientibus, Apostolus inquit Sarraceno: «Nisi hanc Christianorum dimiseris naviculam, eorum potestati te et galeam tuam tradam.» Cui respondit Avitus ille: «Amabo, heros inclyte, cur praedam meam moliris auferre? Numquid tu es Deus maris, qui genti nostrae in mari resistis?» Cui Apostolus dixit: «Non ego sum Deus maris, sed famulus Dei maris, subveniens periclitantibus et ad me clamantibus tam in mari quam in terra, prout vult Deus.» Statimque Dei virtute et beati Jacobi subsidiis Sarracenorum navis valida tempestate coepit periclitari, et puppis Christianorum, beato Jacobo divinitus ducente, ad optatum locum pervenit. Et Frisonus, visitato Dominico sepulcro, in eodem anno beatum Jacobum in Galitiam adiit.
][
  / arripio _-ere_: seize
  / protinus: at once
  / navicula _-ae, f._: small ship
  / galea _-ae, f._: here: galley (see notes)
  / amabo: please (literally “I shall love you”)
  / inclytus _-a, -um_: famous
  / praeda _-ae, f._: booty, prey
  / aufero _-ferre_: take away
  / famulus _-i, m._: servant
  / periclitor _-ari_: be in danger
  / prout: just as
  / tempestas _-atis, f._: storm
  / puppis _-is, f._: stern; ship
  / optatus _-a, -um_: longed for
][
  - #pr[incolumen].
  - galeam: Cuperus explains that with a long middle syllable (galēa) the word is a kind of ship, a galley, and quotes the line of Eberhard’s _Graecismus_, Armo caput galea, pelagus percurro galea: “I arm my head with a helmet, I cross the sea in a galley”.
  - Numquid tu es Deus maris …?: “Are you then the god of the sea, that you oppose our people at sea?”
]

// 31
#passage(new-paragraph: true, head: [The bishop washed overboard · §§ 210–211])[
  #sec[210] Anno Incarnationis dominicae millesimo centesimo secundo, cum quidam antistes, a Jerosolymis rediens et in navi residens juxta bordum, psalterio aperto, psalleret, veniens quaedam unda valida maris rapuit illum cum quibusdam aliis in mari. Qui cum a navi fere LX cubitis super undas fluctuantes jam distarent, et beatum Jacobum viva voce invocarent, protinus Apostolus illis affuit; et stans siccis plantis supra maris undas secus illos, periclitantibus et adesse sibi clamantibus ait: «Nolite timere, filioli mei.» Statimque mari, ut redderet navi quos male ab ea rapuerat, imperavit, et nautis, ut ratem retinerent, a longe exclamans praemonuit. Sicque factum est. Nautae navim retinuerunt, et unda beati Jacobi subsidiis omnes quos male invaserat in navi, aperto etiam adhuc antistitis codice in quo legebat et minime infecto, sanos restituit, et Apostolus illico disparuit. A Domino factum #fol[52] est istud, et est mirabile in oculis nostris.
][
  / Jerosolyma _-orum, n._: Jerusalem
  / bordum _-i, n._: side of a ship (see notes)
  / psalterium _-ii, n._: book of psalms
  / psallo _-ere_: sing psalms
  / cubitus _-i, m._: cubit, about half a metre
  / fluctuo _-are_: surge, toss
  / disto _-are_: be distant
  / siccus _-a, -um_: dry
  / planta _-ae, f._: sole of the foot
  / secus _+ acc._: beside
  / filiolus _-i, m._: little son
  / impero _-are + dat._: command
  / a longe: from afar
  / praemoneo _-ere_: warn beforehand
  / inficio _-ere, -feci, -fectum_: stain; wet
][
  - bordum: from French bord or Spanish bordo, as Cuperus notes; Vincent of Beauvais rightly renders it oram, “edge”.
  - LX cubitis: Vincent has XI; Cuperus suggests that some copies had XL and that the difference came from transposing one letter.
  - et minime infecto: the open book was not even wet.
]

// 32
#passage()[
  #sec[211] Postea vero venerandus ille antistes Domini, a marinis periculis beati Jacobi auxiliis ereptus, gloriosissimum Apostolum in oris Galitiae adiit, et ad ejus decus hoc responsorium edidit, et in primo artis musicae tono sic illud mellificavit, dicens: «O auditor omnium seculorum, o decus Apostolorum, o lux clara Galitianorum, o advocate peregrinorum, o Jacobe, supplantator vitiorum, solve catenas nostrorum delictorum, et educ nos ad salutis portum.» Et versiculum sic edidit: «Qui subvenis periclitantibus ad te clamantibus tam in mari quam in terra, succurre nobis nunc et in periculo mortis.» Et rursum repetiit dicens: «Et educ nos ad salutis portum.»
][
  / marinus _-a, -um_: of the sea
  / responsorium _-ii, n._: responsory, a chant sung after a reading
  / edo _-ere, edidi_: put out, compose
  / tonus _-i, m._: tone, mode of church music
  / mellifico _-are_: make honey; here: set sweetly to music
  / auditor _-oris, m._: hearer
  / advocatus _-i, m._: advocate, helper
  / supplantator _-oris, m._: one who trips up, overthrows
  / catena _-ae, f._: chain
  / educo _-ere_: lead out
  / versiculus _-i, m._: verse (of a responsory)
  / succurro _-ere + dat._: run to help
][
  - O auditor omnium seculorum: printed so. My note: as far as I know the responsory is elsewhere sung as O adjutor omnium seculorum, “O helper of all ages”, which is probably what was meant.
  - supplantator vitiorum: a play on the name: Jacob in Genesis 27:36 is the “supplanter” (supplantavit me).
  - The responsory is sung in the first mode; after the verse, its last words are repeated.
]

// 33
#passage(new-paragraph: true, head: [The knight of Tiberias · §§ 212–213])[
  #sec[212] Anno Incarnationis dominicae millesimo centesimo tertio quidam inclytus genere Francorum miles nobilissimus apud Thabariam in Jerosolymitanis oris, si sibi apostolus Jacobus vim Turcas vincendi et destruendi in bello daret, ad ejus limina ire vovit. Cui tantam potestatem dedit, Deo donante, Apostolus, quod omnes Sarracenos qui contra eum decertabant devicit. Sed quia omnis homo mendax dicitur, quod Apostolo voverat idem miles oblivioni tradit. Quapropter usque ad mortem merito infirmatus est. Illo itaque propter nimiam infirmitatem loqui non valente, beatus Jacobus illius scutigero in exstasi apparuit, dicens quod si perficeret dominus suus quod pollicitus fuerat Apostolo, statim remedium haberet. Quod miles, scutigero narrante, cognoscens, mox ut sibi baculum peregrinationis et peram benedictam darent sacerdotes qui ibi aderant manu innuit. Quibus acceptis, ab infirmitate qua tenebatur evasit, et ad beatum Jacobum, sumptis necessariis, illico ire coepit.
][
  / Franci _-orum, m._: the French
  / Thabaria _-ae, f._: Tiberias, in Galilee
  / Turci _-orum, m._: Turks
  / decerto _-are_: fight
  / devinco _-ere, -vici_: defeat utterly
  / mendax _-acis_: lying
  / oblivio _-onis, f._: forgetting; oblivioni tradere: forget
  / infirmor _-ari_: fall ill
  / valeo _-ere_: be able
  / scutiger _-eri, m._: shield-bearer, squire
  / exstasis _-is, f._: trance
  / polliceor _-eri_: promise
  / remedium _-ii, n._: cure
  / baculus _-i, m._: staff
  / pera _-ae, f._: bag, scrip
  / benedictus _-a, -um_: blessed
  / innuo _-ere, -nui_: nod, give a sign
  / sumo _-ere, sumpsi, sumptum_: take
][
  - Thabaria: Cuperus explains that it is the city in Galilee once called Tiberias, now called Tabarie by its people.
  - omnis homo mendax: Psalm 115:11 in the Vulgate (116:11).
  - tradit: present in the middle of past tenses; perhaps for tradidit.
  - usque ad mortem: “to the point of death”.
  - baculum peregrinationis et peram benedictam: the blessed staff and scrip given to a pilgrim when he set out.
]

// 34
#passage()[
  #sec[213] Qui cum esset in navi, saevissima tempestate coepit puppis periclitari, ita ut jam, maris fluctibus irruentibus, omnes qui in navi erant penitus mergerentur. Protinus peregrini omnes, una voce exclamantes: «Sancte Jacobe, adjuva nos», promiserunt se alii ad ejus limina ituros, alii singulos nummos ad opus suae basilicae voverunt; quos videlicet nummos illico praefatus miles collegit. Et statim beatus Apostolus in humana forma illis angustiantibus° apparuit in navi, dicens: «Nolite timere, filioli mei, quia ecce adsum, quem vocastis. Estote confidentes in Christo, et veniet vobis salus hic et in aeterno.» Et statim veli chordas idem inclinavit, anchoras misit, ratem pacificavit, et tempestati imperavit, et, facta illico magna tranquillitate, disparuit.
][
  / fluctus _-us, m._: wave
  / irruo _-ere_: rush in
  / mergo _-ere_: sink, drown
  / singuli _-ae, -a_: one each
  / nummus _-i, m._: coin
  / opus _-eris, n._: work; ad opus: for the building of
  / velum _-i, n._: sail
  / chorda _-ae, f._: rope
  / inclino _-are_: lower
  / ancora _-ae, f._: anchor (anchora)
  / pacifico _-are_: calm
  / tranquillitas _-atis, f._: calm
][
  - #pr[augustiantibus].
  - ita ut … mergerentur: “so that they were nearly going under”: the imperfect subjunctive describes what was about to happen.
  - et tempestati imperavit, et facta … magna tranquillitate: after Matthew 8:26, where Jesus rebukes the winds and the sea, et facta est tranquillitas magna.
]

// 35
#passage()[
  Habebat vero ipse talem faciem, decentem scilicet et elegantem, qualem illorum nemo ante et post videre sibi visus est. Postea vero tranquillo cursu ad optatum portum, in Apulia scilicet, navis cum peregrinis laeta pervenit; et miles nummorum collectam, quam acceperat, in arca beati Jacobi ad corpus ecclesiae misit.
][
  / decens _-entis_: comely, handsome
  / elegans _-antis_: fine, graceful
  / tranquillus _-a, -um_: calm
  / Apulia _-ae, f._: Apulia, in the south-east of Italy
  / collecta _-ae, f._: collection (of money)
  / arca _-ae, f._: chest, coffer
][
  - qualem illorum nemo … videre sibi visus est: “such as none of them thought he had seen before or after”.
  - ad corpus ecclesiae: perhaps “for the fabric of the church”, the building fund (my reading).
]

// 36
#passage(new-paragraph: true, head: [The pilgrim and the shield · § 214])[
  #sec[214] Anno Incarnationis dominicae millesimo centesimo quarto, dum peregrinus quidam, ab Jerosolymis rediens, causa digerendi super navis bordum sederet, de navi cecidit in magno pelago maris. Cui beatum Jacobum altisonis vocibus imploranti quidam alius socius ipsius de navi clypeum suum illi in mari projecit, dicens: «Gloriosissimus apostolus Jacobus, cujus auxilium invocas, auxilietur tibi.» At ipse, clypeo accepto, beato Jacobo divinitus ducente, per maris undas tribus diebus totidemque noctibus natans, navis vestigia secutus, ad optatum portum cum aliis incolumis venit; et quemadmodum beatus Jacobus, hora qua illum invocavit, ante eum, capitis ejus verticem jugiter manu tenens, perrexerat, cunctis enarravit.
][
  / digero _-ere_: digest; here: relieve oneself
  / pelagus _-i, n._: open sea
  / altisonus _-a, -um_: loud-sounding
  / projicio _-ere, -jeci_: throw
  / auxilior _-ari + dat._: help
  / nato _-are_: swim, float
  / vestigium _-ii, n._: track, wake
  / quemadmodum: how
  / vertex _-icis, m._: top of the head
  / jugiter: continually
  / pergo _-ere, perrexi_: go on, go ahead
][
  - causa digerendi: my reading is that he sat on the ship’s rail to relieve himself.
  - capitis ejus verticem jugiter manu tenens: James kept the man’s head above water.
]

// 37
#passage(new-paragraph: true, head: [Bernard’s leap from the tower · § 215])[
  #sec[215] Anno dominicae Incarnationis millesimo centesimo quinto extitit quidam, nomine Bernardus, apud castrum nomine Coranum in Italia, in episcopatu Mutinensi, captus, catenis alligatus, et in profundo cujusdam turris ab inimicis projectus. Cui, die nocteque beati Jacobi subsidia voce continua imploranti, apparuit gloriosissimus Christi Apostolus dicens: «Veni, sequere me usque ad Galitiam»; et diruptis catenis ipsius, disparuit. Illico peregrinus ille, suspensis ad collum boiis, usque ad turris summitatem sine aliquo humano juvamine, beati Jacobi \[ope\] suffultus, ascendit. Quid plura? De sublimitate turris usque ad solum terrae forinsecus sine aliqua laesione unum saltum fecit. Turris vero sublimis LX erat cubitorum. Unde magis mirum fuit qualiter mortem evasit, qui de tanta celsitudine incolumis cecidit.
][
  / castrum _-i, n._: castle
  / episcopatus _-us, m._: bishopric, diocese
  / Mutinensis _-e_: of Modena
  / alligo _-are_: bind
  / turris _-is, f._: tower
  / dirumpo _-ere, -rupi, -ruptum_: break apart
  / boiae _-arum, f._: fetters
  / summitas _-atis, f._: top
  / juvamen _-inis, n._: help
  / suffultus _-a, -um_: supported
  / sublimitas _-atis, f._: height
  / solum _-i, n._: ground
  / forinsecus: outside
  / laesio _-onis, f._: injury
  / saltus _-us, m._: leap
  / sublimis _-e_: high
  / celsitudo _-inis, f._: height
][
  - Coranum: the margin gives the other manuscript’s Corganum.
  - boiis: Cuperus notes that boiae are fetters, a word Plautus uses in the _Asinaria_; medieval writers use it for any kind of bonds. He carries his broken chains hung round his neck.
  - \[ope\]: the editor’s addition, in brackets.
  - LX: Vincent again has XL, perhaps for the reason given above (§ 210).
]

// 38
#passage(new-paragraph: true, head: [The knight with the swollen throat · § 216])[
  #sec[216] Anno autem dominicae Incarnationis millesimo centesimo sexto instante, miles quidam in Apuliae oris in gula, velut uter repletus, vento inflatus est. Qui cum a nullo medico sanitatis medelam inveniret, confisus in beato Jacobo dixit quod, si invenire posset aliquam crusillam, quae a sancto Jacobo per peregrinos redeuntes deferri solet, et ex ea propriam gulam infirmam tangeret, statim remedium haberet. Quam cum apud quemdam peregrinum, vicinum suum, inveniret, ex ea tetigit gulam et sanatur; et inde ad beati Jacobi limina in Galitia proficiscitur.
][
  / gula _-ae, f._: throat
  / uter _utris, m._: wineskin, leather bag
  / repleo _-ere, -plevi, -pletum_: fill
  / inflo _-are_: blow up, swell
  / medicus _-i, m._: doctor
  / sanitas _-atis, f._: health
  / medela _-ae, f._: cure
  / confido _-ere, -fisus sum_: trust
  / crusilla _-ae, f._: shell (see notes)
  / vicinus _-i, m._: neighbour
  / sano _-are_: heal
][
  - crusilla: Cuperus guesses a small cross, Spanish _cruzecilla_ or _cruzecita_, and concludes that the writer of this miracle was Spanish. My note, from memory and not checked: modern translations of the _Liber Sancti Jacobi_ take crusilla here as the scallop shell that pilgrims brought home from Compostela, which fits quae … per peregrinos redeuntes deferri solet better.
  - sanatur … proficiscitur: historic presents.
]

// 39
#passage(new-paragraph: true, head: [Dalmatius strikes a pilgrim · § 217])[
  #sec[217] Anno item Incarnationis dominicae millesimo centesimo trigesimo quinto, quidam Allobrius miles, nomine Dalmatius, de Cavannis, Raimbertum quemdam rusticum suum, sancti Jacobi peregrinum, secum sibi litigantem, injuste pugno in gena percussit. Aiebat autem, dum percutiebatur, Raimbertus a milite: «Deus et sancte Jacobe, adjuva me.» Et statim, divina operante ultione, miles, extorto ac etiam confracto brachio, velut exanimis factus solo prostratus, atque a presbyteris absolutus, petivit veniam ab eo: «Raimberte», inquit, «sancti Jacobi peregrine, exora Apostolum, in quo confidis, pro mea salute.» Cui beatus Jacobus, exoratus a Raimberto, pristinam salutem divina clementia reddidit.
][
  / Allobrius _-a, -um_: of the Allobroges, of Savoy or Dauphiné (see notes)
  / rusticus _-i, m._: peasant
  / litigo _-are_: quarrel
  / pugnus _-i, m._: fist
  / gena _-ae, f._: cheek
  / percutio _-ere, -cussi_: strike
  / ultio _-onis, f._: vengeance
  / extorqueo _-ere, -torsi, -tortum_: twist, wrench
  / exanimis _-e_: lifeless
  / prosterno _-ere, -stravi, -stratum_: lay low
  / exoro _-are_: pray to; win over by prayer
  / pristinus _-a, -um_: former
][
  - The year: the other manuscript has 1125, Vincent 1105, this one 1135. Cuperus does not know which is right, but if either manuscript is right, Calixtus, who died in 1124, cannot have written this miracle.
  - Allobrius: Vincent has the corrupt Adlobos, the other manuscript more correctly Allobrox. The Allobroges were the ancient people of the region around Vienne and Geneva.
  - de Cavannis: “of Cavannae”, his estate; not identified in the notes.
  - Aiebat autem, dum percutiebatur, Raimbertus a milite: the word order is jumbled: “while Raimbert was being struck by the knight, he said”.
  - Cui: to the knight.
]

// 40
#passage(head: [Chapter IV \ The merchant in the tower · §§ 218–219])[
  #fol[53] #sec[218] Anno Incarnationis dominicae millesimo centesimo septimo quidam negotiator, volens ad nundinas cum mercibus suis proficisci, ad dominum terrae illius, qui forte in villa ad quam ille negotiator venerat morabatur, accessit, rogans et petens ab eo ut secum eum duceret ad nundinas illas salvum, et reduceret ad domum suam. Qui, ejus petitioni annuens, promisit se facturum, et dedit fidem. Negotiator itaque, verbis tanti hominis credens, in partes illas ubi nundinae fiebant cum mercimoniis suis profectus est. Post haec vero ille qui ei fidem promiserat, ut illum et res suas custodiret, salvumque duceret et reduceret, instinctu diaboli commotus, negotiationem et res ejus accipiens, in carcerem retrusit, fortiterque constrinxit.
][
  / negotiator _-oris, m._: merchant
  / nundinae _-arum, f._: market, fair
  / merx _mercis, f._: goods
  / dominus terrae: the lord of the land
  / moror _-ari_: stay
  / annuo _-ere, -nui + dat._: nod to, grant
  / fidem dare: give one’s word
  / mercimonia _-orum, n._: wares
  / custodio _-ire_: guard
  / instinctus _-us, m._: prompting
  / diabolus _-i, m._: devil
  / negotiatio _-onis, f._: business; here: merchandise
  / retrudo _-ere, -trusi_: thrust back, shut up
  / constringo _-ere, -strinxi_: bind tight
][
  - ille qui ei fidem promiserat, ut …: “he who had given him his word that he would guard him and his goods …”.
  - in carcerem retrusit: the object, the merchant, is understood.
]

// 41
#passage()[
  #sec[219] Ille autem, memoriae suae reducens innumerabilia mirabilia beati Jacobi quae a multis audierat, vocavit illum sibi in auxilium, dicens: «Beate Jacobe, libera me de hoc carcere, et me et res meas tibi promitto dare.» Beatus igitur Jacobus, gemitus ejus et preces exaudiens, nocte quadam, vigilantibus adhuc custodibus, illi in carcere apparuit, et imperans ei ut surgeret, ad summitatem turris illum usque perduxit; quae se tantum inclinavit quod visa est cacumen suum in terra ponere; a qua sine saltu et laesione descendens, solutus a vinculis abiit. Custodes vero illum insequentes juxta eum venerunt, et minime invenientes, excaecati, retro abierunt. Catenas tamen quibus ipse constrictus fuerat ad beati Apostoli basilicam in Galitiam secum deportavit, quae usque hodie in testimonio tanti facti ante altare gloriosissimi Jacobi pendent.
][
  / memoriae reducere: call to mind
  / innumerabilis _-e_: countless
  / mirabilia _-ium, n._: wonders
  / exaudio _-ire_: hear (a prayer)
  / custos _-odis, m._: guard
  / inclino _-are_: bend
  / cacumen _-inis, n._: top
  / excaeco _-are_: blind
  / retro: back
  / deporto _-are_: carry off
  / pendeo _-ere_: hang
][
  - quae se tantum inclinavit quod …: the tower “bent down so far that it seemed to put its top on the ground”.
  - The chains hung before the altar as an offering; the next chapters tell of more such votive offerings.
]

// 42
#passage(new-paragraph: true, head: [The knight in the rout · §§ 220–221])[
  #sec[220] Anno dominicae Incarnationis millesimo centesimo° decimo instante, in Italia ex duabus civitatibus inter se diffidentibus milites ad certamen convenerunt. Quorum una pars, ab alia superata, terga vertens, inordinate fugere coepit. Inter quos miles quidam, beati Jacobi limina solitus petere, aufugiens, atque sociorum suorum aliorsum fugientium jam partem captam partemque interfectam perspiciens, suae vitae diffidens°, beatum Jacobum in auxilium sibi profuturum vix jam voce, sed plangendo cum gemitu, coepit clamare. Tandem viva voce: «Beate Jacobe», inquit, «si ab imminenti periculo me liberare digneris, ad curiam tuam sine dilatione properabo, et me equumque meum (nil enim charius aut pretiosius habeo) tuae praesentiae praesentabo.»
][
  / diffido _-ere_: distrust; be at odds; diffidere + dat.: despair of
  / certamen _-inis, n._: battle
  / supero _-are_: defeat
  / terga vertere: turn and flee
  / inordinate: in disorder
  / aufugio _-ere_: run away
  / aliorsum: in another direction
  / perspicio _-ere_: see clearly
  / prosum _prodesse, profui, profuturus_: be of use
  / plango _-ere_: lament
  / immineo _-ere_: hang over, threaten
  / curia _-ae, f._: court
  / dilatio _-onis, f._: delay
  / propero _-are_: hurry
  / praesento _-are_: present
][
  - #pr[centesino] and #pr[dissidens]. suae vitae diffidens: “despairing of his life”.
  - inter se diffidentibus: “at odds with each other”.
  - in auxilium sibi profuturum: “(James) who would be of use to him for help”.
  - ad curiam tuam: James’s court, Compostela.
]

// 43
#passage()[
  #sec[221] Facta autem hac oratione et sponsione, beatus Jacobus, qui sese recto corde poscentibus non negat, immo quantocius auxiliaturum repraesentat, inter illum et hostes, qui eum acrius insequendo, jam cunctis aliis fugientibus gladio et captione consumptis, capere sitiebant, apparuit, atque ab hostibus illum sex leucis insequentibus clypei sui protectione liberavit.
][
  / sponsio _-onis, f._: promise, vow
  / sese: himself
  / rectus _-a, -um_: right, upright
  / immo: nay rather
  / quantocius: as quickly as possible
  / repraesento _-are_: show, present
  / gladius _-ii, m._: sword
  / consumo _-ere, -sumpsi, -sumptum_: destroy
  / sitio _-ire_: thirst, long
  / leuca _-ae, f._: league (a measure of distance)
  / protectio _-onis, f._: protection
][
  - qui sese … non negat, immo quantocius auxiliaturum repraesentat: “who does not refuse himself to those who ask with an upright heart, but rather shows himself ready to help as quickly as he can”.
  - ab hostibus illum sex leucis insequentibus: “from the enemies who pursued him for six leagues”.
]

// 44
#passage()[
  Et ne viribus equi potius hoc miraculum quam beati Jacobi laudi (ut solet ab invidis bonorum atque ab ecclesiae impugnatoribus fieri) adscriberetur, utque omnis invidorum quaestio removeretur, patens fuit equum illum viginti solidorum dimidietatem non valuisse. Ipse quoque, ne reus voti existeret, sese et equum ante beati Apostoli praesentiam obtulit; et ut plenarie quod voverat perficeret, contradicentibus tamen custodibus, ante altaris januas repraesentavit. Pro cujus miraculi gaudio clerici ac laici ex more ad ecclesiam concurrentes in hymnis et psalmis Deo gratias egerunt.
][
  / vires _-ium, f._: strength
  / invidus _-a, -um_: envious; invidi: the envious
  / impugnator _-oris, m._: attacker
  / adscribo _-ere_: ascribe
  / quaestio _-onis, f._: question, doubt
  / patens _-entis_: plain, evident
  / solidus _-i, m._: shilling (a coin)
  / dimidietas _-atis, f._: half
  / valeo _-ere_: be worth
  / reus voti: bound by a vow; here: guilty of (breaking) a vow
  / plenarie: fully
  / contradico _-ere_: speak against
  / janua _-ae, f._: door
  / clericus _-i, m._: cleric
  / laicus _-i, m._: layman
  / concurro _-ere_: run together
][
  - The horse was worth less than ten shillings: so no one could say a fast horse had saved him.
  - ante altaris januas: before the doors (perhaps the gates of the screen) of the altar, though the guardians of the church objected.
]

// 45
#passage(new-paragraph: true, head: [The knight who carried a woman’s bag · §§ 222–226])[
  #sec[222] Tres milites dioeceseos Lugdunensis ecclesiae, de oppido Dumereo, sibi condixerunt ut orandi causa sanctum Jacobum apostolum in oris Galitiae adirent; et profecti sunt. Qui cum essent in via peregrinationis, mulierculam invenerunt, quae res sibi necessarias in sacculo quodam deferebat. Cum autem equites intuita fuisset, rogavit ut, sui miserti, sarcinulam quam ferebat suis in jumentis amore beati Jacobi apostoli deportarent, sibique tanti itineris laborem alleviarent. Quorum unus, peregrinae petitioni annuens, ejus manticam suscepit et portavit. Igitur, veniente vespera, mulier secuta de sua sarcinula sibi necessaria accipiebat, et primo gallorum cantu, cum peregrini pedites proficisci solent, equiti sacculum reddebat; sicque expedita laetior iter agebat. Taliter miles, amore Apostoli serviens mulierculae, ad locum orationis optatum festinabat.
][
  / dioecesis _-eos, f._: diocese (Greek genitive)
  / Lugdunensis _-e_: of Lyon
  / oppidum _-i, n._: town
  / condico _-ere, -dixi_: agree together
  / muliercula _-ae, f._: poor woman
  / sacculus _-i, m._: little bag
  / eques _-itis, m._: horseman
  / intueor _-eri, -tuitus_: look at
  / misereor _-eri, -ertus + gen._: pity
  / sarcinula _-ae, f._: little bundle
  / allevio _-are_: lighten
  / vespera _-ae, f._: evening
  / pedes _-itis, m._: one on foot
  / expeditus _-a, -um_: unburdened
  / taliter: in this way
  / festino _-are_: hurry
][
  - de oppido Dumereo: the margin gives the other manuscript’s Dumzey.
  - Cum autem equites intuita fuisset: “when she had looked at the horsemen”, that is, when she saw them.
  - peregrinae petitioni: the request of the pilgrim woman.
  - mulier secuta: she followed on foot and took what she needed from her bag each evening.
]

// 46
#passage()[
  #sec[223] Sed cum duodecim diaetis ab urbe beati Jacobi distarent, pauperem infirmatum in itinere invenit, qui eum coepit orare ut sibi equum suum ad equitandum accommodaret, quatenus ad sanctum Jacobum pervenire valeret; alioquin moreretur in via, quia amplius ambulare non poterat. Consensit miles, descendit, imposuitque mendicum \[super equum suum, ejusque baculum sua in manu accepit, ferens etiam proprio collo et sarcinulam\] mulierculae quam susceperat. Sed cum ita miles pergeret, nimio solis fervore ac longi itineris lassitudine constrictus infirmari coepit. Quod ut sibi sensit, perpendens quia in multis saepe multum offenderit, #fol[54] incommoditatem suam, Apostoli amore usque ad ejus limina pedibus eundo, aequanimiter toleravit.
][
  / diaeta _-ae, f._: day’s journey
  / pauper _-eris, m._: poor man
  / equito _-are_: ride
  / alioquin: otherwise
  / consentio _-ire, -sensi_: agree
  / mendicus _-i, m._: beggar
  / fervor _-oris, m._: heat
  / lassitudo _-inis, f._: weariness
  / perpendo _-ere_: weigh, consider
  / offendo _-ere, -fendi_: offend, sin
  / incommoditas _-atis, f._: discomfort, illness
  / aequanimiter: calmly, patiently
  / tolero _-are_: bear
][
  - The words in brackets were missing in the base manuscript; Cuperus supplied them from the other one, as the sense required.
  - invenit: singular, the knight.
  - Quod ut sibi sensit: “when he felt this in himself”.
  - perpendens quia in multis saepe multum offenderit: “reflecting that he had often sinned much in many things”: he took the illness as a penance.
]

// 47
#passage()[
  Ubi, Apostolo deprecato, hospitio receptus, ex eadem molestia quam in via ceperat lectulo decubuit, et aliquot diebus, languore ingravescente, jacuit. Quod alii milites qui ejus socii fuerant videntes, ad eum accedentes monent ut sua peccata confiteatur, et ea quae Christianum decent petere quaerat, ut suum exitum maturius muniat.
][
  / molestia _-ae, f._: trouble, illness
  / lectulus _-i, m._: bed
  / decumbo _-ere, -cubui_: lie down; take to one’s bed
  / languor _-oris, m._: weakness, sickness
  / ingravesco _-ere_: grow worse
  / decet _-ere_: it befits
  / exitus _-us, m._: departure, death
  / mature: early, in time
  / munio _-ire_: fortify, protect
][
  - ea quae Christianum decent petere: to ask for the sacraments of the dying.
  - ut suum exitum maturius muniat: “so as to arm his departure in good time”.
]

// 48
#passage()[
  #sec[224] Hoc ille audiens faciem avertit, et respondere non potuit; sicque per triduum sine verbi prolatione jacuit. Unde socii vehementi moerore afflicti sunt, tum quia de ejus salute desperati erant, tum maxime quia suae salutem animae procurare non poterat. Quadam autem die, quando eum citius spiritum exhalare putabant, illis circumsedentibus et exitum illius praestolantibus, graviter suspirans locutus est: «Grates», inquit, «Deo et sancto Jacobo domino meo, quia liberatus sum.»
][
  / averto _-ere_: turn away
  / prolatio _-onis, f._: utterance
  / vehemens _-entis_: violent, strong
  / moeror _-oris, m._: grief (maeror)
  / affligo _-ere, -flixi, -flictum_: afflict
  / despero _-are_: despair
  / citius: quite soon
  / circumsedeo _-ere_: sit round
  / praestolor _-ari_: wait for
  / suspiro _-are_: sigh
  / grates _f. pl._: thanks
][
  - tum … tum maxime: “both because … and above all because …”.
  - salus: first “recovery”, then “salvation” of the soul.
]

// 49
#passage()[
  Quod qui aderant quaerentes, quid significaverit quod ita jacens tacuerit: «Ego», inquit, «ex quo sensi me languore gravari, tacitus mecum cogitare coepi quod vellem peccata mea confiteri, sacra unctione liniri, et Dominici corporis perceptione muniri. Sed dum hoc in silentio tractarem, subito venit ad me turba tetrorum spirituum, quae me in tantum oppressit ut neque verbo neque signo ex illa hora innuere potuerim quid ad meam salutem pertinuerit. Ea etiam quae dicebatis bene intelligebam; sed nulla ratione respondere poteram: nam daemones qui ad me confluxerant alii mihi linguam stringebant, alii oculos meos claudebant, nonnulli quoque caput et corpus meum ad libitum suum huc illucque, me nolente, vertebant.»
][
  / ex quo: from the time when
  / unctio _-onis, f._: anointing (the last rites)
  / lino _-ere_: smear, anoint
  / perceptio _-onis, f._: receiving
  / tracto _-are_: handle; think over
  / teter _-tra, -trum_: foul, hideous
  / in tantum … ut: so much that
  / pertineo _-ere_: belong, concern
  / daemon _-onis, m._: demon
  / confluo _-ere, -fluxi_: flow together, flock
  / stringo _-ere_: bind; here: hold fast
  / libitum _-i, n._: pleasure; ad libitum: at will
  / huc illuc: this way and that
][
  - Quod qui aderant quaerentes: “when those present asked what it meant that he had lain silent so”; the sentence has no main verb for them.
  - Dominici corporis perceptione: “by receiving the Lord’s body”, communion.
]

// 50
#passage()[
  #sec[225] «Sed modo, paulo antequam loqui coepissem, intravit huc sanctus Jacobus, ferens sinistra manu mulierculae sacculum quem in via tuleram; baculum vero mendici, quem portavi dum idem equitaret equum meum ipsa die qua me infirmitas cepit, in manu dextera tenebat. Baculum habebat pro lancea, sacculum pro armis°. Et confestim, quasi furoris indignatione, veniens ad me, elevato baculo nisus est percutere daemones qui me tenuerant. Qui mox fugerunt territi; quos ille insecutus per angelum hunc exire coegit. Et ecce, Dei et beati Jacobi gratia liberatus ab illis qui me vexabant premendo, nunc loqui valeo. At citius mittite, et presbyterum accite, qui mihi sanctae communionis viaticum tribuat: diutius enim in hac vita non habeo licentiam manendi.»
][
  / modo: just now
  / sinister _-tra, -trum_: left
  / lancea _-ae, f._: lance
  / arma _-orum, n._: arms; here: shield and armour
  / confestim: at once
  / furor _-oris, m._: rage
  / indignatio _-onis, f._: indignation
  / nitor _-i, nisus_: strive, try
  / vexo _-are_: torment
  / premo _-ere_: press
  / accio _-ire_: summon
  / viaticum _-i, n._: provision for a journey; the last communion
  / tribuo _-ere_: give
][
  - #pr[annis].
  - The staff and bag he had carried for the poor became James’s lance and armour: the good deed fights for him.
  - per angelum hunc: printed so. Perhaps for per angulum hunc, “through this corner (of the room)” (my guess).
]

// 51
#passage()[
  #sec[226] Qui cum misissent, dum ille moram veniendi faceret, unum de suis sociis publice admonuit, dicens: «Amice», inquit, «noli amodo Girino Calvo, domino tuo, cui hactenus adhaesisti, militare: veraciter enim damnatus est, et in proximo periturus mala morte.» De quo haec contigisse rei veritas declaravit. Postquam enim peregrinus ille bono fine quievit et sepulturae traditus est, reversis sociis et narrantibus quae gesta sunt, praedictus Girinus, cognomento Calvus, qui dives homo fuerat, eorum relationem pro somnio duxit, nec se a pravitate sua quidquam emendavit. Unde non post multum temporis spatium contigit, dum militem quemdam armis invadendo interficeret, ut et ipse quoque lancea ejusdem militis transfixus interiret.
][
  / moram facere: delay
  / amodo: from now on
  / Girinus Calvus: Girinus the Bald
  / hactenus: until now
  / adhaereo _-ere, -haesi + dat._: cling to, serve
  / milito _-are + dat._: serve as a soldier
  / in proximo: soon
  / pereo _-ire, -ii, -iturus_: perish
  / cognomentum _-i, n._: surname, nickname
  / relatio _-onis, f._: report
  / pro somnio ducere: take for a dream
  / pravitas _-atis, f._: wickedness
  / emendo _-are_: correct, amend
  / transfigo _-ere, -fixi, -fixum_: pierce through
  / intereo _-ire, -ii_: die
][
  - dum ille moram veniendi faceret: “while he (the priest) was slow in coming”.
  - De quo haec contigisse …: “and the truth of the matter showed that this happened to him”.
  - The margin at this paragraph has acpiemor itur, that is, ac pie moritur, “and he dies piously”.
  - The other manuscript says in its title that Anselm, archbishop of Canterbury, wrote this miracle; Vincent of Beauvais calls its writer Hubertus Sibuntinus, which Cuperus corrects to Bisuntinus, the Hubert of Besançon of chapter II.
]

// 52
#passage(head: [Chapter V \ Giraldus, deceived by the devil · §§ 227–237])[
  #sec[227] Prope civitatem Lugdunensem est vicus in quo juvenis morabatur, nomine Giraldus, qui, arte pelletaria instructus, justo labore suarum manuum vivebat, et matrem suam, patre defuncto, suis laboribus sustentabat. Hic sanctum Jacobum vehementer diligebat, ad cujus limina singulis annis venire suamque oblationem solebat offerre. Uxorem ipse non habebat, sed solus cum matre sua vetula vitam castam ducebat. Sed cum diuscule se contineret, tandem vice quadam carnis voluptate superatus cum juvencula fornicatus est.
][
  / Lugdunensis _-e_: of Lyon
  / pelletarius _-a, -um_: of a furrier; ars pelletaria: the furrier’s trade
  / instruo _-ere, -struxi, -structum_: train
  / sustento _-are_: support
  / diligo _-ere_: love
  / singulis annis: every year
  / oblatio _-onis, f._: offering
  / vetulus _-a, -um_: old
  / castus _-a, -um_: chaste
  / diuscule: for some while
  / contineo _-ere_: hold back; se continere: live continently
  / vice quadam: once
  / voluptas _-atis, f._: pleasure, lust
  / juvencula _-ae, f._: young woman
  / fornicor _-ari_: commit fornication
][
  - This story was widely told. Cuperus gives Guibert of Nogent’s version in his introduction, and notes another in Hugh of St Victor; both are summed up in the transcription.
  - cum diuscule se contineret: “although he had lived continently for some while”.
]

// 53
#passage()[
  Mane autem facto, quia peregrinationi se disposuerat, cum duobus vicinis suis, ducens secum asinum quemdam, ad sanctum Jacobum in Galitia ire coepit. Qui cum in via essent, invenerunt mendicum quemdam ad sanctum Jacobum proficiscentem. Hunc secum, et gratia societatis et potius amore sancti Jacobi, tulerunt, largientes ei necessaria victus.
][
  / se disponere _+ dat._: prepare oneself for
  / societas _-atis, f._: company
  / largior _-iri_: give generously
  / victus _-us, m._: food, livelihood
][
  - The beggar, like the bag in chapter IV, comes back in the story: he stays with Giraldus to the end.
]

// 54
#passage()[
  #sec[228] Pergentes igitur plures cum laetitia dies pariter fecerunt. Quorum pacificae ac charitativae societati invidens diabolus, in humana forma satis honesta, ad juvenem qui domi fornicatus fuerat clam accessit, eique dixit: «Nosti quis sum ego?» At ille dixit: «Nequaquam.» Et daemon: «Ego sum», inquit, «Jacobus apostolus, quem singulis annis jam ex multo tempore visitare consuevisti, tuisque praemiis honorare. Scias quia multum gaudebam de te, quoniam quidem magnum bonum sperabam de te futurum; sed nuper, antequam domum tuam exires, fornicatus es cum muliere, nec inde usque nunc poenituisti, nec confiteri voluisti, sicque peregre profectus es, quasi peregrinatio tua Deo et mihi sit acceptabilis. Non ita fieri oportet: nam quicumque propter amorem meum vult peregrinari, prius necesse est ut peccata sua per humilem confessionem aperiat, et postea peregrinando eadem commissa puniat. Qui aliter fecerit, peregrinatio ejus grata Deo non erit.»
][
  / pariter: together
  / pacificus _-a, -um_: peaceful
  / charitativus _-a, -um_: loving
  / invideo _-ere + dat._: envy
  / clam: secretly
  / consuesco _-ere, -suevi_: be used to
  / praemium _-ii, n._: reward; here: gift
  / nuper: lately
  / poeniteo _-ere, -ui_: repent
  / peregre: abroad, on pilgrimage
  / acceptabilis _-e_: acceptable
  / peregrinor _-ari_: go on pilgrimage
  / confessio _-onis, f._: confession
  / commissa _-orum, n._: sins committed
  / punio _-ire_: punish
][
  - The devil’s first speech is sound teaching: a pilgrimage without confession pleases no one. The deceit comes in the next one.
]

// 55
#passage()[
  #sec[229] Hoc dicto ab oculis ejus evanuit. His auditis, homo contristari coepit, proponens in animo suo se domum velle redire, suoque presbytero confiteri, et sic coepto itinere regredi. Hoc itaque dum apud se tractaret, in eadem forma qua prius apparuerat venit daemon, dicens ei: «Quid est quod cogitas in corde tuo, te domum #fol[55] velle redire? Putasne tantum scelus tuis jejuniis sive lacrymis posse redimi? Multum desipis. Sed crede meis consiliis et salvus eris; alioquin salvari non poteris. Quamvis enim peccaveris, ego te tamen amo, et propterea veni ad° te, quod tale consilium tibi tribuam ut salvari possis, si mihi credere volueris.»
][
  / contristor _-ari_: grow sad
  / regredior _-i_: go back; here: return to
  / scelus _-eris, n._: crime
  / jejunium _-ii, n._: fast
  / redimo _-ere_: buy back, atone for
  / desipio _-ere_: be foolish
  / salvus _-a, -um_: saved
  / salvo _-are_: save
][
  - #pr[at te].
  - sic coepto itinere regredi: “and so to take up again the journey he had begun”.
  - propterea … quod …: “for this reason, that …”.
]

// 56
#passage()[
  Cui peregrinus: «Ita», inquit, «cogitabam sicut dicis; sed postquam mihi ad salutem non prodesse hoc asseris, dic quid tibi placet unde salvari possim, et libens exsequar.» At ille: «Si», inquit, «plene a delicto emundari desideras, virilia quibus peccasti citius amputa.» Quo ille consilio territus dixit: «Si mihi quod consulis fecero, vivere non potero, eroque mei ipsius homicida, quod saepe audivi coram Deo esse damnabile.»
][
  / postquam: here: since
  / assero _-ere_: assert
  / libens _-entis_: willing(ly)
  / exsequor _-i_: carry out
  / emundo _-are_: cleanse
  / virilia _-ium, n._: male parts
  / amputo _-are_: cut off
  / consulo _-ere_: advise
  / homicida _-ae, m._: murderer
  / damnabilis _-e_: damnable
][
  - mei ipsius homicida: “the murderer of my own self”.
]

// 57
#passage()[
  #sec[230] Tunc daemon irridens: «O», inquit, «insipiens, quam parum intelligis ea quae tibi ad salutem possunt prodesse! Si taliter mortuus fueris, ad me sine dubio transibis, quia, puniendo delictum tuum, martyr eris. O si esses tam prudens ut temetipsum occidere non dubitares! Ego certe cum multitudine sociorum meorum statim ad te venirem, ac mecum mansuram animam tuam laetus susciperem. Ego», ait, «sum Jacobus apostolus, qui tibi consulo. Fac ut locutus sum, si ad meum vis venire consortium, et tui delicti invenire remedium.» Quibus dictis, peregrinus, ut homo simplex, animatus ad facinus, nocte, sociis suis dormientibus, cultellum extraxit, et quidquid virile fuerat in partibus illis amputavit. Dein, versa manu, ferrum erexit, ejusque acumini se injiciens sibi ventrem transfodit.
][
  / irrideo _-ere_: mock
  / insipiens _-entis_: foolish
  / taliter: in this way
  / martyr _-yris, m._: martyr
  / temetipsum: yourself
  / dubito _-are_: hesitate
  / consortium _-ii, n._: fellowship
  / simplex _-icis_: simple, guileless
  / animo _-are_: encourage
  / cultellus _-i, m._: small knife
  / extraho _-ere, -traxi_: draw out
  / ferrum _-i, n._: iron; blade
  / acumen _-inis, n._: point
  / injicio _-ere_: throw (oneself) upon
  / venter _-tris, m._: belly
  / transfodio _-ere, -fodi_: pierce through
][
  - The devil’s words are double: “with a crowd of my companions I would come to you at once” is true of the demons, as § 232 shows.
  - versa manu ferrum erexit: he turned the knife point upwards and fell on it.
]

// 58
#passage()[
  #sec[231] Cum autem sanguis ubertim efflueret, ac ille tumultuando palpitaret, expergefacti socii vocaverunt eum, sciscitantes quid haberet. Qui cum illis responsum non daret, sed anxius extremum spiritum traheret, consternati concite surgunt, luminaria accendunt, sociumque semivivum nec jam eis respondere valentem reperiunt. Ex quo stupefacti sunt, simul et timore percussi ne mors illius sibi imponeretur, si mane eodem loco invenirentur; fugam ineunt, ipsum vero volutatum in suo sanguine, asinum et egenum quem alere solebant, derelinquunt.
][
  / ubertim: abundantly
  / effluo _-ere_: flow out
  / tumultuor _-ari_: be in turmoil; here: thrash about
  / palpito _-are_: throb, writhe
  / expergefacio _-ere, -feci, -factum_: wake up
  / anxius _-a, -um_: in anguish
  / consterno _-are_: dismay
  / concite: hastily
  / luminare _-is, n._: lamp
  / accendo _-ere_: light
  / semivivus _-a, -um_: half alive
  / stupefacio _-ere, -feci, -factum_: astonish
  / impono _-ere_: lay on, blame on
  / fugam inire: take to flight
  / voluto _-are_: roll
  / alo _-ere_: feed
  / derelinquo _-ere_: abandon
][
  - Cuperus notes that in Guibert’s account the companions held the funeral, which cannot be squared with their flight here.
]

// 59
#passage()[
  Mane autem facto, cum in domo familia surrexisset, occisumque reperisset, non habens certitudinem cui ejus necem imponeret, advocat vicinos, et defunctum ad ecclesiam sepeliendum ferunt; ante cujus fores, dum paratur sepulchrum, propter sanguinis fluorem illum deponunt. Nec interveniente multa mora, ille qui mortuus fuerat \[ad vitam\] rediit, et in stratu funereo resedit. Quod qui aderant intuentes perterriti fugerunt et exclamant.
][
  / familia _-ae, f._: household (of the inn)
  / certitudo _-inis, f._: certainty
  / nex _necis, f._: (violent) death
  / sepulchrum _-i, n._: grave
  / fluor _-oris, m._: flowing
  / intervenio _-ire_: come between
  / stratus _-us, m._: bed; stratus funereus: bier
  / resideo _-ere, -sedi_: sit up
][
  - propter sanguinis fluorem: because of the blood they did not carry him into the church, but laid him before its doors.
  - \[ad vitam\]: added in brackets by the editor.
  - fugerunt et exclamant: a perfect and a present side by side; the writer often mixes tenses.
]

// 60
#passage()[
  #sec[232] Quorum clamore populi concitati accurrunt, quid acciderit inquirunt, mortuum vitae restitutum audiunt. Qui cum propius accessissent et eum alloqui coepissent, quaecumque circa se acta fuerant libera voce coram omnibus enarravit. «Ego», inquit, «quem a morte resuscitatum videtis, ab infantia sanctum dilexi Jacobum, eique in quantum potui servire consuevi. Modo autem, dum ad eum pergere decrevissem, et usque in hanc villam venissem, adveniens diabolus fefellit me, dicens se esse sanctum Jacobum»; totumque ordinem, ut supra dictum est, palam edocuit, atque subintulit: «Postquam mihimet vitam ademi, et anima mea coarctaretur egredi de corpore, venit ad me idem malignus spiritus qui me deceperat, ducens secum magnam daemonum turbam. Qui confestim absque misericordia me rapuerunt, atque plorantem ac miserabiles voces emittentem ad tormenta tulerunt.»
][
  / concito _-are_: rouse
  / accurro _-ere_: run up
  / propius: nearer
  / infantia _-ae, f._: childhood
  / in quantum: as far as
  / fallo _-ere, fefelli_: deceive
  / ordo _-inis, m._: order; totus ordo: the whole course of events
  / palam: openly
  / edoceo _-ere, -docui_: tell fully
  / subinfero _-ferre, -intuli_: add
  / mihimet: (to) myself
  / adimo _-ere, -emi_: take away
  / coarcto _-are_: press, force
  / malignus _-a, -um_: wicked
  / absque _+ abl._: without
  / ploro _-are_: weep
][
  - The speech is interrupted by the narrator: totumque ordinem … edocuit, “and he told the whole story openly, as above”.
  - anima mea coarctaretur egredi: “my soul was being forced to leave the body”.
]

// 61
#passage()[
  #sec[233] «Euntes ergo versus Romam tendimus. Verum cum ad silvam, quae inter urbem et villam quae vocatur Labicanum sita est, venissemus, sanctus Jacobus, insecutus nos, post tergum nostrum advolavit, comprehensisque daemonibus ait: “Unde venitis, et quo tenditis?” Aiunt illi: “O Jacobe, certe nihil ad te pertinet: nam in tantum nobis credidit ut semetipsum interficeret. Nos persuasimus, nos fefellimus, nos eum habere debemus.” Quibus ille: “De hoc quod quaero”, ait, “nihil respondetis; sed Christianum vos decepisse jactando gaudetis, unde malas habeatis gratias: meus enim peregrinus est, quem vos habere jactatis. Utique non hunc impune feretis.” Videbatur autem mihi beatus Jacobus juvenis, et venusti aspectus, macilentus, medii coloris, qui vulgo brunus dicitur.»
][
  / versus _+ acc._: towards
  / tendo _-ere_: make one’s way
  / silva _-ae, f._: wood
  / Labicanum _-i, n._: Labicum, south-east of Rome
  / advolo _-are_: fly to
  / comprehendo _-ere, -hendi, -hensum_: seize
  / persuadeo _-ere, -suasi_: persuade
  / jacto _-are_: boast
  / malas gratias habere: get no thanks, be cursed
  / utique: certainly
  / impune: unpunished
  / venustus _-a, -um_: handsome
  / aspectus _-us, m._: appearance
  / macilentus _-a, -um_: lean
  / brunus _-a, -um_: brown (a vernacular word)
][
  - Labicanum: Cuperus notes that geographers dispute where the place lay, and refers to Leandro Alberti and Cluverius.
  - in tantum nobis credidit ut …: “he believed us so far as to kill himself”.
  - medii coloris, qui vulgo brunus dicitur: “of a middling colour, which is commonly called brown”.
]

// 62
#passage()[
  #sec[234] «Illo igitur cogente, Romam divertimus, ubi prope ecclesiam beati Petri apostoli erat locus viridis et spatiosus in planitie aeris, in quo turba Sanctorum innumera ad consilium venerat. Cui praesidebat domina venerabilis Dei genitrix et perpetua virgo Maria, multis et praeclaris proceribus dextra laevaque ejus considentibus. Quam ego cum magno cordis mei affectu considerare coepi: numquam enim in vita mea tam pulchram creaturam uspiam vidi; non enim magnae, sed mediocris erat staturae, pulcherrima facie, delectabilis aspectu.»
][
  / diverto _-ere_: turn aside
  / viridis _-e_: green
  / spatiosus _-a, -um_: spacious
  / planities _-ei, f._: plain, level
  / aer _aeris, m._: air
  / innumerus _-a, -um_: countless
  / consilium _-ii, n._: council
  / praesideo _-ere + dat._: preside over
  / genitrix _-icis, f._: mother
  / proceres _-um, m._: nobles, great ones
  / laeva _-ae, f._: left hand; dextra laevaque: on right and left
  / consideo _-ere_: sit together
  / considero _-are_: gaze at
  / uspiam: anywhere
  / mediocris _-e_: middling
  / statura _-ae, f._: height
  / delectabilis _-e_: delightful
][
  - in planitie aeris: “on a level place in the air”, above the ground near St Peter’s.
  - creatura: Mary is a creature, however exalted.
]

// 63
#passage()[
  «Ante eam beatus Apostolus, meus advocatus piissimus, coram omnibus protinus constitit, et de satanae fallacia, qualiter me devicerat, clamorem fecit. Quae mox ad daemones conversa: “O”, inquit, “miseri, quid quaerebatis in peregrino Domini et Filii mei, et Jacobi fidelis sui? Satis vobis posset sufficere poena vestra, nec esset opus ut eam augeretis malitia vestra.”»
][
  / consisto _-ere, -stiti_: take one’s stand
  / satanas _-ae, m._: Satan
  / fallacia _-ae, f._: deceit
  / clamorem facere: make a complaint, accuse
  / sufficio _-ere_: suffice
  / augeo _-ere_: increase
  / malitia _-ae, f._: wickedness
][
  - quid quaerebatis in peregrino …?: “what were you after with the pilgrim …?”
  - Satis vobis posset sufficere poena vestra: “your own punishment could be enough for you”: they need not add to it by new malice.
]

// 64
#passage()[
  #sec[235] «Postquam locuta est Domina beatissima, clementer super me sua lumina flexit. Daemonibus autem magno timore constrictis, omnibus qui concilio praeerant dicentibus eos contra Apostolum me fallendo injuste fecisse, imperavit Domina me ad corpus reduci. Sanctus igitur Jacobus me suscipiens confestim me in hunc locum restituit. Taliter mortuus et resuscitatus sum.» Quod incolae ipsius loci audientes vehementer laetati sunt, et eumdem protinus in domum suam tulerunt, ac per triduum secum tenuerunt, divulgantes ac demonstrantes illum in quo Deus per beatum Jacobum tam insolitam rem operatus est atque mirabilem. Nam plagae illius sine mora sanatae sunt, solis cicatricibus loco vulnerum manentibus. Loco vero genitalium crevit sibi caro quasi verruca, per quam emittebatur urina.
][
  / lumina _-um, n._: lights; eyes
  / flecto _-ere, flexi_: bend, turn
  / concilium _-ii, n._: council
  / praesum _-esse + dat._: be at the head of
  / reduco _-ere_: lead back
  / incola _-ae, m._: inhabitant
  / laetor _-ari_: rejoice
  / divulgo _-are_: make known
  / insolitus _-a, -um_: unusual
  / plaga _-ae, f._: wound
  / cicatrix _-icis, f._: scar
  / vulnus _-eris, n._: wound
  / genitalia _-ium, n._: private parts
  / verruca _-ae, f._: wart
][
  - The council of saints judges that the demons acted unjustly “against the Apostle” in deceiving his pilgrim; then Mary orders the soul back.
]

// 65
#passage()[
  #sec[236] Expletis diebus quibus habitatores loci illum secum prae gaudio tenuerant, paravit asinum suum, et cum socio paupere, quem sibi in via junxerat, iter suum aggressus est. Sed cum appropinquasset ad beati Jacobi limina, ecce socii qui eum reliquerant, regredientes, obviaverunt illi. Qui cum adhuc procul esset, et duos illos asinum minantes intuiti fuissent, locuti sunt ad invicem: «Similes», aiunt, «homines illi sunt sociis nostris quos reliquimus, alterum mortuum, alterum vivum. Nec quod minant animal differt ab illo, in quantum videtur, #fol[56] quod cum illis derelictum est.» Postquam autem appropinquaverunt, et mutuis agnitionibus se cognoscere coeperunt, agnoscentes quod factum fuerat, vehementer exultaverunt; et domum venientes rem per ordinem asseruerunt.
][
  / habitator _-oris, m._: inhabitant
  / appropinquo _-are_: come near
  / obvio _-are + dat._: meet
  / mino _-are_: drive (animals)
  / ad invicem: to one another
  / differo _-ferre_: differ
  / agnitio _-onis, f._: recognition
  / agnosco _-ere_: recognize
  / assero _-ere, -serui_: declare
][
  - Qui cum adhuc procul esset: the singular refers to Giraldus, the plural that follows to his companions.
  - in quantum videtur: “as far as one can see”.
]

// 66
#passage()[
  #sec[237] Sed is qui resuscitatus fuerat, postquam a sancto Jacobo rediit, hoc quod socii prius enarraverunt re ipsa confirmavit: nam rem, sicuti gesta est, passim divulgavit, cicatrices ostendit, et etiam quod in secretiori loco fuerat, multis hoc videre cupientibus, demonstravit. Hunc hominem et omnia opera ejus et signa mortis ejus reverendissimus Hugo, Cluniacensis abbas, cum multis aliis vidit, et pro admiratione hoc, ut relatum est, saepius solitum se vidisse asseruit; et nos Apostoli amore, ne a memoria deleretur, litteris commendavimus, praecipientes omnibus ut per omnes ecclesias festum tanti miraculi ceterorumque miraculorum sancti Jacobi V die Nonarum Octobris dignis celebrarent obsequiis.
][
  / re ipsa: by the fact itself
  / passim: everywhere
  / secretus _-a, -um_: hidden; secretior locus: the private parts
  / Hugo Cluniacensis abbas: Hugh, abbot of Cluny (1049–1109)
  / admiratio _-onis, f._: wonder
  / Nonae _-arum, f._: the Nones; V die Nonarum Octobris: 3 October
  / obsequium _-ii, n._: service, rite
][
  - pro admiratione hoc … saepius solitum se vidisse asseruit: the phrase is confused; the sense seems to be that Hugh, in wonder, often said that he had seen it.
  - Cuperus: Hugh’s own stories in the _Bibliotheca Cluniacensis_ include a cleric who killed himself, quite unlike this one; but a manuscript Life in the Jesuit college of Clermont (Paris) says that Hugh told this story to St Anselm of Canterbury.
  - The other manuscript names St Anselm as author. The closing order to keep a feast of the miracles on 3 October would rather suit Calixtus, but Cuperus thinks it may be an interpolator’s addition; Vincent leaves it out.
]

// 67
#passage(head: [Chapter VI \ The doors open by themselves · §§ 238–240])[
  #sec[238] Nuper comes de sancto Aegidio, nomine Pontius, cum fratre suo causa orandi ad sanctum Jacobum venit. Qui cum ecclesiam ingressi fuissent, et oratorium in quo corpus Apostoli jacet ingredi pro suo libitu non potuissent, rogaverunt aedilem ut eisdem oratorium aperiret, quatenus illi ante corpus apostolicum vigilias facere potuissent. Cum autem suas preces effectu carere viderent (nam mos ille fuerat ut post solis occubitum januae praefati oratorii, donec illucesceret mane, clausae manerent), ad sua hospitia tristes accedunt. Quo dum pervenissent, peregrinos suae societatis omnes adesse jubent. Quibus assistentibus, dixit comes se sanctum Jacobum velle adire, illis secum pari animo comitantibus, si forte illi per semetipsum dignaretur aperire.
][
  / nuper: lately
  / comes de sancto Aegidio: count of Saint-Gilles
  / oratorium _-ii, n._: chapel
  / pro suo libitu: as they wished
  / aedilis _-is, m._: here: warden of the church (see notes)
  / apostolicus _-a, -um_: of the Apostle
  / effectus _-us, m._: result, success
  / occubitus _-us, m._: setting
  / illucesco _-ere_: grow light
  / assisto _-ere_: stand by
  / par _paris_: equal; pari animo: of one mind
  / comitor _-ari_: accompany
][
  - si forte illi per semetipsum dignaretur aperire: “in case (James) might deign to open to him (the count) himself”.
  - aedilem: Cuperus explains that the aedile of the old Romans looked after buildings; in medieval writers he is the warden of a church, and aedilitas is an office in some chapters of canons (from Du Cange).
]

// 68
#passage()[
  #sec[239] Cumque illi concorditer libenterque verbum ejus susciperent, paraverunt sibi luminaria quae manibus in eodem oratorio tenerent. Vespere itaque facto, accensis luminaribus ecclesiam ingressi sunt, viri numero ferme ducenti. Qui venientes ante beati Apostoli oratorium elevata voce precati sunt: «Beatissime», inquiunt, «Jacobe, apostole Dei, si tibi placet quod nos venimus ad te, aperi nobis oratorium tuum, ut nostras faciamus vigilias coram te.» Mira res! Necdum verba finierant, et ecce ejusdem oratorii januae tanto strepitu insonuerunt ut omnes qui aderant in minutas partes eas confractas putarent fuisse.
][
  / concorditer: with one accord
  / luminare _-is, n._: light, candle
  / vesper _-eri, m._: evening
  / ferme: about, nearly
  / precor _-ari_: pray
  / necdum: not yet
  / insono _-are, -sonui_: resound
  / minutus _-a, -um_: small
][
  - si tibi placet quod nos venimus ad te: “if it pleases you that we have come to you”.
]

// 69
#passage()[
  #sec[240] Verumtamen, inspectis illis, repagula serae atque catenae quibus obserabantur rupta atque disjuncta sunt. Sicque januae, sine manibus hominum invisibili virtute patefactae, peregrinis° ingressum praebuerunt. Qui vehementer laetificati introierunt; tantoque magis ex eodem miraculo exultaverunt, quanto evidentius beatum Apostolum, invictissimi imperatoris militem, verissime vivere probaverunt, quem tam celeriter suae petitioni adfuisse viderunt. Qua in re perpendi potest quam sit exaudibilis piae petitioni, qui servorum suorum tam benignus adfuit supplicatui. Tua° ergo clementia, benignissime apostole Dei Jacobe, nobis subveniat, quatenus sic satanae fallacias in praesentis vitae curriculo caveamus, sicque bonis studiis patriae caelestis inhaereamus, ut ad eam per Christum Dominum nostrum, te opitulante, pervenire valeamus.
][
  / inspicio _-ere, -spexi, -spectum_: look at
  / repagulum _-i, n._: bar, bolt
  / sera _-ae, f._: bar (of a door)
  / obsero _-are_: bolt
  / disjungo _-ere, -junxi, -junctum_: part, sever
  / patefacio _-ere, -feci, -factum_: open
  / ingressus _-us, m._: entry
  / laetifico _-are_: gladden
  / evidenter: clearly
  / invictus _-a, -um_: unconquered
  / imperator _-oris, m._: emperor; here: Christ
  / exaudibilis _-e_: ready to hear
  / supplicatus _-us, m._: prayer
  / curriculum _-i, n._: course
  / caveo _-ere_: beware of
  / inhaereo _-ere + dat._: cling to
  / opitulor _-ari_: help
][
  - #pr[peregrinus] and #pr[Tum].
  - inspectis illis: “when they (the doors) were looked at”, the bolts and chains were found broken.
  - quam sit exaudibilis piae petitioni: “how ready he is to hear a pious prayer”.
]

// 70
#passage(new-paragraph: true, head: [Stephen the Greek bishop: James as a knight · §§ 241–243])[
  #sec[241] Notum est omnibus tam clericis quam laicis Compostellae commorantibus quemdam virum, nomine Stephanum, divinis virtutibus praeditum, dimisso episcopio atque pontificali officio, beati Jacobi amore a Graeciae partibus limina ejusdem Apostoli petiisse. Qui hujus mundi illecebris abrenuntiavit, ut sic divinis praeceptis adhaerere posset. Ad propria ergo redire recusans, ad custodes aedis in qua pretiosissimum #fol[57] talentum, beati videlicet Jacobi corpus, et decus Hispaniae reconditum est, accessit, seseque ad eorum pedes provolvens petiit ut, pretiosissimi Apostoli amore, pro cujus dilectione hujus seculi delicias et terrenas voluptates postposuerat, intus in ecclesia secretum sibi locum concederent, ubi assidue orationi sibi vacare liceret.
][
  / praeditus _-a, -um + abl._: endowed with
  / episcopium _-ii, n._: bishopric
  / pontificalis _-e_: of a bishop
  / illecebrae _-arum, f._: allurements
  / abrenuntio _-are + dat._: renounce
  / recuso _-are_: refuse
  / aedes _-is, f._: temple, church
  / talentum _-i, n._: talent (a sum of money); treasure
  / recondo _-ere, -didi, -ditum_: store away
  / provolvo _-ere_: roll forward; se provolvere: throw oneself down
  / dilectio _-onis, f._: love
  / deliciae _-arum, f._: delights
  / terrenus _-a, -um_: earthly
  / concedo _-ere_: grant
  / assidue: constantly
  / vaco _-are + dat._: be free for, give oneself to
][
  - pretiosissimum talentum … et decus Hispaniae: the body of James, “the most precious treasure and the glory of Spain”.
]

// 71
#passage()[
  Illum vero, licet vilem habitum portantem, nec quasi episcopum sed ut pauperem peregrinum sese habentem, despectui non habentes, immo justae petitioni ejus consentientes, ad modum cellulae quoddam tugurium ex junceis tegminibus constructum intus in beati Apostoli basilica, unde recta fronte altare inspicere posset, paraverunt; in quo, die noctuque jejuniis, vigiliis, precibus invigilans, caelibem et beatissimam duxit vitam.
][
  / vilis _-e_: cheap, poor
  / despectus _-us, m._: contempt; despectui habere: despise
  / ad modum _+ gen._: in the manner of
  / cellula _-ae, f._: little cell
  / tugurium _-ii, n._: hut
  / junceus _-a, -um_: of rushes
  / tegmen _-inis, n._: covering
  / recta fronte: straight ahead, directly
  / invigilo _-are + dat._: be watchful in, devote oneself to
  / caelebs _-ibis_: unmarried, celibate
][
  - sese habentem: “conducting himself”.
]

// 72
#passage()[
  #sec[242] Quadam vero die, cum solitae orationi de more vacaret, turba rusticorum, ad speciale festum pretiosissimi Jacobi concurrens, seque juxta illius sanctissimi viri cellulam in praesentia altaris sistens, Dei Apostolum his verbis rogare coepit: «Beate Jacobe, bone miles, ab instantibus malis et futuris nos subleves.» Quod verbum ille sanctissimus vir Dei indigne ferens, quod rustici scilicet illum militem vocarent, increpans eos dixit: «Stultissimi rustici, gens fatua, beatum Jacobum non militem sed piscatorem vos vocare convenit»; commemorans illud, quod ad vocem Dominicam, relicto piscatorio officio, Dominum secutus est, et illud, quod postea hominum piscator effectus est.
][
  / de more: as usual
  / specialis _-e_: special
  / insto _-are_: be at hand, threaten
  / sublevo _-are_: lift up, relieve
  / indigne ferre: take badly, resent
  / increpo _-are_: rebuke
  / fatuus _-a, -um_: foolish
  / piscator _-oris, m._: fisherman
  / convenit: it is fitting
  / commemoro _-are_: recall
  / piscatorius _-a, -um_: of a fisherman
][
  - Stephen recalls the call of James and John from their nets (Matthew 4:21–22) and the promise “I will make you fishers of men” (Matthew 4:19).
]

// 73
#passage()[
  In sequenti vero nocte diei illius qua sanctissimus ille vir de beato Jacobo commemoraverat, idem beatus Jacobus, candidissimis vestibus ornatus, nec non militaria arma solis radios excedentia indutus, quasi miles effectus, duas claves in sua manu tenens, apparuit. Quem tertio vocans sic locutus est: «Stephane, serve Dei, quia me non militem sed piscatorem vocari jussisti, ideo taliter tibi appareo, ut me Deo militare ejusque athletam esse, meque in pugna contra Sarracenos Christianos anteire, et pro eis victorem existere, amplius non dubites.»
][
  / candidus _-a, -um_: white, shining
  / militaris _-e_: military
  / radius _-ii, m._: ray
  / excedo _-ere_: surpass
  / clavis _-is, f._: key
  / tertio: three times
  / athleta _-ae, m._: champion
  / anteeo _-ire_: go before
][
  - nec non: “and also”.
  - militaria arma … indutus: the passive participle with an accusative, “clothed in armour”.
]

// 74
#passage()[
  #sec[243] «Impetravi autem a Domino ut universis me diligentibus ac recto corde invocantibus protector sim° et adjutor in cunctis periculis; et ut firmius hoc credas, cum his clavibus, quas manu teneo, portis Colimbriae urbis apertis, quae septem annis a Fernando, rege Christianorum, obsidione premitur, crastina die hora tertia, intromissis Christianis, eorum reddam potestati.» Hoc dicto, ab ejus oculis evanuit. Sequenti vero die, matutinis expletis, saniorem partem tam clericorum quam laicorum advocans, quae oculis viderat auribusque audierat ex ordine eis enarravit.
][
  / protector _-oris, m._: protector
  / adjutor _-oris, m._: helper
  / Colimbria _-ae, f._: Coimbra
  / Fernandus _-i, m._: Ferdinand I, king of León and Castile
  / obsidio _-onis, f._: siege
  / crastinus _-a, -um_: of tomorrow
  / intromitto _-ere, -misi, -missum_: let in
  / matutinae _-arum, f._: matins, the night office
  / sanus _-a, -um_: sound; sanior pars: the more sensible part
][
  - #pr[sum].
  - My note: Ferdinand I took Coimbra in 1064. Cuperus notes that none of the authors he cited earlier for this miracle mentions so long a siege as seven years. (The note mark for this note is missing in the printing.)
  - eorum reddam potestati: “I will give (it) into their power”: the object, the city, is named only in the ablative absolute before it.
]

// 75
#passage()[
  Quod postea multis argumentis verum esse probatum est: diem etenim et horam scripserunt, quibus, post captam civitatem, nuntii a rege missi veritatis testimonium perhibuerunt, asserentes in illa die et hora urbem praedictam captam esse. Cognita ergo veritate, praefatus Stephanus, Dei servus, beatum Jacobum omnibus in militia se invocantibus praevalere asseruit, et pro veritate certantibus illum invocandum esse praedicavit. Ipse vero, ut ejus patrocinium consequi mereretur, poenitentiam sibi augmentavit, et efficacius orationibus invigilans, ibidem totum vitae suae tempus in Dei servitio consummavit; ac tandem in beati Jacobi apostoli basilica sepulturam honorifice suscepit.
][
  / argumentum _-i, n._: proof
  / etenim: for indeed
  / nuntius _-ii, m._: messenger
  / militia _-ae, f._: warfare
  / praevaleo _-ere_: be very powerful
  / certo _-are_: fight
  / patrocinium _-ii, n._: protection
  / augmento _-are_: increase
  / efficaciter: effectively, earnestly
  / servitium _-ii, n._: service
][
  - diem … et horam scripserunt, quibus …: “they wrote down the day and hour, (and) to these the messengers … bore witness”.
  - My note: the story is an early witness to James as a knight who fights for the Christians against the Saracens, the later _Matamoros_.
]

// 76
#passage(new-paragraph: true, head: [Guillelmus and the executioner · §§ 244–245])[
  #sec[244] Multorum itaque temporum labente curriculo, cum jam nostris temporibus multis miraculorum signis beatissimus Jacobus per totum orbem longe lateque refulsisset, accidit ut bellum maximum inter comitem fontis Calcariae et alium militem suum, nomine Guillelmum, oriretur. Qui cum in pugna contra ipsum comitem firmiter equitaret, cum suis militibus utrique in bello concurrerunt. Sed deficiente exercitu militis, vertit terga, et idem miles in bello captus in praesentiam comitis ductus est. Cumque comes ipse eum decollari praecepisset, et miles magna voce clamaret: «Jacobe, apostole Dei, quem Herodes Jerosolymis gladio occidi praecepit, adjuva me, et libera me a spiculatoris gladio», ter ictum collo objectum erectis ad caelum manibus sustinuit, et nihil laesionis in eo comparuit.
][
  / labor _-i, lapsus_: glide by
  / orbis _-is, m._: world
  / longe lateque: far and wide
  / comes fontis Calcariae: the count of Fons Calcariae (not identified)
  / orior _-iri_: arise
  / utrique _-aeque, -aque_: both sides
  / concurro _-ere, -curri_: clash
  / decollo _-are_: behead
  / Herodes _-is, m._: Herod (Agrippa I)
  / spiculator _-oris, m._: executioner
  / ictus _-us, m._: blow
  / objicio _-ere, -jeci, -jectum_: put in the way
][
  - Herod had James killed with the sword (Acts 12:2): a fitting saint to call on against the sword.
  - ter ictum collo objectum … sustinuit: “three times he took the stroke aimed at his neck, with his hands raised to heaven”.
]

// 77
#passage()[
  #sec[245] Videns autem spiculator quod cum acumine gladii nocere ei non poterat, direxit mucronem in ventrem ipsius, ut sic eum perforaret. Beatus vero Jacobus sic illum hebetavit quod nec ictum ejus ipse praesensit. Cumque comes omnesque qui simul aderant ad haec mirarentur, jussit eum in castro suo vinctum reduci. Mane autem futuri diei incipiente, eoque beatum Jacobum inter suos gemitus invocante, ecce ipse Apostolus coram eo stans dixit ad eum: «Ecce adsum, quem vocasti.»
][
  / noceo _-ere + dat._: harm
  / dirigo _-ere, -rexi_: direct, aim
  / mucro _-onis, m._: sword point
  / perforo _-are_: pierce
  / hebeto _-are_: blunt
  / praesentio _-ire, -sensi_: feel, notice
  / vincio _-ire, vinxi, vinctum_: bind
][
  - sic illum hebetavit: illum is the sword-point (mucronem): James blunted it.
  - reduci: the margin gives the other manuscript’s recludi, “be shut up”.
]

// 78
#passage()[
  Tunc impleta est domus ipsa tanto odore et serenissima luce, quod omnes milites et qui ibi aderant in paradisi amoenitate se sitos esse crederent; atque in ipso fulgore, praecedente Jacobo ac manum ejus tenente, coram omnibus usque ad portam postremam castri, factis quasi caecis custodibus, pervenit; et apertis januis, ambo pariter usque ad unum milliarium extra muros perrexerunt. Unde factum est ut iste miles statim amore beati Jacobi ad ejus corpus et ecclesiam in die translationis ipsius perveniret, et omnia, ut supra diximus, ordine enarraret.
][
  / odor _-oris, m._: fragrance
  / serenus _-a, -um_: clear, bright
  / amoenitas _-atis, f._: delight, pleasantness
  / situs _-a, -um_: placed
  / fulgor _-oris, m._: brightness
  / postremus _-a, -um_: last
  / caecus _-a, -um_: blind
  / murus _-i, m._: wall
][
  - in die translationis ipsius: 30 December (see § 191).
]

// 79
#passage(head: [Chapter VII \ Guibert of Burgundy healed · § 246])[
  #sec[246] Nostro itaque tempore quidam vir inclytus ex Burgundia, nomine Guibertus, ab annis quatuordecim suorum passus diminutionem membrorum, #fol[58] ita ut neque gressum movere posset, impositus duobus equis suis, cum uxore sua et servis suis, ad sanctum Jacobum profectus est. Qui cum in hospitali ejusdem Apostoli volens hospitaretur, prope ecclesiam in somno admonitus est ut, quousque beatus Jacobus sua membra constricta extenderet, in ejus ecclesia semper orationi insisteret. Cum itaque in apostolica basilica duabus noctibus vigilaret, tertia nocte, invigilans orationi, veniens beatus Jacobus et apprehendens manum ejus erexit eum; qui cum interrogasset eum quis esset: «Ego sum», inquit, «Jacobus, apostolus Dei.» Tunc homo, restitutus sanitati, per tredecim dies in ecclesia ejus vigilavit, et haec proprio ore cunctis revelavit.
][
  / Burgundia _-ae, f._: Burgundy
  / patior _-i, passus_: suffer
  / diminutio _-onis, f._: wasting, crippling
  / gressus _-us, m._: step
  / hospitale _-is, n._: hospice, guest house
  / hospitor _-ari_: lodge
  / admoneo _-ere_: warn, tell
  / constringo _-ere, -strinxi, -strictum_: draw together, cramp
  / extendo _-ere_: stretch out
  / insisto _-ere + dat._: keep at
  / apprehendo _-ere, -hendi_: take hold of
  / revelo _-are_: reveal
][
  - impositus duobus equis suis: perhaps on a litter slung between two horses.
  - volens: the margin gives the other manuscript’s nolens alibi, “not wishing (to lodge) elsewhere”.
]

// 80
#passage(new-paragraph: true, head: [The citizen of Barcelona sold thirteen times · §§ 247–248])[
  #sec[247] Anno dominicae Incarnationis millesimo centesimo quemdam civem Barcinonensem sancti Jacobi basilicam in oris Galitiae peregrinationis causa fertur adiisse. Qui cum ab Apostolo tantum peteret ut eum a captione inimicorum suorum liberaret, si forte in ea caderet, ad propria reversus, cum negotii causa Siciliam pergeret, a Sarracenis in mari captus est. Quid plura? Per nundinas° et foros tredecies venditur et emitur. Qui vero emebant eum, beato Jacobo catenas et vincula conterente, tenere nequibant.
][
  / Barcinonensis _-e_: of Barcelona
  / tantum: only
  / negotium _-ii, n._: business
  / Sicilia _-ae, f._: Sicily
  / forum _-i, n._: market (here forus _-i, m._)
  / tredecies: thirteen times
  / vendo _-ere_: sell
  / emo _-ere_: buy
  / contero _-ere_: wear away, break
][
  - #pr[mundinas].
  - tantum peteret ut …: he asked only for his body’s freedom, not for his soul’s salvation; James points this out in the next passage.
]

// 81
#passage()[
  Primo venditur in Corociana, secundo apud urbem Jazaram in Sclavonia, tertio in Blavia, quarto in Turcoplia, quinto in Perside, sexto in India, septimo in Aethiopia, octavo in Alexandria, nono in Africa, decimo in Barbaria, undecimo in Deserto, duodecimo in Bugia, tredecimo in urbe Almaria; in qua cum esset a quodam Sarraceno duplicibus catenis fortiter circa crura nexus, beatum Jacobum altisonis ei imploranti vocibus idem Apostolus apparuit, dicens: «Quia, dum esses in basilica mea, tantum a me petisti liberationem corporis tui, et non animae salutem, in haec pericula lapsus es; sed quia Dominus misertus est tui, misit me ad te ut ab his ergastulis eruam te.»
][
  / Jazara _-ae, f._: Zadar, in Dalmatia
  / Sclavonia _-ae, f._: the land of the Slavs
  / Persis _-idis, f._: Persia
  / Barbaria _-ae, f._: Barbary, North Africa
  / Bugia _-ae, f._: Bougie (Béjaïa), in Algeria
  / Almaria _-ae, f._: Almería, in Spain
  / duplex _-icis_: double
  / crus _cruris, n._: leg
  / necto _-ere, nexui, nexum_: bind
][
  - Cuperus: some of these places are so corrupt that one looks for them in the geographers in vain; others are well known and need no explanation. The identifications in the vocabulary are mine.
  - beatum Jacobum … ei imploranti: “to him, as he called on St James”.
]

// 82
#passage()[
  #sec[248] Illico, diruptis catenis ejus per medium, ab oculis ejus beatus Apostolus disparuit. Itaque homo ille, solutus a vinculis, per urbes et castella Sarracenorum, quamdam partem catenae in testimonio tanti miraculi manibus ferens, ad terram Christianorum, videntibus Sarracenis, palam coepit redire. Cumque aliquis paganus illi obviaret et eum capere tentaret, ipse ostendebat ei partem catenae, et statim adversarius ab eo fugiebat. Multa etiam agmina leonum, ursorum, leopardorum et draconum gradientem per deserta loca illum devorare appetebant; sed, visa catena quam Apostolus tetigerat, procul ab eo recedebant.
][
  / paganus _-i, m._: pagan
  / adversarius _-ii, m._: enemy
  / agmen _-inis, n._: troop, pack
  / leo _-onis, m._: lion
  / ursus _-i, m._: bear
  / leopardus _-i, m._: leopard
  / draco _-onis, m._: dragon, serpent
  / gradior _-i_: walk
  / devoro _-are_: devour
  / appeto _-ere_: try, seek
  / recedo _-ere_: draw back
][
  - in testimonio tanti miraculi: “as a witness of so great a miracle”; in with the ablative where classical Latin would have the accusative.
]

// 83
#passage()[
  Hunc hominem, ad beati Jacobi limina denuo regredientem, catenam manibus ferentem, nudis etiam pedibus et excoriatis, inter Stellam et Guignum veraciter ego reperi; et haec omnia mihi narravit. In hoc ergo exemplo illi sunt corripiendi qui petunt a Domino et Sanctis ejus uxorem aut terrenam felicitatem, aut honores, aut censum, aut inimicorum mortem, aut cetera his similia, quae ad profectum corporis solummodo pertinent, non ad animae salutem. Si corporis necessaria sunt petenda, multo magis animae jura, id est bonae virtutes, fides scilicet, spes, charitas, patientia, temperantia, hospitalitas, largitas, humilitas, obedientia, pax, et cetera his similia, magnopere sunt petenda, e quibus in sidereis sedibus ipsa anima ornata.
][
  / denuo: again
  / excorio _-are_: skin; excoriatus: with the skin worn off
  / corripio _-ere_: rebuke
  / felicitas _-atis, f._: happiness
  / profectus _-us, m._: profit, benefit
  / solummodo: only
  / jus _juris, n._: right; animae jura: what the soul is owed (see notes)
  / largitas _-atis, f._: generosity
  / magnopere: greatly
  / sidereus _-a, -um_: starry, heavenly
  / sedes _-is, f._: seat, dwelling
][
  - ego reperi: the writer met him himself.
  - inter Stellam et Guignum: the margin gives the other manuscript’s Grugnum. Cuperus suspects two Italian rivers. My reading: Estella and Logroño, two towns on the pilgrim road in Navarre and La Rioja.
  - e quibus … ipsa anima ornata: the verb is missing: “by which the soul (is) adorned in the heavenly dwellings”.
]

// 84
#passage(new-paragraph: true, head: [Brunus of Vézelay and the bread · § 249])[
  #sec[249] Anno dominicae Incarnationis millesimo centesimo trigesimo primo, Ludovico rege Francorum regnante, Innocentio Papa praesidente, vir quidam, nomine Brunus, de Viceliaco, villa sanctae Mariae Magdalenae, a sancto Jacobo rediens, nummis sibi deficientibus, coepit egere. Qui dum non haberet unde solam panis nummatam emere posset, die quadam circa nonam, adhuc jejunus, mendicare erubescens, et valde anxius, beati Jacobi auxilium toto corde implorando, sub arbore quadam solus quievit. Ibi vero paulisper dormiens somniabat quod beatus Jacobus, Dei apostolus, cibo illum pascebat. Evigilans autem subcinericium panem ad caput suum invenit, ex quo quindecim diebus vixit, quousque videlicet ad propria venit, per unumquemque diem sufficienter comedens bis. Altera autem die eumdem panem in sacculo inveniebat. O admirabile factum Eliae prophetae renovatum! Sed quia a Domino est factum, non debet esse mirabile in oculis nostris.
][
  / Innocentius _-ii, m._: Pope Innocent II (1130–1143)
  / Viceliacum _-i, n._: Vézelay, with the shrine of Mary Magdalene
  / egeo _-ere_: be in need
  / nummata _-ae, f._: a penny’s worth
  / nona _-ae, f._: the ninth hour, about 3 p.m.
  / jejunus _-a, -um_: fasting, not having eaten
  / mendico _-are_: beg
  / erubesco _-ere_: be ashamed
  / paulisper: for a little while
  / somnio _-are_: dream
  / pasco _-ere_: feed
  / evigilo _-are_: wake up
  / subcinericius _-a, -um_: baked under the ashes
  / sufficienter: enough
  / comedo _-ere_: eat
  / bis: twice
  / Elias _-ae, m._: Elijah
  / renovo _-are_: renew
][
  - Cuperus: the other manuscript and Vincent give the year 1139. Either way the year does not fit Calixtus, who died in 1124; Vincent was wrong to put this among the miracles “published by Calixtus”. The other manuscript more plausibly says it was written by Alberic, abbot of Vézelay, bishop of Ostia and papal legate.
  - nummatam: Cuperus notes that the word can mean the price of a thing in pennies, the value of a penny, or the goods themselves (from Du Cange).
  - Elijah, fed in the desert, found a cake baked on the coals at his head (3 Kings 19:6 in the Vulgate; 1 Kings 19:6).
  - The last sentence plays on the psalm verse that ends so many miracles.
]

// 85
#passage(new-paragraph: true, head: [Punishments for working on St James’s day · §§ 250–251])[
  #sec[250] Haec sunt mirabilia memoranda quae olim festa sancti Jacobi non digne colentibus, divina ultione operante, evenerunt. Inter Hispanos apud Titdelionum die festo sancti Jacobi° triticum tota die rusticus quidam excussit. Advesperascente autem die, balneum, quod juxta castrum idem miro opere Sarracenico antiquitus constat esse factum, ipse intravit. Cumque in eo sederet, statim pellis dorsi ejus ab humeris usque ad crura balnei parietibus adhaesit, cunctisque videntibus ob transgressionem tanti festi spiritum exhalavit.
][
  / memorandus _-a, -um_: worth remembering
  / colo _-ere_: keep, observe (a feast)
  / evenio _-ire, -veni_: happen
  / triticum _-i, n._: wheat
  / excutio _-ere, -cussi_: shake out; thresh
  / advesperascit: evening comes on
  / balneum _-i, n._: bath
  / Sarracenicus _-a, -um_: Moorish
  / antiquitus: in old times
  / dorsum _-i, n._: back
  / humerus _-i, m._: shoulder
  / paries _-etis, m._: wall
  / adhaereo _-ere, -haesi_: stick to
  / transgressio _-onis, f._: transgression
][
  - #pr[Jacabi].
  - Cuperus: these punishments are not in the other manuscript, but are in Vincent of Beauvais, with whom he compared this text.
  - Titdelionum: Vincent has Tudelionum. Cuperus finds neither in the geographers; perhaps from Tudela in Navarre, on the Ebro, which he once passed through, or from Tuy in Galicia.
  - miro opere Sarracenico: a bath house of wonderful Moorish work.
]

// 86
#passage()[
  Vasconum plebs apud Albinetum sancti Jacobi diem colere renuens tota die operabatur; sed, divina ultione operante, totum castrum ejusdem plebis nocte sequenti igne consumitur. Nec fuit qui sciret ex qua domo ignis processisset, sed e caelo dicitur advenisse.
][
  / Vascones _-um, m._: Gascons, Basques
  / plebs _plebis, f._: common people
  / renuo _-ere_: refuse
  / operor _-ari_: work
  / castrum _-i, n._: fortified village
  / procedo _-ere, -cessi_: come forth
][
  - Albinetum: not explained in the notes.
]

// 87
#passage()[
  #sec[251] In episcopatu Bisontiensi Bernardus, qui dicebatur de Majora, carro manipulos segetum tota die, vicinis tamen contradicentibus, duxit. Advesperascente vero die, adhuc illo sic operante, tempestivus ignis validus e caelo adveniens carrum, manipulos et boves in cinerem redegit. Sed et mulieres quaedam quae cum eodem Bernardo aderant, ab aliis supervenientibus attonitae deportantur in fonte proximo; et ita etiam vix evaserunt. Item Harduinus, ejusdem villae miles, eodem die plaustrum suum cum manipulis tritici tota die duxit; sed ultio divina oculos boum sero excaecavit.
][
  / Bisontiensis _-e_: of Besançon
  / carrus _-i, m._: cart
  / manipulus _-i, m._: sheaf
  / seges _-etis, f._: corn, crop
  / tempestivus _-a, -um_: timely; here: sudden
  / bos _bovis, m._: ox
  / cinis _-eris, m._: ash
  / redigo _-ere, -egi_: reduce
  / attonitus _-a, -um_: stunned
  / fons _fontis, m._: spring, well
  / plaustrum _-i, n._: wagon
  / sero: late, in the evening
][
  - deportantur in fonte proximo: “are carried into the nearest spring” (in with the ablative for the accusative), to put out the fire.
]

// 88
#passage()[
  Inter Gotos, in provincia Montis Pessulani, jussu cujusdam militis Mirreoriensis, rustica quaedam apud villam sancti Damiani die sancti Jacobi panem subcinericium fecit et coxit; quo allato ad mensam et confracto, coram discumbentibus sanguinolentus apparuit; et dum magis magisque frangebatur, tanto magis sanguinem ejiciebat. Cessemus ergo ab operibus carnis, et operemur bona in sacris beati Jacobi solemniis, ut ejus mereamur semper et ubique protegi patrociniis, praestante Domino nostro Jesu Christo, qui cum Patre et Spiritu sancto vivit et regnat Deus in secula seculorum. Amen.
][
  / Goti _-orum, m._: Goths; here: the people of Languedoc
  / Mons Pessulanus: Montpellier
  / rustica _-ae, f._: peasant woman
  / coquo _-ere, coxi_: bake
  / affero _-ferre, attuli, allatum_: bring
  / discumbo _-ere_: recline at table
  / sanguinolentus _-a, -um_: bloody
  / frango _-ere_: break
  / ejicio _-ere_: throw out
  / cesso _-are_: cease
  / solemnia _-ium, n._: solemn feast
  / praesto _-are_: grant
][
  - Gotos: Cuperus explains that Languedoc, where Montpellier lies, was once called Gothia Gallica, after the Goths who invaded it.
  - Mirreoriensis: Vincent has Mircoriensis. Cuperus knows only a Mirecourt in Lorraine, and guesses that the word was corrupted from Mirepoix, a bishop’s city of upper Languedoc.
  - ab operibus carnis: here “from bodily work”, with a play on the “works of the flesh”, sins (Galatians 5:19).
]
