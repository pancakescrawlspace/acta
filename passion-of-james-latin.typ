// Latin Passion of James: reading text with vocabulary.
// Compile with: typst compile passion-of-james-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Latin Passion of James", author: ())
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
  #text(size: 17pt)[The Passion of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Latin text from Mombritius, #emph[Sanctuarium] II (1910 edition), pp. 37–40, and the longer ending from the Codex Calixtinus, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. Small numbers such as #fol[38] show where a new page of the printing starts.

  *The text.* The Passion is printed in Boninus Mombritius, _Sanctuarium seu vitae sanctorum_, new edition (Paris, 1910), vol. II, pp. 37–40, which reprints Mombritius's edition of about 1477. The longer ending comes from the Codex Calixtinus (12th century), as printed by A. López Ferreiro, _Historia de la Santa A. M. Iglesia de Santiago de Compostela_ I (1898), pp. 402–405. Claude transcribed both, proofread them against the page images, corrected a few misprints and added modern punctuation and paragraphs. The transcription and the list of corrections are in `passion-of-james-latin.md`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *Where this Latin differs from classical Latin*
  #set list(marker: text(fill: quiet)[›], body-indent: 0.4em, spacing: 0.6em)
  - _u_ is written for consonantal _v_: _uenit_, _uidere_. In the Calixtinus ending _e_ also stands for _ae_ (_celum_, _eterne_), and _michi_ for _mihi_, _set_ for _sed_.
  - _quia_ and _quod_ introduce reported statements where classical Latin has the accusative and infinitive: _credis quia dominus Iesus Christus … ipse sit uerus filius dei?_
  - _dicit_, _ait_ and _clamant_ often stand in the present for past events.
  - Pronouns are used loosely: _eum_ may refer to a neuter noun, and _ipse_ often means simply “he” or “that”.
  - _ut quid?_ means “why?”.
  - The Bible is quoted in Latin versions close to the Vulgate. Psalms are numbered as in the Vulgate, mostly one lower than in modern Bibles.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / apostolus _-i, m._: apostle
  / beatus _-a, -um_: blessed; as a title: Saint
  / daemon _-onis, m._, daemonium _-ii, n._: demon
  / decollo _-are_: behead
  / dominus _-i, m._: lord; the Lord
  / Hermogenes _-is, m._: Hermogenes, a magician
  / Iacobus _-i, m._: James
  / Iesus _-u_: Jesus (gen., dat., abl. Iesu, acc. Iesum)
  / Iosias _-ae, m._: Josias, the scribe who leads James away
  / Iudaei _-orum, m._: the Jews
  ], glosses[
  / magus _-i, m._: magician
  / pharisaeus _-i, m._: Pharisee
  / Philetus _-i, m._: Philetus, a disciple of Hermogenes
  / poenitentia _-ae, f._: repentance
  / praedico _-are_: proclaim, preach; foretell
  / propheta _-ae, m._: prophet
  / scriptura _-ae, f._: writing; holy scripture
  / spiritus sanctus: the Holy Spirit
  / uirtus _-utis, f._: virtue; power; also: miracle
  ])
]

#v(5mm)
#align(center, block(width: 130mm, text(size: 13.5pt, lang: "la", weight: "bold", hyphenate: false)[
  Passio sancti Iacobi apostoli filii Zebedei
]))
#v(3mm)

// 1
#passage()[
  #fol[37] Apostolus domini nostri Iesu Christi Iacobus, frater beati Iohannis apostoli et euangelistae, omnem Iudaeam et Samariam uisitabat. Ingrediens per synagogas, secundum scripturas sanctas ostendebat omnia a prophetis praedicta quae in domino nostro Iesu Christo essent impleta.
][
  / euangelista _-ae, m._: evangelist, writer of a gospel
  / uisito _-are_: visit; go about in
  / ingredior _-gredi, -gressus_: enter
  / synagoga _-ae, f._: synagogue
  / secundum _+ acc._: according to
  / impleo _-ere, -eui, -etum_: fill; fulfil
][
  - essent impleta: the subjunctive gives the content of James’s teaching.
]

// 2
#passage(new-paragraph: true)[
  Accidit autem ut quidam Hermogenes magus discipulum suum Philetum nomine mitteret ad eum. Qui cum uenisset cum aliquantis pharisaeis ad Iacobum, conabatur asserere quod non uerus esset dei filius Iesus Christus Nazarenus, cuius se Iacobus apostolum memorabat. Iacobus autem, in spiritu sancto confidenter agens, omnes assertiones eius euacuabat, ostendens ei ex scripturis diuinis hunc esse uerum filium dei.
][
  / accidit ut _+ subj._: it happened that
  / aliquanti _-ae, -a_: some, a few
  / assero _-ere_: claim, assert
  / Nazarenus _-a, -um_: of Nazareth
  / memoro _-are_: mention; here: call oneself
  / confidenter: boldly
  / assertio _-onis, f._: claim
  / euacuo _-are_: empty; make void, refute
][
  - cuius se Iacobus apostolum memorabat: “whose apostle James declared himself to be”.
]

// 3
#passage(new-paragraph: true)[
  Reuersus autem ad Hermogenem Philetus dixit ei: «Iacobum, qui se seruum Christi Iesu Nazareni asserit et apostolum esse eius, scias superari non posse. Nam in nomine eius uidi eum caecos illuminare, leprososque mundare. Asserunt etiam iam amicissimi mei uidisse se Iacobum mortuos suscitantem.
][
  / reuertor _-uerti, -uersus_: return
  / illumino _-are_: give light; give sight to
  / leprosus _-i, m._: leper
  / mundo _-are_: cleanse
  / amicissimus _-i, m._: very close friend
  / suscito _-are_: raise; raise from the dead
][
  - Iacobum … scias superari non posse: “know that James … cannot be overcome”. Iacobum comes first for emphasis.
  - asserunt … uidisse se Iacobum mortuos suscitantem: “say that they have seen James raising the dead”.
]

