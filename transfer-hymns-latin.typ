// Hymns on the transfer of James: reading text with vocabulary.
// Compile with: typst compile transfer-hymns-latin.typ
//
// Each passage has three parts: #passage[text][vocabulary][notes].
// A passage with a name can be referred to with #see("name").

#let text-size = 12.5pt
#let gloss-size = 9pt
#let quiet = luma(45%)

#set document(title: "Hymns on the Transfer of James", author: ())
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
  #text(size: 17pt)[Hymns on the Transfer of James] \
  #v(1mm)
  #text(size: 10.5pt, fill: quiet)[
    Songs of the breviary, of the Codex Calixtinus and of the pilgrims, with vocabulary
  ]
]
#v(4mm)

#columns(2, gutter: 8mm)[
  *How to use this.* The vocabulary stands beside each passage. A word is explained once, where it first needs explaining. Names and words that keep coming back are in the list below. The hymns run from easy to hard. They retell the story of the booklet _The Transfer and the Tomb of James_, so it helps to have read that first. Small numbers such as #fol[LF 209] show where a new page of the printing starts.

  *The texts* are from A. López Ferreiro (LF), _Historia de la Santa A. M. Iglesia de Santiago de Compostela_ I (1898), pp. 208–212. Claude transcribed them, proofread them twice against the page images, and added modern punctuation. The printing has misprints and some senseless readings. They are corrected from the edition of G. M. Dreves, who used the manuscripts: _Analecta hymnica medii aevi_ XVI and XVII (1894). Where Dreves differs in other interesting ways, the notes say so. The list of corrections is in `transfer-of-james-latin.md`. Claude also wrote the vocabulary and notes.

  #colbreak()
  *How the verse works.* These poets do not count long and short syllables, as Virgil does. They count syllables, and place the accent at the end of the line. In the first hymn every line has eight syllables, with the accent on the last but two: _Adést díes laetítiae_. Lines rhyme, often on the last syllable only. Because _ae_ sounded like _e_, _sarcinae_ rhymes with _regimine_.

  *Word order* is freer than in prose, and lines are often one phrase each. Look for the verb first. Where the order is difficult, a note helps.

  *Spelling.* As in the first booklet, all texts have _ae_, _v_ for the consonant and _i_ for _j_. Other medieval spellings are kept, such as _iusticia_, _martir_ and _propicius_. Letters in round brackets cannot be read in the manuscript, or are missing there, and were supplied by an editor.
]
#v(2mm)

#block(width: 100%, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(size: gloss-size, fill: quiet)[Names, and words that keep coming back]
  #v(1mm)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm, glosses[
  / apostolus _-i, m._: apostle
  / caelestis _-e_: heavenly
  / discipulus _-i, m._: disciple
  / draco _-onis, m._: dragon
  / fulgeo _-ere_: shine
  / Gallecia, Galicia _-ae, f._: Galicia
  / Hispania _-ae, f._: Spain
  ], glosses[
  / Iacobus _-i, m._: James
  / Ioppe _-es, f., acc._ Ioppem: Joppa, now Jaffa
  / Iria, Yria, Hyria _-ae, f._: Iria (now Padrón), port in Galicia
  / laus _laudis, f._: praise
  / miraculum _-i, n._: miracle
  / navis _-is, f._: ship
  / passio _-onis, f._: suffering, Passion
  ])
]

#pagebreak(weak: true)
#section[1. Vespers hymn][For evening prayer on the feast of the transfer, 30 December. From the old Breviary of Compostela (LF 209). Dreves found this hymn in breviaries from the 14th century on.]

// 1
#passage()[
  #fol[LF 209] Adest dies laetitiae, \
  beatus in quo Iacobus \
  terris datur Hispaniae \
  dux et patronus inclytus.

  Qui pro Christo supplicium \
  primus passus prae ceteris \
  apostolis, indicium \
  in caelum dedit itineris.
][
  / adsum _-esse_: be here
  / laetitia _-ae, f._: joy
  / patronus _-i, m._: protector, patron
  / inclytus _-a, -um_: famous (inclitus)
  / supplicium _-ii, n._: punishment, execution
  / patior _pati, passus_: suffer
  / prae _+ abl._: before; for, because of
  / indicium _-ii, n._: sign, indication
][
  - Order: in quo beatus Iacobus terris Hispaniae datur.
  - indicium … itineris: “showed the way to heaven”. Dreves: indicium caeli dedit itineris.
]

// 2
#passage()[
  Cuius corpus discipuli \
  nocte levantes media, \
  profani metu populi, \
  petunt Ioppem praesidia.

  Navis parata mittitur \
  illis a Deo marium; \
  corpus in ea ducitur \
  per maris longum spatium.
][
  / levo _-are_: lift, take up
  / profanus _-a, -um_: unholy
  / metus _-us, m._: fear
  / peto _-ere_: make for; ask
  / praesidium _-ii, n._: protection
  / spatium _-ii, n._: space, distance
][
  - praesidia stands beside Ioppem: “Joppa, as a refuge”.
  - Deo marium: “the God of the seas”.
]

