// The miracles of St James at Pistoia, by Contarinus: reading text with vocabulary.
// Compile with: typst compile miracles-of-james-pistoia-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// In the Latin: ° after a word that differs from the printing (see the notes).

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "The Miracles of St James at Pistoia", author: ())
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
  #text(size: 17pt)[The Miracles of St James at Pistoia] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Latin text by Contarinus, from the #emph[Acta Sanctorum], July VI, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[60] show where a new page of the printing starts, and numbers such as #sec[253] are the paragraphs of the printing. The headings are added.

  *What this text is.* How part of the head of St James came from Compostela to Pistoia in Tuscany, and the miracles that followed. Raynerius, a deacon of Pistoia who had become master of the schools at Compostela, obtained the relic from Archbishop Diego Gelmírez for Atto, bishop of Pistoia, who consecrated an altar for it in his cathedral of S. Zeno on St James’s day 1145. Most of the miracles are healings of the lame and the paralysed at that altar. The writer, Contarinus, a cleric and chancellor of Pisa, saw many of them himself and names his witnesses. The editor, Guilielmus Cuperus (“G. C.”), thinks that chapter IV, whose last miracle is dated 1238, was added by others.

  *The text.* _Acta Sanctorum_, July, vol. VI (Palmé reprint), pp. 59–68, printed from a legal copy, made for the editor in 1727, of a manuscript at Pistoia; he never saw the manuscript itself. Claude transcribed it from the page images; it has not been proofread a second time. The transcription, with the editor’s notes in full, the margin notes and a summary of his introduction, is in `miracles-of-james-pistoia-latin.md`; the scan pages are in `source-pages/miracles-of-james-pistoia-latin-scans.pdf`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *Changes made here.*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - A small circle marks a word that differs from the printing: per#text(size: 12pt)[°]. These are misprints; the printed form is given first in the notes.
  - Direct speech is put in « », and the punctuation is lightly changed where it misleads. The editor’s note letters are left out.
  - The spelling is that of the printing, with _j_ and _v_, but with _ae_ and _oe_ for _æ_ and _œ_.
  - Where the margin suggests another reading (“forte”, “lege”), the printed text is kept and the suggestion is in the notes.
  - The old chapter titles of the manuscript, which the editor printed before the text, come first. His own division into chapters is kept.

  *Where this Latin differs from classical Latin.*
  - The writer is wordy and likes pairs: _gratanter hilariterque_, _benedixit atque laudavit_, _vidi, perlegi_.
  - _quod_, _quia_ and _quoniam_ often introduce reported statements; _ita quod_ stands for _ita ut_.
  - Compound tenses are formed with _fui_ and _fuerat_: _hospitatus fui_ for _hospitatus sum_, _clausa fuerat_ for _clausa erat_.
  - _in_ with the ablative often stands where classical Latin has the accusative.
  - Some words come from the Italian of the writer: _cauda tremula_ (the wagtail), _burgus_ (village), _plebanus_ (parish priest).
  - Days are often counted back from the end of the month: _in mense Julio, octavo die exeunte_.
  - Spelling: _cappella_, _quotidie_, _alloquutus_, _charitas_, _seculum_.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / Acto _-onis, m._: Atto, bishop of Pistoia, formerly head of the monks of Vallombrosa
  / capsa _-ae, f._: box, casket; here the reliquary
  / clerus _-i, m._: the clergy; canonici _-orum, m._: the canons of the cathedral
  / contractus _-a, -um_: drawn together, crippled
  / Didacus _-i, m._: Diego Gelmírez, archbishop of Compostela
  / languidus _-a, -um_: weak, sick
  / magnalia _-ium, n._: mighty works
  / oratorium _-ii, n._: chapel; here St James’s chapel in S. Zeno
  / paralyticus _-a, -um_: paralysed; paralysis _-is, f._: paralysis
  / Pistoria _-ae, f._, Pistorium _-ii, n._: Pistoia; Pistoriensis: of Pistoia
  ], glosses[
  / Raynerius _-ii, m._: Raynerius, deacon of Pistoia, master of the schools at Compostela
  / reliquiae _-arum, f._: relics
  / sanitas _-atis, f._: health
  / signum _-i, n._: sign; miracle
  / Tuscia _-ae, f._: Tuscany
  / vigiliae _-arum, f._: vigils, the night prayers before a feast
  / Zeno _-onis, m._: St Zeno, patron of Pistoia; ecclesia beati Zenonis: the cathedral
  / Te Deum laudamus: “We praise thee, O God”, the hymn of thanksgiving
  / beatus _-a, -um_: blessed; as a title: Saint
  / Apostolus _-i, m._: the Apostle, here always James
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "la", weight: "bold", hyphenate: false)[
  Alia miracula quae in Italia contigerunt
]))
#v(1mm)
#align(center, text(size: 9.5pt, fill: quiet)[Other miracles that happened in Italy, by Contarinus, a cleric of the time and an eyewitness of many of them])
#v(3mm)

// 1
#passage(head: [The old chapter titles])[
  #fol[59] Incipiunt miracula beatissimi Jacobi noviter facta. \
  Quomodo reliquiae beati Jacobi portatae sint Pistorium. \
  Miraculum in transitu fluvii. \
  Miraculum de lumine. \
  Miraculum de muliere paralytica liberata. \
  Miraculum de muliere contracta sanata. \
  Miraculum de uno medico dubitante de miraculis sancti Jacobi. \
  Miraculum de muliere contracta, trahente nates per terram. \
  Miraculum de muliere pauperrima, habente maritum et plurimos filios, contracta per decennium. \
  Miraculum de quodam de sancto Baronto cruribus infirmis. \
  Miraculum de filio cujusdam dominae Florentinae contracto et gibboroso. \
  Miraculum de columba.
][
  / noviter: lately, newly
  / transitus _-us, m._: crossing
  / fluvius _-ii, m._: river
  / lumen _-inis, n._: light
  / medicus _-i, m._: physician
  / dubito _-are_: doubt
  / nates _-ium, f._: buttocks
  / decennium _-ii, n._: ten years
  / sanctus Barontus: San Baronto, a village near Pistoia
  / crus _cruris, n._: leg
  / Florentinus _-a, -um_: of Florence
  / gibborosus _-a, -um_: hunchbacked
  / columba _-ae, f._: dove
][
  - These are the 24 titles of the manuscript; the editor joined the miracles into four chapters of his own.
  - de uno medico: unus is used as an indefinite article, “a physician”.
  - trahente nates per terram: “dragging her buttocks along the ground”.
]

// 2
#passage()[
  Miraculum de columba quae ostendit pauperculam in ecclesia morientem. \
  Miraculum de puero Bononiensi contracto. \
  Miraculum de quodam Florentino de Montebono contracto et arido per° viginti annos. \
  Miraculum de alio contracto. \
  Miraculum de sanata in manu. \
  De multis aliis miraculis. \
  Miraculum de daemoniaco liberato. \
  Miraculum de quodam super mula. \
  Miraculum S. Jacobi apostoli de quodam adolescente Pistoriensi, cujus guttur acus transfixerat, liberato. \
  De juvene civitatis Pistorii super equum sedente liberato. \
  De rustico de Brandeglio Pistorii comitatus ab arboris periculo liberato. \
  Miraculum de Milone de Savignano condemnato in Castro Prati, ut traheretur ad caudam equi et ad ignem, liberato.
][
  / paupercula _-ae, f._: poor woman
  / Bononiensis _-e_: of Bologna
  / aridus _-a, -um_: dry, withered
  / daemoniacus _-i, m._: one possessed
  / mula _-ae, f._: mule
  / adolescens _-entis, m._: young man
  / guttur _-uris, n._: throat
  / acus _-us, f._: needle
  / transfigo _-ere, -fixi_: pierce
  / comitatus _-us, m._: county, territory of a city
  / Castrum Prati: Prato
  / cauda _-ae, f._: tail
][
  - #pr[pes].
  - de sanata in manu: “of a woman healed in her hand”.
  - ut traheretur ad caudam equi et ad ignem: “to be dragged at a horse’s tail and (then) to the fire”.
]

// 3
#passage(head: [Prologue · How the relic came to Pistoia · §§ 252–253])[
  #sec[252] In provincia igitur Tuscia nuncupata, in civitate quae dicitur Pistoria, erat quidam clericus, nomine Raynerius, diaconus, ex ipsius episcopatu civitatis oriundus, qui causa discendi in Franciam perrexit, ibique apud Parisios tamdiu commoratus est quamdiu prudens et potens in litteris effectus est. Post non multum vero temporis in Hispaniam ad sanctum Jacobum proficisci festinavit; cujus prudentiam cum Didacus, venerabilis archiepiscopus Compostellanae ecclesiae, cognovisset, eum gratanter et honorifice suscepit; cui gratiam largiter omnium bonorum Dominus in conspectu ejus dedit: nam magistrum scholarum ecclesiae beati Jacobi eum constituit, et canonicum fecit.
][
  / nuncupo _-are_: call, name
  / clericus _-i, m._: cleric
  / diaconus _-i, m._: deacon
  / oriundus _-a, -um_: born, descended
  / disco _-ere_: learn
  / Francia _-ae, f._: France
  / Parisii _-orum, m._: Paris
  / tamdiu … quamdiu: as long as, until
  / prudens _-entis_: wise, learned
  / litterae _-arum, f._: letters, learning
  / gratanter: gladly
  / largiter: abundantly
  / conspectus _-us, m._: sight
  / magister scholarum: master of the schools, head of the cathedral school
  / constituo _-ere, -ui_: appoint
][
  - igitur at the very start: my guess is that the text was taken out of a longer work. The notary’s report, which the editor prints, says that the manuscript also held other things about James’s body and the church of Compostela.
  - tamdiu … quamdiu prudens … effectus est: “he stayed there until he became learned and able in letters”.
  - Raynerius: the editor printed his letters in the commentary; from them it appears that he taught in England before he went to Spain.
  - cui gratiam … in conspectu ejus: after Genesis 39:21, of Joseph, “the Lord gave him favour in the sight of the keeper of the prison”.
]

// 4
#passage()[
  In cujus gratia et cleri dilectione cum magis ac magis quotidie succresceret, factum est divina dispensatione ut venerabilis ac religiosus Acto, Pistoriensis ecclesiae episcopus, per quosdam cives suos ad sancti Jacobi apostoli corpus causa orationis proficiscentes, jam dicto Raynerio scholarum magistro, quem numquam viderat, proprias litteras, quasi notus ignoto, dirigeret, rogans eum et postulans obnixe ut, si in conspectu divinae Majestatis placeret, de pretiosissimo #fol[60] reliquiarum thesauro beatissimi Jacobi apostoli, si possibile esset, aliquid ei dignaretur mittere.
][
  / dilectio _-onis, f._: love, affection
  / quotidie: daily (cottidie)
  / succresco _-ere_: grow up, grow
  / dispensatio _-onis, f._: ordering, providence
  / religiosus _-a, -um_: devout; a monk
  / civis _-is, m._: citizen
  / litterae _-arum, f._: letter
  / notus _-a, -um_: known
  / ignotus _-a, -um_: unknown
  / obnixe: earnestly
  / majestas _-atis, f._: majesty
  / thesaurus _-i, m._: treasure
][
  - In cujus gratia et cleri dilectione: “in (the archbishop’s) favour and in the love of the clergy”.
  - quasi notus ignoto: “as one known to one unknown”: Atto wrote as if they were friends.
  - Atto: the editor refers to the Life of St Atto in the _Acta Sanctorum_ for 22 May.
]

// 5
#passage()[
  #sec[253] Demum pervenit ad aures domini Didaci, Compostellani archiepiscopi, fama bonitatis venerabilis Actonis, Pistoriensis episcopi, quomodo prudens, honestus et religiosissimus et fide catholicus sit, qui quidem prius fuerat sanctae Vallumbrosanae congregationis archimandrita per omnia venerandus. Motus precibus piisque petitionibus talis ac tanti viri, et interventu jam dicti Raynerii magistri cum canonicis ejusdem ecclesiae beati Jacobi apostoli, multis etiam suffusus lacrymis, summa cum devotione et debita veneratione, sumens aliquam partem de reliquiis pretiosissimi capitis sanctissimi martyris et apostoli Domini nostri Jesu Christi Jacobi, per egregios viros urbis Pistoriae, Tebaldum videlicet, et Medium, avunculum Tebaldi, Villanum nomine, diligenterque in capsam eumdem pretiosissimum thesaurum recondens, Pistoriensi episcopo mittere curavit, dicens et in veritate asserens quod nullus umquam mortalium hoc donum impetrare posset. Quod vere a Domino factum credimus, et non dubitamus, sicut manifestis et apertis indiciis manifeste et aperte miracula declarabunt.
][
  / demum: at length
  / fama _-ae, f._: report
  / catholicus _-a, -um_: catholic, orthodox
  / Vallumbrosanus _-a, -um_: of Vallombrosa, the monastery in Tuscany
  / congregatio _-onis, f._: congregation, order of monks
  / archimandrita _-ae, m._: abbot, head of a religious order
  / interventus _-us, m._: intercession
  / suffundo _-ere, -fudi, -fusum_: suffuse
  / veneratio _-onis, f._: reverence
  / caput _-itis, n._: head
  / egregius _-a, -um_: excellent, distinguished
  / avunculus _-i, m._: uncle (on the mother’s side)
  / recondo _-ere_: put away, enclose
  / curo _-are_: take care to
  / mortalis _-is, m._: mortal
  / indicium _-ii, n._: sign, proof
  / declaro _-are_: make clear
][
  - Didaci: Diego Gelmírez, who, the editor says, governed the church of Compostela from 1100 to 1152 (after Gil González Dávila). My note: he is usually said to have died in 1140.
  - Medium, avunculum Tebaldi, Villanum nomine: Medius Villanus. The editor notes that in Raynerius’s letter it is the other way round, Tebaldus is the uncle of Medius Villanus; one could easily be written for the other.
  - quod nullus umquam mortalium hoc donum impetrare posset: “that no mortal could ever have obtained this gift”: no one had been given a part of the head before.
  - sicut … miracula declarabunt: “as the miracles will show”: the subject is miracula.
]

// 6
#passage(head: [Chapter I \ The river crossing · §§ 254–255])[
  #sec[254] Cum enim praedicti Pistorienses gloriosissima lipsana, id est reliquias, ferentes, a sancto Jacobo redirent, et Francigenis associati ad quemdam fluvium devenirent, ut per navem eumdem transirent, et rectores navis peregrinos pretio valde gravarent, Francigenae, cum eis contendentes, prohibebant omnino se id pretium quod nautae quaerebant sibi minime dare; dicebant quippe adversus eos furiose: «Melius est nobis flumen transnadare quam vobis tantum pretii dare.»
][
  / lipsana _-orum, n._: relics (a Greek word)
  / Francigena _-ae, m._: Frenchman
  / associo _-are_: join
  / rector _-oris, m._: here: boatman
  / pretium _-ii, n._: price, fare
  / gravo _-are_: burden, overcharge
  / contendo _-ere_: argue
  / prohibeo _-ere_: forbid; refuse
  / quippe: for indeed
  / furiose: in a rage
  / transnado _-are_: cross (see notes)
][
  - prohibebant omnino se id pretium … sibi minime dare: a double negative that the writer did not mean: “they flatly refused to give them the fare the boatmen asked”.
  - transnadare: the editor suggests transnatare, “swim across”, or rather transvadare, “ford”, as what follows shows.
  - Melius est … dare: two rhyming halves, transnadare … dare.
]