// 4
#passage()[
  Sed quid multis moramur? Omnes scripturas sanctas memoriter retinet, ex quibus ostendit non esse alterum filium dei nisi hunc quem Iudaei crucifixerunt. Placeat ergo tibi consilium meum, et ueni ad ipsum, et postula tibi indulgentiam ab eo. Quod si non feceris, scias artem tuam magicam in nullo penitus profuturam. Me autem scias ad ipsum reuerti et petere ut eius merear esse discipulus.»
][
  / moror _-ari_: delay; quid multis moramur? why use many words?
  / memoriter: by heart
  / retineo _-ere_: hold, keep
  / crucifigo _-figere, -fixi, -fixum_: crucify
  / postulo _-are_: ask for
  / indulgentia _-ae, f._: forgiveness
  / penitus: wholly; in nullo penitus: in nothing at all
  / prosum _prodesse, profui, fut. part. profuturus_: be of use
  / mereor _-eri_: deserve, earn
][
  - scias artem tuam magicam … profuturam: supply esse.
]

// 5
#passage(new-paragraph: true)[
  Hermogenes autem hoc audiens repletus est zelo, et fixit Philetum ita ut se mouere non posset, et dicebat ei: «Videamus si Iacobus tuus soluet te ab his uinculis.» Tunc festinanter puerum suum ad Iacobum misit. Cui cum uenisset et nuntiasset ei, statim sudarium suum misit ad eum dicens: «Accipiat eum et dicat: ‹Dominus Iesus Christus erigit elisos, et ipse soluit compeditos.›» Statim autem ut de sudario suo tetigit eum is qui eum attulerat, resolutus a uinculo magi, currens uenit ad Iacobum, insultans maleficiis eius.
][
  / zelus _-i, m._: zeal; jealousy, rage
  / figo _-ere, fixi_: fix, pin; here: bind by magic
  / festinanter: hastily
  / puer _-i, m._: boy; servant
  / sudarium _-ii, n._: cloth, handkerchief
  / erigo _-ere_: raise up
  / elido _-ere, -lisi, -lisum_: strike down; elisi: the downtrodden
  / compeditus _-a, -um_: in fetters
  / resoluo _-ere, -solui, -solutum_: loosen, release
  / insulto _-are + dat._: mock
  / maleficium _-ii, n._: wicked deed; sorcery
][
  - Accipiat eum: “let him (Philetus) take it”. eum refers to the cloth, sudarium, although that word is neuter.
  - The words of the message echo Psalm 145:7–8, Dominus soluit compeditos … Dominus erigit elisos.
  - ut de sudario suo tetigit eum is qui eum attulerat: “as soon as the one who had brought the cloth touched him with it”.
]

// 6
#passage(new-paragraph: true)[
  Hermogenes autem magus, dolens quod ei insultaret de arte sua, excitauit daemones et misit eos ad Iacobum dicens: «Ite, et ipsum Iacobum mihi huc adducite, simul etiam et Philetum discipulum meum, et uindicem me in eo, ne mihi caeteri discipuli mei taliter incipiant insultare.»
][
  / doleo _-ere_: grieve, be pained
  / excito _-are_: rouse, call up
  / uindico _-are_: avenge; uindicare se in aliquo: take revenge on someone
  / taliter: in such a way
][

]

// 7
#passage()[
  Venientia autem daemonia ubi Iacobus orabat, ululatum in aera habere coeperunt dicentia: «Iacobe apostole dei, miserere nostri, quia antequam ueniat tempus incendii nostri iam ardemus.» Dicit eis Iacobus: «Vt quid uenistis ad me?» Dicunt ei daemones: «Misit nos Hermogenes ut te et Philetum ad ipsum perduceremus. Mox autem ut ingressi sumus, angelus dei sanctus cathenis igneis religauit nos, et cruciamur.» Dicit eis Iacobus: «In nomine patris et filii et spiritus sancti exsoluat uos angelus domini, ita ut reuertentes ad Hermogenem non eum laedatis, sed uinctum huc eum ad me adducatis.»
][
  / ululatus _-us, m._: howling
  / aer _aeris, acc. aera, m._: air
  / misereor _-eri + gen._: have pity on
  / incendium _-ii, n._: fire, burning
  / perduco _-ere_: bring
  / cathena _-ae, f._: chain (classical catena)
  / igneus _-a, -um_: fiery
  / religo _-are_: tie up
  / crucio _-are_: torture, torment
  / exsoluo _-ere_: set free
  / laedo _-ere_: harm
  / uincio _-ire, uinxi, uinctum_: bind
][
  - quia antequam ueniat tempus incendii nostri iam ardemus: compare the demons in Matthew 8:29, uenisti huc ante tempus torquere nos?
]

// 8
#passage(new-paragraph: true)[
  Qui cum abissent, ligauerunt eum restibus manus a tergo, et ita eum adduxerunt ad Iacobum dicentes: «Misisti nos ubi incensi sumus et torti et intolerabiliter consumati.» Interea cum ad Iacobum fuisset adductus, dicit ei Iacobus apostolus dei: «Stultissime hominum, cum inimico generis humani rationem #fol[38] te habere non consideras, quem rogasti ut mitteret tibi angelos suos ad laesionem meam? Quos ego adhuc non permitto ut furorem suum tibi ostendant.»
][
  / restis _-is, f._: rope
  / a tergo: behind the back
  / torqueo _-ere, torsi, tortum_: twist; torture
  / intolerabiliter: unbearably
  / consumo _-ere_: use up, destroy
  / interea: meanwhile
  / ratio _-onis, f._: reckoning; rationem habere cum: have dealings with
  / consydero _-are_: consider, realise (classical considero)
  / laesio _-onis, f._: harm
][
  - Stultissime hominum: “you greatest of fools”, a vocative.
  - cum inimico … te habere non consideras: “do you not realise that you are dealing with the enemy of mankind?”
]

// 9
#passage()[
  Clamant quoque ipsa daemonia dicentia: «Da nobis eum in potestatem, ut possimus et tuas iniurias uindicare et nostra incendia.» Dicit eis Iacobus: «Ecce Philetus ante uos est; cur eum non tenetis?» Dicunt ei daemones: «Nos non possumus nec formicam quae in cubiculo tuo est manu contingere.»
][
  / in potestatem dare: put into someone’s power
  / iniuria _-ae, f._: wrong, insult
  / formica _-ae, f._: ant
  / cubiculum _-i, n._: bedroom, room
  / contingo _-ere_: touch
][
  - et tuas iniurias uindicare et nostra incendia: “avenge both the wrongs done to you and our own burning”.
]