// 3
#passage()[
  Post dies septem Iriae \
  portum intrantes gaudio, \
  omnes caelesti curiae \
  laudes cantant tripudio.

  Ibi multa miracula \
  ostenduntur divinitus; \
  corpus ardens ut facula \
  fulgore fulget caelitus.

  Gloria tibi, Domine, \
  qui natus est de Virgine, \
  cum Patre et Sancto Spiritu \
  in sempiterna saecula. Amen.
][
  / curia _-ae, f._: court
  / canto _-are_: sing
  / tripudium _-ii, n._: dancing, jubilation
  / ostendo _-ere_: show
  / divinitus: by God’s power
  / ardeo _-ere_: burn
  / facula _-ae, f._: torch
  / fulgor _-oris, m._: brightness
  / caelitus: from heaven
  / sempiternus _-a, -um_: everlasting
  / saeculum _-i, n._: age, century; world
][
  - gaudio and tripudio: “with joy”, “with jubilation”.
  - natus est: one expects es, “who were born”.
]

#section[2. Antiphons for Matins][An antiphon is a verse sung before and after a psalm. Matins, the night office, has three parts called nocturns, with three antiphons each. Together these nine tell the whole story (LF 210). Lines of eight and seven syllables alternate.]

// 4
#passage(head: [First nocturn])[
  #fol[LF 210] Multis fulgens miraculis, \
  dies haec hodierna; \
  datur iucunda populis \
  laetitia superna.

  In tenebris sedentibus, \
  obsessis umbra mortis, \
  lucis fulgens sideribus \
  patronus datur fortis.

  Esto gaudens, Hispania, \
  deposito maerore, \
  digna cantans praeconia, \
  tripudians honore.
][
  / hodiernus _-a, -um_: of today
  / iucundus _-a, -um_: delightful
  / supernus _-a, -um_: from on high
  / tenebrae _-arum, f._: darkness
  / obsideo _-ere, -sedi, -sessum_: besiege
  / umbra _-ae, f._: shadow
  / sidus _-eris, n._: star
  / maeror _-oris, m._: sorrow
  / depono _-ere, -posui, -positum_: lay down
  / dignus _-a, -um_: worthy
  / praeconium _-ii, n._: proclamation, praise
  / tripudio _-are_: dance, rejoice
][
  - Supply est with the first two lines.
  - In tenebris … mortis: after Luke 1:79, the song of Zechariah. sedentibus and obsessis are datives with datur.
  - esto gaudens: gaude. esto is an imperative of esse.
  - deposito maerore: ablative absolute.
]

// 5
#passage(head: [Second nocturn])[
  Per maris undas ducitur \
  post sacram suam mortem; \
  navis parata mittitur \
  secundum Dei sortem.

  Quam intrantes discipuli \
  accedunt deducentes \
  corpus sacrum Apostoli, \
  prae gaudio psallentes.

  Post dies septem Iriae \
  ad portum applicantes, \
  civem caelestis curiae \
  deducunt exultantes.
][
  / unda _-ae, f._: wave
  / secundum _+ acc._: according to
  / sors _sortis, f._: lot; decision
  / accedo _-ere_: approach
  / deduco _-ere_: bring with one
  / psallo _-ere_: sing (psalms)
  / applico _-are_: put in, land
  / exulto _-are_: rejoice (exsulto)
][
  - Quam: navem.
]

// 6
#passage(name: "drama", head: [Third nocturn])[
  A rege locus petitur \
  in quo sepeliatur; \
  caemento pons dissolvitur, \
  turba(que) flagellatur.

  Draco peringens rumpitur, \
  tauri fortes domantur, \
  fera matrona vincitur, \
  et loca consecrantur.

  Visis tantis miraculis \
  matrona baptizatur, \
  et reprobatis idolis \
  sepultura paratur.
][
  / sepelio _-ire, -ivi, sepultum_: bury
  / caementum _-i, n._: masonry
  / pons _-ntis, m._: bridge
  / dissolvo _-ere_: loosen, break up
  / flagello _-are_: scourge, punish
  / peringens _-entis_: huge
  / rumpo _-ere_: burst
  / taurus _-i, m._: bull
  / domo _-are_: tame
  / ferus _-a, -um_: wild, fierce
  / matrona _-ae, f._: lady
  / consecro _-are_: consecrate
  / baptizo _-are_: baptise
  / reprobo _-are_: reject
  / idolum _-i, n._: idol
  / sepultura _-ae, f._: burial; tomb
][
  - The king sends men after the disciples, and the bridge breaks under the pursuers. The lady (Lupa or Luparia) sends the disciples to the dragon’s mountain for her wild bulls.
  - caemento … dissolvitur: “breaks loose from its masonry”.
  - Dreves has et turba for turba(que).
]