// 7
#passage()[
  Hortantes igitur sese ad invicem ut non in navi sed per vadum transirent, is qui sancti Jacobi reliquias ferebat, cum suo equo flumen audacter introiens, et vadum velut ignotus nesciens, coepit carpere devium et ignotum iter. Quem cum socii tam periculose considerarent per liquidas undas pelagi pergere, timuerunt valde, mortem praecessoris tantummodo praestolantes. Inter angustias tamen, recordatus reliquiarum sancti Jacobi quas ipse ferebat, confidenter ipsum precibus exorabat: «Sancte», inquiens, «Jacobe, tuas pretiosissimas reliquias bajulo; antequam mors me praeveniat, adjuva me, ne umquam hic perire valeam.»
][
  / hortor _-ari_: urge
  / vadum _-i, n._: ford
  / audacter: boldly
  / velut: as being
  / carpo _-ere_: pluck; iter carpere: take a road
  / devius _-a, -um_: off the road, astray
  / considero _-are_: watch
  / liquidus _-a, -um_: flowing
  / pelagus _-i, n._: sea; here: deep water
  / praecessor _-oris, m._: one who goes ahead
  / tantummodo: only
  / recordor _-ari + gen._: remember
  / confidenter: confidently
  / bajulo _-are_: carry
  / praevenio _-ire_: come before, overtake
][
  - velut ignotus: “as a stranger” to the place.
  - mortem praecessoris tantummodo praestolantes: “waiting only for the death of the man in front”.
  - ne umquam hic perire valeam: “that I may not perish here”: valeam adds nothing.
]

// 8
#passage()[
  #sec[255] Mox meritis ipsius Apostoli sine magna difficultate ad alteram ripam fluminis optime pervenit, Deique omnipotentis misericordiam cum cunctis qui cis et citra flumen aderant benedixit atque laudavit, qui eum de metu mortis et tanto periculo precibus sancti Jacobi apostoli liberavit.
][
  / meritum _-i, n._: merit
  / difficultas _-atis, f._: difficulty
  / ripa _-ae, f._: bank
  / cis, citra: on this side
  / benedico _-ere, -dixi_: bless, praise
  / metus _-us, m._: fear
][
  - cis et citra: both mean “on this side”; the writer must mean “on both sides of the river”.
]

// 9
#passage()[
  Laetetur ergo Pistoriensis civitas, exultet atque congaudeat, et glorietur non modicum in exaltatione sua, congratuletur gaudio magno valde, quam quidem voluit omnipotens Dominus per suum sanctum Apostolum noviter ac mirabiliter visitare. Proinde gaudeat et Tuscia tota, quoniam, si voluerit sanctum Domini Apostolum cum digno honore excolere, et celebrare studuerit, ad ejus sacra solemnia corde simul et animo devotissime properaverit, haec salus et laetitia non tantum ipsius loci in quo conditae sunt ejus reliquiae propria, sed totius provinciae communis erit.
][
  / congaudeo _-ere_: rejoice together
  / glorior _-ari_: boast, glory
  / modicus _-a, -um_: moderate; non modicum: not a little
  / exaltatio _-onis, f._: raising up, exaltation
  / congratulor _-ari_: rejoice
  / proinde: therefore
  / excolo _-ere_: honour
  / solemnia _-ium, n._: solemn feast
  / condo _-ere, -didi, -ditum_: lay up, enshrine
  / proprius _-a, -um + gen._: belonging to
  / communis _-e + gen._: shared by
][
  - gaudio magno valde: Matthew 2:10, of the Magi.
  - haec salus et laetitia non tantum … propria, sed … communis erit: “this salvation and joy will not belong to that place alone …, but will be shared by the whole province”.
]

// 10
#passage(new-paragraph: true, head: [The light in the night · § 256])[
  #sec[256] Cum vero jam dicti Pistorienses ad propria summo conamine sedulo festinarent, et in ipso itinere in quodam burgo hospitium acquirerent, factaque coena, cubiculis praeparatis, lassata membra quieti pro solito dedissent, igne ceterisque luminaribus domus extinctis, ubique vocabant eos nominatim hospites apud quos hospitati fuerant, frequenti vice, media nocte, ipsis talia crebro referentes: «Fratres peregrini et hospites, quid domum perlustratis tota nocte? Lumina vestra exstinguite, et longo itinere fatigati quiescite atque dormite, nosque dormire cupientes dormire permittite.» Ipsi vero, nullum lumen habentes, nec cur eis hoc dicebatur intelligentes, asserebant se lumen ignis minime habuisse, suasque lampades jam dum exstinxisse: quod enim capsam, id est reliquias beati Jacobi, veraciter dicitur fuisse.
][
  / conamen _-inis, n._: effort
  / sedulo: busily
  / burgus _-i, m._: village, small town
  / acquiro _-ere_: obtain
  / coena _-ae, f._: supper (cena)
  / cubiculum _-i, n._: bedroom
  / lasso _-are_: tire
  / pro solito: as usual
  / exstinguo _-ere, -stinxi, -stinctum_: put out
  / nominatim: by name
  / frequenti vice: again and again
  / crebro: often
  / perlustro _-are_: go through, light up
  / fatigo _-are_: tire
  / lampas _-adis, f._: lamp
  / jam dum: long since
][
  - ubique vocabant eos …: “the hosts with whom they were lodging called them by name from everywhere (in the house)”.
  - quid domum perlustratis tota nocte?: “why are you lighting up the house all night?”
  - quod enim capsam … veraciter dicitur fuisse: the editor suggests hoc for quod: “for this, it is truly said, was the casket”: the light came from the relics.
]

// 11
#passage(new-paragraph: true, head: [The altar of St James in S. Zeno · §§ 257–258])[
  #sec[257] Remeantibus autem Tebaldo et Medio Villano a sancto Jacobo Pistoriam, decenter repraesentaverunt Actoni, reverendissimo episcopo, pretiosissimam margaritam, deferentes etiam ei Compostellani archiepiscopi epistolam, quam ipse vidi atque perlegi, deprecans eum una cum magistro Raynerio ut susciperet debito honore sacras reliquias, et condigna veneratione propriam cappellam construeret ad Dei et ipsius Apostoli honorem in ecclesia majori, videlicet beati Zenonis, episcopi et confessoris, Pistoriae civitatis, ibique in aptissimo altari capsam, id est reliquias, beati Jacobi apostoli decenter collocaret.
][
  / remeo _-are_: return
  / decenter: fittingly
  / repraesento _-are_: hand over, present
  / margarita _-ae, f._: pearl
  / epistola _-ae, f._: letter
  / perlego _-ere, -legi_: read through
  / condignus _-a, -um_: very worthy
  / cappella _-ae, f._: chapel
  / ecclesia major: the cathedral
  / confessor _-oris, m._: confessor, a saint who was not a martyr
  / aptus _-a, -um_: fitting
][
  - pretiosissimam margaritam: the relic, compared with the pearl of great price (Matthew 13:46).
  - quam ipse vidi atque perlegi: the writer speaks for the first time in his own person. The editor printed this letter in the commentary.
  - deprecans: the archbishop is the one asking, though the participle agrees with nothing in the sentence.
  - St Zeno: the editor refers to the _Acta Sanctorum_ for 8 and 12 April and to Coleti’s new edition of Ughelli’s _Italia sacra_.
]

// 12
#passage()[
  Quae, sicut debuit, gratanter hilariterque episcopus suscepit, et omnipotenti Deo gratias egit, eo quod tam pretiosum thesaurum habere promeruit. Quid longius morer? #fol[61] Cappellam in ecclesia S. Zenonis honorifice fieri fecit atque composuit; altare quoque ibi superaedificavit, in quo reliquias supradictas postea collocavit.
][
  / hilariter: cheerfully
  / eo quod: because
  / promereor _-eri_: deserve, be found worthy
  / moror _-ari_: delay
  / compono _-ere, -posui_: put together, build
  / superaedifico _-are_: build on top
][
  - Quid longius morer?: “Why should I delay longer?”, that is, to be brief.
]

// 13
#passage()[
  #sec[258] Post receptionem vero sacrarum reliquiarum Compostellanus archiepiscopus atque Raynerius diaconus multoties Pistoriensem episcopum suis litteris reverentissime visitaverunt, et ut de reliquiis S. Jacobi sic ageret ut eum per litteras postulaverunt, nihilominus rogaverunt: de ejus enim bonitate non modice et honestate praesumentes, pariter confidebant; nam in epistolis quas ei miserunt eumdem dominum Actum episcopum suamque sanctitatem multum commendabant, et affatim per omnia laudabant.
][
  / receptio _-onis, f._: reception
  / multoties: many times
  / reverenter: respectfully
  / nihilominus: nevertheless; also
  / praesumo _-ere_: presume, take for granted; trust
  / commendo _-are_: commend, praise
  / affatim: abundantly
][
  - et ut de reliquiis … rogaverunt: “and they asked him, as they had requested in letters, to deal so with the relics (as they wished)”. The sentence is muddled.
  - de ejus … bonitate … et honestate praesumentes: “trusting in his goodness and honesty”.
]

// 14
#passage()[
  Quas epistolas ego Contarinus clericus, licet indignus, qui haec scripsi, cancellarius Pisanae civitatis, oculis meis vidi, perlegi et memoriter tenui, testis utique verax atque fidelis; una quarum epistolarum haec est. Post multas igitur deprecationis, exhortationis et commonitionis epistolas, et cappella S. Jacobi constructa, anno millesimo centesimo quadragesimo quinto dominicae Incarnationis, dominus Acto episcopus in mense Julio, octavo die exeunte, altare S. Jacobi, ipso die ejusdem Apostoli festivitatis, cum multis honestissimis clericis, Prioribus et Plebanis ab eo decenter invitatis, sicut dignum fuerat, devotissime consecravit.
][
  / licet: although
  / indignus _-a, -um_: unworthy
  / cancellarius _-ii, m._: chancellor
  / Pisanus _-a, -um_: of Pisa
  / memoriter: from memory; memoriter tenere: know by heart
  / testis _-is, m._: witness
  / verax _-acis_: truthful
  / deprecatio _-onis, f._: request
  / exhortatio _-onis, f._: encouragement
  / commonitio _-onis, f._: reminder
  / exeo _-ire_: go out; mense exeunte: as the month runs out
  / prior _-oris, m._: prior, head of a religious house
  / plebanus _-i, m._: parish priest (of a pieve)
  / consecro _-are_: consecrate
][
  - una quarum epistolarum haec est: in the manuscript a letter followed here; the editor left it out, having printed it with the others in his commentary.
  - octavo die exeunte: the eighth day counted back from the end of July: the writer means 25 July, St James’s day, as the next words say.
]

// 15
#passage(new-paragraph: true, head: [Laetus, rigid for six years · §§ 259–262])[
  #sec[259] Facta vero consecratione, Missarumque solemniis solemniter celebratis, magnum praeclarumque miraculum virtus Dei omnipotentis per merita beati Jacobi Pistoriensibus patenter declaravit. Nam in eadem Pistoriensi civitate erat quidam languidus, qui, extensis nervis, ita rigidus et siccus per sex continuos annos in lecto jacuerat, ita quod nullo modo ad ullum corporis usum aptus fuerat, excepto quod aliquantulum virtutis ei Deus in manibus reservaverat, quibus, sibi ministrantibus, cibum sumebat; sed numquam de lecto surgere vel se movere poterat.
][
  / solemniter: solemnly
  / patenter: openly
  / nervus _-i, m._: sinew
  / rigidus _-a, -um_: stiff
  / siccus _-a, -um_: dry, withered
  / continuus _-a, -um_: in a row
  / lectus _-i, m._: bed
  / usus _-us, m._: use
  / aliquantulum _+ gen._: a little
  / reservo _-are_: keep back, leave
  / ministro _-are_: serve
][
  - ita quod … aptus fuerat: “so that he was not fit for any use of his body”.
  - quibus sibi ministrantibus: “with which (hands) serving him”.
]

// 16
#passage()[
  Quem quidam nobilissimus civis Pistoriensium, nomine Opitho, Eharardi quondam filius, victualibus sustentabat, amore illius qui dicit: «Quamdiu fecistis uni ex minimis istis, mihi fecistis.»
][
  / quondam: formerly; Eharardi quondam filius: son of the late Eharardus
  / victualia _-ium, n._: food
  / quamdiu: as long as; here: inasmuch as
  / minimus _-a, -um_: least
][
  - Quamdiu fecistis …: Matthew 25:40, “inasmuch as you did it to one of the least of these, you did it to me”.
  - Eharardi quondam filius: the usual Italian way of naming a man by his dead father.
]

// 17
#passage()[
  #sec[260] Cum igitur, redeunte populo ab ecclesia, jam vero transacta hora sexta, praefatus Opitho, vir illustrissimus, ex consuetudine misit languido pauperi alimoniam per suum clientulum (ipse namque infirmus proprio Laetus nomine appellatur, et hoc quidem bonum prodigium: nam de maxima tristitia repente laetus efficitur, cujus quidem corpus et animam salvavit Dominus per gloriosissimum apostolum suum Jacobum), cui dixit portitor ciborum: «Frater Laete, hora refectionis est; accipe cibos et comede.»
][
  / transigo _-ere, -egi, -actum_: pass
  / hora sexta: the sixth hour, noon
  / consuetudo _-inis, f._: custom
  / alimonia _-ae, f._: food
  / clientulus _-i, m._: servant
  / appello _-are_: call
  / prodigium _-ii, n._: portent, sign
  / tristitia _-ae, f._: sadness
  / repente: suddenly
  / portitor _-oris, m._: bearer
  / refectio _-onis, f._: meal
][
  - Laetus nomine: his name means “glad”, and the writer plays on it: from deepest sadness he is suddenly made glad.
  - Cum igitur … misit: the cum clause has its verb in the indicative and is never finished; cui dixit starts again.
]

// 18
#passage()[
  Qui cum Dominum benedixisset, et minister ante se cibos apposuisset et abiisset, Laetus aeger coepit cum gratiarum actione cupitum cibum sumere. Post duas autem buccellas inter ipsas epulas divino nutu somno corripitur; sicque Dominus in eum soporem misit, et in ipso sopore vir quidam ei apparuit, vocans eum nominatim: «Laete», inquit, «Laete, quid agis? Cur potius hic moraris?» Et adjecit: «Surge cito, et propera ad memoriam mei altaris, quod hodierna die Pistoriensis episcopus dedicavit.»
][
  / minister _-tri, m._: servant
  / appono _-ere, -posui_: set before
  / aeger _-gra, -grum_: sick
  / gratiarum actio: thanksgiving
  / cupio _-ere, -ivi, -itum_: desire
  / buccella _-ae, f._: mouthful
  / epulae _-arum, f._: meal
  / nutus _-us, m._: nod, will
  / corripio _-ere_: seize
  / sopor _-oris, m._: deep sleep
  / adjicio _-ere, -jeci_: add
  / memoria _-ae, f._: memory; a saint’s shrine
  / hodiernus _-a, -um_: of today
  / dedico _-are_: dedicate
][
  - Dominus in eum soporem misit: an echo of Genesis 2:21, the deep sleep God sent on Adam.
  - ad memoriam mei altaris: “to the shrine of my altar”.
]

// 19
#passage()[
  Cui respondens ait: «Qui es, domine, qui vocas me? Quid mihi jubes facere? Ego namque, domine mi, nullatenus possum surgere, nec pedibus terram calcare, nec brachia sursum levare, qui per sex continuos annos miser, et rigidus, siccus et extensus, medullis evacuatus, corpore defectus, miserabiliter cubavi in lecto.» Tunc ille respondens ait ad illum: «Surge, et noli timere, nec in aliquo dubites, quia ego sum Jacobus apostolus, qui loquor tecum: \[propera\] ad locum quem tibi praedixi, quoniam sine dubio liberaberis.»
][
  / nullatenus: in no way
  / calco _-are_: tread
  / brachium _-ii, n._: arm
  / sursum: upwards
  / levo _-are_: lift
  / medulla _-ae, f._: marrow
  / evacuo _-are_: empty
  / deficio _-ere, -feci, -fectum_: fail; defectus: wasted
  / cubo _-are_: lie
][
  - Qui es, domine … Quid mihi jubes facere?: an echo of Paul on the road to Damascus (Acts 9:5–6).
  - \[propera\]: added in brackets by the editor.
]