// 10
#passage(new-paragraph: true)[
  Tunc beatus Iacobus dicit ad Philetum: «Ut cognoscas scholam domini nostri Iesu Christi hanc esse, discant homines bona pro malis reddere: ille te ligauit, tu eum solue; ille te uinctum a daemoniis ad se conatus est adducere, tu eum captum a daemoniis liberum ire permitte.» At ubi soluit eum Philetus, confussus, humilis et deiectus Hermogenes coepit stare. Dicit ei Iacobus: «Vade liber quocumque uolueris. Non est enim disciplinae nostrae ut inuitus aliquis conuertatur.»
][
  / schola _-ae, f._: school; teaching
  / confussus _-a, -um_: confused, ashamed (classical confusus)
  / deicio _-ere, -ieci, -iectum_: throw down; humble
  / disciplina _-ae, f._: teaching; rule of life
  / inuitus _-a, -um_: unwilling
][
  - Ut cognoscas …, discant homines: “so that you may know …, let men learn”.
  - coepit stare: “stood there”, now free to move.
  - Non est disciplinae nostrae: “it is not our way”, a genitive of characteristic.
]

// 11
#passage()[
  Dicit ei Hermogenes: «Ego noui iras daemonum. Nisi mihi dederis aliquid quod mecum habeam, tenent me et diuersis poenis interficiunt.» Tunc dicit ei Iacobus: «Accippe tibi baculum itineris mei, et cum eo perge securus quocumque uolueris.»
][
  / nosco _-ere, noui_: get to know; noui: I know
  / diuersus _-a, -um_: different, various
  / baculum _-i, n._: staff
  / iter _itineris, n._: journey
  / pergo _-ere_: go on, proceed
  / securus _-a, -um_: free from care, safe
][
  - tenent me et … interficiunt: present for future, “they will seize me and kill me”.
  - Accippe: for accipe. In art James is shown as a pilgrim with a staff, as Fabricius notes on this passage.
]

// 12
#passage(new-paragraph: true)[
  Et accipiens baculum apostoli domum suam iuit, et posuit super ceruicem suam et super ceruices discipulorum suorum, et zabernas plenas codicibus attulit ad apostolum dei, et coepit eos ignibus concremare. Dicit ei Iacobus: «Ne forte odor incendii eorum uexet incautos, mitte intra zabernas petras simul et plumbum, et fac eas demergi in mari.»
][
  / ceruix _-icis, f._: neck
  / zaberna _-ae, f._: bag, chest (a late word)
  / codex _-icis, m._: book
  / concremo _-are_: burn up
  / uexo _-are_: trouble, harm
  / incautus _-a, -um_: unsuspecting
  / plumbum _-i, n._: lead
  / demergo _-ere_: sink
][
  - posuit super ceruicem suam: he laid the staff on his own neck and those of his disciples, as protection against the demons.
  - eos ignibus concremare: eos are the books.
]

// 13
#passage()[
  Quod cum fecisset, Hermogenes reuersus tenere coepit plantas apostoli rogans eum et dicens: «Animarum liberator, accipe poenitentem, quem inuidentem et detrahentem hactenus sustinuisti.» Respondit Iacobus et dixit: «Si ueram deo poenitentiam obtuleris, ueram eius indulgentiam consequeris.» Dicit ei Hermogenes: «Adeo enim ueram deo poenitentiam offerro, ut omnes codices meos, in quibus erat illicita praesumptio, abiecerim, et omnibus simul abrenuntiauerim artibus inimici.»
][
  / planta _-ae, f._: sole of the foot; tenere plantas alicuius: clasp someone’s feet
  / liberator _-oris, m._: deliverer
  / inuideo _-ere_: envy
  / detraho _-ere_: disparage, slander
  / sustineo _-ere_: endure, put up with
  / consequor _-sequi_: obtain
  / adeo … ut: so much … that
  / offerro: for offero, offer
  / illicitus _-a, -um_: forbidden
  / praesumptio _-onis, f._: presumption, daring
  / abicio _-ere, -ieci_: throw away
  / abrenuntio _-are + dat._: renounce
][
  - artibus inimici: “the arts of the Enemy”, the devil.
]

// 14
#passage()[
  Dicit ei apostolus: «Nunc uade per domos eorum quos euertisti. Doce esse falsum quod dicebas esse uerum. Idolum quoque quod adorabas, et quas diuinationes tibi putabas ab eo responsa dei, confringe. Pecunias quas de malo opere acquisisti in bonis operibus expende, ut sicut fuisti filius diaboli imitando diabolum, efficiaris filius dei imitando deum, qui quottidie ingratis praestat beneficia et se blasphemantibus exhibet alimenta. Si enim, cum malus esses apud deum, bonus circa te extitit dominus, quantomagis erit circa te benignior, si malus esse cessaueris et bonis coeperis operibus placere?»
][
  / euerto _-ere, -uerti_: overturn; ruin
  / idolum _-i, n._: idol
  / diuinatio _-onis, f._: divination, oracle
  / confringo _-ere_: smash
  / acquiro _-ere, -quisiui_: acquire, gain
  / expendo _-ere_: spend
  / imitor _-ari_: imitate
  / quottidie: daily (classical cotidie)
  / ingratus _-a, -um_: ungrateful
  / blasphemo _-are_: blaspheme
  / alimentum _-i, n._: food
  / exsisto _-ere, -stiti_: arise; be, prove to be
  / quantomagis: how much more (quanto magis)
  / cesso _-are_: stop
][
  - quas diuinationes tibi putabas ab eo responsa dei: “the oracles that you took to be answers of God from the idol”.
]

// 15
#passage()[
  Haec et his similia dicente Iacobo, in omnibus obtemperauit Hermogenes, et ita coepit in dei esse timore perfectus, ut et uirtutes per eum plurimas faceret dominus.
][
  / obtempero _-are + dat._: obey
  / timor _-oris, m._: fear
][
  - Haec et his similia dicente Iacobo: ablative absolute, “while James said these things and others like them”.
]