#section[3. Hymn for Matins and Lauds][Dreves prints this as two hymns, the first half for Matins and the second, from _Nam draco_, for Lauds, the prayer at daybreak. That explains the sudden _Nam_. He notes that they are one poem, divided (LF 209–210).]

// 7
#passage()[
  #fol[LF 209] Gaude, felix Hispania, \
  laetis exultans mentibus, \
  tui ducis sollemnia \
  dignis cantando laudibus.

  Hic est ille magnificus \
  miles, potens certamine, \
  primus palma glorificus \
  apostolorum agmine.
][
  / sollemnia _-ium, n._: feast
  / magnificus _-a, -um_: splendid
  / potens _-entis_: powerful
  / certamen _-inis, n._: contest, fight
  / palma _-ae, f._: palm (of victory)
  / glorificus _-a, -um_: glorious
  / agmen _-inis, n._: troop
][
  - Order: cantando sollemnia ducis tui dignis laudibus.
  - tui, laudibus: so Dreves. LF prints cui and ludibus (“games”).
  - primus: the first apostle to win the palm of martyrdom.
]

// 8
#passage()[
  Qui post mortis sententiam \
  navi deductus Iriam \
  tibi dedit notitiam \
  magnae caelestis curiae,

  ut reprobares idola \
  cum omnibus piaculis, \
  iam fide facta credula \
  multis visis miraculis.
][
  / sententia _-ae, f._: sentence
  / notitia _-ae, f._: knowledge
  / piaculum _-i, n._: sin; offering for sin
  / credulus _-a, -um_: believing
][
  - tibi: Spain. She is also the subject of reprobares and the feminine in facta credula.
  - reprobares: so Dreves. LF prints reprobaret.
]

// 9
#passage()[
  Nam draco magnus rumpitur \
  percussus a discipulis; \
  signo crucis obsequitur \
  turba boum horribilis.

  Caemento pons dissolvitur; \
  turbae merguntur flumine; \
  fera matrona vincitur, \
  Christi suscepto nomine.
][
  / percutio _-ere, -cussi, -cussum_: strike
  / crux _crucis, f._: cross
  / obsequor _-sequi + dat._: obey
  / bos _bovis, gen. plur._ boum: ox, cow
  / mergo _-ere_: sink, drown
  / suscipio _-ere, -cepi, -ceptum_: take up, accept
][
  - Christi suscepto nomine: ablative absolute. She becomes a Christian.
]

// 10
#passage()[
  Corpusque statim conditur \
  diversis aromatibus \
  et Compostellam ducitur \
  psalmis, hymnis caelestibus.

  #fol[LF 210] Ubi sepultum tumulo \
  multis fulget prodigiis; \
  virtute vitae pabulo \
  nos regens ac praesidiis.

  Gloria tibi, Domine, \
  qui natus est de Virgine, \
  cum Patre et Sancto Spiritu \
  in sempiterna saecula. Amen.
][
  / aroma _-atis, n._: spice
  / psalmus _-i, m._: psalm
  / hymnus _-i, m._: hymn
  / tumulus _-i, m._: tomb
  / prodigium _-ii, n._: wonder
  / pabulum _-i, n._: food
  / rego _-ere_: guide
][
  - Corpusque: so Dreves. LF has Corpns.
  - conditur: the rhythm asks for cónditur, from condere, “is laid away (in spices)”. The sense would also suit condítur, from condire, “is embalmed”.
  - virtute … praesidiis is hard to construe. Dreves: virtutis, vitae pabulo nos regit et praesidiis, “he guides us with the food of virtue and of life, and with his protection”.
]

#section[4. The pilgrims’ song _Dum pater familias_][A song with its music on a loose leaf of the Codex Calixtinus, in a hand of the late 12th century. López Ferreiro calls it a Flemish hymn, because of the Germanic cry in it. The refrain _Primus ex apostolis_ returns after every stanza (LF 211–212).]

// 11
#passage()[
  #fol[LF 211] Dum pater familias, \
  rex universorum, \
  donaret provincias \
  ius apostolorum, \
  Iacobus Hispanias \
  lux illustrat morum.

  _Primus ex apostolis, \
  martir Ierosolimis, \
  Iacobus egregio \
  sacer est martirio._
][
  / pater familias _m._: master of the house
  / universi _-orum, m._: all people
  / dono _-are_: give
  / ius _iuris, n._: right, law
  / illustro _-are_: light up
  / mos _moris, m._: custom; _plur._ character
  / martir _-iris, m._: martyr
  / Ierosolimis: in Jerusalem
  / egregius _-a, -um_: outstanding
  / martirium _-ii, n._: martyrdom
][
  - Dum … donaret: cum … donaret. God divides the world among the apostles.
  - ius apostolorum stands beside provincias: “the provinces, as the right of the apostles”.
  - Order: Iacobus, lux morum, Hispanias illustrat.
]