// 20
#passage()[
  #sec[261] Tum ille expergefactus, ossibusque crepitantibus, exclamavit magnis vocibus: «Adjuva me, Domine Deus.» Mulierculae vero de vicinia, audientes voces illius, cucurrerunt velociter ad eum, existimantes illum proxime moriturum. Sic illi dicunt: «Frater Laete, quid habes, quid clamas? Vis forsan accipere poenitentiam? Ibimus pro sacerdote, qui tibi ferat consilium animae tuae, quoniam cernimus te morti propinquare»; nam sic attenuatus erat quod paucissima caro in ossibus ejus remanserat, et ab omnibus videbatur quod in proximo esset moriturus.
][
  / os _ossis, n._: bone
  / crepito _-are_: crack
  / vicinia _-ae, f._: neighbourhood
  / existimo _-are_: think
  / proxime: very soon
  / forsan: perhaps
  / cerno _-ere_: see
  / propinquo _-are + dat._: draw near
  / attenuo _-are_: make thin
  / caro _carnis, f._: flesh
][
  - Vis … accipere poenitentiam?: “Do you want to receive penance?”, that is, confession and the last rites.
  - ibimus pro sacerdote: “we will go for a priest”.
]

// 21
#passage()[
  Is autem mulieribus inquit: «Dominae mulieres, non modo presbyterum quaero, sed ad hodiernam dedicationem S. Jacobi proficisci desidero, et indubitanter ibo, auxiliante Domino.» Quo audito, mulieres irridentes eum, quia desperabant de salute ejus, nec cogitantes illum ullatenus evasurum, non crediderunt, donec illum ambulantem viderunt, et secutae sunt eum.
][
  / dedicatio _-onis, f._: dedication
  / indubitanter: without doubt
  / irrideo _-ere_: laugh at
  / ullatenus: in any way
  / evado _-ere_: escape; recover
][
  - non modo presbyterum quaero: “I am not looking for a priest now”.
  - Dominae mulieres: “Ladies”.
]

// 22
#passage()[
  #sec[262] Eo autem ad ecclesiam properante, viri simul et mulieres undique concurrentes mirabantur valde, dicentes: «Benedictus Dominus Deus Israël, qui fecit nobis mirabilia hodie!» Veniente quoque eo qui eum solebat alere, mox ut vidit eum, cum clero simul et populo gloriam dedit Deo, qui vivit et regnat in secula seculorum. Amen.
][
  / undique: from all sides
  / concurro _-ere_: run together
  / Israël: Israel
][
  - Benedictus Dominus Deus Israel: Luke 1:68 and Psalm 71:18, joined.
  - eo qui eum solebat alere: Opitho.
]

// 23
#passage()[
  Hominem autem ipsum ante altare S. Jacobi multoties oculis meis vidi, et haec cuncta quae narravi, sicut ab universo clero et populo ejusdem civitatis prius audiveram, sic ab ore illius didici, et fiducialius scripsi; cujus omnia membra jam recreata fuerant, et carnibus ossa cooperta. Quem Laetum laetum et alacrem vidi, completo jam mense dedicationis altaris, qui ad indicium venientium usque ad praesens moratur inibi.
][
  / universus _-a, -um_: whole
  / fiducialiter: confidently
  / recreo _-are_: restore
  / cooperio _-ire, -perui, -pertum_: cover
  / alacer _-cris, -cre_: lively
  / indicium _-ii, n._: proof, sign
  / inibi: there
][
  - carnibus ossa cooperta: perhaps an echo of Ezekiel 37, the dry bones covered again with flesh.
  - Laetum laetum: the pun again, “I saw Laetus glad and lively”.
  - ad indicium venientium: “as a proof for those who come”.
]

// 24
#passage(new-paragraph: true, head: [The paralysed woman of Castrum Pitecium · §§ 263–264])[
  #sec[263] Hoc miraculo longe lateque celeberrime divulgato, erat quaedam mulier de Castro Pitecio, paralytica, misera et pauperrima, quae totum latus omnino perdiderat, cujus etiam manus arida fuerat, semperque mendicabat, nihilque cum ipsa manu suscipere poterat, quia strictissime clausa paralysi fuerat. Insuper autem totum corpus ejus paralysi exagitabatur, et contremebat ad similitudinem avis quae cauda tremula nuncupatur; et quidquid ei pro eleemosyna dabatur manu suscipere non valebat, sed in pera, quam collo circumligatam ferebat, sibi aptabantur omnia.
][
  / celeber _-bris, -bre_: famous; celeberrime: very widely
  / Castrum Pitecium: Piteccio, north of Pistoia (my identification)
  / latus _-eris, n._: side
  / perdo _-ere, -didi_: lose
  / stricte: tightly
  / claudo _-ere, clausi, clausum_: close
  / insuper: besides
  / exagito _-are_: shake
  / contremo _-ere_: tremble all over
  / avis _-is, f._: bird
  / tremulus _-a, -um_: trembling
  / circumligo _-are_: tie round
  / apto _-are_: fit, put
][
  - cauda tremula: the wagtail. The editor notes that the Latin name is motacilla, that almost all nations name it from its moving tail, that an Italian poet calls it coditremola (the Crusca dictionary, under cutrettola), and that the writer, an Italian, imitated this in Latin.
]

// 25
#passage()[
  Pro consuetudine vero paralytica ista ad monasterium S. Mariae de Sala ad eleemosynam suscipiendam frequenter ire solebat; cui quaedam Benedicta, venerabilis ejusdem monasterii abbatissa, cum suis sororibus benefaciebat. Cujus frequenti hortatu ad oratorium S. Jacobi pervenit, ut in ipso loco donum perciperet recuperandae sanitatis; quae tam diu in precibus ibidem permansit quamdiu Deus omnipotens manum ipsius aperuit, et tremorem membrorum suorum ab ea similiter abstulit.
][
  / pro consuetudine: by custom, regularly
  / abbatissa _-ae, f._: abbess
  / soror _-oris, f._: sister; nun
  / benefacio _-ere + dat._: do good to
  / hortatus _-us, m._: urging
  / recupero _-are_: recover
  / permaneo _-ere, -mansi_: stay
  / tremor _-oris, m._: trembling
  / aufero _-ferre, abstuli_: take away
][
  - S. Mariae de Sala: the editor quotes Coleti’s _Italia sacra_: the convent of S. Maria degli Angeli, called “da Sala” because it was first built outside the city at a place called Sala, and later moved into the city.
  - tam diu … quamdiu: “until”.
]

// 26
#passage()[
  #sec[264] Hoc autem miraculum, cum ego ad oratorium S. Jacobi Pisis venirem, apud praefatum monasterium S. Mariae de Sala, quod uno milliario ab urbe Pistoria distat, hospitatus #fol[62] fui, ibique ab eadem abbatissa ipsius monasterii et sororibus suis hoc praesens miraculum didici; deinde ad civitatem veni, et simili modo testati sunt omnes, episcopus et omnes canonici Pistoriensis ecclesiae, et reliquus clerus, et populus civitatis ejusdem.
][
  / Pisae _-arum, f._: Pisa; Pisis: here: from Pisa
  / disto _-are_: be distant
  / hospitor _-ari_: lodge
  / testor _-ari_: testify
  / reliquus _-a, -um_: remaining, other
][
  - Pisis venirem: Pisis is ablative; my reading is “when I came from Pisa”, the writer’s city, rather than “to Pisa”.
]

// 27
#passage()[
  Postea mulierem ipsam et vidi et alloquutus fui, eamque de hoc satis interrogavi; et sic cuncta mihi seriatim retulit, et manum, quae multo ante clausa fuerat, similem manui alteri mihi coram multis ostendit, in qua signum capitum digitorum apparebat, qui se ad invicem glomerati constringebant. Gratias igitur agamus omnipotenti Domino, qui eam liberare dignatus est beati Jacobi apostoli precibus. Ipsi gloria, decus et imperium per infinita secula seculorum. Amen.
][
  / alloquor _-i, -locutus_: speak to (here spelled alloquutus)
  / interrogo _-are_: question
  / seriatim: in order
  / refero _-ferre, rettuli_: tell
  / digitus _-i, m._: finger
  / glomero _-are_: roll into a ball
  / constringo _-ere_: press together
  / imperium _-ii, n._: power, rule
][
  - similem manui alteri: “like her other hand”.
  - in qua signum capitum digitorum apparebat: in her palm the marks of her fingertips could still be seen, where they had pressed together in a fist.
]

// 28
#passage(new-paragraph: true, head: [A crippled woman healed · § 265])[
  #sec[265] His autem duobus dum haec fama circumquaque crebresceret, et multitudo copiosa virorum simul ac mulierum ad ecclesiam beati Zenonis episcopi, in qua reconditae sunt reliquiae beati Jacobi apostoli, desideranter concurreret, contigit ut quaedam paupercula contracta illuc deveniret, ibique misericordiam Dei omnipotentis exspectaret. Facta oratione, mulier ipsa omnium membrorum suorum sanitatem recepit, et magnalia Domini nostri Jesu Christi cum omnibus qui aderant benedixit atque laudavit, eique multas gratias egit. Hoc igitur signum divulgatum est per cunctam civitatem Pistoriae, et habetur ibi celebre; et propter illud sine dubitatione studui scribere, non modicam simul a clericis et laicis inde sumens auctoritatem: sciens namque in veritate quoniam Deo nihil est impossibile.
][
  / circumquaque: all around
  / crebresco _-ere_: become frequent, spread
  / copiosus _-a, -um_: plentiful, great
  / desideranter: eagerly
  / exspecto _-are_: wait for
  / celeber _-bris, -bre_: much spoken of
  / dubitatio _-onis, f._: doubt
  / auctoritas _-atis, f._: authority, warrant
][
  - His autem duobus: “of these two (miracles)”: the sentence begins as if to say more about them.
  - Deo nihil est impossibile: Luke 1:37.
]

// 29
#passage(head: [Chapter II \ Fridericus the physician and the well · §§ 266–267])[
  #sec[266] Item miraculum vobis enarrare cupio, quod nullatenus est praetereundum. Igitur cum omnes admirarentur propter haec miracula quae Deus per apostolum suum Jacobum cooperabatur, eo quia nostro tempore, praecipue nostris in partibus, numquam talia vidimus, erat in civitate, et de civitate Pistoria, quidam medicus, nomine Fridericus, qui in mirabilibus dubitabat, et de causa ista contra credulos sicut incredulus tractabat.
][
  / item: likewise, also
  / praetereo _-ire_: pass over
  / admiror _-ari_: wonder
  / coopero _-are_: work (with)
  / eo quia: because
  / praecipue: especially
  / credulus _-a, -um_: believing
  / incredulus _-a, -um_: unbelieving
  / tracto _-are_: deal with, argue
][
  - erat in civitate, et de civitate: “who lived in the city and came from it”.
  - de causa ista contra credulos sicut incredulus tractabat: “he argued about this matter against the believers, as an unbeliever”.
]

// 30
#passage()[
  Eo autem super hoc dubitante, et fidem penitus non adhibente, Dominica sequenti consecrationis altaris S. Jacobi, cum ad matutinas surrexisset, et ad ecclesiam solito more veniret, vidit procul in ecclesia cereorum multa luminaria, et in corde suo meditabatur si fieri posset ut in ipsa ecclesia S. Jacobi patrocinia forent, et vera ea miracula quae divulgabantur longe lateque.
][
  / fidem adhibere: give credit, believe
  / Dominica _-ae, f._: Sunday
  / matutinae _-arum, f._: matins, the night office
  / procul: from afar
  / cereus _-i, m._: wax candle
  / meditor _-ari_: ponder
  / patrocinia _-orum, n._: here: relics of a patron saint
  / forent: were (for essent)
][
  - Dominica sequenti consecrationis: “on the Sunday after the consecration”.
  - si fieri posset ut …: “whether it could be that …”.
]

// 31
#passage()[
  #sec[267] Cumque haec in corde suo frequenter revolveret, in ipso itinere ad quemdam puteum, qui est juxta viam qua veniebat, haud longe a beati Zenonis ecclesia, repente ducitur, submittens caput in ipsum, quasi impulsus ab aliquo; in quem sic introivit usque ad talos, caput quidem praemittens deorsum, pedes vero tenens sursum. Qui, recordatus sancti Jacobi, confestim vocavit eum nominatim: «Sancte Jacobe, apostole Christi, velociter succurre mihi, et miserere mei.» Necdum verbum finierat, et ecce quasi in momento reducitur ad superiora. Sequebatur autem ipsum quaedam cognata sua, quae illum ruentem in puteum viderat.
][
  / revolvo _-ere_: turn over (in the mind)
  / puteus _-i, m._: well
  / haud longe: not far
  / submitto _-ere_: lower, put under
  / impello _-ere, -puli, -pulsum_: push
  / talus _-i, m._: ankle
  / praemitto _-ere_: send ahead
  / deorsum: downwards
  / misereor _-eri + gen._: have mercy on
  / momentum _-i, n._: moment
  / superiora _-um, n._: the parts above
  / cognata _-ae, f._: kinswoman
  / ruo _-ere_: fall, rush
][
  - in quem sic introivit usque ad talos: he went into the well head first, up to his ankles.
]

// 32
#passage()[
  Qui protinus, non ut incredulus sed ut credulus, venit ad ecclesiam, et confessus est se male egisse pro incredulitate sua: cum enim ipse miracula Dei sponte credere noluisset, coegit eum divina pietas ut amodo crederet, et credendo quod non crediderat praedicaret. Quod ego, sicut ab episcopo civitatis, clero simul et populo, nec non et ab ore illius didici, ita fideliter scripsi; nam ipse verus testis est, fide catholicus, legalis atque veridicus. Nos itaque pro his et pro aliis beneficiis laudemus et benedicamus omnipotentem Dominum, cujus imperium permanet in secula seculorum. Amen.
][
  / incredulitas _-atis, f._: unbelief
  / sponte: of one’s own accord
  / cogo _-ere, coegi_: compel
  / pietas _-atis, f._: mercy
  / amodo: from now on
  / praedico _-are_: proclaim
  / legalis _-e_: law-abiding, trustworthy
  / veridicus _-a, -um_: truthful
  / beneficium _-ii, n._: kindness
][
  - credendo quod non crediderat praedicaret: “that believing he should proclaim what he had not believed”.
]

// 33
#passage(new-paragraph: true, head: [The woman who dragged herself along · § 268])[
  #sec[268] Ipsis autem diebus erat quaedam mulier paupercula de ipsa vicinia quae est juxta eamdem ecclesiam, adeo contracta quod se aliter movere non poterat, nisi nates eundo traheret per terram, et non adminiculo pedum sed sustentatione manuum ibat: nam pedes ita revolutos et tortos habebat quod nullum servitium vel auxilium sibi in aliquo subministrabant, sed manibus, ut dixi, eundo per terram carpebat. Ad beati Zenonis igitur ecclesiam confidenter ivit, et, facta oratione, per merita sanctissimi Jacobi apostoli eam sine dilatione Dominus misericorditer liberavit, quae quidem #fol[63] prius nullum opus operari poterat.
][
  / adeo … quod: so … that
  / adminiculum _-i, n._: support
  / sustentatio _-onis, f._: support
  / revolvo _-ere, -volvi, -volutum_: roll back, turn round
  / torqueo _-ere, torsi, tortum_: twist
  / subministro _-are_: supply
  / carpo _-ere_: here: make one’s way (see notes)
  / misericorditer: mercifully
][
  - carpebat: the margin suggests repebat, “she crept”.
  - eundo: the gerund in place of a participle, “going”.
]