// 16
#passage(new-paragraph: true)[
  Videntes igitur Iudaei quia hunc magum, quem inuictum putabant, ita conuertisset ut etiam omnes discipuli et amici eius, qui solebant ad synagogam conuenire, Iesu Christo per Iacobum credidissent, obtulerunt pecunias centurionibus duobus qui praeerant Hierosolimis. Lisias et Theochlytus tenuerunt eum et miserunt eum in custodiam. Facta autem sedicione de apostolo, dictum est debere eum educi et secundum legem audiri. Tunc pharisaei dicebant: «Vt quid praedicas Iesum hominem, quem inter latrones crucifixum omnes scimus?»
][
  / inuictus _-a, -um_: unconquered, invincible
  / soleo _-ere_: be used to
  / pecunia _-ae, f._: money; offerre pecunias: offer a bribe
  / centurio _-onis, m._: centurion
  / praesum _-esse + dat._: be in command (of)
  / custodia _-ae, f._: guard; prison
  / sedicio _-onis, f._: riot (classical seditio)
  / educo _-ere_: lead out, bring out
  / latro _-onis, m._: robber
][
  - quia hunc magum … ita conuertisset: “that he had so converted this magician”. quia with the subjunctive replaces the accusative and infinitive.
  - Lisias et Theochlytus are the two centurions.
]

// 17
#passage(new-paragraph: true)[
  Tunc Iacobus repletus spiritu sancto dixit: «Audite, uiri fratres, et omnes qui uos filios Abrahae scitis. Promisit \[deus\] patri nostro Abrahae quod in semine eius hereditentur omnes gentes. Semen autem eius non est Ismahel, sed Israel: Hismahel cum matre sua Agar eiectus a portione seminis Abrahae exclusus est, et dictum est Abrahae a deo: ‹In Isaac uocabitur tibi semen.› Amicus autem dei Abraham pater noster appellatus est antequam circuncisionem acciperet, antequam sabbatum coleret, antequam legem aliquam diuinae constitutionis sciret. Amicus autem factus est non circuncidendo, sed credendo in deum hoc, quod in semine eius hereditentur omnes gentes. Si ergo Abraam amicus factus est credendo, constat inimicum dei fieri qui non credit in deum.»
][
  / repleo _-ere, -eui, -etum_: fill
  / semen _-inis, n._: seed; offspring
  / hereditor _-ari_: inherit, receive a share
  / portio _-onis, f._: share
  / eicio _-ere, -ieci, -iectum_: throw out
  / excludo _-ere, -clusi, -clusum_: shut out
  / circuncisio _-onis, f._: circumcision
  / sabbatum _-i, n._: the Sabbath
  / constitutio _-onis, f._: ordinance
  / constat: it is clear
][
  - Promisit [deus] … quod in semine eius hereditentur omnes gentes: God’s promise to Abraham (Genesis 22:18). Mombritius’s text is corrupt here.
  - In Isaac uocabitur tibi semen: Genesis 21:12. Abraham as amicus dei: James 2:23; righteous before circumcision: Romans 4:10.
  - credendo in deum hoc, quod …: “by believing God in this, that …”.
]

// 18
#passage(new-paragraph: true)[
  Dixerunt autem Iudaei: «Quis est qui non credit in deum?» Iacobus respondit: «Qui non credit quod in semine eius hereditentur omnes gentes; qui non credit Moysi dicenti: ‹Suscitabit uobis dominus prophetam magnum; ipsum audietis tanquam me per omnia quae praeceperit uobis.› Hoc autem promissum Isaias praedixit quo ordine fieret. Ait enim: ‹Ecce uirgo concipiet in utero et pariet filium, et uocabitur nomen eius Emanuel, quod est interpretatum Nobiscum deus.›
][
  / suscito _-are_: raise up
  / per omnia: in everything
  / promissum _-i, n._: promise
  / ordo _-inis, m._: order; quo ordine: in what way
  / concipio _-ere_: conceive
  / pario _-ere_: give birth to
  / interpretor _-ari_: translate
][
  - Qui non credit …; qui non credit Moysi dicenti: James answers the question “who does not believe in God?”: the one who does not believe Moses (Deuteronomy 18:15).
  - Isaiah 7:14, quoted as in Matthew 1:23.
]

// 19
#passage()[
  Ieremias autem dixit: ‹Ecce ueniet redemptor tuus, Hierusalem, et hoc eius erit signum: caecorum oculos aperiet, surdis reddet auditum, et uoce sua excitabit mortuos.› Ezechiel autem assignat dicens: ‹Veniet rex tuus, Syon, humilis, ut restauret te.› Daniel autem #fol[39] dicit: ‹Sicut filius \[hominis\] ita adueniet, et ipse obtinebit principatus et potestates.› Dauid autem dicit uocem filii dei dicentis: ‹Dominus dixit ad me: Filius meus es tu›; et patris uox de filio dicit: ‹Ipse inuocabit me: Pater meus es tu; et ego primogenitum ponam illum excelsum apud reges terrae.› Ad ipsum autem Dauid sermo dei loquitur dicens: ‹De fructu uentris tui ponam super sedem tuam.›
][
  / redemptor _-oris, m._: redeemer
  / surdus _-a, -um_: deaf
  / auditus _-us, m._: hearing
  / excito _-are_: rouse, raise
  / assigno _-are_: point out
  / restauro _-are_: restore
  / principatus _-us, m._: rule; principality
  / primogenitus _-a, -um_: first-born
  / excelsus _-a, -um_: high
  / uenter _-tris, m._: belly; womb
][
  - The attributions are loose. The words given to Jeremiah are close to Isaiah 35:5, those given to Ezekiel to Zechariah 9:9.
  - Daniel 7:13–14; Psalm 2:7; Psalm 88:27–28; Psalm 131:11.
]