// 12
#passage(name: "ultreia")[
  Iacobi Gallecia \
  opem rogat piam, \
  glebae cuius gloria \
  dat insignem viam, \
  ut precum frequentia \
  cantet melodiam:

  _Herru Sanctiagu! \
  Got Sanctiagu!_ \
  Eultreia! esuseia! \
  #fol[LF 212] Deus, adiuva nos!
][
  / ops _opis, f._: help
  / pius _-a, -um_: kind; devout
  / gleba _-ae, f._: clod of earth; here: remains
  / insignis _-e_: remarkable, famous
  / preces _-um, f._: prayers
  / frequentia _-ae, f._: crowd
  / melodia _-ae, f._: tune
  / adiuvo _-are_: help
][
  - glebae cuius gloria: “the glory of whose remains”. The famous road is the pilgrims’ way.
  - precum frequentia: “the crowd of prayers”, that is, of people praying.
  - Herru, Got Sanctiagu: “Lord Saint James, good Saint James”. Dreves wonders whether Grot (“great”) is meant.
  - Eultreia! esuseia!: “Onward! Upward!” Compare passage #see("vunt").
  - adiuva: Dreves reads Deus aia nos in the manuscript.
]

// 13
#passage()[
  Iacobo dat parium \
  omnis mundus gratis, \
  ob cuius remedium \
  miles pietatis \
  cunctorum praesidium \
  est ad vota satis.

  Iacobum miraculis \
  quae fiunt per illum \
  arctis in periculis \
  acclamet ad illum, \
  quisquis solvi vinculis \
  sperat propter illum.
][
  / gratis: freely
  / remedium _-ii, n._: cure, help
  / pietas _-atis, f._: devotion; kindness
  / cuncti _-ae, -a_: all
  / votum _-i, n._: vow, prayer
  / arctus _-a, -um_: narrow; pressing (artus)
  / acclamo _-are_: call to
  / quisquis: whoever
  / solvo _-ere_: loosen, free
  / vinculum _-i, n._: chain
][
  - parium: probably “tribute”, like Spanish parias (my guess).
  - ob cuius remedium: “because of his help”. miles pietatis is James.
  - Order: quisquis … sperat, in arctis periculis acclamet ad illum. Iacobum at the beginning has no verb of its own.
  - miraculis: “because of the miracles”.
]

// 14
#passage()[
  O beate Iacobe, \
  virtus nostra vere, \
  nobis hostes remove \
  tuos ac tuere, \
  ac devotos adhibe \
  nos tibi placere.

  Iacobo propicio \
  veniam speremus; \
  et, quas ex obsequio \
  merito debemus, \
  patri tam eximio \
  dignas laudes demus. Amen.
][
  / vere: truly
  / removeo _-ere_: remove
  / tueor _-eri_: protect
  / devotus _-a, -um_: devoted
  / adhibeo _-ere_: bring, apply
  / propicius _-a, -um_: gracious (propitius)
  / venia _-ae, f._: pardon
  / obsequium _-ii, n._: service; _plur. also_ funeral honours
  / merito: rightly
  / eximius _-a, -um_: excellent
][
  - nobis: “from us”. tuere: imperative, with tuos as object, “and protect your own”.
  - adhibe … placere: “bring us to please you as devoted people”.
  - Iacobo propicio: ablative absolute, “with James’s favour”.
  - quas belongs to laudes. Above ex obsequio the manuscript offers another reading, ex officio.
]

#section[5. Sequence in Latin, Greek and Hebrew][A sequence is sung at Mass before the Gospel. Two half-stanzas in turn have the same tune. The heading says that Pope Calixtus shortened it. In the Codex Calixtinus this text contains Hebrew words, with the Latin meaning written above them. López Ferreiro prints that Latin, in italics, and leaves out the Hebrew. The Hebrew words are listed after the text (LF 210–211).]

// 15
#passage()[
  #fol[LF 210] Gratulemur et laetemur \
  summa cum laetitia;

  laetabunda et _iucunda_ \
  gaudeat Hispania

  in gloriosi Iacobi \
  almi praefulgenti \
  _victoria_,

  qui _scandens_ caelos _hodie_ \
  in caelesti _coronatur_ \
  gloria.
][
  / gratulor _-ari_: rejoice, give thanks
  / laetor _-ari_: be glad
  / laetabundus _-a, -um_: full of joy
  / almus _-a, -um_: kind, holy
  / praefulgens _-entis_: shining bright
  / scando _-ere_: climb
  / corono _-are_: crown
][
  - praefulgenti belongs to victoria: “in the radiant victory of …”.
]