// 34
#passage()[
  Postea vero coepit agere quae sibi necessaria fuerunt, et pedibus suis ambulare libera et erecta. Quam cum quodam canonicorum quantocius adivi, eamque diligenter per ordinem interrogavi, obsecrans si sic ei factum fuisset a Domino, velut de se dicebatur ab omnibus: non inde mutavit aliquod verbum; ac etiam cum ea reperi testes quamplurimos. Hoc denique miraculum clarissimum est repertum, quae quidem prius invalida cognoscebatur ab omni clero civitatis ejusdem simul et populo; in ipsa vero vel sequenti hebdomada reperi eam sedentem et excutientem linum propriis manibus in platea, quod per multum tempus antea nec hoc nec simile fecerat. Nos igitur omnes dicamus: Deo gratias. Amen.
][
  / erectus _-a, -um_: upright
  / quantocius: as soon as possible
  / adeo _-ire, -ii_: go to, visit
  / obsecro _-are_: beg, ask earnestly
  / quamplurimi _-ae, -a_: very many
  / invalidus _-a, -um_: weak, disabled
  / hebdomada _-ae, f._: week
  / excutio _-ere_: shake out; beat
  / linum _-i, n._: flax
  / platea _-ae, f._: street, square
][
  - obsecrans si sic ei factum fuisset: “asking her whether it had been done to her by the Lord as everyone said of her”.
  - non inde mutavit aliquod verbum: her story did not differ in a single word.
  - in ipsa vero vel sequenti hebdomada: “in that same week or the next”.
]

// 35
#passage(new-paragraph: true, head: [The mother bedridden for ten years · §§ 269–270])[
  #sec[269] Aliud quoque miraculum, die octavo consecrationis peractum, fraternitati vestrae denunciabo pulcherrimum. Quaedam mulier ex ipsa civitate, virum et filios plurimos habens, propter longam et nimiam infirmitatem devenerat in multam necessitatem; non enim valebat aliquod opus manibus peragere: in lecto quippe contracta jam fere per decennium miserabiliter jacuerat.
][
  / perago _-ere, -egi, -actum_: carry out, accomplish
  / fraternitas _-atis, f._: brotherhood; fraternitas vestra: you, brethren
  / denuntio (denuncio) _-are_: announce
  / devenio _-ire, -veni_: come to
  / necessitas _-atis, f._: need, want
][
  - die octavo consecrationis: on the octave, the eighth day after the consecration, 1 August.
  - fraternitati vestrae: the writer addresses his readers or hearers as brethren. According to the notary’s report that the editor prints, these miracles were read as lessons in the cathedral of Pistoia until the Breviary of Pius V.
]

// 36
#passage()[
  Et, quod turpe est dicere, peccatis exigentibus, propter incontinentiam cogebat eam vir ejus carnis sibi reddere debitum; ita tamen quod in ipsa visitatione, qua Deus sic illam visitaverat, in maritali thoro jam quater pepererat; puerique illius, cum essent parvuli, plangebant quotidie, tum fame et siti, tum quia non poterant habere consolationem matris, eo quod non poterat subvenire sibi. Accipiens igitur eam vir ejus celeriter bajulavit ad S. Jacobi oratorium; ibique mansit per triduum, sed in his tribus diebus continuit super eam misericordiam suam Dominus.
][
  / turpis _-e_: shameful
  / incontinentia _-ae, f._: lack of self-control
  / debitum _-i, n._: debt; carnis debitum: marriage duty
  / visitatio _-onis, f._: visitation, affliction
  / maritalis _-e_: marital
  / thorus _-i, m._: bed (torus)
  / quater: four times
  / plango _-ere_: wail
  / fames _-is, f._: hunger
  / sitis _-is, f._: thirst
  / consolatio _-onis, f._: comfort
][
  - carnis … debitum: after 1 Corinthians 7:3, the “debt” husband and wife owe each other.
  - in ipsa visitatione …: “during the very affliction with which God had visited her, she had given birth four times in the marriage bed”.
  - continuit super eam misericordiam suam: “the Lord held back his mercy from her”; compare Psalm 76:10, numquid continebit in ira sua misericordias suas?
]

// 37
#passage()[
  #sec[270] Exinde vero reportavit eam vir ejus ad propriam domum, quae tunc invenit flentes atque lugentes pueros suos. Exaudivit autem Dominus gemitus puerorum, respiciens ad paupertatem et miseriam illorum. Quam cum vir ejus in lecto reposuisset, dulcissimo somno arripitur mulier; quae tunc in visione vocata, ut surgeret ac denuo ecclesiam adiret, ut Domino et ejus Apostolo gratias ageret, expergefacta continuo surrexit, fratremque suum Martinum voce magna vocavit, et ut ad gratias agendum secum pergeret precibus invitavit.
][
  / exinde: then
  / reporto _-are_: carry back
  / fleo _-ere_: weep
  / respicio _-ere_: look at, regard
  / paupertas _-atis, f._: poverty
  / repono _-ere, -posui_: put back
  / arripio _-ere_: seize
  / visio _-onis, f._: vision
  / continuo: at once
][
  - ut Domino … gratias ageret: she is to give thanks before she is healed: she is healed on the way.
]

// 38
#passage()[
  Qui cum vellet eam manibus apprehendere, ut illam sustentaret, prohibuit ipsum et alios qui se juvare cucurrerant ne se tangerent, dicens et asserens se sine alterius emolumento pergere posse, beato Jacobo apostolo sibi opem ferente. Videntibus autem viris et mulieribus undique concurrentibus, eamque per decennium contractam cognoscentibus, sic eam suis pedibus ambulantem et laudantem Dominum, omnes ad ecclesiam velociter concurrerunt; clericisque convenientibus, «Te Deum laudamus» alta voce pariter decantaverunt; et signis in classicum sonatis, omnes, suffusi lacrymis, flexisque poplitibus, humique prostrati, palmas ad caelum tendentes, de tanto et tali miraculo Domino nostro Jesu° Christo suoque Apostolo gloriam dederunt.
][
  / juvo _-are_: help
  / emolumentum _-i, n._: profit; here: help
  / opem ferre: bring help
  / signum _-i, n._: here: bell
  / classicum _-i, n._: trumpet call; in classicum sonare: ring a full peal
  / poples _-itis, m._: knee
  / humi: on the ground
  / palma _-ae, f._: palm of the hand
  / tendo _-ere_: stretch out
][
  - #pr[Jssu].
  - prohibuit ipsum … ne se tangerent: “she forbade him and the others … to touch her”.
  - Te Deum laudamus: small capitals in the printing.
]

// 39
#passage()[
  Item alia quaedam paralytica contracta de Villis, habitans in loco qui Agellus dicitur, profecta est ad oratorium S. Jacobi, et ibidem remedium sanitatis accepit.
][
  / Villae _-arum, f._: Villae, a district (not identified)
  / Agellus _-i, m._: Agellus, a place (not identified)
  / proficiscor _-i, -fectus_: set out
][
  - A paragraph without a number in the printing.
]

// 40
#passage(new-paragraph: true, head: [The man of San Baronto · § 271])[
  #sec[271] Quidam vir de sancto Baronto, cujus monasterium situm est in montibus, distans ab urbe Pistoria milliariis octo, tantam aegritudinis molestiam jam fere per duos annos in nervis patiebatur quod numquam sese movere poterat de loco aliquo, nisi ab aliquo traheretur: hujus etenim crura ita turgida malisque humoribus plena fuerant quod nullatenus ab aliquo medico remedium salutis accipere valebat; qui de facultatibus paupertatis suae, quas ipse habebat, multa pro liberatione sua multoties expenderat, nihilque sibi profuerunt.
][
  / sanctus Barontus: San Baronto, with its abbey, in the hills of Montalbano
  / aegritudo _-inis, f._: sickness
  / molestia _-ae, f._: trouble, pain
  / turgidus _-a, -um_: swollen
  / humor _-oris, m._: fluid, humour
  / facultates _-um, f._: means, property
  / expendo _-ere, -pendi_: spend
][
  - cujus monasterium: the abbey of San Baronto, eight miles from Pistoia.
  - facultatibus paupertatis suae: “out of his poor means”.
  - The story recalls the woman in the Gospel who had spent all she had on physicians (Mark 5:26).
]

// 41
#passage()[
  Divulgata vero S. Jacobi fama, eo quod Dominus multas virtutes operabatur ob ipsius merita, properavit aeger ad S. Zenonis basilicam, ubi recondita sunt Apostoli patrocinia, ibique suscepit orationibus ipsius salutis suae remedia, qui prius, ut dixi, multa medicis erogaverat; et ita liberatus est ab aegritudinis molestia quod absque dilatione suscepit sospitatem, et peregre profectus est in Hispaniam ad beati Jacobi apostoli basilicam. Hoc etiam miraculum, satis apertum et divulgatum ac in eadem civitate celeberrimum, didici a domino Actone, reverendo episcopo, canonicis ejusdem ecclesiae, clero cuncto simul et populo. Proinde gratias agamus omnipotenti Domino, cui est honor et gloria in secula seculorum. Amen.
][
  / ob _+ acc._: because of
  / erogo _-are_: pay out
  / sospitas _-atis, f._: health, safety
  / peregre proficisci: go abroad, go on pilgrimage
  / apertus _-a, -um_: open, evident
][
  - The man healed at Pistoia then goes to Compostela itself to give thanks.
]

// 42
#passage(new-paragraph: true, head: [The hunchbacked boy from Florence · §§ 272–273])[
  #sec[272] In civitate Florentia, quae tunc temporis inimicabatur cum civitate Pistoria, percrebuit ejusdem Apostoli fama. Quaedam mulier quae inibi erat, mox ut hoc audivit, cum gaudio surrexit, suumque filium contractum et gibborosum, ita quod caput fere genibus inhaerebat, secum assumpsit, eumdemque vehiculo imposuit, et gloriosum iter hilariter incepit atque complevit. Quo completo, ecclesiam S. Zenonis intravit, puerumque suum, cujus totum corpus conglomeratum fuerat, beato Jacobo repraesentavit.
][
  / Florentia _-ae, f._: Florence
  / tunc temporis: at that time
  / inimicor _-ari_: be at enmity
  / percrebresco _-ere, -crebui_: spread abroad
  / inhaereo _-ere + dat._: cling to
  / assumo _-ere, -sumpsi_: take
  / vehiculum _-i, n._: cart
  / incipio _-ere, -cepi_: begin
  / conglomero _-are_: roll up into a ball
][
  - quae tunc temporis inimicabatur cum civitate Pistoria: Florence and Pistoia were then at war, as the end of the story stresses.
]

// 43
#passage()[
  Sed non multo post coepit pellis corporis ejus extendi et dilatari, videntibus cunctis qui aderant ibi, et ad sonitum ossium crepitantium concurrentibus et multis aliis; corpus ejus illico est extensum, et caput a genibus separatum, sursum quoque erectum et elevatum; verumtamen in dorso adhuc apparet signaculum gibbi illius. Hoc miraculum factum est coram multis et diversis gentibus, Pistoriensium videlicet, Florentinorum atque Lucensium, et qui venerunt de longinquis partibus, qui omnes pariter unanimiterque benedixerunt et laudaverunt Dominum manibus expansis ad caelum.
][
  / pellis _-is, f._: skin
  / dilato _-are_: stretch, widen
  / sonitus _-us, m._: sound
  / separo _-are_: separate
  / dorsum _-i, n._: back
  / signaculum _-i, n._: mark
  / gibbus _-i, m._: hump
  / Lucensis _-e_: of Lucca
  / unanimiter: with one mind
  / expando _-ere, -pandi, -pansum_: spread out
][
  - adhuc apparet: the present tense: the mark of the hump could still be seen when the writer wrote.
]

// 44
#passage()[
  Puer autem is qui liberatus est cum matre Florentiam pedibus remeavit, qui prius Florentia Pistoriam vehiculo in cophino venerat, ut audistis. Quo redeunte, quidam credebant et Deo gratias agebant; quidam autem non eum esse dicebant, sicut Judaei de caeco a nativitate quem Christus illuminaverat.
][
  / remeo _-are_: go back
  / cophinus _-i, m._: basket
  / nativitas _-atis, f._: birth
  / illumino _-are_: give sight to
][
  - sicut Judaei de caeco a nativitate: in John 9:9 some say of the man born blind, “It is he”, others, “No, but he is like him”.
]

// 45
#passage()[
  #sec[273] Post haec autem credulis et incredulis par concordia fuit: nam in eadem civitate Florentia huic miraculo superaddita sunt et alia miracula, quae facta sunt ibi a Domino per ejusdem Apostoli merita. At puer qui, ut diximus, ita conglomeratus fuerat, iterum cum matre venit Pistoriam ad referendas Deo et beato Jacobo laudes condignas et debitas gratias; quem ipse, Deo gratias, oculis meis vidi, qui alacer effectus fuerat nimis, coloratus et pinguis, nullum habens indicium pristinae infirmitatis praeter aliquantulum gibbi qui remanserat illi.
][
  / concordia _-ae, f._: agreement
  / superaddo _-ere, -didi, -ditum_: add besides
  / laus _laudis, f._: praise
  / coloratus _-a, -um_: of good colour
  / pinguis _-e_: fat, well fed
][
  - credulis et incredulis par concordia fuit: “believers and unbelievers came to agree”.
  - nimis: here “very”.
]

// 46
#passage()[
  Vidi namque et allocutus fui, #fol[64] satis interrogavi quomodo qualiterque hoc ei accidit; qui, sicut ab omnibus audiveram, sic retulit mihi; cui dominus episcopus, me vidente, frequenter eleemosynam fecit, qui et testimonium de ipso perhibuit. Quo miraculo Florentini in veritate cognito, licet tunc adversus Pistorienses inimicati valde fuissent ad invicem, cum nimia tamen veneratione, discalceatis pedibus et laneo indumento induti, multi ex eis exinde ad sanctum Jacobum coeperunt venire, maxime mulieres, cum cordis compunctione, sicut caelitus fuerant inspiratae.
][
  / accido _-ere, -cidi_: happen
  / eleemosynam facere: give alms
  / discalceo _-are_: take off the shoes; discalceatus: barefoot
  / laneus _-a, -um_: woollen
  / indumentum _-i, n._: garment
  / compunctio _-onis, f._: contrition
  / caelitus: from heaven
  / inspiro _-are_: inspire
][
  - discalceatis pedibus et laneo indumento induti: barefoot and in wool, the dress of penitents.
  - qui et testimonium de ipso perhibuit: the bishop too bore witness about the boy.
]

// 47
#passage(new-paragraph: true, head: [The dove · §§ 274–277])[
  #sec[274] In diebus illis aliud miraculum, tam pium, tam gloriosum, factum est a Domino, de quo, qui digne meditari voluerit, satis nosse poterit quod pertineat ad aedificationem omnium ad beati Jacobi curiam venientium, cunctorumque Christianorum fidelium. Puella denique quaedam de agro Pitacio, cum quadam die infra tertiam hebdomadam post altaris S. Jacobi consecrationem canapem de horto evelleret, considerans vidit columbam per aërem volantem, et non procul ad se postea venientem et requiescentem.
][
  / pius _-a, -um_: holy, tender
  / aedificatio _-onis, f._: building up, edification
  / curia _-ae, f._: court; here: shrine
  / puella _-ae, f._: girl
  / ager Pitacius: the country of Piteccio (my identification; compare Castrum Pitecium, § 263)
  / infra _+ acc._: within
  / canapis _-is, f._: hemp
  / hortus _-i, m._: garden
  / evello _-ere_: pull up
  / aer _aeris, m._: air
][
  - canapem: the margin says read cannaben, the usual Latin form of the word.
  - ad beati Jacobi curiam venientium: “of all who come to St James’s court”, his shrine.
]