// 20
#passage(new-paragraph: true)[
  De passione autem eius dicit Isaias: ‹Sicut ouis ad occisionem ductus est›; et Dauid in persona eius dicit: ‹Foderunt manus meas et pedes meos, dinumerauerunt omnia ossa mea. Ipsi uero consyderauerunt et conspexerunt me; diuiserunt sibi uestimenta mea, et super uestem meam miserunt sortem.› Et in alio loco idem Dauid ait: ‹Dederunt in escam meam fel, et in siti mea potauerunt me aceto.› De morte autem eius dicit: ‹Caro mea requiescet in spe, quia non derelinques animam meam in inferno, nec dabis sanctum tuum uidere corruptionem.›
][
  / ouis _-is, f._: sheep
  / occisio _-onis, f._: slaughter
  / fodio _-ere, fodi_: dig; pierce
  / dinumero _-are_: count
  / consydero _-are_: look at
  / sors _sortis, f._: lot
  / esca _-ae, f._: food
  / fel _fellis, n._: gall
  / sitis _-is, f._: thirst
  / poto _-are_: give to drink
  / acetum _-i, n._: vinegar
  / derelinquo _-ere_: leave behind, abandon
  / infernus _-i, m._: the underworld
  / corruptio _-onis, f._: decay
][
  - Isaiah 53:7; Psalm 21:17–19; Psalm 68:22; Psalm 15:9–10.
]

// 21
#passage()[
  Vox autem filii ad patrem dicit: ‹Exurgam, et adhuc tecum sum›; et iterum: ‹Propter misericordiam inopum et gemitum pauperum nunc exurgam, dicit dominus.› De ascensione autem eius dicit: ‹Ascendens in altum captiuam duxit captiuitatem›; et iterum: ‹Ascendit super cherubin et uolauit›; et iterum: ‹Ascendit deus in iubilatione.› Iterum Anna, mater sancti Samuelis, dicit: ‹Dominus ascendit in caelos et tonat.› Et multa alia inueniuntur in lege de ascensione eius testimonia. Nam quod sedeat ad dexteram patris idem dicit per Dauid: ‹Dixit dominus domino meo: Sede a dextris meis.› Et quod uenturus sit iudicare terram per ignem, dicit propheta: ‹Deus manifeste ueniet, deus noster, et non silebit; ignis in conspectu eius ardebit, et in circuitu eius tempestas ualida.›
][
  / exurgo _-ere_: rise up (classical exsurgo)
  / inops _-opis_: poor, needy
  / gemitus _-us, m._: groaning
  / captiuus _-a, -um_: captive
  / captiuitas _-atis, f._: captivity
  / iubilatio _-onis, f._: shouting for joy
  / tono _-are_: thunder
  / dexter _-tra, -trum_: right; a dextris: on the right hand
  / manifeste: openly
  / sileo _-ere_: be silent
  / circuitus _-us, m._: circle; in circuitu: round about
  / tempestas _-atis, f._: storm
  / ualidus _-a, -um_: strong
][
  - Psalm 138:18; Psalm 11:6; Psalm 67:19; Psalm 17:11; Psalm 46:6; 1 Samuel 2:10 (Hannah’s song); Psalm 109:1; Psalm 49:3.
]

// 22
#passage(new-paragraph: true)[
  Haec omnia in domino nostro Iesu Christo impleta, quae transacta sunt; et quae nondum facta sunt implebuntur, ita sicut prophetata sunt. Ait enim Isaias: ‹Surgent mortui, et resurgent omnes qui in monumentis sunt.› Si interroges quid erit cum resurrexerit, dicit Dauid audisse se deum loquentem. Quidnam? Ut probetis ita esse, audite quid dicat: ‹Semel locutus est deus, duo haec audiui: quia potestas dei est, et tibi, domine, misericordia, quia tu reddes singulis secundum opera eorum.›
][
  / transigo _-ere, -egi, -actum_: carry through, complete
  / propheto _-are_: prophesy
  / resurgo _-ere, -surrexi_: rise again
  / monumentum _-i, n._: tomb
  / quidnam: what then?
  / semel: once
  / reddo _-ere_: give back, repay
  / singuli _-ae, -a_: each one
][
  - impleta: supply sunt.
  - Si interroges quid erit cum resurrexerit: “if you ask what will happen when each man has risen”.
  - Isaiah 26:19; Psalm 61:12–13.
]

// 23
#passage()[
  Vnde, uiri fratres, unusquisque uestrum poenitentiam agat, ut non recipiat secundum opera sua, qui se scit participem esse eorum qui crucifixerunt eum qui mundum totum a cruciatibus liberauit. Nam sputamento suo oculos caeci nati aperuit, ut probaretur ipse esse qui Adam de limo terrae formauerat: lutum fecit de saliua sua et posuit super loca oculorum, quos non caecauerat infirmitas, sed defuerant per facturam.
][
  / unusquisque: each one
  / particeps _-cipis_: sharing in; accomplice
  / cruciatus _-us, m._: torment
  / sputamentum _-i, n._: spittle
  / caecus _-a, -um_: blind; caecus natus: the man born blind
  / limus _-i, m._: mud
  / lutum _-i, n._: mud, clay
  / saliua _-ae, f._: spittle
  / caeco _-are_: blind
  / infirmitas _-atis, f._: illness
  / factura _-ae, f._: making, creation
][
  - ut non recipiat secundum opera sua: “so that he may not be repaid according to his deeds”.
  - The healing of the man born blind is in John 9:6. His eyes had been missing since his creation, so Christ, by making them from clay, showed himself the creator of Adam.
]

// 24
#passage()[
  Nam interrogauimus dominum nostrum Iesum Christum dicentes: ‹Quis peccauit, hic aut parentes eius, ut caecus nasceretur?› Et respondens nobis dixit: ‹Nec hic peccauit nec parentes eius, sed ut manifestentur opera dei in eo›, id est, ut manifestus fieret artifex qui eum fecerat, cum ipse faceret quod minus fecerat. Nam et hoc, quod pro bonis mala recepturus esset, praedictum est in persona eius per Dauid, cum diceret: ‹Retribuerunt mihi mala pro bonis, et odium pro dilectione mea.› Denique posteaquam paralyticos curauit, leprosos mundauit, caecos illuminauit, daemones fugauit et mortuos suscitauit, omnes una uoce clamauerunt: ‹Reus est mortis.› Et quod a suo discipulo tradendus erat, hoc ordine praedictum est per Dauid: ‹Qui edebat panes meos ampliauit aduersus me supplantationem.›
][
  / artifex _-icis, m._: craftsman, maker
  / retribuo _-ere_: pay back
  / dilectio _-onis, f._: love
  / posteaquam: after
  / paralyticus _-i, m._: paralysed man
  / reus _-a, -um + gen._: guilty of; reus mortis: deserving death
  / trado _-ere_: hand over, betray
  / supplantatio _-onis, f._: tripping up, deceit
][
  - cum ipse faceret quod minus fecerat: “when he himself made what he had left unmade”.
  - John 9:2–3; Psalm 108:5; Matthew 26:66; Psalm 40:10.
]