// 16
#passage()[
  Hic Iacobus Zebedaei, \
  _frater benedicti_ Ioannis, \
  supra _mare_ Galilaeae \
  a Salvatore _vocatur_;

  quo iubente, cunctis spretis, \
  fidem almae Trinitatis \
  velut _praedicator veritatis_ \
  praedicat in _Iudaea_.

  Iacobus ysquiros gratia \
  dat legis testimonia, \
  Christum pandit per saecula, \
  eundo per cosmi climata.
][
  / benedictus _-a, -um_: blessed
  / Galilaea _-ae, f._: Galilee
  / Salvator _-oris, m._: Saviour
  / sperno _-ere, sprevi, spretum_: despise
  / velut: as
  / praedico _-are_: preach
  / praedicator _-oris, m._: preacher
  / ysquiros: strong (Greek ἰσχυρός)
  / testimonium _-ii, n._: testimony
  / pando _-ere_: open, make known
  / cosmus _-i, m._: world (Greek κόσμος)
  / clima _-atis, n._: region (Greek κλίμα)
][
  - For the call see Matthew 4:21–22.
  - quo iubente, cunctis spretis: two ablatives absolute, “at his command, leaving everything behind”.
  - gratia: ablative, “strong in grace”.
  - climata: so Dreves. LF prints elimata.
]

// 17
#passage()[
  Messiae incarnatio \
  et sub Pilato passio \
  est Apostoli _sermo sanctus_,

  et Christi resurrectio, \
  mirabilis ascensio \
  est eius praedicatio _alta_.

  Dei _dicit_ magnalia, \
  prophetarum praeconia \
  adducit in testimonia,

  et David vaticinia \
  sunt illi concordantia: \
  aperte _nuntiat_ hic omnia.
][
  / Messias _-ae, m._: Messiah
  / incarnatio _-onis, f._: incarnation
  / Pilatus _-i, m._: Pilate
  / resurrectio _-onis, f._: resurrection
  / ascensio _-onis, f._: ascension
  / praedicatio _-onis, f._: preaching
  / magnalia _-ium, n._: mighty deeds
  / propheta _-ae, m._: prophet
  / adduco _-ere_: bring forward
  / vaticinium _-ii, n._: prophecy
  / concordo _-are_: agree
  / aperte: openly
  / nuntio _-are_: announce
][
  - est … sermo: “is the Apostle’s holy message”, is what he preaches.
  - David: genitive. His prophecies are the Psalms.
  - illi: with James.
]

// 18
#passage()[
  Tunc _magna_ \
  #fol[LF 211] miracula \
  faciebat, \
  praeclara prodigia; \
  _daemonia mala eiciebat_ \
  Christi athleta \
  divina _splendens_\que gratia.

  Hic _dedit_ se \
  martyrio \
  sub Herodis \
  imperio maligno \
  summi Regis Nato \
  pro athanato, \
  sed iam laetatur in gloria.
][
  / praeclarus _-a, -um_: splendid
  / daemonium _-ii, n._: demon
  / eicio _-ere_: drive out
  / athleta _-ae, m._: champion
  / splendeo _-ere_: shine
  / imperium _-ii, n._: rule
  / malignus _-a, -um_: wicked
  / natus _-i, m._: son
  / athanatus _-a, -um_: immortal (Greek ἀθάνατος)
][
  - splendensque: LF prints splendens que.
  - Order: pro summi Regis Nato athanato, “for the immortal Son of the highest King”. The manuscript does have that order. Dreves changed it to fit the tune.
  - ysquiros and athanatus recall the Greek prayer ἅγιος ὁ θεός, ἅγιος ἰσχυρός, ἅγιος ἀθάνατος, “Holy God, holy and strong, holy and immortal” (my suggestion).
]

// 19
#passage(name: "vunt")[
  Cuius gleba \
  est translata \
  a patria \
  Ierosolymitana \
  in Galicia optima, \
  nunc in qua divina \
  agit miracula.

  Sarcophagum \
  eius sacrum \
  aegri petunt, \
  salutem capiunt. \
  Cunctae gentes, linguae, tribus \
  illuc _vunt_ clamantes: \
  _sus eia, ultreia!_
][
  / transfero _-ferre, -tuli, -latum_: carry over
  / patria _-ae, f._: homeland
  / Ierosolymitanus _-a, -um_: of Jerusalem
  / optimus _-a, -um_: best
  / sarcophagum _-i, n._: stone coffin
  / aeger _-gra, -grum_: ill
  / salus _-utis, f._: health; salvation
  / tribus _-us, f._: tribe
  / illuc: to that place
  / clamo _-are_: shout
][
  - in Galicia: for in Galiciam. nunc in qua: in qua nunc.
  - aegri: so Dreves. LF prints aegris.
  - gentes, linguae, tribus: compare Revelation 7:9.
  - vunt: “they go”. The manuscript explains it above the line as vadunt. Dreves recognises Old French vont.
  - sus eia, ultreia: the pilgrims’ cry. The manuscript explains it as sursum perge, vade ante, “go up, go forward”.
]