// 48
#passage()[
  Quam cum non longe ante se cerneret, rogavit Dominum et beatum Jacobum, dicens: «Domine, et beate Jacobe, si vera sunt ea quae de te Pistoriae dicuntur, et ea miracula operaris quae Pistorienses asserunt, dona mihi hanc columbam venientem meis in manibus.» Mox ergo columba de loco surrexit in quo quiescebat, quae, mitis ac mansueta, quasi multo jam tempore domestica, venit ad eam; quam sic manibus accipiens \[tenebat\], acsi corpus inanimatum fuisset. Quid tamen egit puella? Portavit illam ad domum suam, ostendit patri, et indicavit ei omnia, omnibusque qui erant ex ipsa familia, quonam modo columba suis in manibus devenerat.
][
  / dono _-are_: give
  / mitis _-e_: gentle
  / mansuetus _-a, -um_: tame
  / domesticus _-a, -um_: tame, of the house
  / inanimatus _-a, -um_: lifeless
  / indico _-are_: tell
  / familia _-ae, f._: household
  / quonam modo: how
][
  - \[tenebat\]: added in brackets by the editor.
  - acsi corpus inanimatum fuisset: the dove lay still in her hands as if it were dead.
]

// 49
#passage()[
  #sec[275] Quidam ex eis dicebant: «Occidatur, ut manducemus illam.» Quidam alii subclamabant: «Non interficiatur, sed abire permittatur.» Laxavit itaque manum puella, ut videret quid ageret. Ipsa columba, quae de manu illius egrediens descendit, et gallinis colligentibus escam se admiscuit, nec umquam postea de domo exibat, sed sic associata cum illis manebat, tamquam si cum eis mansisset per multa et longa tempora.
][
  / manduco _-are_: eat
  / subclamo _-are_: cry out in answer
  / laxo _-are_: loosen, open
  / gallina _-ae, f._: hen
  / esca _-ae, f._: food
  / admisceo _-ere_: mix with
][
  - Ipsa columba, quae … descendit: the relative clause takes over the sentence, so that ipsa columba has no verb of its own.
]

// 50
#passage()[
  Admirantes autem omnes admiratione non modica pro tanta mansuetudine jam dictae columbae, quae siquidem usque ad ipsum diem non domestica sed agrestis fuerat, euntes ierunt ad sacerdotem ejusdem villae, studentes ei hoc factum denuntiare. Proinde sacerdos patri et puellae salubrius et utilius consilium dedit, sicut more suo divinitus impositum fuit: «Die», inquit, «Dominico ad dominum nostrum episcopum pariter pergamus, et sicut ipse nobis dixerit, sic inde faciamus.»
][
  / mansuetudo _-inis, f._: tameness
  / siquidem: since indeed
  / agrestis _-e_: wild
  / villa _-ae, f._: village
  / studeo _-ere_: be eager
  / salubris _-e_: wholesome
  / impono _-ere, -posui, -positum_: lay on; here: inspire
][
  - euntes ierunt: a Biblical idiom, “they went”.
  - sicut more suo divinitus impositum fuit: “as had been inspired from heaven in its own way”.
]

// 51
#passage()[
  Euntes igitur die Dominica Pistoriam, repraesentaverunt domino episcopo columbam, dum in honorem S. Jacobi devotissime cum suis canonicis celebraret Missam super sacrosanctum altare quod in ejus honore consecratum fuerat. Audita vero praesul per ordinem causa, suscepit columbam, et super murum cancelli qui est circa altare S. Jacobi posuit illam; in quo loco mansit per tres hebdomadas, quae numquam inde decedebat, nisi quod aliquando et rarissime per ecclesiam volabat; sed semper et absque dilatione ad pristinum locum redibat, ibique mitis, humilis, simplex et mansueta sedulo manebat; escas autem aut vix aut raro rostro colligebat.
][
  / sacrosanctus _-a, -um_: most holy
  / praesul _-is, m._: bishop
  / murus _-i, m._: wall
  / cancellus _-i, m._: screen, rail (round an altar)
  / decedo _-ere_: go away
  / raro: seldom
  / rostrum _-i, n._: beak
][
  - simplex: compare Matthew 10:16, simplices sicut columbae, “harmless as doves”.
]

// 52
#passage()[
  #sec[276] Sed Lucenses et alii forenses pennas gutturis ejus avellentes pro devotione secum deferebant, et pro signo iis qui non viderunt ostendebant; ab injuriis etiam numquam se defendebat, cujus jam guttur a vulsione pennarum decorticatum erat. Tamdiu sic incaute factum est istud, quamdiu persolvit naturae debitum: et nihil mirum; quomodo namque vivere poterat avis animata, quae vix escam carpebat et nihil penitus dormiebat?
][
  / forensis _-is, m._: outsider, stranger
  / penna _-ae, f._: feather
  / avello _-ere_: pluck out
  / injuria _-ae, f._: wrong, harm
  / vulsio _-onis, f._: plucking
  / decortico _-are_: strip bare
  / incaute: carelessly
  / persolvo _-ere, -solvi_: pay
  / debitum naturae: the debt of nature, death
  / animatus _-a, -um_: living
][
  - pro devotione: “out of devotion”, as relics.
  - tamdiu … quamdiu: “until it paid the debt of nature”, until it died.
]

// 53
#passage()[
  Gens quidem die noctuque undique concurrebat, eamque vicissim venientes vexabant; in nocte semper vigiliae fiebant, clerus et populus altis vocibus Domino jubilabant, luminaria plurima illic incessanter ardebant. Quomodo ergo qualiterve vivere poterat, quae a tanto strepitu numquam cessabat, sed quasi pro custodia semper ibi manebat? De cujus itaque decessu cunctus clerus et populus pariter dolentes, quia dolendum fuerat valde, consilio inito, corium simul et pennas ejusdem sursum in ecclesia suspendere ad indicium venientium.
][
  / vicissim: in turn
  / jubilo _-are_: shout for joy, sing
  / incessanter: unceasingly
  / ardeo _-ere_: burn
  / custodia _-ae, f._: guard, watch
  / decessus _-us, m._: departure, death
  / doleo _-ere_: grieve
  / consilium inire: take counsel
  / corium _-ii, n._: skin, hide
][
  - quae a tanto strepitu numquam cessabat: “which never had rest from so much noise”.
  - suspendere: the main verb is missing; the writer means suspenderunt, “they hung up”.
]

// 54
#passage()[
  Quid potuit esse dulcius, quid convenientius in tanto et tali negotio, hoc admirabili signo quod nobis ostendere dignatus est omnipotens Deus? Non opus est quidquam de jam dicta columba plura referre, quam quidem videbant omnes illuc venientes aperte et manifeste. Unde non solum laici vel clerus ejusdem civitatis, sed multi religiosi, abbates et priores, clerici et laici abunde° testimonium veraciter inde possunt perhibere; nec non et ego testimonium perhibeo, testis utique verax atque fidelis, qui eam per integram hebdomadam oculis meis vidi, et manibus in veritate tetigi.
][
  / conveniens _-entis_: fitting
  / negotium _-ii, n._: affair
  / opus est: there is need
  / manifeste: plainly
  / abbas _-atis, m._: abbot
  / abunde: abundantly
  / integer _-gra, -grum_: whole
  / tango _-ere, tetigi_: touch
][
  - #pr[ab unde].
  - hoc admirabili signo: the ablative of comparison after dulcius and convenientius.
  - oculis meis vidi, et manibus … tetigi: after 1 John 1:1, “what we have seen with our eyes … and our hands have handled”.
]

// 55
#passage()[
  #sec[277] In praefata ecclesia multi contracti, multi languidi et infirmi diversarum infirmitatum jacent, Domini misericordiam pariter expectantes; ibique mulier quaedam paupercula nimisque infirma, ab aliis infirmis semota, in angulo ecclesiae jacebat, et, nescio qua occasione, a custodibus derelicta. Factum est autem ut ipsa morti appropinquaret; et, nullo eam vidente, columba quae circa altare S. Jacobi morabatur inde surrexit, et usque ad mulierem vicinam morti contra solitum volavit, ac supra corpus illius se ponens quievit.
][
  / infirmus _-a, -um_: sick
  / semoveo _-ere, -movi, -motum_: set apart
  / angulus _-i, m._: corner
  / occasio _-onis, f._: occasion, reason
  / vicinus _-a, -um + dat._: near to
  / solitum _-i, n._: what is usual; contra solitum: against its habit
][
  - The sick lay in the church day and night, waiting to be healed, as at other shrines of the time.
]

// 56
#passage()[
  Illi vero qui aderant, considerantes columbam languidae mulieri associatam, admirantes valde concurrerunt ad eam, cupientes nosse cur se illuc diverterat; et cognoverunt quod non cognoscebant, videlicet aegram proxime morituram. Accedentibus autem turbis, columba recessit, et ad locum suum juxta altare rediit. Elevantes igitur inde cum grabato languidam, portaverunt eam foras ecclesiam; quae post paululum fuit mortua, et honorifice sepulta; quam quidem, prout credimus, nisi columba monstrasset, nemo morientem vidisset.
][
  / diverto _-ere, -verti_: turn aside
  / grabatus _-i, m._: pallet, mat
  / foras _+ acc._: out of
  / paululum: a little while
  / sepelio _-ire, -ivi, sepultum_: bury
  / prout: as
  / monstro _-are_: show
][
  - portaverunt eam foras ecclesiam: they carried her out of the church, so that she should not die inside it (my reading).
  - fuit mortua: the compound tense with fuit, for mortua est.
]

// 57
#passage(head: [Chapter III \ The nun of S. Pietro de Campaliana · § 278])[
  #sec[278] Aliud itidem miraculum charitati vestrae declarare cupio. In monasterio S. Petri de Campaliana quaedam sanctimonialis erat, quae totum latus sinistrum ita perdiderat quod non pedibus sed manibus miserabiliter incedebat, natesque per terram trahebat: planta quidem pedis #fol[65] a dorso, et dorsum in loco plantae conversum fuerat, nec non et digiti pedum a calcaneo, et calcaneus in locum digitorum vertebatur; talus quoque in inferiori parte corporis locum inverterat, in loco videlicet ubi planta manere solebat.
][
  / itidem: likewise
  / charitas _-atis, f._: love; charitas vestra: you, beloved
  / sanctimonialis _-is, f._: nun
  / sinister _-tra, -trum_: left
  / incedo _-ere_: go, move along
  / planta _-ae, f._: sole
  / dorsum _-i, n._: back; here: the top of the foot
  / converto _-ere, -verti, -versum_: turn round
  / calcaneus _-i, m._: heel
  / inferior _-ius_: lower
  / inverto _-ere, -verti_: turn upside down, change
][
  - Her foot was turned back to front: sole where the top should be, toes where the heel should be.
]

// 58
#passage()[
  Licentia igitur accepta ab abbatissa sua, ad oratorium S. Jacobi venit, ibique per triduum mansit, et non liberata ad coenobium suum rediit. Quae cum sero ante completorium ante altare S. Petri reverenter oraret, et in ipsa oratione recordaretur miraculorum beati Jacobi, omnia membra Dominus in suo loco repente restituit meritis ipsius Apostoli. Sorores autem quae tunc in claustro erant illico cucurrerunt ad sonitum ossium crepitantium. Habita igitur iterum licentia ab abbatissa sua, properavit et rediit ad agendum Deo et beato Apostolo debitas gratias.
][
  / coenobium _-ii, n._: convent
  / sero: in the evening
  / completorium _-ii, n._: compline, the last office of the day
  / reverenter: reverently
  / claustrum _-i, n._: cloister
][
  - As in the story of the mother in § 270, the healing comes only after she has gone home.
]

// 59
#passage()[
  Monacham vidi et allocutus fui, et de hac re satis interrogavi, ac signa liberationis ostendit mihi; et ideo haec fiducialius scripsi. Et ut verius credi possit, eadem abbatissa quae jam dictam monacham in monasterium susceperat, nomine Fabronia, quae nunc est monasterii S. Petri majoris Pistoriensis abbatissa, frequenter retulit mihi de contractione sua cuncta quae audieram signa, qualiterque miserabiliter incedebat.
][
  / monacha _-ae, f._: nun
  / fiducialiter: confidently
  / contractio _-onis, f._: crippling
][
  - S. Petri majoris Pistoriensis: S. Pietro Maggiore at Pistoia; the abbess had moved there from the convent at Campaliana.
  - retulit mihi … cuncta quae audieram signa: “she told me all the signs (of her crippling) that I had heard of”.
]

// 60
#passage(new-paragraph: true, head: [A boy from Bologna, and the blind · § 279])[
  #sec[279] Praeterea puer quidam de episcopatu Bononiensi, totus fere contractus, ad memoriam beati Jacobi fuit a matre ductus, ut per merita ipsius Deus omnipotens ei subvenire dignaretur, utpote \[qui\] multis aliis misericorditer subvenit. Tandem, misericordia Domini cooperante, reddidit filium matri suae sanum et incolumem.

  Caecos etiam de episcopatu Florentino et de diversis aliis partibus haud dubie multos illuminavit, multosque languidos et paralyticos ad se venientes curavit.
][
  / utpote qui: inasmuch as he
  / coopero _-are_: work with
  / caecus _-a, -um_: blind
  / curo _-are_: heal
][
  - \[qui\]: added in brackets by the editor.
  - fuit … ductus: for ductus est.
  - Caecos …: a paragraph without a number in the printing. The subject of illuminavit and curavit is God or James.
]

// 61
#passage(new-paragraph: true, head: [The cripple from Monte Bono, and others · §§ 280–282])[
  #sec[280] Post haec autem et alia innumera miracula, me praesente, factum° est et aliud miraculum. Cum igitur ipso anno quo in honorem S. Jacobi altare consecratum fuit cum monachis S. Bartholomaei de burgo Pistoriensis civitatis tertio Nonas Septembris ad celebrandas vigilias quadam die sero perrexi, nec non et populo cuncto ejusdem parochiae, lampadibus et cereis accensis, et cantato responsorio, factaque oratione, sicut mos est, quidam contractus, qui gratia recuperandae sanitatis illuc° venerat, repente surrexit.
][
  / innumerus _-a, -um_: countless
  / monachus _-i, m._: monk
  / burgus _-i, m._: suburb
  / tertio Nonas Septembris: 3 September
  / parochia _-ae, f._: parish
  / responsorium _-ii, n._: responsory
  / mos _moris, m._: custom
  / gratia _+ gen._: for the sake of
][
  - #pr[sanctum] and #pr[illud].
  - The cum clause (Cum igitur … perrexi) is never finished; the main verb is surrexit, with a new subject.
  - S. Bartholomaei de burgo: the monks of S. Bartolomeo, in the suburb of Pistoia, came to keep the vigil with their parish.
]