// 25
#passage(new-paragraph: true)[
  Haec omnia, uiri fratres filii Abrahae, praedixerunt loquente per os eorum spiritu sancto. Numquid, si hoc non credimus, poterimus euadere perpetui ignis supplicia? Aut non merito puniendi erimus, cum gentes credant uocibus prophetarum, et non credamus nos patriarchis et prophetis nostris? Erubescenda et punienda tot factis et sceleribus crimina lachrymosis uocibus lugeamus, ut poenitentiam nostram pius indultor accipiat, ne illa nobis eueniant contemptoribus quae in Moise leguntur et in Dauid: ‹Aperta est terra et deglutiuit Datham, et operuit super synagogam Abiron; exarsit ignis in synagoga eorum, et flamma combussit peccatores.›»
][
  / os _oris, n._: mouth
  / euado _-ere_: escape
  / supplicium _-ii, n._: punishment
  / patriarcha _-ae, m._: patriarch
  / erubesco _-ere_: blush; erubescendus: shameful
  / punio _-ire_: punish
  / scelus _-eris, n._: crime
  / crimen _-inis, n._: charge; crime
  / lachrymosus _-a, -um_: tearful (classical lacrimosus)
  / lugeo _-ere_: mourn
  / indultor _-oris, m._: one who forgives
  / contemptor _-oris, m._: despiser
  / deglutio _-ire_: swallow up
  / exardesco _-ere, -arsi_: blaze up
  / comburo _-ere, -bussi_: burn up
][
  - The quotation is Psalm 105:17–18, on the rebellion of Dathan and Abiron in Numbers 16.
]

// 26
#passage(new-paragraph: true)[
  Haec et his similia dicente Iacobo, tantam dominus gratiam apostolo suo contulit ut omnes una uoce clamarent: «Peccauimus, iniuste egimus. Da remedium, quid faciamus.» Quibus Iacobus ait: «Viri fratres, nolite desperare. Credite tantum et baptizemini, et delebuntur omnia peccata uestra.»
][
  / iniuste: unjustly
  / remedium _-ii, n._: remedy
  / despero _-are_: despair
  / baptizo _-are_: baptise
  / deleo _-ere_: wipe out
][
  - Compare Acts 2:37–38.
]

// 27
#passage(new-paragraph: true)[
  Post aliquot dies Abiatar, pontifex anni illius, uidens tantum populum domino credidisse, repletus zelo per pecunias excitauit sedicionem grauissimam, ita ut uir unus, scriba phariseorum, mitteret funem in collo eius et perduceret eum ad praetorium Herodis regis. Herodes autem, filius Archelai regis, iussit decollari eum.
][
  / aliquot: some, several
  / pontifex _-icis, m._: high priest
  / grauissimus _-a, -um_: very serious
  / scriba _-ae, m._: scribe
  / funis _-is, m._: rope
  / praetorium _-ii, n._: governor’s residence
  / Archelaus _-i, m._: Archelaus
][
  - Herodes autem filius Archelai regis: a mistake. The Herod of Acts 12 is Agrippa I, a grandson of Herod the Great. López Ferreiro notes that the Codex Calixtinus already pointed this out.
]

// 28
#passage(new-paragraph: true)[
  Cumque duceretur ad decollationem, uidit paralyticum iacentem et clamantem: «Sancte Iacobe, apostole Iesu Christi, libera me a doloribus quibus omnia #fol[40] membra mea cruciantur.» Et ait ad eum: «In nomine domini nostri Iesu Christi, pro cuius fide ducor ad decollationem, exurge sanus et benedic saluatorem tuum.» Et protinus surrexit, et gaudens cucurrit, et benedixit nomen domini nostri Iesu Christi.
][
  / decollatio _-onis, f._: beheading
  / iaceo _-ere_: lie
  / membrum _-i, n._: limb
  / benedico _-ere + acc._: bless, praise
  / protinus: at once
][

]

// 29
#passage(new-paragraph: true)[
  Tunc ille scriba pharisaeorum, qui funem ei in collum misit et traxit eum, mittens se ad pedes eius (qui quidem Iosias, id enim nomen ei erat): «Obsecro te», ait, «des mihi indulgentiam, et facias me nominis sancti participem.» Intelligens autem Iacobus uisitatum cor eius a domino, dixit ei: «Tu credis quia dominus Iesus Christus, quem crucifixerunt Iudaei, ipse sit uerus filius dei uiui?» Et ait Iosias: «Ego credo, et haec est fides mea ex hac hora, quia ipse est filius dei.»
][
  / traho _-ere, traxi_: drag
  / obsecro _-are_: beg
  / intellego _-ere_: understand
  / uisito _-are_: visit; of God: touch, come to
][
  - The sentence breaks off: ille scriba … mittens se ad pedes eius has no main verb, and the scribe’s words follow directly. The parenthesis qui quidem Iosias, id enim nomen ei erat gives his name.
  - Tu credis quia … sit: “do you believe that … is”.
]

// 30
#passage()[
  Tunc Abiatar pontifex fecit eum teneri, et dixit ei: «Si non discesseris a Iacobo et maledixeris nomen Iesu, cum ipso decolaberis.» Dicit ei Iosias: «Maledictus tu, et maledicti omnes dies tui. Nomen autem domini Iesu Christi, quem Iacobus praedicat, est benedictum in saecula.» Tunc Abiatar iussit pugnis caedi os eius, et missa de eo legatione ad Herodem impetrauit ut simul cum Iacobo decollaretur.
][
  / discedo _-ere + a_: depart from, abandon
  / maledico _-ere + acc._: curse (classical + dat.)
  / decolo _-are_: behead (= decollo)
  / pugnus _-i, m._: fist
  / caedo _-ere_: strike
  / legatio _-onis, f._: embassy, message
  / impetro _-are_: obtain by asking
][

]