// 20
#passage()[
  Et diversa \
  sacrificant munera,

  confitentes \
  sua digne vitia.

  Boanerges \
  qui nuncuparis, \
  Tonitrui \
  Natus vocaris, \
  Supplantator \
  nominaris, \
  a nobis \
  supplanta vitia.
][
  / sacrifico _-are_: offer
  / munus _-eris, n._: gift
  / confiteor _-eri_: confess
  / digne: worthily
  / vitium _-ii, n._: fault, vice
  / nuncupo _-are_: call
  / tonitruum _-i, n._: thunder
  / supplantator _-oris, m._: one who trips others up
  / nomino _-are_: name
  / supplanto _-are_: trip up, overthrow
][
  - vitia: so Dreves. LF prints vidua (“widow”).
  - Boanerges: “sons of thunder”, the name Jesus gives James and John (Mark 3:17).
  - Supplantator: the old explanation of the name Jacob, which is the same name as James. Jacob held his brother’s heel (Genesis 25:26; 27:36).
  - a nobis supplanta: “trip up our vices and rid us of them”.
]

// 21
#passage()[
  Qui vidisti \
  in Thabor monte \
  transformatum \
  Natum in Patre, \
  fac nos Iesum \
  perspicere \
  in poli \
  _aeterna_ gloria.

  O Iacobe \
  christicola, \
  sis protector \
  _plebi tuae_,

  ut cum Christo \
  tecum una \
  laetemur in saecula.
][
  / transformo _-are_: transform
  / perspicio _-ere_: see clearly
  / polus _-i, m._: sky, heaven
  / aeternus _-a, -um_: eternal
  / christicola _-ae, m._: worshipper of Christ
  / protector _-oris, m._: protector
  / plebs _plebis, f._: people
  / una: together
][
  - James was there when Jesus was transfigured (Matthew 17:1–2). in Patre: perhaps “in his Father’s glory” (my guess).
  - fac … perspicere: “make us see”.
  - tuae: so Dreves from the manuscript, and so the Hebrew. LF prints suae.
]

#v(8mm, weak: true)
#block(width: 100%, breakable: false, inset: (y: 3mm), stroke: (y: 0.4pt + quiet))[
  #text(weight: "bold")[The Hebrew words in the sequence] \
  #text(size: 9.5pt, fill: luma(30%))[As the manuscript spells them according to Dreves (XVII, pp. 195–196), with the Hebrew words that he recognises, here in a simple transcription, and the Latin written above. The question marks are his. The writer often has _z_ where Hebrew has _d_, _th_ or _s_.]
  #v(1mm)
  #set text(size: gloss-size)
  #let row = (a, b, c) => (text(style: "italic", a), b, c)
  #grid(columns: (1fr, 1fr), column-gutter: 8mm,
    table(columns: (1.1fr, 1.3fr, 1.4fr), stroke: none, inset: (x: 0pt, y: 1.6pt),
      ..row[cemeha][semecha][iucunda],
      ..row[nizaha][nizzacha?][victoria],
      ..row[hole][ole][scandens],
      ..row[haiom][hajjom][hodie],
      ..row[nichtar][nikhtar][coronatur],
      ..row[ahiv][achiv][frater],
      ..row[mevorah][meborakh][benedicti],
      ..row[jamah][jamma][mare],
      ..row[nicra][niqra][vocatur],
      ..row[mezaper][mesapper][praedicator],
      ..row[emuna][emuna][veritatis],
      ..row[bihuza][bihuda][(in) Iudaea],
    ),
    table(columns: (1.1fr, 1.3fr, 1.4fr), stroke: none, inset: (x: 0pt, y: 1.6pt),
      ..row[devar quezossa][debar quiddusha][sermo sanctus],
      ..row[rama][rama][alta],
      ..row[omer][omer][dicit],
      ..row[magiz][maggid][nuntiat],
      ..row[guezoloz][gedoloth][magna],
      ..row[sezim razim][shedim radim][daemonia mala],
      ..row[rozef][rodeph][eiciebat],
      ..row[zarha][zoreach?][splendens],
      ..row[nazan][nathan][dedit],
      ..row[leholam][le-olam][aeterna],
      ..row[amaha][ammecha][plebi tuae],
    ),
  )
]

#section[6. Leo’s letter in verse][_De translatione beati Iacobi secundum Leonem papam et magistrum Parucham_: six lessons “according to Pope Leo and Master Parucha”, whose name Dreves reads as Panicha. The hymn is on a flyleaf of the Codex Calixtinus, which is so worn that parts cannot be read. Letters in round brackets were filled in by F. Fita. Most lines have ten syllables (LF 208–209).]