// 62
#passage()[
  Et coram multitudine diversarum gentium de longinquis partibus venientium, clericorum, virorum simul ac mulierum, extensis manibus et pedibus, qui prius contracti fuerunt per viginti annos, prout ipse et omnes noti ejus testabantur, ante altare S. Jacobi apostoli erectus venit; quem super cancellos illico posuere, ut se omni populo liberatum ostenderet; et, brachiis sursum erectis manibusque extensis, se gerendo hinc et illinc, omnibus qui aderant gratanter ostendit, cujus quidem manus et brachia sicca erant et arida. Erat autem jam dictus invalidus de Florentino episcopatu, videlicet de Monte Bono; huic enim miraculo et ego interfui. Tunc ergo omnes gratias egimus Domino, qui tanta dignatus est operari per Apostolum suum.
][
  / noti _-orum, m._: acquaintances
  / testor _-ari_: bear witness
  / cancelli _-orum, m._: screen, rails
  / posuere: they put (for posuerunt)
  / gero _-ere_: carry; se gerere: here: turn about (see notes)
  / hinc et illinc: this way and that
  / Mons Bonus: Monte Bono, in the diocese of Florence
  / intersum _-esse, -fui + dat._: be present at
][
  - se gerendo: the margin suggests gyrando, “turning round”.
  - The old chapter titles call him “a Florentine from Monte Bono, crippled and withered for twenty years”.
]

// 63
#passage()[
  #sec[281] Eadem quoque nocte, peractis vigiliis, et remeantibus ad propria clericis, alterum contractum qui aderat, ut ab adstantibus audivi, simili modo sanavit; qui ad altare veniens piissimo Domino cum omnibus qui aderant gratias egit.

  Ipsa vero nocte cuidam mulieri de civitate Pistoria manum reddidit, prout audivi; non erat autem mulier in ecclesia quando eam sanavit, sed in domo sua S. Jacobum exoravit, ibique ei subvenit.
][
  / sano _-are_: heal
  / adsto _-are_: stand by
  / reddo _-ere, reddidi_: give back
][
  - The second paragraph has no number in the printing.
  - The healed hand is the subject of the old title Miraculum de sanata in manu.
]

// 64
#passage()[
  Quanti sunt debiles, et claudi, caeci atque contracti, paralytici et morbidi, qui concurrunt ad oratorium beati Jacobi gratia recuperandae sanitatis, quibus Deus misericordiam suam reservat, et in sinu suo continet, quam eis postea vel in medio itineris vel ad propria remeantibus ostendit! Quosdam enim sanat, quosdam a doloribus liberat, quosdam illuminat, quosdam extendit, quosdam languoribus curat; innumerabiles enim sunt illi qui veniunt ad referendas Deo gratias, sanitate recepta. Vere multa super his illic crebro et alibi fiunt miracula, referentibus plebanis, presbyteris, clericis, multisque laicis asserentibus, ita quod sic et sic, tali die, factum est in terra mea de tali et tali aegro, masculo vel femina: unde difficillimum est scribere omnia.
][
  / debilis _-e_: weak, disabled
  / claudus _-a, -um_: lame
  / morbidus _-a, -um_: sick
  / reservo _-are_: keep in store
  / sinus _-us, m._: bosom
  / extendo _-ere_: stretch out (crippled limbs)
  / crebro: often
  / masculus _-i, m._: male
][
  - Another paragraph without a number.
  - sic et sic, tali die … de tali et tali aegro: the writer reports the form of the many reports he received: “thus and thus, on such a day, it happened in my district to such and such a sick man or woman”.
]

// 65
#passage()[
  #sec[282] Quidam daemoniacus illuc venit, ibique sanitatem accepit, de cujus corpore Dominus amore S. Jacobi daemonium effugavit. Hoc a multis audivi; sed, domino et venerabili Actone episcopo mihi referente, magis ac magis fiducialiter scripsi. In eadem quoque ecclesia vidi frequenter quemdam puerum, cruribus exstensis et a natibus separatis, signis ab utraque parte natium apparentibus quomodo prius cohaerebant sibi; sed quoniam adeo subtilia erant quod vix tantummodo videbantur in eis ossa, nisi pelle et paucissima carne cooperta, nondum erectus ambulare poterat.
][
  / daemonium _-ii, n._: demon
  / effugo _-are_: put to flight
  / cohaereo _-ere_: stick together
  / subtilis _-e_: thin
][
  - signis … apparentibus quomodo prius cohaerebant sibi: “with marks showing on both buttocks where (his legs) had grown to them before”.
  - quod vix tantummodo videbantur in eis ossa: his legs were so thin that there seemed to be only bone in them, covered with skin and very little flesh.
]

// 66
#passage(new-paragraph: true, head: [The writer’s mule and the low door · §§ 283–284])[
  #sec[283] Cum de mirabilibus gloriosissimi Apostoli huc usque Pistoriae scripsissem, meque Pisas oporteret redire, deveni juxta ecclesiam S. Martini in Monte Culio sitam, quae quatuor milliariis distat ab urbe Pistoria. Vidi equos in monte stratos, caepique mulieres de monte vocare, de illis interrogans qui equos in montem duxerant, quibus quidem me associare cupiebam. Tunc mula super quam sedebam repente duxit me per angustum tramitem inter Casinulum et Casellam quae inibi erat, me utrisque manibus lorum freni retrahente prout poteram; sed hanc retrovertere non valebam.
][
  / huc usque: up to this point
  / Pisae _-arum, f._: Pisa
  / sterno _-ere, stravi, stratum_: spread; equus stratus: saddled horse
  / associo _-are_: join
  / trames _-itis, m._: path
  / casinula _-ae, f._: little hut
  / casella _-ae, f._: small house
  / lorum _-i, n._: strap, rein
  / frenum _-i, n._: bridle
  / retraho _-ere_: draw back
  / retroverto _-ere_: turn back
][
  - caepique: a medieval spelling of coepique.
  - Cum … huc usque Pistoriae scripsissem: the writer had been at Pistoia writing the miracles down.
  - inter Casinulum et Casellam: “between a hut and a small house”; the writer seems to use them as names, but they are Italian words (casino, casella).
]

// 67
#passage()[
  Cum igitur sic subito in tam strictissimo loco me coarctatum cognovissem, retroque redire non possem, nec a dextris vel sinistris descendere, et trabeculae non longe a terra Casinulae et Casellae cohaererent, ita quod inde non poteram nisi flexo corpore transire, timebam, quia timendum erat duplici timore: tum quod ab aliqua parte nequibam descendere, tum ne caput trabeculas percutiens eliderem.
][
  / subito: suddenly
  / strictus _-a, -um_: narrow
  / coarcto _-are_: hem in
  / a dextris, a sinistris: on the right, on the left
  / trabecula _-ae, f._: small beam
  / flecto _-ere, flexi, flexum_: bend
  / duplex _-icis_: double
  / elido _-ere_: dash, crush
][
  - tam strictissimo: a superlative strengthened again, “so very narrow”.
  - trabeculae … cohaererent: beams joined the hut and the house, not far above the ground.
]

// 68
#passage()[
  #sec[284] Insuper autem multo magis timui, quoniam mula gressus ad ostium stabuli parvissimum, quod erat juxta ecclesiam, festinanter dirigebat, per quod se velle ingredi demonstrabat: altitudo namque limitaris ostioli non major erat quam altitudo mulae cum sella quam ipse sedebam. Ad quod cum mula appropinquaret, et ex ingressu jam certus essem, et metus ac timor multo plus mihi succresceret, meditabar in corde meo, dicens: «Descendere non valeo, adjutorem non habeo, trabeculas timeo, sub quas transire nequeo nisi corpore flexo, nec #fol[66] etiam redire retro.»
][
  / gressus _-us, m._: step
  / ostium _-ii, n._: door; ostiolum _-i, n._: little door
  / stabulum _-i, n._: stable
  / parvissimus _-a, -um_: very small (for minimus)
  / festinanter: hurriedly
  / limitaris _-e_: of the threshold; here: of the doorway
  / altitudo _-inis, f._: height
  / sella _-ae, f._: saddle
  / certus _-a, -um + gen._ or _ex_: sure of
][
  - sella quam ipse sedebam: “the saddle on which I sat”, with an accusative.
  - Descendere non valeo …: four short clauses ending in -eo, a rhyme of fear.
]

// 69
#passage()[
  Confidenter rogavi Dominum et beatum Jacobum: «Domine Deus», inquiens, «et S. Jacobe apostole, adjuva me.» Hoc dicto, cum tanta suavitate transivi per medium ostii stabuli quod etiam nec capillum quidquam tangere sensi; sed sic mihi fuit sufficiens introitus ostioli, tamquam si transissem per amplissimas portas cujuslibet civitatis. At ubi me esse in stabulo cognovi, mox de mula descendi, manibusque frenum comprehendi, mulam exinde extraxi, ac pedibus, flexo capite, exii; sella quoque mulae liminare ostii in egressu tetigit, et latitudinem utriusque lateris, a dextris videlicet et sinistris; et sic a summo usque deorsum mula ostium replevit. Sic ergo, ut audistis, me virtus Dei omnipotentis facile liberavit per merita gloriosa apostoli sui sanctissimi Jacobi. Ipsi laus et gloria in secula seculorum. Amen.
][
  / suavitas _-atis, f._: gentleness, ease
  / capillus _-i, m._: hair
  / sufficiens _-entis_: enough
  / amplus _-a, -um_: wide
  / extraho _-ere, -traxi_: draw out
  / liminare _-is, n._: lintel
  / egressus _-us, m._: going out
  / latitudo _-inis, f._: breadth
  / summum _-i, n._: top
  / repleo _-ere, -plevi_: fill
][
  - nec capillum quidquam tangere sensi: “I felt not a hair (of mine) touch anything”.
  - On the way out, on foot and bent double, he saw how exactly the mule and saddle filled the doorway.
]

// 70
#passage(new-paragraph: true, head: [Bujamonte and the needle · §§ 285–286])[
  #sec[285] Supremo regi, regum Domino, et salvatori nostro Jesu Christo, qui dignatus est de intemerata Virgine nasci, et ex ea carnem assumens humanam, pro salute humani generis non dubitavit manibus tradi nocentium et crucis subire tormentum, immensas cum jubilo gratias referamus, quoniam mirabili suae divinitatis virtute mirabile novumque nuper miraculum, meritis beatissimi Jacobi exigentibus, voluit declarare; quod tacito sermone praetermittendum non est, sed inter cetera quae Deus est per eumdem Apostolum operatus miracula celebri memoria recolendum est merito, quia non debet civitas abscondi super montem posita, nec lucerna ardens sub modio delitere.
][
  / intemeratus _-a, -um_: undefiled
  / genus _-eris, n._: race
  / nocens _-entis_: guilty, wicked
  / tormentum _-i, n._: torture
  / jubilum _-i, n._: rejoicing
  / divinitas _-atis, f._: divinity
  / recolo _-ere_: recall, keep in memory
  / merito: rightly
  / lucerna _-ae, f._: lamp
  / modius _-ii, m._: bushel
  / deliteo _-ere_: lie hidden
][
  - My impression: the style changes here, with longer and more polished periods; the miracle is also much later (see § 286).
  - non debet civitas abscondi …: Matthew 5:14–15, “a city that is set on a hill cannot be hid; neither do men light a candle and put it under a bushel”.
  - delitere: the margin suggests delitescere.
]

// 71
#passage()[
  #sec[286] Cum itaque quidam Pistoriensis juvenis, Bujamonte nomine, Veneris die sancto, id est sexta feria qua Jesus Christus, Dei filius, pro nobis peccatoribus crucis patibulum sumpsit, dieque tertia resurrexit, desiderabili appetitu, prout moris est juvenilis, caenaret, morsellum quemdam panis, in quo acus quaedam ferrea, eo prorsus inscio, sinistro fortuitu latitaret, ex improviso° transglutiens, eum acriter in gutture versatum persensit.
][
  / juvenis _-is, m._: young man
  / Veneris dies: Friday; Veneris dies sanctus: Good Friday
  / patibulum _-i, n._: cross, gallows
  / appetitus _-us, m._: appetite
  / juvenilis _-e_: youthful
  / caeno _-are_: dine (ceno)
  / morsellum _-i, n._: morsel
  / prorsus: wholly
  / inscius _-a, -um_: unaware
  / fortuitus _-us, m._: chance
  / latito _-are_: lie hidden
  / ex improviso: unexpectedly
  / transglutio _-ire_: swallow
  / verso _-are_: turn
  / persentio _-ire, -sensi_: feel deeply
][
  - #pr[improvisu].
  - sumpsit: the margin suggests subiit, “underwent”.
  - morsellum: the editor explains it as “a piece of bread”, from the Italian morsello, which means the same; other medieval writers use it too (Du Cange), perhaps from Latin morsus, “a bite”.
  - desiderabili appetitu … caenaret: he ate eagerly, as young men do, on Good Friday.
]

// 72
#passage()[
  Sicque intolerabili puncturae dolore aliquamdiu tortus et anxiatus, nec non in tanto mortalis periculi metu gravissime constitutus, coepit cum lacrymis beatissimi Jacobi flagitare suffragium; cujus clamore caelum, ut vere credo, per intercessionem Apostoli penetrante, tussi, veluti Deo placuit, juvenis provocatus, cum non modica quantitate cruoris acum evomit; quam, priusquam fuisset intuita, non acum sed quamlibet festuculam vel spinam fore quidem putabatur.
][
  / intolerabilis _-e_: unbearable
  / punctura _-ae, f._: pricking
  / aliquamdiu: for some time
  / anxio _-are_: distress
  / mortalis _-e_: deadly
  / flagito _-are_: demand, beg for
  / suffragium _-ii, n._: support, help
  / intercessio _-onis, f._: intercession
  / penetro _-are_: pierce
  / tussis _-is, f._: cough
  / provoco _-are_: call forth; here: rouse
  / cruor _-oris, m._: blood
  / evomo _-ere, -vomui_: spew out
  / festucula _-ae, f._: little straw
  / spina _-ae, f._: thorn; fishbone
][
  - cujus clamore caelum … penetrante: an ablative absolute: “as his cry pierced heaven”.
  - quam … non acum sed quamlibet festuculam vel spinam fore quidem putabatur: “which, before it had been looked at, was thought to be not a needle but some little straw or thorn”.
]

// 73
#passage()[
  Qui, sic a tam pestifero cruciatu Dei nutu et S. Jacobi precibus liberatus, acum illam continuo apprehendens, capellae S. Jacobi presbytero, et aliis nonnullis praesentibus, domino Bono, venerabili Pistoriensi episcopo, vultu irrigato° lacrymis praesentavit; sicut ego ipse oculis meis vidi, et rei eventum, qualiter contigerat°, ab eodem juvene per ordinem plenius intellexi: eadem quippe acus dudum super altare S. Apostoli evidenter pependit° in testimonium tam pretiosi miraculi, longe lateque relatione publica divulgandi.
][
  / pestifer _-era, -erum_: deadly
  / cruciatus _-us, m._: torment
  / nonnulli _-ae, -a_: some
  / Bonus _-i, m._: Bonus, bishop of Pistoia
  / vultus _-us, m._: face
  / irrigo _-are_: wet
  / praesento _-are_: present
  / eventus _-us, m._: outcome
  / dudum: for a long time
  / pendeo _-ere, pependi_: hang
  / relatio _-onis, f._: report
][
  - #pr[irragato], #pr[congerat] and #pr[perpendit].
  - domino Bono: the editor notes that Bonus became bishop of Pistoia in 1186 (from Ughelli’s _Italia sacra_). So this miracle is some forty years later than the others.
  - capellae S. Jacobi presbytero … praesentavit: he showed it to the priest of the chapel and to the bishop.
]