// 31
#passage(new-paragraph: true)[
  Ventum est autem ad locum ubi capite plectendi erant, et dixit Iacobus spiculatori: «Priusquam nos decolles, facito nobis aquam dari.» Et allata est ei lagena aqua plena. Tunc dixit ad Iosiam: «Credis in patrem et filium et spiritum sanctum?» At ubi dixit Iosias: «Credo», perfudit eum Iacobus et dixit ei: «Da mihi pacis osculum.» Cumque osculatus esset eum, posuit manum suam super caput eius et benedixit eum, et fecit signaculum crucis Christi in frontem eius. Atque ita, perfectus in fide domini nostri Iesu Christi, cum apostolo eadem hora martyr effectus perrexit ad dominum, cui est honor et gloria in saecula saeculorum.
][
  / plecto _-ere_: punish; capite plecti: be beheaded
  / spiculator _-oris, m._: executioner
  / lagena _-ae, f._: flask
  / perfundo _-ere, -fudi_: pour over
  / osculum _-i, n._: kiss
  / signaculum _-i, n._: sign, seal
  / frons _frontis, f._: forehead
  / perfectus _-a, -um_: complete, perfect
][
  - From Et allata est ei lagena the Codex Calixtinus continues differently. Its version follows below.
  - perfudit eum: James baptises him by pouring the water over him.
]

// 32
#passage(new-paragraph: true, head: [The longer ending in the Codex Calixtinus])[
  #fol[402] Et allata est ei lagena plena aqua. Tunc iussit Iosiam expoliari, et acepta lagena dixit ei: «Iosia, credis in deum patrem omnipotentem, creatorem celi et terre?» At ille dixit: «Credo.» Et apostolus ait: «Credis in Iesum Christum, filium eius unicum, dominum nostrum, natum et passum et resuscitatum et ad patris dexteram sessum?» Et ille inquit: «Credo.» Et apostolus: «Credis», inquit, «et in spiritum sanctum, sanctam ecclesiam catholicam, sanctorum communionem, peccatorum remissionem, carnis resurrectionem, uitam post mortem?» At ille dixit: «Credo.» Tunc perfudit eum tercio apostolus sub trino nomine deifico, et dixit ei: «Da mihi, fili mi, osculum pacis.» Cumque osculatus esset eum, posuit manum super caput #fol[403] eius, et benedixit eum, et fecit signaculum crucis Christi in fronte eius, et dixit ei: «Oremus, frater, ad dominum, ut animas nostras recipere dignetur qui fecit eas.»
][
  / expolio _-are_: strip (classical exspolio)
  / acepta: for accepta
  / resuscito _-are_: raise again
  / sessus _-a, -um_: seated
  / communio _-onis, f._: fellowship, communion
  / remissio _-onis, f._: forgiveness
  / resurrectio _-onis, f._: resurrection
  / tercio: a third time (tertio)
  / trinus _-a, -um_: threefold
  / deificus _-a, -um_: divine
][
  - James asks the questions of the Apostles’ Creed, as at a baptism, and baptises Josias three times, in the names of the Father, the Son and the Spirit.
]

// 33
#passage(new-paragraph: true)[
  Et cum a spiculatore locum orationis beatus Iacobus impetrasset, orauit ad dominum cordis luminibus in celum, manibus extensis, sursum aspiciens; ebraice dixit: «Domine Iesu Christe, qui cum eterno patre et spiritu sancto eternaliter regnas; qui Adam de terra paradisiaca mirabiliter formasti, quem malignus hostis decipiendo secum ad tartara duxit; quem non auro uel argento, sed sanguine proprio redemisti; qui cum deus esses, homo factus propter eum, natus ex incorrupta uirgine, passus in cruce, ad inferos descendisti, et eum paradiso unde corruerat reddidisti, et tercia die a mortuis resurrexisti:
][
  / impetro _-are_: obtain
  / cordis lumina: the eyes of the heart
  / ebraice: in Hebrew
  / eternaliter: eternally
  / paradisiacus _-a, -um_: of paradise
  / malignus hostis: the evil enemy, the devil
  / tartara _-orum, n._: the underworld
  / redimo _-ere, -emi_: buy back, redeem
  / incorruptus _-a, -um_: untouched, virgin
  / corruo _-ere, -rui_: fall
][
  - The prayer runs as one long address: qui …, qui …, qui …, then tu, domine, …
]

// 34
#passage()[
  tu, domine, duodecim homines ex omnibus qui erant in mundo elegisti ut essent in orbe testes operum tuorum; intra quorum numerum non meis meritis, set tua ineffabili gratia aggregare me dignasti, dum supra mare Galilee, te uocante, relictis omnibus et patre, secutus \[sum\] una cum fratre meo Iohanne. Nobis enim ostendere dignasti arcana mirabilium tuorum: dum enim suscitares filiam archisinagogi in domo, neminem intrare permisisti nisi me, Petrum et Iohannem fratrem meum; et dum esses in monte Thabor et transfigurares te in numine patris tui, nemini apostolorum permisisti hec uidere nisi mihi, Petro et Iohanni fratri meo.
][
  / aggrego _-are_: add to the flock
  / dignor _-ari_: think worthy; deign (here active: dignasti)
  / arcanum _-i, n._: secret
  / archisinagogus _-i, m._: ruler of the synagogue
  / Thabor: Mount Tabor, the mountain of the Transfiguration
  / transfiguro _-are_: change the form of
  / numen _-inis, n._: divine power, majesty
][
  - relictis omnibus et patre, secutus [sum]: Mark 1:19–20. James was there when Jairus’s daughter was raised (Mark 5:37) and at the Transfiguration (Mark 9:2).
]

// 35
#passage()[
  Michi uero cum aliis apostolis post resurrectionem tuam in multis apparuisti argumentis, et digno amore comedisti nobiscum et bibisti. Et dum in die ascensionis tue ad patrem tuum redires, et apostolos tuos spiritu sancto repletos per uniuersum mundum mitteres, ut manifestarent euangelium tuum omnibus gentibus et baptizarent eas in nomine tuo, ego uero no#fol[404]men tuum manifestaui non solum in Iudea, uerum etiam in omni Samaria, et fui testis mirabilium tuorum usque ad gentes occidentales, inter quas multa passus sum obprobria, blasphemias, irrisiones, contentiones.
][
  / argumentum _-i, n._: proof (Acts 1:3, in multis argumentis)
  / redeo _-ire_: go back
  / manifesto _-are_: make known
  / occidentalis _-e_: western
  / obprobrium _-ii, n._: reproach, insult
  / blasphemia _-ae, f._: slander
  / irrisio _-onis, f._: mockery
  / contentio _-onis, f._: quarrel
][
  - usque ad gentes occidentales: “as far as the peoples of the West”, that is, to Spain.
]

