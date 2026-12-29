# Acta apostolorum apocrypha: scanned editions

The `scans/` folder holds 21 PDF scans of the apocryphal Acts of the Apostles and related texts. It is listed in `.gitignore`, so the PDFs are not in the git repository. Download links for all of them are in [SOURCES.md](SOURCES.md). Nine more books, which were only consulted, are in the subfolder `scans/consulted/` ([list](SOURCES.md#books-consulted)). The pages from which the texts on James were transcribed are in the repository, one PDF per transcription, in [source-pages/](#source-pages). So are the pages of the Arabic, Ethiopic and Coptic texts on James, which are not transcribed because their editors printed a translation.

Five are scans of the two main editions (Greek and Latin texts, with Latin introductions and notes):

- **Tischendorf**, *Acta apostolorum apocrypha*, Leipzig: Avenarius et Mendelssohn, 1851. One volume.
- **Lipsius–Bonnet**, *Acta apostolorum apocrypha post Constantinum Tischendorf denuo ediderunt Ricardus Adelbertus Lipsius et Maximilianus Bonnet*, Leipzig: Mendelssohn, 1891–1903. Three volumes (I, II.1, II.2), replacing Tischendorf.

Three more add the Acts of James son of Zebedee, Luke and Mark, which those editions leave out (see [missing-acts.md](missing-acts.md)):

- **Fabricius**, *Codex apocryphus Novi Testamenti*, Hamburg: Schiller, 1703. Two volumes in one. Latin, with notes. It has James but not Luke or Mark.
- **Lewis**, *The Mythological Acts of the Apostles* (Horae Semiticae IV), London: Clay, 1904. English, from Arabic. James, Luke and Mark.
- **Budge**, *The Contendings of the Apostles*, vol. II: *The English Translation*, London: Frowde, 1901. English, from Ethiopic. James, Luke and Mark.

The other thirteen were added for the texts about James son of Zebedee in their original languages: Greek, Latin, Coptic, Arabic, Ethiopic and Armenian. They are listed under [Original-language texts on James](#original-language-texts-on-james).

## Files

| File | Contents | Copy scanned | PDF pages | Complete? |
|---|---|---|---|---|
| `bub_gb_G4ydpWeFpdEC.pdf` | Lipsius–Bonnet **I, II.1 and II.2** | Stamp apparently of the Jesuit house of St Louis, Jersey | 1184 | Yes |
| `actaapostolorvm01tiscgoog.pdf` | Lipsius–Bonnet **I** (1891). Its page images are sharper than those of the large file; the Greek Martyrdom of Peter and the Latin Martyrdom ascribed to Linus were transcribed from it | Stanford | 445 | **No**: 6 pages missing |
| `Acta_apostolorum_apocrypha_post_Constant.pdf` | Lipsius–Bonnet **II.2** (1903) | Wisconsin | 449 | Yes |
| `actaapostolorum00tiscgoog.pdf` | **Tischendorf** (1851) | Harvard (scan of a 1999 preservation photocopy) | 373 | Yes |
| `actaapostolorum00actsgoog.pdf` | **Tischendorf** (1851) | Bodleian, Oxford | 375 | **No**: 2 pages missing |
| `Codex_Apocryphus_Novi_Testamenti-2.pdf` | **Fabricius** (1703), both volumes | Lausanne ([archive.org](https://archive.org/details/CodexApocryphusNoviTestamenti1.2)) | 1135 | Yes |
| `mythologicalacts00lewi.pdf` | **Lewis** (1904) | Toronto, PIMS ([archive.org](https://archive.org/details/mythologicalacts00lewi)) | 326 | Yes |
| `contendingsofapo02budguoft.pdf` | **Budge** II (1901) | Toronto, Robarts ([archive.org](https://archive.org/details/contendingsofapo02budguoft)) | 760 | Yes |

- **Which to use:** `bub_gb_G4ydpWeFpdEC.pdf` for Lipsius–Bonnet, and `actaapostolorum00tiscgoog.pdf` for Tischendorf.
- **Volume II.1 exists only in the large file.** There is no separate scan of it here.
- The large file appears to be one physical book with the three volumes bound together, not a merger of the smaller scans.
- The embedded title of the Wisconsin file lists the contents of both II.1 and II.2, but the file contains only II.2.
- Archive.org dates the Fabricius scan 1719, but its dedication is dated 1703 and the title page agrees.

### Original-language texts on James

Only the pages on James were checked in these thirteen files. What each one contains about him, with page numbers, is in [missing-acts.md](missing-acts.md#james-son-of-zebedee-the-greater).

| File | Contents | Language of the James texts | PDF pages |
|---|---|---|---|
| `Grec_1534_BASILIUS_Cæsariensis_btv1b10724055w.pdf` | Manuscript: Paris, BnF, grec 1534 ([Gallica](https://gallica.bnf.fr/ark:/12148/btv1b10724055w)). Transcribed in [acts-of-james-greek.md](acts-of-james-greek.md); reading edition with vocabulary in [acts-of-james-greek.pdf](acts-of-james-greek.pdf) (Typst source: [acts-of-james-greek.typ](acts-of-james-greek.typ)) | Greek | 362 |
| `patrologia-graeca-105.pdf` | Migne, *Patrologia Graeca* 105 ([archive.org](https://archive.org/details/patrologia-graeca_202105)). Nicetas's speech on James transcribed in [nicetas-james-greek.md](nicetas-james-greek.md); reading edition with vocabulary in [nicetas-james-greek.pdf](nicetas-james-greek.pdf); his mentions of James in other speeches in [james-short-greek.md](james-short-greek.md), with a reading edition in [james-short-greek.pdf](james-short-greek.pdf) | Greek, with Latin | 735 |
| `prophetarumvita00schegoog.pdf` | Schermann, *Prophetarum vitae fabulosae, indices apostolorum* (1907) ([archive.org](https://archive.org/details/prophetarumvita00schegoog)). The Greek entries on James transcribed in [james-short-greek.md](james-short-greek.md), the Latin ones in [james-short-latin.md](james-short-latin.md); reading editions with vocabulary in [james-short-greek.pdf](james-short-greek.pdf) and [james-short-latin.pdf](james-short-latin.pdf) (Typst sources: [james-short-greek.typ](james-short-greek.typ), [james-short-latin.typ](james-short-latin.typ)) | Greek and Latin | 339 |
| `sanctuariumseuvi02momb.pdf` | Mombritius, *Sanctuarium* II (1910 edition) ([archive.org](https://archive.org/details/sanctuariumseuvi02momb)). The Passion of James transcribed in [passion-of-james-latin.md](passion-of-james-latin.md); reading edition with vocabulary in [passion-of-james-latin.pdf](passion-of-james-latin.pdf). Mentions of James in the texts on John, Martha, Matthias, Peter and Sylvester transcribed in [james-passing-mentions-latin.md](james-passing-mentions-latin.md) | Latin | 852 |
| `historiadelasant01lpez.pdf` | López Ferreiro, *Historia de la Santa A. M. Iglesia de Santiago de Compostela* I (1898) ([archive.org](https://archive.org/details/historiadelasant01lpez)). The documents on the transfer of James's body to Spain transcribed in [transfer-of-james-latin.md](transfer-of-james-latin.md); reading editions with vocabulary in [transfer-and-tomb-latin.pdf](transfer-and-tomb-latin.pdf), for the hymns [transfer-hymns-latin.pdf](transfer-hymns-latin.pdf), and for the commentary of the monk of Fleury [transfer-fleury-latin.pdf](transfer-fleury-latin.pdf); the Mozarabic Vespers hymn in [mozarabic-james-latin.md](mozarabic-james-latin.md) (reading edition: [mozarabic-james-latin.pdf](mozarabic-james-latin.pdf)); the longer ending of the Passion in [passion-of-james-latin.md](passion-of-james-latin.md) | Latin, in a Spanish book | 464 |
| `actasanctorumquo0033unse.pdf` | *Acta Sanctorum*, July VI (Palmé reprint) ([archive.org](https://archive.org/details/actasanctorumquo0033unse)). The legend of Our Lady of the Pillar transcribed in [pillar-legend-latin.md](pillar-legend-latin.md); reading edition with vocabulary in [pillar-legend-latin.pdf](pillar-legend-latin.pdf); the Mozarabic hymns, office and Mass of St James in [mozarabic-james-latin.md](mozarabic-james-latin.md); reading edition with vocabulary in [mozarabic-james-latin.pdf](mozarabic-james-latin.pdf); the transfer of his body to Spain and the discovery of his tomb in [transfer-acta-sanctorum-latin.md](transfer-acta-sanctorum-latin.md); reading edition with vocabulary in [transfer-and-tomb-latin.pdf](transfer-and-tomb-latin.pdf); the miracles ascribed to Pope Calixtus II in [miracles-of-james-calixtus-latin.md](miracles-of-james-calixtus-latin.md); reading edition with vocabulary in [miracles-of-james-calixtus-latin.pdf](miracles-of-james-calixtus-latin.pdf); the miracles at Pistoia in [miracles-of-james-pistoia-latin.md](miracles-of-james-pistoia-latin.md); reading edition with vocabulary in [miracles-of-james-pistoia-latin.pdf](miracles-of-james-pistoia-latin.pdf) | Latin | 836 |
| `frammenticopti00guid.pdf` | Guidi, "Frammenti copti" (1887) ([archive.org](https://archive.org/details/frammenticopti00guid)) | Coptic | 96 |
| `koptischemiscell4750lemm.pdf` | von Lemm, *Koptische Miscellen*, including no. LI (1908) ([archive.org](https://archive.org/details/koptischemiscell4750lemm)) | Coptic | 36 |
| `studienzurpalaeo15unse.pdf` | Wessely, *Griechische und koptische Texte theologischen Inhalts* IV (1914) ([archive.org](https://archive.org/details/studienzurpalaeo15unse)). The Vienna leaf K 361, the opening of the Coptic Martyrdom, transcribed in [martyrdom-of-james-coptic.md](martyrdom-of-james-coptic.md), with an English translation; reading edition with the Coptic and the English side by side in [martyrdom-of-james-coptic.pdf](martyrdom-of-james-coptic.pdf) (Typst source: [martyrdom-of-james-coptic.typ](martyrdom-of-james-coptic.typ)) | Coptic | 214 |
| `Suciu_2012_BASP49_three-coptic-fragments.pdf` | Suciu, "Three Fragments from a Coptic Codex of the Apocryphal Acts of the Apostles", *BASP* 49 (2012) ([Peeters](https://poj.peeters-leuven.be/content.php?url=article&id=3206615&journal_code=BASP)) | Coptic (photos and excerpts) | 10 |
| `actamythologicaa00lewiuoft.pdf` | Lewis, *Acta Mythologica Apostolorum* (Horae Semiticae III, 1904); the scan also has the English volume ([archive.org](https://archive.org/details/actamythologicaa00lewiuoft)) | Arabic | 572 |
| `contendingsofapo01budguoft.pdf` | Budge, *The Contendings of the Apostles* I (1899) ([archive.org](https://archive.org/details/contendingsofapo01budguoft)) | Ethiopic | 636 |
| `Ankanon_girk_arakelakank_1904.pdf` | Tchérakian, *Ankanon girk' arak'elakank'* (Venice, 1904) ([archive.org](https://archive.org/details/AnkanonGirkArhakelakankuncanonicalBooksOfTheGospels)). The two histories of James and three passing mentions transcribed in [james-armenian.md](james-armenian.md), with an English translation; reading edition with the Armenian and the English side by side in [james-armenian.pdf](james-armenian.pdf) (Typst source: [james-armenian.typ](james-armenian.typ)) | Armenian | 533 |

Two short PDFs, made here, hold only the pages with the Acts of James (fols. 155v–158v) from the Gallica manuscript:

- [`source-pages/acts-of-james-greek-scans.pdf`](source-pages/acts-of-james-greek-scans.pdf): 7 pages, one per manuscript page, with the background evened out and the contrast raised. Made from Gallica's full-size images, which are over six times larger each way than those in the PDF (links in [SOURCES.md](SOURCES.md)). Each page is labelled with its folio and the matching passages of the reading edition.
- `scans/Grec_1534_fols_155v-158v_original.pdf`: the 4 original PDF pages (174–177), unchanged.

Archive.org has another scan of *Acta Sanctorum* July VI (`actasanctorum33unse`), but it lacks pp. 16–17 of the James section.

## Source pages

The folder `source-pages/` holds, for each transcription, the scan pages it was made from: one PDF per transcription, named after it, with one scan page per A4 page. The last three PDFs in the table are for texts that are not transcribed, because their editors printed a translation: they hold the pages of the text and of the translation. Each page is labelled with the book and printed page (or the folio of the manuscript), the number or section of the transcription it belongs to, and the source file and PDF page. Pages that a transcription only cites, such as editors' notes and an index, are included too.

| PDF | Pages | Scans |
|---|---|---|
| [acts-of-james-greek-scans.pdf](source-pages/acts-of-james-greek-scans.pdf) | 7 | Paris, BnF, grec 1534, fols. 155v–158v (Gallica) |
| [passion-of-james-latin-scans.pdf](source-pages/passion-of-james-latin-scans.pdf) | 9 | Mombritius; López Ferreiro |
| [nicetas-james-greek-scans.pdf](source-pages/nicetas-james-greek-scans.pdf) | 11 | Migne |
| [acts-of-peter-30-41-greek-scans.pdf](source-pages/acts-of-peter-30-41-greek-scans.pdf) | 13 | Lipsius–Bonnet I (the Stanford scan, `actaapostolorvm01tiscgoog.pdf`) |
| [martyrdom-of-peter-linus-latin-scans.pdf](source-pages/martyrdom-of-peter-linus-latin-scans.pdf) | 22 | Lipsius–Bonnet I (the Stanford scan; pp. 4 and 12, which it has only as small colour images, from the large file) |
| [acts-of-john-87-91-greek-scans.pdf](source-pages/acts-of-john-87-91-greek-scans.pdf) | 4 | Lipsius–Bonnet II.1 |
| [acts-of-john-92-105-greek-scans.pdf](source-pages/acts-of-john-92-105-greek-scans.pdf) | 8 | Lipsius–Bonnet II.1 |
| [acts-of-john-106-115-greek-scans.pdf](source-pages/acts-of-john-106-115-greek-scans.pdf) | 14 | Lipsius–Bonnet II.1 |
| [acts-of-thomas-108-113-greek-scans.pdf](source-pages/acts-of-thomas-108-113-greek-scans.pdf) | 6 | Lipsius–Bonnet II.2 |
| [james-short-greek-scans.pdf](source-pages/james-short-greek-scans.pdf) | 26 | Schermann; Migne; Lipsius–Bonnet II.1 and II.2; Tischendorf |
| [transfer-of-james-latin-scans.pdf](source-pages/transfer-of-james-latin-scans.pdf) | 33 | López Ferreiro |
| [transfer-acta-sanctorum-latin-scans.pdf](source-pages/transfer-acta-sanctorum-latin-scans.pdf) | 7 | *Acta Sanctorum* |
| [pillar-legend-latin-scans.pdf](source-pages/pillar-legend-latin-scans.pdf) | 4 | *Acta Sanctorum* |
| [miracles-of-james-calixtus-latin-scans.pdf](source-pages/miracles-of-james-calixtus-latin-scans.pdf) | 17 | *Acta Sanctorum* (the editors' introduction, pp. 43–46, and the miracles, pp. 47–59) |
| [miracles-of-james-pistoia-latin-scans.pdf](source-pages/miracles-of-james-pistoia-latin-scans.pdf) | 14 | *Acta Sanctorum* (the editors' commentary, pp. 25–28, and the miracles, pp. 59–68) |
| [james-short-latin-scans.pdf](source-pages/james-short-latin-scans.pdf) | 13 | Schermann; Leo's Fortunatus |
| [mozarabic-james-latin-scans.pdf](source-pages/mozarabic-james-latin-scans.pdf) | 18 | *Acta Sanctorum*; López Ferreiro; Blume; Férotin; Migne, *Patrologia Latina* |
| [james-passing-mentions-latin-scans.pdf](source-pages/james-passing-mentions-latin-scans.pdf) | 33 | Lipsius–Bonnet I; Fabricius; Mombritius |
| [james-armenian-scans.pdf](source-pages/james-armenian-scans.pdf) | 32 | Tchérakian, *Ankanon girk' aṙak'elakank'* (Venice, 1904): the History of James, the History of James and John, three passing mentions, the title page of the text with the first of them, and the editor's notes on the manuscripts |
| [martyrdom-of-james-coptic-scans.pdf](source-pages/martyrdom-of-james-coptic-scans.pdf) | 3 | Wessely (Vienna K 361, the opening of the Coptic Martyrdom); the same pages are also in the Coptic PDF below |
| [acts-of-james-arabic-scans.pdf](source-pages/acts-of-james-arabic-scans.pdf) | 13 | Lewis, *Acta Mythologica Apostolorum* (the Arabic Acts and Martyrdom) and *The Mythological Acts of the Apostles* (her English translation). Not transcribed |
| [acts-of-james-ethiopic-scans.pdf](source-pages/acts-of-james-ethiopic-scans.pdf) | 25 | Budge, *Contendings* I (the Ethiopic Acts, Preaching and Martyrdom) and II (his English translation). Not transcribed |
| [acts-of-james-coptic-scans.pdf](source-pages/acts-of-james-coptic-scans.pdf) | 23 | Von Lemm (a leaf of the Acts, with his German translation); Guidi (the end of the Acts in two versions, and the Martyrdom), with his Italian translation from the *Giornale della Società Asiatica Italiana* (in `scans/consulted/`); Wessely (Vienna K 361, the opening of the Martyrdom, which is transcribed: see above) |

How the pages were treated (the footer of each page says which applies):

- **The manuscript:** background evened out and contrast raised, from Gallica's full-size images (see above).
- **Black-and-white scans** (Schermann, Migne, Tischendorf, Fabricius, Tchérakian's Armenian volume; 600 dpi; Guidi's Italian translation, 400 dpi): the page images are included unchanged. So are Wessely's colour pages: his drawing of the manuscript's heading has grey fill inside the letters, which the letter layer (see the next point) only partly holds.
- **Colour scans** (Mombritius, López Ferreiro, *Acta Sanctorum*, Lipsius–Bonnet, Blume, Férotin, Lewis, Budge, Guidi's Coptic, von Lemm): these PDFs keep the letters in a sharp black-and-white layer (300–500 dpi) over a blurred, tinted layer for the paper. Only the letter layer is kept, black on white, so the letters themselves are untouched. The paper layer was checked for letters missing from the letter layer (none were found, also in the fold of the book). None of these pages has coloured print, except Lewis's Arabic pages, whose titles are red: there the letters keep their colours from the scan, on white.
- The three versions of the letter of Leo III that López Ferreiro prints sideways across pp. 179–182 are turned to read across, on landscape pages.

[source-pages/build.py](source-pages/build.py) makes all of them except the manuscript PDF from the files in `scans/`, whose pages it lists. It needs Python 3 with NumPy and Pillow, qpdf, poppler's `pdfimages`, ImageMagick 7 and Typst with the font Libertinus Serif. The first run takes about four minutes; it keeps the cleaned pages in `scans/source-pages-build/`, so later runs take seconds. The script for the manuscript PDF was not kept.

## Contents of Lipsius–Bonnet

PDF pages refer to the large file, `bub_gb_G4ydpWeFpdEC.pdf`. A fuller list, with what each text contains, its length, and the sections of the long Acts, is in [lipsius-bonnet-texts.md](lipsius-bonnet-texts.md). That file also lists [English translations](lipsius-bonnet-texts.md#english-translations-of-volume-i) of the texts of volume I, most of them free online.

### I: *Pars prior*, ed. Lipsius, 1891 (PDF 7–438)

| Text | Printed page | PDF page |
|---|---|---|
| Prolegomena | VII | 13 |
| Martyrium beati Petri apostoli a Lino episcopo conscriptum (transcribed in [martyrdom-of-peter-linus-latin.md](martyrdom-of-peter-linus-latin.md); reading edition with vocabulary in [martyrdom-of-peter-linus-latin.pdf](martyrdom-of-peter-linus-latin.pdf)) | 1 | 119 |
| Passio sancti Pauli apostoli | 23 | 141 |
| Actus Petri cum Simone (from ch. 20, the Transfiguration, transcribed in [james-passing-mentions-latin.md](james-passing-mentions-latin.md)) | 45 | 163 |
| Martyrium Petri (Greek; = Acts of Peter chs. 30–41, Chryse, Simon's fall, the meeting at the gate of Rome and Peter's death, transcribed in [acts-of-peter-30-41-greek.md](acts-of-peter-30-41-greek.md); reading edition with vocabulary in [acts-of-peter-30-41-greek.pdf](acts-of-peter-30-41-greek.pdf)) | 78 | 196 |
| Martyrium Pauli (Greek) | 104 | 222 |
| Passionis Pauli fragmentum | 105 | 223 |
| Martyrium Petri et Pauli (Greek) | 118 | 236 |
| Passio sanctorum apostolorum Petri et Pauli | 119 | 237 |
| Acta Petri et Pauli (Greek) | 178 | 296 |
| Passio apostolorum Petri et Pauli (brevior) | 223 | 341 |
| Acta Pauli et Theclae | 235 | 353 |
| Acta Thaddaei | 273 | 391 |
| Epistula Abgari | 279 | 397 |
| Addenda et corrigenda | 284 | 402 |
| Indexes (authors, names, Greek, Latin) | 294 | 412 |

### II.1: *Partis alterius volumen prius*, ed. Bonnet, 1898 (PDF 440–738)

| Text | Printed page | PDF page |
|---|---|---|
| Praefatio | VII | 445 |
| Passio Andreae | 1 | 477 |
| Ex actis Andreae | 38 | 514 |
| Martyrium Andreae prius | 46 | 522 |
| Martyrium Andreae alterum | 58 | 534 |
| Acta Andreae et Matthiae | 65 | 541 |
| Acta Petri et Andreae | 117 | 593 |
| Passio Bartholomaei | 128 | 604 |
| Acta Ioannis (chs. 87–91, on John and James, transcribed in [acts-of-john-87-91-greek.md](acts-of-john-87-91-greek.md); reading edition with vocabulary in [acts-of-john-87-91-greek.pdf](acts-of-john-87-91-greek.pdf). Chs. 92–105, the hymn and dance and the cross of light, transcribed in [acts-of-john-92-105-greek.md](acts-of-john-92-105-greek.md); reading edition in [acts-of-john-92-105-greek.pdf](acts-of-john-92-105-greek.pdf). Chs. 106–115, the death of John, transcribed in [acts-of-john-106-115-greek.md](acts-of-john-106-115-greek.md); reading edition in [acts-of-john-106-115-greek.pdf](acts-of-john-106-115-greek.pdf)) | 151 | 627 |
| Martyrium Matthaei | 217 | 693 |

### II.2: *Partis alterius volumen alterum*, ed. Bonnet, 1903 (PDF 742–1178)

| Text | Printed page | PDF page |
|---|---|---|
| Praefatio | VII | 748 |
| Acta Philippi | 1 | 784 |
| Acta Thomae (chs. 108–113, the Hymn of the Pearl, transcribed in [acts-of-thomas-108-113-greek.md](acts-of-thomas-108-113-greek.md); reading edition with vocabulary in [acts-of-thomas-108-113-greek.pdf](acts-of-thomas-108-113-greek.pdf)) | 99 | 882 |
| Acta Barnabae (appendix) | 292 | 1075 |
| Indexes (passages, Greek, Latin, manuscripts) | 303 | 1086 |

The book's own table of contents puts the first index on p. 302, but it starts on p. 303.

## Contents of Tischendorf

PDF pages refer to the Harvard file, `actaapostolorum00tiscgoog.pdf`. Texts marked * are described in the book as first editions (*editio princeps*).

| No. | Text | Printed pages | PDF page |
|---|---|---|---|
| | Prolegomena | VII–LXXVI | 14 |
| | Index (table of contents) | LXXVII–LXXX | 86 |
| I | Acta Petri et Pauli | 1–39 | 90 |
| II | Acta Pauli et Theclae | 40–63 | 129 |
| III | Acta Barnabae auctore Marco | 64–74 | 153 |
| IV | Acta Philippi* | 75–94 | 164 |
| V | Acta Philippi in Hellade* | 95–104 | 184 |
| VI | Acta Andreae | 105–131 | 194 |
| VII | Acta Andreae et Matthiae | 132–166 | 221 |
| VIII | Acta et martyrium Matthaei* | 167–189 | 256 |
| IX | Acta Thomae | 190–234 | 279 |
| X | Consummatio Thomae* | 235–242 | 324 |
| XI | Acta Bartholomaei* | 243–260 | 332 |
| XII | Acta Thaddaei* | 261–265 | 350 |
| XIII | Acta Iohannis* | 266–276 | 355 |

The book's own table of contents gives 261–266 for the Acta Thaddaei, but that text ends on p. 265.

## Contents of Fabricius

PDF pages refer to `Codex_Apocryphus_Novi_Testamenti-2.pdf`, which holds both volumes of the book. Volume I (PDF 20–499) has the apocryphal Gospels. Volume II starts at PDF 500 with the Latin collection of apostles' lives known as Pseudo-Abdias, in ten books. The passages that mention James son of Zebedee outside Book IV, and what Fabricius says of the books forged under his name, are transcribed in [james-passing-mentions-latin.md](james-passing-mentions-latin.md). The ten books are:

| Text | Printed page | PDF page |
|---|---|---|
| Testimonies about Pseudo-Abdias | 388 | 501 |
| Book I: Peter | 402 | 515 |
| Book II: Paul | 441 | 554 |
| Book III: Andrew | 456 | 569 |
| **Book IV: James the Greater** | 516 | 629 |
| Book V: John | 531 | 644 |
| Book VI: James the Less, Simon and Jude | 591 | 704 |
| Book VII: Matthew | 636 | 749 |
| Book VIII: Bartholomew | 669 | 782 |
| Book IX: Thomas | 687 | 800 |
| Book X: Philip | 736 | 849 |
| Notices and fragments of other apocryphal Acts | 743 | 856 |

Apocryphal letters and apocalypses follow from p. 834 (PDF 949), then addenda (p. 971, PDF 1094) and indexes (PDF 1110).

## Contents of Lewis

PDF pages refer to `mythologicalacts00lewi.pdf`. The texts are English translations from Arabic, except where noted. Bold marks James son of Zebedee, Mark and Luke.

| Text | Printed page | PDF page |
|---|---|---|
| Preaching of Andrew | 1 | 55 |
| Acts of Andrew and Bartholomew | 11 | 65 |
| Martyrdom of Andrew | 26 | 80 |
| **Story of James, son of Zebedee** | 30 | 84 |
| **Martyrdom of James** | 35 | 89 |
| Travels of John, son of Zebedee | 37 | 91 |
| Death of John | 54 | 108 |
| Preaching of Philip | 60 | 114 |
| Martyrdom of Philip | 66 | 120 |
| Preaching of Bartholomew | 69 | 123 |
| Martyrdom of Bartholomew | 76 | 130 |
| Preaching of Thomas | 80 | 134 |
| Martyrdom of Thomas | 94 | 148 |
| Acts of Matthew | 100 | 154 |
| Martyrdom of Matthew | 110 | 164 |
| Martyrdom of James, son of Halfai (Alphaeus) | 113 | 167 |
| Preaching of Simon, son of Cleophas | 115 | 169 |
| Martyrdom of Simon | 118 | 172 |
| Preaching of Thaddeus | 120 | 174 |
| Preaching of Matthias | 126 | 180 |
| Martyrdom of Matthias | 137 | 191 |
| Preaching of James the Just | 140 | 194 |
| Martyrdom of James, the Lord's brother | 143 | 197 |
| **Martyrdom of Mark** | 147 | 201 |
| **Martyrdom of Luke** | 152 | 206 |
| Story of John, son of Zebedee | 157 | 211 |
| Death of the Apostle John | 168 | 222 |
| Praise of the Apostle John | 171 | 225 |
| Story of Peter and Paul | 175 | 229 |
| Martyrdom of Peter and Paul | 193 | 247 |
| Martyrdom of Peter | 210 | 264 |
| Martyrdom of Paul | 217 | 271 |
| Fragments of the Acts of Judas Thomas (from Syriac) | 223 | 277 |
| Indexes | 243 | 297 |

## Contents of Budge

PDF pages refer to `contendingsofapo02budguoft.pdf`. The texts are English translations from Ethiopic. The Ethiopic text is in volume I, `contendingsofapo01budguoft.pdf`.

| Text | Printed page | PDF page |
|---|---|---|
| Preface by the Ethiopian translator | 5 | 25 |
| History of Peter | 7 | 27 |
| Martyrdom of Peter | 32 | 52 |
| Martyrdom of Paul | 43 | 63 |
| Genealogies of the twelve apostles | 49 | 69 |
| Epistle of Dionysius the Areopagite to Timothy | 51 | 71 |
| Preaching of Simon, son of Cleopas | 70 | 90 |
| Martyrdom of Simon | 75 | 95 |
| Preaching of James the Just | 78 | 98 |
| Martyrdom of James the Just | 82 | 102 |
| Preaching of Bartholomew in the Oasis | 90 | 110 |
| Martyrdom of Bartholomew in Naidas | 104 | 124 |
| Acts of Andrew [Matthew] in Kahenat | 111 | 131 |
| Martyrdom of Matthew in Parthia | 130 | 150 |
| **Martyrdom of Luke** | 137 | 157 |
| Preaching of Philip and Peter | 146 | 166 |
| Martyrdom of Philip in Phrygia | 156 | 176 |
| Preaching of Andrew and Philemon among the Kurds | 163 | 183 |
| Acts of Andrew and Bartholomew among the Parthians | 183 | 203 |
| Martyrdom of Andrew in Scythia | 215 | 235 |
| Preaching of John the Evangelist | 222 | 242 |
| Death of John the Evangelist | 253 | 273 |
| Martyrdom of James (son of Alphaeus) | 264 | 284 |
| Preaching of Matthias in the city of the cannibals | 267 | 287 |
| Martyrdom of Matthias | 289 | 309 |
| **Acts of James (son of Zebedee) in India** | 295 | 315 |
| **Martyrdom of James (son of Zebedee)** | 304 | 324 |
| **Martyrdom of Mark in Alexandria** | 309 | 329 |
| Preaching of Thomas in India | 319 | 339 |
| Martyrdom of Thomas in India | 346 | 366 |
| Preaching of Judas Thaddeus in Syria | 357 | 377 |
| Preaching of Matthias | 370 | 390 |
| Acts of Thomas in India | 404 | 424 |
| Acts of Peter | 466 | 486 |
| History of the Contending of Paul | 527 | 547 |
| Table of feast days, errata and indexes | 708 | 728 |

## Missing and duplicated pages

| File | Missing | Duplicated |
|---|---|---|
| Large file | none found | none found |
| Wisconsin (II.2) | none found | none found |
| Stanford (I) | pp. 74–75, 276–279 | pp. 204, 209–213 |
| Harvard (Tischendorf) | none found | pp. LXVIII–LXIX |
| Bodleian (Tischendorf) | pp. 232–233 | pp. 140–141, 148–149, 156–157, 178–179, 192–193, 200–201 |
| Fabricius | none found | pp. 381–385, 812–813 |
| Lewis | none found | none found |
| Budge II | none found | none found |

Where to find the missing pages:

- **Stanford pp. 74–75 and 276–279:** large file, PDF 192–193 and 394–397.
- **Bodleian pp. 232–233:** Harvard file, PDF 321–322.

In the Stanford file, PDF 321–336 are out of order. The printed pages run 204–207, 204, 209–213, 208–213.

In the Fabricius file, the title page and preface of volume II are out of place. They are at PDF 1080–1083 and 1088–1091, in between pp. 964 and 969.

## Converting printed pages to PDF pages

Add the number shown to the printed page number.

| File | Roman-numbered pages | Arabic-numbered pages |
|---|---|---|
| Large file, I | +6 | +118 |
| Large file, II.1 | +438 | +476 |
| Large file, II.2 | +741 | +783 |
| Wisconsin (II.2) | +7 | +49 |
| Harvard (Tischendorf) | +7 to LXIX, then +9 | +89 |
| Fabricius | – | +19 to p. 297, +113 for pp. 385–813, +115 for pp. 814–964, +119 for pp. 965–968, +123 from p. 969 |
| Lewis | +8 | +54 |
| Budge II | +4 | +20 |

The Stanford and Bodleian files have no single offset, because of their missing and duplicated pages.

In Fabricius, most page numbers from 297 to 384 were printed twice, the second time with an asterisk (298, 298\*, 299, 299\*). That stretch is PDF 316–489.

## Searchable text

| File | Text layer |
|---|---|
| Large file | Latin and Greek, both usable with OCR errors. Typical ones are Latin *c* read as *e*, and Greek κ read as χ. |
| Wisconsin | Greek is partly usable (θ often becomes `&`). Latin was misread as Greek letters, so Latin searches fail. |
| Stanford, Harvard, Bodleian | None, apart from Google's cover page. |
| Fabricius | Latin is usable but has many errors, and long *s* is often read as *f*. Greek is mostly unusable. |
| Lewis, Budge | English, good. In Budge, the decorative type at the start of some texts is garbled. |

## How this was checked

Checked on 2026-12-16. Volumes were identified from their title pages and tables of contents. Completeness was checked by running OCR on the page numbers at the top of every page, and by looking at the places where the numbering jumped. This covers page order only: the pages were not checked one by one for legibility or cropping. The text layers were judged from a few sample pages.

For Fabricius, Lewis and Budge, the downloads were checked against archive.org's checksums. Page order was checked using the files' own text layers, and by eye where the numbering jumped in Fabricius. The start of each listed text was checked on its page.

The files on James were also checked against archive.org's checksums, except Suciu, which came from the publisher, and the manuscript, which came from Gallica. Beyond the James pages, they were not checked for completeness.