// 74
#passage()[
  Honor Patri almifico, semper sit decus Filio, qui meritis Apostoli opus fecit miraculi. Amen.

  Annus Domini millenus, \
  tumque primus bis centenus, \
  nec non decimo Kalendas \
  fert Aprilis recolendas \
  actor hujus et relator \
  rei gestae exarator.
][
  / almificus _-a, -um_: kindly, life-giving
  / millenus _-a, -um_: thousandth
  / bis centenus: two hundredth
  / decimo Kalendas Aprilis: 23 March
  / recolendus _-a, -um_: to be remembered
  / actor _-oris, m._: doer; here: writer
  / relator _-oris, m._: narrator
  / exarator _-oris, m._: writer (one who “ploughs” the wax tablet)
][
  - The printing gives these rhyming lines as prose; they are set as verse here. The first two are a short rhyming doxology.
  - The verses are hard to construe. The sense seems to be: “The year of the Lord 1201, on the tenth day before the Kalends of April (23 March), … the doer and narrator, the writer of this event (finished it)”.
  - From these lines the editor concluded in his commentary that Contarinus ended his work here, on 23 March 1201.
]

// 75
#passage(head: [Chapter IV \ The runaway horse at the Lucca gate · §§ 287–289])[
  #sec[287] Eodem quoque anno, veniente die solemni et optabili festivitate inclyti et pretiosissimi apostoli Jacobi, cum scutiferi, militaris solatii gloria invitante, prout antiquus longusque terrae mos expetit, cum hastis cursim luderent equitando, puer quidam, filius viri nobilis Gherarduccii quondam Letaminii de Montemurlo juxta rivum qui Umbroncellus vocatur, ex inferiori parte portae Lucensis Pistoriae civitatis, ingentem equum currebat.
][
  / optabilis _-e_: longed for
  / scutifer _-eri, m._: squire, young man at arms
  / solatium _-ii, n._: comfort; here: sport
  / expeto _-ere_: demand
  / hasta _-ae, f._: spear, lance
  / cursim: at a gallop
  / ludo _-ere_: play
  / Montemurlo: Montemurlo, a castle between Prato and Pistoia
  / rivus _-i, m._: stream
  / porta Lucensis: the Lucca gate of Pistoia
  / ingens _-entis_: huge
  / curro _-ere_: run; here: ride at a run
][
  - Eodem quoque anno: “in the same year”; but no year has been named just before, except in the verses at the end of chapter III.
  - militaris solatii gloria invitante: “as the glory of martial sport invited them”: the lance games held on St James’s day.
  - filius … Gherarduccii quondam Letaminii: “son of Gherarduccius, son of the late Letaminius”.
]

// 76
#passage()[
  Qui cum esset tam corpore quam altitudine magnus, et caballina feritate immaniter incitatus, ruptis fraeni ejus habenis, sicut hirundo suo celerrime vehitur advolatu, sic et ipse rabido cursu immoderatae fortitudinis atque velocissimo portabatur. Puer autem, in tam meticuloso et gravissimo personae periculo positus, Apostoli adjutorium flebili vultu et excelsa voce incessabiliter postulans: «Sancte», ait, «Jacobe, adjuva me.» Viri etiam et mulieres, ipsum in tanto discrimine intuentes, dicebant: «Adjuvet te Christus, et sanctus Apostolus, quem tui flagitas adjutorem.»
][
  / caballinus _-a, -um_: of a horse
  / feritas _-atis, f._: wildness
  / incito _-are_: excite
  / habena _-ae, f._: rein
  / hirundo _-inis, f._: swallow
  / advolatus _-us, m._: flight
  / rabidus _-a, -um_: raging
  / immoderatus _-a, -um_: unbounded
  / meticulosus _-a, -um_: frightening
  / flebilis _-e_: tearful
  / excelsus _-a, -um_: loud, high
  / incessabiliter: ceaselessly
  / discrimen _-inis, n._: danger
][
  - fraeni: a spelling of freni.
  - quem tui flagitas adjutorem: “whom you call on as your helper”.
]

// 77
#passage()[
  #sec[288] Ille vero destrarius, daemoniaca, sicuti a quibusdam creditur, appulsus insania, ita currens cum puero, ut superius dicitur, in medio viae publicae quae strata nuncupatur, saltum inaestimabilem et, ut arbitror, inauditum sursum ferociter carpens, bancum, et pannos multos super illud more solito positos ad vendendum, ante ostium domus cujusdam nomine Date de porta Lucensi constructum, in quo diversa mercimoniorum genera venumdantur, et maximum lapidem, solium apothecae praedictae domus, introrsum furiosissime transilivit, puero pariter et equo, utpote° Deo placuit, illaesis penitus remanentibus: illius vero posteriorum pedum impressa vestigia solio memorato satis evidenter apparent.
][
  / destrarius _-ii, m._: war-horse, charger
  / appello _-ere, -puli, -pulsum_: drive
  / strata _-ae, f._: paved road, high street
  / inaestimabilis _-e_: beyond reckoning
  / bancus _-i, m._: bench, stall
  / pannus _-i, m._: cloth
  / venumdo _-are_: sell
  / solium _-ii, n._: threshold (see notes)
  / apotheca _-ae, f._: shop, storeroom
  / introrsum: inwards
  / transilio _-ire, -ivi_: leap over
  / illaesus _-a, -um_: unhurt
  / posterior _-ius_: hind
  / imprimo _-ere, -pressi, -pressum_: press in
][
  - #pr[upote].
  - The editor’s notes: destrarius or dextrarius is a big armoured horse; strata is a paved public road, sometimes the king’s highway; for bancus, “it is clear enough from the context what it means”; solium is perhaps from the Italian soglia, “threshold”, here a high threshold. For all these words he refers to Du Cange’s Glossary.
  - appulsus: the margin suggests impulsus, “driven by a devilish madness, as some believe”.
  - domus cujusdam nomine Date: “of a man called Data”: the name is in the genitive.
  - The horse leapt over the stall with its cloth, which stood before the house, and over the stone threshold into the shop.
]

// 78
#passage()[
  Nec potuit hic destrarius unde transierat ullo modo regredi, sed aliunde per amplum ostium domus ab hominibus est foras eductus, gratias Deo et beato Jacobo gratanter agentibus, qui per sui Apostoli merita puerum et equum divinae virtutis potentia conservavit indemnes.
][
  / regredior _-i_: go back
  / aliunde: from elsewhere, by another way
  / foras: out
  / educo _-ere, -duxi, -ductum_: lead out
  / conservo _-are_: keep
  / indemnis _-e_: unharmed
][
  - The horse could not get out the way it had come in: a proof of how impossible the leap was.
]

// 79
#passage()[
  Altitudo autem instrumentorum quae ad opus rerum venalium inibi sunt composita, subter quibus equus idem prosiliit, #fol[67] quam parva sit, non est oblivioni tradendum: spatium enim a pertica, a qua quaedam venalia, cerei scilicet aliaque nonnulla, tunc dependebant, usque bancum ex septem semissibus minus fere una uncia constat; storiumque namque, lignis desuper et acutis firmiter confixum, quod ante apothecam mansionis ejusdem ad arcendum fervorem solis nec non impetus aquarum et imbrium est constructum, a solo terrae distat solummodo tribus brachiis et dimidio; longitudo nempe saltus ipsius animalis decem et octo pedum, diligenti studio mensuratorum, spatium capit, veluti juxta mensuram mensum est.
][
  / venalis _-e_: for sale
  / subter _+ abl._: under
  / prosilio _-ire, -silui_: leap forward
  / pertica _-ae, f._: pole
  / dependeo _-ere_: hang down
  / semis _-issis, m._: half (a foot)
  / uncia _-ae, f._: inch
  / storium _-ii, n._: awning
  / configo _-ere, -fixi, -fixum_: fasten
  / mansio _-onis, f._: house
  / arceo _-ere_: keep off
  / imber _-bris, m._: rain
  / brachium _-ii, n._: arm; an ell (a measure)
  / pes _pedis, m._: foot
  / mensuro _-are_: measure
  / metior _-iri, mensus_: measure
][
  - The measurements, as I read them: from the pole on which candles and other goods hung down to the stall was a little less than seven half-feet; the awning over the front of the shop was only three and a half ells above the ground; the leap was eighteen feet long.
  - brachium: the editor explains that the Italians commonly use it as a measure for the ell, as he explained more fully in his commentary on Blessed Antony of L’Aquila (26 July).
  - storiumque namque: two connecting words where one would do.
]

// 80
#passage()[
  #sec[289] Tam miram rem et admiratione dignam vix aut numquam nostris audivimus temporibus huc usque uspiam evenisse, quod tantum animal, sic corpulentum et magnitudine grande, tam angustum, periculosum et implicitum locum, simul cum puero super ipsum sedente, intactum transegerit et impune. Sed quis Deus magnus, sicut Deus noster? Ipse est Deus qui facit mirabilia solus; ipse namque, licet sit magnus in magnis, mirabilia tamen quotidie in minimis operatur.
][
  / corpulentus _-a, -um_: bulky
  / implicitus _-a, -um_: tangled, cluttered
  / intactus _-a, -um_: untouched
  / transigo _-ere, -egi_: pass through
  / impune: without harm
][
  - quis Deus magnus, sicut Deus noster?: Psalm 76:14; qui facit mirabilia solus: Psalm 71:18 and 135:4.
  - magnus in magnis … in minimis: great in great things, yet working wonders daily in the smallest.
]

// 81
#passage()[
  Laetentur ergo, fratres, clerus et populus Pistoriae civitatis cum omni episcopatu, et gaudio magno gaudeant in immensum; quoniam tantum et talem nobis Patronum largiri dignatus est Jesus Christus: quia ejus patrociniis tota civitas illustratur, ejusque pia intercessione hoc miraculum, vidente innumera gentium multitudine, noviter ac mirabiliter declaravit. Ipsi quoque laudes et gratias debitas semper agere studeamus, apud quem nihil impossibile reperitur: cui est honor, decus et imperium sine fine manenti in secula seculorum. Amen.
][
  / in immensum: beyond measure
  / patronus _-i, m._: patron
  / largior _-iri_: bestow
  / illustro _-are_: make famous
  / intercessio _-onis, f._: intercession
][
  - The subject of declaravit is Christ.
  - cui … sine fine manenti: “to him who remains without end”.
]

// 82
#passage(new-paragraph: true, head: [Romeus under the beech · §§ 290–291])[
  #sec[290] Quod magnus sit Dominus et laudabilis nimis, et magnitudinis ejus non sit finis, ore Davidico voce dulcisona praecantatur. Nos etiam per multa et innumera miracula, quae ipse in Sanctis suis hodierna die dignatus est operari, satis evidenter audimus, et oculis corporeis intuemur; inter quae miraculum quoddam, quod non est silentio transeundum, Jesus Christus per sui Apostoli Jacobi merita mundo voluit declarare.
][
  / laudabilis _-e_: praiseworthy
  / magnitudo _-inis, f._: greatness
  / Davidicus _-a, -um_: of David
  / dulcisonus _-a, -um_: sweet-sounding
  / praecanto _-are_: sing
  / hodiernus dies: the present day
  / corporeus _-a, -um_: bodily
  / transeo _-ire_: pass over
][
  - magnus Dominus et laudabilis nimis, et magnitudinis ejus non est finis: Psalm 144:3, “sung by the mouth of David”.
]

// 83
#passage()[
  Nam homo quidam, Romeus nomine, filius Marinellini de Brandeglio, cum in Versilia biennio perstitisset, in festivitate S. Mariae Magdalenae ad locum qui dicitur Vallis bona, ubi argentum foditur, proficiscens per montem quemdam ad findendam incisam fagum pro sustentandis cryptis terrarum, ne ruerent, ubi vena argentea reperta fuerat, festinanter ascendit; quae, ictu securis contra ferientem commota, ipsum per diruta montis periculose versando usque ad alteram fagum quae incisa non erat ruinosissime volutavit.
][
  / Brandeglium _-ii, n._: Brandeglio, in the hills north of Pistoia
  / Versilia _-ae, f._: Versilia, the coast and hills north of Lucca
  / biennium _-ii, n._: two years
  / persto _-are, -stiti_: stay
  / argentum _-i, n._: silver
  / fodio _-ere_: dig, mine
  / findo _-ere_: split
  / incido _-ere, -cidi, -cisum_: cut into
  / fagus _-i, f._: beech
  / crypta _-ae, f._: tunnel, gallery
  / vena _-ae, f._: vein
  / argenteus _-a, -um_: of silver
  / securis _-is, f._: axe
  / ferio _-ire_: strike
  / diruta _-orum, n._: steep broken ground
  / ruinose: headlong
  / voluto _-are_: roll
][
  - in festivitate S. Mariae Magdalenae: 22 July, three days before St James’s day. The old chapter title calls him “a peasant of Brandeglio in the county of Pistoia”.
  - ad findendam incisam fagum: to split a beech that had already been cut, for props to hold up the galleries of the mine.
  - quae, ictu securis … commota: the tree, set moving by the blow of the axe, swung against the man who struck it and rolled him down the slope.
]

// 84
#passage()[
  #sec[291] Is vero, inter utramque fagum capite arctius intrusus, per medium fere diem ibi fortiter adstrictus crudeli tormento affectus permansit; sed tam in ruinae quam coarctationis flagitio, Dei et beatissimi Jacobi apostoli patrocinio saepius expetito, et clamore dudum passi poenam quorumdam virorum a loco milliariis° ferme duobus distantium aures, ut Deo placuit, reverberante, octo ex illis, sciscitati° quidnam esset, illuc velociter cucurrere.
][
  / arcte: tightly
  / intrudo _-ere, -trusi, -trusum_: thrust in
  / adstringo _-ere, -strinxi, -strictum_: bind fast
  / afficio _-ere, -feci, -fectum_: affect, afflict
  / ruina _-ae, f._: fall
  / coarctatio _-onis, f._: squeezing
  / flagitium _-ii, n._: shame; here: torment
  / expeto _-ere, -ivi, -itum_: seek
  / reverbero _-are_: strike back, echo against
  / sciscitor _-ari_: ask
  / cucurrere: they ran (for cucurrerunt)
][
  - #pr[militiariis] and #pr[scitati].
  - clamore dudum passi poenam … aures … reverberante: “as the cry of the man who had long been suffering struck the ears of some men two miles away”.
]

// 85
#passage()[
  Unus autem eorum qui processerunt, hunc videns sic morantem in terra, prae timore cecidit semivivus; ceteri vero, ad afflictum pergentes, interrogare coeperunt quomodo id ei acciderat. Hic, voce debili casum enarrans, Dei Apostolique auxilium et illorum lacrymabiliter postulabat. Qui, divino et apostolico nomine invocato, arborem illam viriliter capientes sursumque trahentes, adeo summoverunt quod ipse tantum periculum per Apostoli merita, cooperante potentia Salvatoris, evasit.
][
  / procedo _-ere, -cessi_: go forward
  / semivivus _-a, -um_: half dead
  / afflictus _-i, m._: the sufferer
  / casus _-us, m._: fall, accident
  / lacrymabiliter: tearfully
  / viriliter: manfully
  / summoveo _-ere, -movi_: move away
][
  - The sight was so terrible that one of the rescuers fainted.
]

// 86
#passage()[
  Fagus autem tam ingens erat quod parum vel nihil possent eam viri sexaginta movere, nisi Deus esset cum eis, sicut fuit cum illis octo, qui vires suas, addita Christi virtute, in arborem exercuere. Cuncta vero praemissa intellexi ab eo plenius et audivi qui periculum memoratum incurrerat. Laudes ergo et gratias omnipotenti Domino referamus, cui omnia possibilia sunt et erunt in secula seculorum. Amen.
][
  / exerceo _-ere, -ui_: exert; exercuere: for exercuerunt
  / praemitto _-ere, -misi, -missum_: say before
  / incurro _-ere, -curri_: run into
][
  - The writer again names his witness: the man himself.
]