// 22
#passage(head: [Lectio I])[
  #fol[LF 208] Ut radius solis iusticiae, \
  duodenae primus militiae, \
  primus habet campum victoriae, \
  sortem primus sortitur gloriae.

  Seditio regis saeviciam \
  contra Christi movet ecclesiam; \
  Iacobus transit ad gloriam \
  per Herodis sententiam.

  Hunc extra septem surripiunt; \
  corpus portant; Ioppem perveniunt; \
  ibi navem forte conspiciunt; \
  navem intrant, corpus custodiunt.
][
  / radius _-ii, m._: ray
  / iusticia _-ae, f._: justice (iustitia)
  / duodenus _-a, -um_: twelvefold
  / militia _-ae, f._: military service; army
  / sortior _-iri_: obtain by lot
  / seditio _-onis, f._: riot
  / saevicia _-ae, f._: cruelty (saevitia)
  / extra: outside
  / surripio _-ere_: take away secretly
  / conspicio _-ere_: see
  / custodio _-ire_: guard
][
  - solis iusticiae: the “sun of justice” is Christ (Malachi 4:2).
  - duodenae … militiae: the twelve apostles. James was the first of them to die for Christ.
  - regis belongs to saeviciam: the riot stirs up the king’s cruelty.
  - Dreves has Iacobusque and per Herodis caesus sententiam (“killed by”), which makes ten syllables.
  - extra: Dreves could read only part of this word. septem: the seven disciples.
]

// 23
#passage(head: [Lectio II])[
  Navis sanctae subiecta sarcinae, \
  acta sancto Dei regimine, \
  in extremis horis Hispaniae \
  urbis portum contigit Hyriae.

  Prosperante die navigio, \
  psalmis, hymnis et vaticinio, \
  pleno lucis fors septenario, \
  quieverunt portu Petronio.

  Res miranda! Pro tanta gloria \
  centrum solis per caeli spatia \
  corpus sanctum levat ab Hyria, \
  (exi)n ubi nunc est ecclesia.
][
  / subicio _-ere, -ieci, -iectum_: put under
  / sarcina _-ae, f._: load
  / regimen _-inis, n._: steering
  / extremus _-a, -um_: farthest
  / hora _-ae, f._: here for ora, coast
  / contingo _-ere, -tigi_: reach
  / prospero _-are_: make succeed
  / navigium _-ii, n._: voyage; ship
  / fors: perhaps
  / septenarius _-ii, m._: group of seven
  / quiesco _-ere, -evi_: rest
  / Petronius _-a, -um_: of Padrón
  / mirandus _-a, -um_: wonderful
  / centrum _-i, n._: centre
  / exin: from there
][
  - Prosperante die navigio: “as the day made the voyage (dative) go well”.
  - pleno … septenario: “when seven days of light were full, perhaps”.
  - The sun lifts the body into the sky and carries it to its tomb. The monk of Fleury tells this too: it rose in a fiery glow “as far as the centre of the sky” (_usque ad poli centrum_, LF 194).
]

// 24
#passage(name: "rivers", head: [Lectio III])[
  Bis rivata vocatur Hyria, \
  ripae Saris et Huliae (vi)a; \
  se(u a) petra villa Petronia, \
  seu de Yria sit g(lori)a.

  Ad flentes septem discipuli \
  se elongant per loca einbuli, \
  postulantes secretum loculi \
  quo recondant corpus Apostoli.

  Bis sex ferme vel octo milibus \
  mare distat a Saris fluctibus, \
  unde Dei repertum nutibus \
  corpus condunt piis affectibus.
][
  / rivatus _-a, -um_: with a river (from rivus)
  / ripa _-ae, f._: bank
  / Sar _-ris_, Hulia _-ae_: the rivers Sar and Ulla
  / seu: or
  / petra _-ae, f._: stone
  / villa _-ae, f._: estate, town
  / fleo _-ere_: weep
  / elongo _-are_: take away; se elongare: go away
  / postulo _-are_: ask for
  / secretum _-i, n._: secret place
  / loculus _-i, m._: burial place, coffin
  / recondo _-ere_: lay away
  / ferme: about
  / mille, _plur._ milia _-ium, n._: thousand; mile
  / disto _-are_: be distant
  / fluctus _-us, m._: wave
  / reperio _-ire, repperi, repertum_: find
  / nutus _-us, m._: nod, will
  / condo _-ere_: bury
  / affectus _-us, m._: feeling, affection
][
  - Bis rivata, “with two rivers”, explains the name of the port, Birivus or Bisria. The monk of Fleury derives it from bini rivi (LF 194).
  - petra: the town is now Padrón. The poet derives its name from a stone.
  - The fourth line is unclear. Dreves reads seu de yri … sit gratia.
  - Ad flentes: so the manuscript. Dreves corrects to At hi flentes, “but they, weeping”. The body has been taken from them.
  - einbuli: I don’t know this word. Dreves reads inbuli. Perhaps embuli, from Greek ἔμβολος, a tongue of land between two rivers (my guess).
  - Bis sex … vel octo: twelve miles in Leo’s letter from the Escorial, eight in the Codex Calixtinus.
]