// 36
#passage()[
  Et nunc, domine, sicut famulus domino suo reuertitur a quo missus est, sic ad te, qui me misisti, reuertor, ut suscipias me discipulum tuum, et aperias michi ianuam uite eterne, et perducas me in celestibus, ut expectare merear et uidere fratres meos apostolos, qui uenturi sunt post me. Tribue ergo, queso, illis qui audierunt et per me crediderunt et credituri sunt in te salutem in regno tuo; quia tu es magister meus Christus, quem dilexi, quem amaui, in quo credidi, quem secutus sum usque in hac ora qua passurus sum pro te, qui sine fine regnas in eterna secula.»
][
  / famulus _-i, m._: servant
  / ianua _-ae, f._: door
  / celestia _-ium, n._: heaven
  / tribuo _-ere_: grant
  / queso: please (quaeso)
  / ora: for hora
][

]

// 37
#passage(new-paragraph: true)[
  Finita itaque oratione, exuit beatus Iacobus uestimenta sua et dedit ea persecutoribus, et flexis ad terram genibus, manibus extensis ad celum eleuatis, extendit collum persecutori dicens: «Suscipiat terra terrenum corpus meum spe resurgendi; suscipiat celum celestem spiritum meum.» Cumque hoc dixisset, euaginauit gladium persecutor et eleuauit in altum, et percussit bis in collo eius, et abscidit caput eius sanctissimum, et statim pretiosus sanguis emanauit. Et non cecidit caput eius ad terram, set beatus apostolus, uirtute dei plenus, accepit in brachiis suis, que ad celum eleuauerat; et sic permansit genibus flexis et caput tenens in ulnis, donec ueniret nox, in qua discipuli eius corpus acciperent.
][
  / exuo _-ere, -ui_: take off
  / flecto _-ere, flexi, flexum_: bend
  / euagino _-are_: unsheathe
  / percutio _-ere, -cussi_: strike
  / abscido _-ere, -cidi_: cut off
  / emano _-are_: flow out
  / brachium _-ii, n._: arm
  / ulna _-ae, f._: forearm; ulnae: arms
][
  - The same is told of St Denis of Paris, who carried his head. López Ferreiro suspects that a monk of Saint-Denis contributed to this part of the Codex.
]

// 38
#passage(new-paragraph: true)[
  Interea quidam qui missi fuerant ab Herode caput eius arripere temptauerunt, set non ualuerunt: manus enim eorum super beati Iacobi pretiosissimum corpus rigebant.
][
  / arripio _-ere_: seize
  / tempto _-are_: try
  / rigeo _-ere_: be stiff
][

]

// 39
#passage(new-paragraph: true)[
  #fol[405] Statimque persecutor decollauit beatum Iosiam, martirem Christi, beati Iacobi discipulum.
][
  / martir _-iris, m._: martyr (martyr)
  / persecutor _-oris, m._: persecutor; here: the executioner
][

]

// 40
#passage(new-paragraph: true)[
  Et mox factus est terremotus ingens, et celum apertum est, et mare concussum est, et tonitruum intolerabile factum est, et tellus aperta iniquorum partem maximam deglutiuit, et lux magna in regione illa effulsit, et angelica turba audita est a multis, in aera eorum ferens animas in celestibus sedibus, ubi sine fine letantur. O quam pessima et amara dies illa prauis! Quam preciosa atque gloriosa iustis! Qua sancti ad celum, mali ad orcum tendunt! Pretiosa enim mors sanctorum in conspectu domini, et mors peccatorum pessima est, et qui oderunt iustum delinquent.
][
  / terremotus _-us, m._: earthquake
  / concutio _-ere, -cussi, -cussum_: shake
  / tonitruum _-i, n._: thunder
  / tellus _-uris, f._: earth
  / iniquus _-a, -um_: wicked
  / effulgeo _-ere, -fulsi_: shine out
  / angelicus _-a, -um_: of angels
  / letor _-ari_: rejoice (laetor)
  / prauus _-a, -um_: wicked
  / orcus _-i, m._: the underworld
][
  - Pretiosa … in conspectu domini: Psalm 115:15. et mors peccatorum pessima, et qui oderunt iustum delinquent: Psalm 33:22.
]

// 41
#passage()[
  Ilico omnes qui aderant, perterriti ac pauore concussi, clamantes dicere ceperunt: «Verus deus est ille quem predicauit iste, quem crucifixerunt Iudei.» Alii uero dicebant: «Vere erat homo dei iste, et iuste destruet dominus locum istum et ciuitatem istam propter necem eius, quia iniuste decollatus est.»
][
  / ilico: on the spot, at once
  / perterreo _-ere, -ui, -itum_: frighten thoroughly
  / pauor _-oris, m._: terror
  / destruo _-ere_: destroy
  / nex _necis, f._: violent death
][

]

// 42
#passage(new-paragraph: true)[
  Transacto uero die, sequenti nocte uenerunt discipuli eius ad eum, et inuenerunt illum, ut prediximus, genibus flexis et caput tenentem in ulnis; et posuerunt corpus eius et caput in pera ceruina cum aromatibus preciosis, et transtulerunt illud a Iherosolimis in Gallecia, angelo domini comitante, per mare, et ibi sepelierunt illud, ubi ueneratur usque in hodiernum diem.
][
  / pera _-ae, f._: bag
  / ceruinus _-a, -um_: of deer; pera ceruina: a deerskin bag
  / aromata _-um, n._: spices
  / Gallecia _-ae, f._: Galicia
  / comitor _-ari_: accompany
  / ueneror _-ari_: venerate
][
  - in Gallecia: for in Galleciam. The body is brought by sea to Galicia, where Santiago de Compostela grew up around the tomb.
]