// 87
#passage(new-paragraph: true, head: [Milo of Savignano, dragged and burned · §§ 292–296])[
  #sec[292] Cum quidam, Milo nomine, filius quondam Fidenrichi, de villa quae dicitur Savignanum, districtus Pratensis, coram domino Rodulpho comite, Potestate Pratensium, praetextu cujusdam excessus accusatus fuerit a quibusdam, idem dominus Rodulphus, more Potestatum terrorem incutientium sibi subjectis, vel fortius temere, dictum Milonem poena hujuscemodi condemnavit: videlicet ut deberet ipse Milo per omnes oras castri Pratensis ad caudam equinam trahi, et igni deputari postea comburendus.
][
  / districtus _-us, m._: district, territory
  / Pratensis _-e_: of Prato
  / potestas _-atis, m._: here: podestà, the chief magistrate of an Italian city
  / praetextus _-us, m._: pretext
  / excessus _-us, m._: offence
  / incutio _-ere_: strike into
  / subjectus _-a, -um_: subject
  / temere: rashly
  / condemno _-are_: condemn
  / ora _-ae, f._: edge; here: street, quarter
  / equinus _-a, -um_: of a horse
  / deputo _-are_: assign
  / comburo _-ere_: burn
][
  - Potestate Pratensium: the editor notes that Prato, “now a town”, lies between Florence and Pistoia, ten miles from each, and refers to Ughelli.
  - vel fortius temere: the margin suggests formidinem: “(to strike terror) or rather greater fear”.
  - praetextu cujusdam excessus: “on the pretext of some offence”: the writer thinks him innocent.
]

// 88
#passage()[
  Quo taliter condemnato, ad caudam jumenti cujusdam praefatus Milo protinus est ligatus, et sic, ligatis ei pedibus et post tergum manibus, per oras ejusdem castri ad caudam tractus est ipsius jumenti cursu rapido incedentis. Qui cum immaniter traheretur, idem Milo, cor contritum et fiduciam habens in Deo magnam, et sperans ut ipse beatus Jacobus, cujus celebrabatur vigilia ipsa die, sui existeret liberator, Dei et ipsius Apostoli non cessabat auxilium implorare.
][
  / ligo _-are_: tie
  / tergum _-i, n._: back
  / traho _-ere, traxi, tractum_: drag
  / rapidus _-a, -um_: swift
  / contero _-ere, -trivi, -tritum_: crush; cor contritum: a contrite heart
  / fiducia _-ae, f._: trust
  / liberator _-oris, m._: deliverer
][
  - cor contritum: Psalm 50:19, cor contritum et humiliatum, Deus, non despicies.
  - cujus celebrabatur vigilia ipsa die: it was 24 July, the eve of St James.
]

// 89
#passage()[
  Deus vero, quem nullum secretum latet, et qui exterius et interius cuncta videt, considerans cor illius, et quod ii qui Milonem accusaverant ipsum condemnationi suae causam dederant manifestam, mira potentia sua et meritis ejusdem Apostoli supposuit ipsi Miloni manum, eripiens eum prorsus ab hujusmodi cruciatu, nulla laesione in aliqua sui parte corporis remanente. Consuevit is profecto qui tanto puniendus traditur periculo sic torqueri ut nulla remaneret sanitas in eodem; sed Milo jam dictus evasit, illaesus existens totus, Dei et dicti Apostoli misericordia praeeunte.
][
  / secretum _-i, n._: secret
  / lateo _-ere + acc._: be hidden from
  / exterius: outwardly
  / interius: inwardly
  / condemnatio _-onis, f._: condemnation
  / suppono _-ere, -posui_: put under
  / profecto: surely
  / torqueo _-ere_: torture
  / praeeo _-ire_: go before
][
  - et quod ii … causam dederant manifestam: “and that those who had accused Milo had themselves plainly given the cause for his condemnation”: the accusers were guilty, not he.
  - supposuit ipsi Miloni manum: God “put his hand under Milo”, to protect him.
]

// 90
#passage()[
  #sec[293] Verum, licet tanta res et tam mira in oculis omnium mirabilis haberetur, nihilominus tamen ipse Potestas, volens eidem Miloni combustionis inferre poenam, fixo magno palo sive columna in alveo Bisentii, ubi ob hoc populus Pratensis convenerat ad videndum, jussit ligari eum ad ipsum palum. Qui cum sedens, nec habens in dorso nisi camisiam, nec in capite aliquid praeter … fuisset ad eumdem palum inter ejus crura ligatus funibus vehementer, et post tergum ligatas haberet manus, mox dictus Milo ex omni parte sui circumdatus est lignis siccis, et stipis sive scopis multis in quantitate maxima illic peratque, et supra eum stipa plurima est collocata, ita ut facilius consumi ab igne posset.
][
  / combustio _-onis, f._: burning
  / palus _-i, m._: stake
  / columna _-ae, f._: post
  / alveus _-i, m._: river bed
  / Bisentius _-ii, m._: the Bisenzio, the river of Prato
  / camisia _-ae, f._: shirt
  / funis _-is, m._: rope
  / circumdo _-are, -dedi, -datum_: surround
  / lignum _-i, n._: wood
  / stipa _-ae, f._: straw, tow
  / scopae _-arum, f._: brushwood
][
  - praeter … : the printing has a row of dots here: a word is missing in the copy.
  - stipis: the margin suggests stipulis, “stubble”; peratque: the margin suggests paratis, “(brushwood) made ready there”.
  - inter ejus crura: he sat with the stake between his legs.
]

// 91
#passage()[
  Cumque ibi appositus esset ignis, et flammae illius continuo creverint immoderate ardentes, Milo praedictus, constitutus in medio ardoris tanti, Dei et jam dicti Apostoli voce magna praesidium indesinenter cum lacrymis exposcebat, exspectans Dei #fol[68] et ipsius Apostoli pervenire sibi misericordiam, sicut prius.
][
  / appono _-ere, -posui, -positum_: put to
  / cresco _-ere, crevi_: grow
  / ardor _-oris, m._: heat, blaze
  / indesinenter: unceasingly
  / exposco _-ere_: beg for
][
  - sicut prius: as it had come to him before, when he was dragged.
]

// 92
#passage()[
  Omnipotens quoque Deus, qui gloriose in suis consuevit Sanctis miracula operari, et afflictis benignae compassionis misericordia subvenire, volens ad ejus et ipsius Apostoli decus suae potentiam Deitatis ostendere in Milone misericordiam exspectante, inhibuit dicto igni ne ipsum Milonem ab eo inclusum tangere attentaret: Creator quippe inhibuit creaturae ne in eumdem Milonem extenderet vires suas; ad quam inhibitionem tepuit° adeo dictus ignis quod ipsius calor in eodem Milone, sua proprietate amissa, nequivit eum laedere, nec irrogare gravaminis sibi quidquam. Unde Milo jam dictus, exemptus divinitus ab ardore, conservatus est incolumis per omnia inter flammis.
][
  / compassio _-onis, f._: compassion
  / deitas _-atis, f._: godhead
  / inhibeo _-ere_: forbid, restrain
  / attento _-are_: attempt
  / inhibitio _-onis, f._: prohibition
  / tepesco _-ere, tepui_: grow lukewarm
  / calor _-oris, m._: heat
  / proprietas _-atis, f._: property, nature
  / amitto _-ere, -misi, -missum_: lose
  / irrogo _-are_: inflict
  / gravamen _-inis, n._: harm
  / eximo _-ere, -emi, -emptum_: take out, free
][
  - #pr[teput].
  - Creator … inhibuit creaturae: “the Creator forbade the creature”, fire.
  - inter flammis: inter with the ablative, for inter flammas.
]

// 93
#passage()[
  #sec[294] Recte per hoc tam et tam illustre miraculum omni reverentia dignum° fides catholica roboratur, et infideles, patenter confusi, errorem suae possunt recognoscere caecitatis. Cessabit de cetero damnabilis contentio reproborum, quoties tam miraculosa res ad memoriam fuerit revocata. Vere ipse dominus Deus noster pretiosum miraculum illud, quod olim gessit de tribus° pueris in camino ignis a flammis circumstantibus liberatis, in Milone voluit renovare, ut haeresis perniciosa cessaret, et fidelibus firmior spes et sincerior devotio adderetur.
][
  / illustris _-e_: famous
  / roboro _-are_: strengthen
  / confundo _-ere, -fudi, -fusum_: confound
  / recognosco _-ere_: acknowledge
  / caecitas _-atis, f._: blindness
  / de cetero: from now on
  / contentio _-onis, f._: dispute
  / reprobus _-i, m._: reprobate, heretic
  / caminus _-i, m._: furnace
  / circumsto _-are_: stand around
  / haeresis _-is, f._: heresy
  / perniciosus _-a, -um_: destructive
  / sincerus _-a, -um_: pure
][
  - #pr[pignum] and #pr[trebus].
  - tam et tam illustre: the margin suggests tantum for the first tam: “so great and so famous a miracle”.
  - de tribus pueris: the three young men in the burning fiery furnace (Daniel 3).
  - ut haeresis perniciosa cessaret: my note: Cathar heretics were active in Tuscany at this time.
]

// 94
#passage()[
  Deinde, cum palum, stipas et ligna praedicta idem ignis consumeret acriter comburendo, et ipse Milo jam consumptus ab igne penitus crederetur, et etiam dictum esset ut fierent pro ipsius anima Deo preces, dictus Milo, combustis funibus quibus ligatus fuerat sedens ad dictum palum, et aliis ligaminibus manuum et pedum ejus, in medio surrexit ejusdem ignis, vere apparens sanus, nec habens neque in capillo aliquo capitis, neque aliqua parte vel particula corporis, laesionem aliquam vel jacturam. Undique tamen ignis flammiger, ne inde Milo posset egredi, repugnabat; sed, Dei clementia succurrente illi usque in finem fortiter, fuit actum quod flammae, se aperientes, ipsius ignis dicto Miloni semitam praestiterunt, per quam ipse illaesus exiit ab eisdem.
][
  / acriter: fiercely
  / ligamen _-inis, n._: bond
  / particula _-ae, f._: small part
  / jactura _-ae, f._: loss, damage
  / flammiger _-era, -erum_: flaming
  / repugno _-are_: resist, bar the way
  / usque in finem: to the end
  / semita _-ae, f._: path
  / praesto _-are, -stiti_: provide
][
  - neque in capillo aliquo capitis: compare Daniel 3:94 in the Vulgate (3:27), where not a hair of the young men’s heads was singed.
  - fuit actum quod …: “it came about that …”.
]

// 95
#passage()[
  Interea Pratenses, ipsum Milonem a mortis nexibus liberum, potiri corporea sanitate, ac ipsum non habere aliquid° laesionis cernentes, admiratione non modica sunt mirati°, Deo, cui nihil est impossibile, et beato apostolo Jacobo laudes omnimodas exsolventes.
][
  / nexus _-us, m._: bond
  / potior _-iri + abl._: possess, enjoy
  / exsolvo _-ere_: pay
  / omnimodus _-a, -um_: of every kind
][
  - #pr[aliqui] and #pr[mirari].
  - admiratione non modica sunt mirati: “they wondered with no small wonder”, a figure of speech the writer likes.
]

// 96
#passage()[
  #sec[295] Quis ergo Deus est magnus, sicut Deus noster? Ipse est qui praedicta miraculose fecit, et qui facit mirabilia magna solus. Ipse est qui omnia quaecumque voluit et vult fecit et facit in caelo et in terra, mari et in omnibus abyssis. Ipse est cui obtemperant elementa, et qui flammis, ne ipsum Milonem laederent, voluit inhibere; cui tamquam domino Deo nostro, et beato Jacobo apostolo ejus, cujus amore ista fuere acta, fratres dilectissimi, honorem offerentes et gloriam sine fine, ipsius Dei gratia et dicti Apostoli, a flammis et cruciatibus hujus seculi eripi mereamur, vitae caelestis gaudio potituri.
][
  / miraculose: miraculously
  / abyssus _-i, f._: abyss, deep
  / obtempero _-are + dat._: obey
  / elementum _-i, n._: element
  / fuere: for fuerunt
][
  - omnia quaecumque voluit fecit in caelo et in terra, in mari et in omnibus abyssis: Psalm 134:6.
  - a flammis et cruciatibus hujus seculi: the fire of Milo becomes the fire of this world, and perhaps of hell.
]

// 97
#passage()[
  Haec siquidem° omnia gesta sunt apud dictum Pratense castrum Pistoriensis dioecesis, quod castrum magnum, non modicum, et famosum inter cetera Italiae castra nobile ac praecipuum reputatur, dominicae Nativitatis anno MCCXXXVIII, IX Kalend. Augusti, scilicet die Vigiliae Apostoli supradicti, Indictione undecima.
][
  / dioecesis _-is, f._: diocese
  / famosus _-a, -um_: famous
  / praecipuus _-a, -um_: outstanding
  / reputo _-are_: reckon
  / dominicae Nativitatis anno: in the year of the Lord’s Nativity
  / IX Kalendas Augusti: 24 July
  / indictio _-onis, f._: indiction, a fifteen-year cycle used in dating
][
  - #pr[sequidem].
  - The date: 24 July 1238. The editor concludes from this year that Contarinus did not write this miracle.
]

// 98
#passage()[
  #sec[296] Sed licet gloriosa dicti Apostoli merita sint ubique, quia tamen Pistoriensis civitas, ipsius Apostoli meritis et suffragiis decorata, incessanter personat ejus laudes, et in ipsius celebritatibus et honoribus superior invenitur, dictus Milo ad ipsam civitatem veniens laeta mente se Apostoli altari ejusdem, in ecclesia majori Pistoriensi constructo, ubi omnipotens per eum miracula multa pretiosa exercet, flexis genibus cum omni reverentia° praesentavit, cereos illi offerens, et gratias ipsius Apostoli de tantis ei collatis beneficiis agens.
][
  / suffragium _-ii, n._: support, intercession
  / decoro _-are_: adorn
  / persono _-are_: sound out
  / celebritas _-atis, f._: festival
  / superior _-ius_: higher, foremost
  / praesento _-are_: present
  / confero _-ferre, -tuli, collatum_: bestow
][
  - #pr[reventia].
  - gratias ipsius Apostoli: the margin says read ipsi Apostolo: “giving thanks to the Apostle”.
  - in ipsius celebritatibus et honoribus superior invenitur: Pistoia surpasses other places in honouring James.
]

// 99
#passage()[
  Et cum campanae ad laudem Dei et dicti Apostoli pulsarentur, et Pistoriensis populus in ipsa majori ecclesia convenisset, jam dictus Milo, cum esset in pulpito ipsius ecclesiae, canonicis ejusdem narravit praedicta omnia diligenter; et, ne veniret in dubium aliquod alicui de praedictis, monstravit corporaliter praestito juramento praedicta omnia esse vera, sicut superius sunt narrata, coram dicto populo, et praesentibus multis Pratensibus qui affuerant dictis miraculis, et supradicta omnia dicentibus plenam veritatem procul dubio continere; praefatis quoque canonicis et aliis clericis devote «Te Deum laudamus» cantantibus, et omnibus laudantibus et benedicentibus Dei nomen et Apostoli memorati.
][
  / campana _-ae, f._: bell
  / pulso _-are_: ring
  / pulpitum _-i, n._: pulpit
  / dubium _-ii, n._: doubt
  / corporaliter: bodily, in person
  / juramentum _-i, n._: oath
  / praesto _-are, -stiti, -stitum_: give, take (an oath)
  / contineo _-ere_: contain
][
  - monstravit corporaliter praestito juramento: “he showed, by an oath sworn in person”, that it was all true: the language of a notary’s record.
  - The collection ends, like several of its miracles, with the Te Deum.
]