// 25
#passage(head: [Lectio IV])[
  Archis marmoreis sepulto corpore \
  dignis obsequiis, divino munere \
  conspirant caelitus draconem perdere \
  ac pestem noxiam de monte tollere.

  Crucis signum draco non patitur \
  et per ventrem divisus rumpitur; \
  aqua sacra per montem spargitur; \
  ex tum Sacer nunc usque dicitur.
][
  / archa _-ae, f._: chest, coffin (arca)
  / marmoreus _-a, -um_: of marble
  / conspiro _-are_: agree together
  / perdo _-ere_: destroy
  / pestis _-is, f._: plague
  / noxius _-a, -um_: harmful
  / tollo _-ere_: remove
  / venter _-tris, m._: belly
  / spargo _-ere_: sprinkle
  / ex tum: from then on
][
  - The first stanza has lines of twelve syllables.
  - sepulto corpore: ablative absolute.
  - For draco Dreves has daemon.
  - Sacer: the mons sacer, “Sacred Mountain”, now Pico Sacro.
]

// 26
#passage(head: [Lectio V])[
  Et qui prius dictus Illicinus, \
  illiciens ad culpae facinus, \
  iam sacratus, ut solet ax(in)us, \
  multa fruge tondetur euxinus.

  Vix ad boves inde pervenerant, \
  cum iam boves virtutem senserant; \
  perdunt quicquid furoris (g)esserant, \
  sua sponte ad iuga properant.
][
  / Illicinus _-i, m._: the old name of the mountain
  / illicio _-ere_: lure
  / culpa _-ae, f._: guilt
  / facinus _-oris, n._: crime
  / sacro _-are_: make holy
  / soleo _-ere_: be used to
  / axinus _-a, -um_: inhospitable (Greek ἄξεινος)
  / frux _frugis, f._: fruit, crop
  / tondeo _-ere_: shear, mow
  / euxinus _-a, -um_: hospitable (Greek εὔξεινος)
  / vix … cum: hardly … when
  / furor _-oris, m._: rage
  / gero _-ere, gessi_: carry; feel
  / sua sponte: of one’s own accord
  / iugum _-i, n._: yoke
  / propero _-are_: hurry
][
  - Illicinus, illiciens: the same play on words is in the Codex Calixtinus.
  - axinus, euxinus: the Greeks first called the Black Sea “inhospitable”, later “hospitable”, _Pontus Euxinus_. In the same way the evil mountain has become good and yields rich crops (my explanation). Dreves reads ut sol et axinus.
  - Above sacratus the manuscript has signatus.
  - quicquid furoris: “whatever rage”, with a partitive genitive.
]

// 27
#passage(head: [Lectio VI])[
  Post haec Dei iusta permissio \
  #fol[LF 209] manere tres vu(lt) pro collegio; \
  regit suo misso navigio; \
  Leo papa sit testimonio.

  Basilica super exstruitur, \
  super tumbam altare ponitur; \
  hic de toto mundo concurritur, \
  hic ad preces cunctis succurritur.
][
  / permissio _-onis, f._: permission
  / collegium _-ii, n._: company, community
  / papa _-ae, m._: pope
  / basilica _-ae, f._: church
  / exstruo _-ere_: build up
  / tumba _-ae, f._: tomb
  / altare _-is, n._: altar
  / concurro _-ere_: come together
  / succurro _-ere + dat._: help
][
  - tres: three disciples stay behind, as in Leo’s letter from the Escorial. There the other four sail back to Jerusalem.
  - regit … navigio: Dreves could read only egit suo. Perhaps: God guides the others home in a ship that he sends (my guess).
  - concurritur, succurritur: impersonal, “people come together”, “help is given to all”.
]

// 28
#passage()[
  Hic languorum adsunt remedia, \
  peccatorum hoc datur venia. \
  Christi fiunt hic mirabilia; \
  Christo semper sit (laus) et gloria.

  Hic de tribus (est) Christi gratia \
  festibus pro m(axima) gloria, \
  per quem (nobis parta victoria), \
  pax in via, (decus in patria).
][
  / languor _-oris, m._: weakness, illness
  / peccatum _-i, n._: sin
  / mirabilia _-ium, n._: wonders
  / pario _-ere, peperi, partum_: give birth to; win
  / decus _-oris, n._: glory
][
  - hoc: “by this”. Dreves has hic.
  - The last stanza is mostly Fita’s guess. Dreves could make out only a few words and left it out.
  - tribus festibus: tribus festis, perhaps the three feasts of James in the Codex Calixtinus (my guess).
  - via, patria: the road of this life and the home in heaven.
]
