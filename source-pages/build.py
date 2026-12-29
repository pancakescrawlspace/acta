"""Build source-pages/NAME-scans.pdf for each transcription NAME.md: the scan pages it was made from.
Also for texts that are not transcribed because their editors printed a translation (the Arabic,
the Ethiopic and the Coptic of James): these PDFs hold the text pages and the translation pages.

- Black-and-white scans (Schermann, Migne PG and PL, Tischendorf, Fabricius, Lipsius I from
  Google, the Giornale with Guidi's Italian), and Wessely's colour pages: each page is
  embedded unchanged (qpdf extracts the page, Typst places it).
- Layered colour scans (Mombritius, López Ferreiro, Acta Sanctorum, Lipsius-Bonnet, Blume,
  Férotin, Lewis, Budge, Guidi, von Lemm): the letters are in a sharp 1-bit layer over a
  blurred, tinted layer for the paper. Only the letter layer is kept, black on white, so no
  letter is redrawn or altered. For each such page the script prints how much of the ink is
  coloured, to show that no red print is turned black (the few tenths of a percent seen so far
  are rules and scan edges). Lewis's Arabic volume (COLOUR) has red titles: there the letters
  keep their colours from the scan, on white.
- Pages printed sideways (SIDEWAYS) are turned a quarter turn, on a landscape sheet.
- source-pages/acts-of-james-greek-scans.pdf (the Gallica manuscript) is not made here: it
  was made from Gallica's full-size images with a script that was not kept.

Needs Python 3 with NumPy and Pillow (with JPEG 2000 support), qpdf, poppler's pdfimages,
ImageMagick 7 (set MAGICK to its path if it is neither the MacPorts one nor on PATH), and
Typst with the font Libertinus Serif. The scans must be in scans/ (see SOURCES.md).

Usage:  python3 -u source-pages/build.py [NAME ...]      (default: all)

The first run takes about four minutes and prints one line per cleaned page. Cleaned pages
are cached in scans/source-pages-build/ (git-ignored with scans/), so later runs take seconds.
"""
import os, shutil, subprocess, sys
import numpy as np
from PIL import Image
Image.MAX_IMAGE_PIXELS = None

MACPORTS_MAGICK = '/opt/local/lib/ImageMagick7/bin/magick'
MAGICK = (os.environ.get('MAGICK') or (MACPORTS_MAGICK if os.path.exists(MACPORTS_MAGICK) else None)
          or shutil.which('magick'))
REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = REPO + '/source-pages'
WORK = REPO + '/scans/source-pages-build'

LAYERED = {'momb', 'lopez', 'as', 'bonnet', 'blume', 'ferotin', 'lewar', 'lewen', 'budge1', 'budge2',
           'guidi', 'lemm'}
# Wessely is layered too, but kept as scanned: his hand-drawn facsimile of the manuscript's heading
# (p. 8) has grey fill inside the letters, which the letter layer only partly holds
# layered scans with red print: the letters keep the colour of the scan's letter layer
COLOUR = {'lewar'}
# pages printed sideways: shown turned a quarter turn clockwise, on a landscape sheet
SIDEWAYS = {('lopez', p) for p in range(183, 187)}

# key: (file in scans/, archive.org item, short title in Typst markup)
SRC = {
    'momb': ('sanctuariumseuvi02momb.pdf', 'sanctuariumseuvi02momb', 'Mombritius, _Sanctuarium_ II (Paris, 1910)'),
    'lopez': ('historiadelasant01lpez.pdf', 'historiadelasant01lpez', 'López Ferreiro, _Historia de la Santa A. M. Iglesia de Santiago_ I (1898)'),
    'migne': ('patrologia-graeca-105.pdf', 'patrologia-graeca_202105', 'Migne, _Patrologia Graeca_ 105 (1862)'),
    'bonnet': ('bub_gb_G4ydpWeFpdEC.pdf', 'bub_gb_G4ydpWeFpdEC', 'Lipsius–Bonnet, _Acta apostolorum apocrypha_'),
    # vol. I only, a sharper 1-bit scan than bub_gb_G4ydpWeFpdEC (which has p. N at PDF page N + 118)
    'lb1': ('actaapostolorvm01tiscgoog.pdf', 'actaapostolorvm01tiscgoog', 'Lipsius–Bonnet, _Acta apostolorum apocrypha_'),
    'sch': ('prophetarumvita00schegoog.pdf', 'prophetarumvita00schegoog', 'Schermann, _Prophetarum vitae fabulosae_ (1907)'),
    'tisch': ('actaapostolorum00tiscgoog.pdf', 'actaapostolorum00tiscgoog', 'Tischendorf, _Acta apostolorum apocrypha_ (1851)'),
    'as': ('actasanctorumquo0033unse.pdf', 'actasanctorumquo0033unse', '_Acta Sanctorum_, July VI (Palmé reprint)'),
    'fab': ('Codex_Apocryphus_Novi_Testamenti-2.pdf', 'CodexApocryphusNoviTestamenti1.2', 'Fabricius, _Codex apocryphus Novi Testamenti_ (1703)'),
    'blume': ('consulted/analectahymnicam27drev.pdf', 'analectahymnicam27drev', 'Blume, _Analecta hymnica_ XXVII (1897)'),
    'ferotin': ('consulted/lelibermozarabic06cath.pdf', 'lelibermozarabic06cath', 'Férotin, _Le Liber mozarabicus sacramentorum_ (1912)'),
    'pl86': ('consulted/liturgiamozarab00churgoog.pdf', 'liturgiamozarab00churgoog', 'Migne, _Patrologia Latina_ 86'),
    'leo': ('consulted/venantihonoricl00unkngoog.pdf', 'venantihonoricl00unkngoog', 'Leo, _Venanti Fortunati opera poetica_ (1881)'),
    'lewar': ('actamythologicaa00lewiuoft.pdf', 'actamythologicaa00lewiuoft', 'Lewis, _Acta mythologica apostolorum_ (1904)'),
    'lewen': ('mythologicalacts00lewi.pdf', 'mythologicalacts00lewi', 'Lewis, _The Mythological Acts of the Apostles_ (1904)'),
    'budge1': ('contendingsofapo01budguoft.pdf', 'contendingsofapo01budguoft', 'Budge, _The Contendings of the Apostles_ I (1899)'),
    'budge2': ('contendingsofapo02budguoft.pdf', 'contendingsofapo02budguoft', 'Budge, _The Contendings of the Apostles_ II (1901)'),
    'guidi': ('frammenticopti00guid.pdf', 'frammenticopti00guid', 'Guidi, "Frammenti copti" (1887)'),
    'lemm': ('koptischemiscell4750lemm.pdf', 'koptischemiscell4750lemm', 'von Lemm, _Koptische Miscellen_ (1908)'),
    'arm': ('Ankanon_girk_arakelakank_1904.pdf', 'AnkanonGirkArhakelakankuncanonicalBooksOfTheGospels', "Tchérakian, _Ankanon girk' aṙak'elakank'_ (Venice, 1904)"),
    'giorn': ('consulted/in.ernet.dli.2015.56389.pdf', 'in.ernet.dli.2015.56389', 'Guidi, "Gli Atti apocrifi degli Apostoli nei testi copti, arabi ed etiopici", _Giornale della Società Asiatica Italiana_ 2 (1888)'),
    'wess': ('studienzurpalaeo15unse.pdf', 'studienzurpalaeo15unse', 'Wessely, _Griechische und koptische Texte theologischen Inhalts_ IV (1914)'),
}

def migne(pdf, note):
    c = 2 * (pdf - 45) + 79
    return ('migne', pdf, f'cols. {c}–{c + 1}', note)

def run(n0, n1, src, off, note, prefix='p. '):
    return [(src, p, f'{prefix}{p - off}', note) for p in range(n0, n1 + 1)]

M = 'Greek in the right column'
L = 'Greek in the left column'
DOCS = {
    'passion-of-james-latin': ('Latin Passion of James', run(47, 50, 'momb', 10, 'Passion of James, pp. 37–40') + [
        ('momb', 674, 'p. 664', "The 1910 editors' notes on the Passion"),
    ] + run(406, 409, 'lopez', 4, 'Longer ending from the Codex Calixtinus')),
    'nicetas-james-greek': ('Nicetas of Paphlagonia, speech on James',
        [migne(p, 'Speech on James: ' + (M if p % 2 else L)) for p in range(45, 56)]),
    'acts-of-john-87-91-greek': ('Acts of John 87–91', [
        ('bonnet', 669, 'II.1 (1898), p. 193', 'Acts of John 87–91: begins below the three stars'),
    ] + run(670, 672, 'bonnet', 476, 'Acts of John 87–91', 'II.1 (1898), p. ')),
    'acts-of-john-92-105-greek': ('Acts of John 92–105', [
        ('bonnet', 672, 'II.1 (1898), p. 196', 'Acts of John 92–105: begins at line 11 (ch. 92)'),
    ] + run(673, 678, 'bonnet', 476, 'Acts of John 92–105', 'II.1 (1898), p. ') + [
        ('bonnet', 679, 'II.1 (1898), p. 203', 'Acts of John 92–105: ends at line 7, above the three stars'),
    ]),
    'acts-of-john-106-115-greek': ('Acts of John 106–115, the death of John', [
        ('bonnet', 679, 'II.1 (1898), p. 203', 'Acts of John 106–115: begins at line 8 (ch. 106); Q from line 15'),
    ] + run(680, 690, 'bonnet', 476, 'Acts of John 106–115', 'II.1 (1898), p. ') + [
        ('bonnet', 691, 'II.1 (1898), p. 215', 'Acts of John 106–115: the text ends at line 4; the notes go on'),
        ('bonnet', 692, 'II.1 (1898), p. 216', 'Acts of John 106–115: end of the notes (the other endings)'),
    ]),
    'acts-of-thomas-108-113-greek': ('Acts of Thomas 108–113, the Hymn of the Pearl', [
        ('bonnet', 1002, 'II.2 (1903), p. 219', 'Acts of Thomas 108–113: begins at line 18 (ch. 108)'),
    ] + run(1003, 1006, 'bonnet', 783, 'Acts of Thomas 108–113', 'II.2 (1903), p. ') + [
        ('bonnet', 1007, 'II.2 (1903), p. 224', 'Acts of Thomas 108–113: ends at line 20, before ch. 114'),
    ]),
    'acts-of-peter-30-41-greek': ('Acts of Peter 30–41, the Martyrdom of Peter', [
        ('lb1', 195, 'I (1891), p. 78', 'Martyrdom of Peter: begins in the middle of the page; above it, the Latin of chs. 28–29'),
    ] + [('lb1', p + 117, f'I (1891), p. {p}', 'Martyrdom of Peter (the Latin is on the odd pages, not included)')
         for p in range(80, 101, 2)] + [
        ('lb1', 219, 'I (1891), p. 102', 'Martyrdom of Peter: ends at line 9'),
    ]),
    # in this part of the scan p. N is PDF page N + 119 (in the part above, N + 117); the
    # Stanford scan has pp. 4 and 12 only as small colour images (150 ppi), so those two come
    # from bub_gb_G4ydpWeFpdEC (p. N = PDF page N + 118)
    'martyrdom-of-peter-linus-latin': ('Martyrdom of Peter ascribed to Linus', [
        ('lb1', 120, 'I (1891), p. 1', 'Martyrdom of Peter "by Linus": begins below the title'),
    ] + [('bonnet', p + 118, f'I (1891), p. {p}', 'Martyrdom of Peter "by Linus" (from the other scan)')
         if p in (4, 12) else
         ('lb1', p + 119, f'I (1891), p. {p}', 'Martyrdom of Peter "by Linus"') for p in range(2, 22)] + [
        ('lb1', 141, 'I (1891), p. 22', 'Martyrdom of Peter "by Linus": ends at line 21'),
    ]),
    'james-short-greek': ('Short Greek passages on James', [
        ('sch', 184, 'p. 109', 'No. 1, Pseudo-Epiphanius'),
        ('sch', 229, 'p. 154', 'No. 2, Pseudo-Dorotheus'),
        ('sch', 236, 'p. 161', 'No. 3, on the baptism of the apostles'),
        ('sch', 237, 'p. 162', 'No. 3, on the baptism of the apostles'),
        ('sch', 240, 'p. 165', 'No. 4, Pseudo-Hippolytus'),
        ('sch', 250, 'p. 171', 'No. 5, anonymous Greek list'),
        ('sch', 256, 'p. 177', 'No. 6, Pseudo-Symeon Logothetes'),
        ('sch', 264, 'p. 185', 'No. 7, Menologium of Basil'),
        ('sch', 265, 'p. 186', 'No. 8, Greek synaxaria, longer form'),
        ('sch', 272, 'p. 193', 'No. 9, the women who served Christ and the apostles'),
        ('sch', 274, 'p. 195', 'No. 10, Greek synaxaria, abbreviated form'),
        ('sch', 277, 'p. 198', 'No. 11, mixed text'),
        ('sch', 280, 'p. 201', 'No. 12, mixed text'),
        ('sch', 282, 'p. 203', 'No. 13, on the parents of the apostles'),
        ('sch', 283, 'p. 204', 'No. 14, title of the verses of John of Euchaita'),
        ('sch', 284, 'p. 205', 'No. 14, verses of John of Euchaita'),
        migne(57, 'No. 15, speech on John: ' + M),
        migne(58, 'No. 15, speech on John: ' + L),
        migne(72, 'No. 16, speech on Thomas: ' + L),
        migne(98, 'No. 16: Latin note on the speech on Philip, at the foot'),
        migne(126, 'No. 16, speech on Simon: ' + L),
        ('bonnet', 522, 'II.1 (1898), p. 46', 'No. 17, Martyrdom of Andrew'),
        ('bonnet', 523, 'II.1 (1898), p. 47', 'No. 17, Martyrdom of Andrew'),
        ('bonnet', 882, 'II.2 (1903), p. 99', 'No. 18, Acts of Thomas'),
        ('bonnet', 883, 'II.2 (1903), p. 100', 'No. 18, Acts of Thomas'),
        ('tisch', 279, 'p. 190', "No. 18: Tischendorf's earlier edition"),
    ]),
    'transfer-of-james-latin': ('The transfer of James\'s body to Spain: Latin documents',
        run(183, 186, 'lopez', 4, 'No. 1, letter attributed to Pope Leo III') + [
        ('lopez', 187, 'p. 183', 'No. 1d, further quotations'),
        ('lopez', 188, 'p. 184', 'No. 2a, Alfonso III to the clergy of Tours'),
        ('lopez', 189, 'p. 185', 'No. 2a, Alfonso III to the clergy of Tours'),
        ('lopez', 190, 'p. 186', 'No. 2b, charter of Sisnando I; no. 3a begins'),
    ] + run(191, 194, 'lopez', 4, 'No. 3a, Codex Calixtinus, book III, ch. I') + [
        ('lopez', 195, 'p. 191', 'No. 3b, from the prologue to book III'),
    ] + run(196, 206, 'lopez', 4, 'No. 4, commentary by a monk of Fleury')
      + run(208, 209, 'lopez', 4, 'No. 5, Johannes Beleth')
      + run(210, 211, 'lopez', 4, 'No. 6, manuscript of Marchiennes') + [
        ('lopez', 212, 'p. 208', 'No. 7a, hymn on the transfer'),
        ('lopez', 213, 'p. 209', 'Nos. 7a–7b, hymns'),
        ('lopez', 214, 'p. 210', 'Nos. 7b–7c, hymns'),
        ('lopez', 215, 'p. 211', 'Nos. 7c–7d, hymns'),
        ('lopez', 216, 'p. 212', 'No. 7d, hymn'),
    ]),
    'transfer-acta-sanctorum-latin': ("James's body and tomb in Spain: texts from the Acta Sanctorum", [
        ('as', 154, 'p. 12', 'No. 1, manuscript of Marchiennes'),
        ('as', 155, 'p. 13', 'Nos. 1–2'),
        ('as', 156, 'p. 14', 'Nos. 3 and 9'),
        ('as', 157, 'p. 15', 'No. 9'),
        ('as', 158, 'p. 16', 'No. 4'),
        ('as', 159, 'p. 17', 'Nos. 5–6'),
        ('as', 160, 'p. 18', 'Nos. 6–8'),
    ]),
    'miracles-of-james-calixtus-latin': ('The miracles of St James ascribed to Pope Calixtus II', [
        ('as', 185, 'p. 43', "The editors' § XIII begins in the right-hand column: the two manuscripts, and who wrote the miracles"),
        ('as', 186, 'p. 44', "§ XIII: the prologue of the whole book, and why Calixtus cannot have written all of it"),
        ('as', 187, 'p. 45', "§ XIII: Guibert of Nogent's and Caesarius of Heisterbach's versions of two of the miracles"),
        ('as', 188, 'p. 46', "§ XIII: other versions of the hanged pilgrim (Marineus Siculus, de la Vega, Toulouse)"),
        ('as', 189, 'p. 47', 'End of § XIII; title; prologue; ch. I, §§ 190–191'),
        ('as', 190, 'p. 48', 'Ch. I, §§ 191–197; notes'),
        ('as', 191, 'p. 49', 'Notes to ch. I; ch. II, §§ 198–201'),
        ('as', 192, 'p. 50', 'Ch. II, §§ 201–207'),
        ('as', 193, 'p. 51', 'Notes to ch. II; ch. III, §§ 208–210'),
        ('as', 194, 'p. 52', 'Ch. III, §§ 210–217; notes'),
        ('as', 195, 'p. 53', 'Notes to ch. III; ch. IV, §§ 218–223'),
        ('as', 196, 'p. 54', 'Ch. IV, §§ 223–226; notes; ch. V, §§ 227–229'),
        ('as', 197, 'p. 55', 'Ch. V, §§ 229–236'),
        ('as', 198, 'p. 56', 'Ch. V, §§ 236–237; notes; ch. VI, §§ 238–241'),
        ('as', 199, 'p. 57', 'Ch. VI, §§ 241–245; notes; ch. VII, § 246'),
        ('as', 200, 'p. 58', 'Ch. VII, §§ 246–251; notes'),
        ('as', 201, 'p. 59', 'Notes to ch. VII (upper left-hand column). The rest of the page is the start of the Pistoia miracles: title, old chapter titles, prologue'),
    ]),
    'miracles-of-james-pistoia-latin': ('The miracles of St James at Pistoia', [
        ('as', 167, 'p. 25', "The editors' § VIII begins in the left-hand column: the relic at Pistoia, and how the copy of the manuscript was made (§§ 83–85)"),
        ('as', 168, 'p. 26', "§ VIII: Raynerius's letter to Bishop Atto (§§ 86–89)"),
        ('as', 169, 'p. 27', "§ VIII: letters of Diego Gelmírez and Raynerius, and of Pope Eugene III (§§ 90–94)"),
        ('as', 170, 'p. 28', "§ VIII: Contarinus and the codex of the miracles; the notary's attestation (§§ 95–97)"),
        ('as', 201, 'p. 59', 'Title; the old list of chapter titles; prologue, § 252'),
        ('as', 202, 'p. 60', 'Prologue, §§ 252–253; notes; ch. I, §§ 254–257'),
        ('as', 203, 'p. 61', 'Ch. I, §§ 257–264'),
        ('as', 204, 'p. 62', 'Ch. I, §§ 264–265; notes; ch. II, §§ 266–268'),
        ('as', 205, 'p. 63', 'Ch. II, §§ 268–273'),
        ('as', 206, 'p. 64', 'Ch. II, §§ 273–277; ch. III, § 278'),
        ('as', 207, 'p. 65', 'Ch. III, §§ 278–284'),
        ('as', 208, 'p. 66', 'Ch. III, §§ 284–286; notes; ch. IV, §§ 287–288'),
        ('as', 209, 'p. 67', 'Ch. IV, §§ 288–293'),
        ('as', 210, 'p. 68', 'Ch. IV, §§ 293–296; notes'),
    ]),
    'pillar-legend-latin': ('The legend of Our Lady of the Pillar', [
        ('as', 257, 'p. 115', 'The legend, §§ 559–564'),
        ('as', 258, 'p. 116', 'The legend, §§ 559–564'),
        ('as', 259, 'p. 117', 'Short texts quoted in the commentary, §§ 571–574'),
        ('as', 266, 'p. 124', 'Short texts quoted in the commentary, §§ 617–620'),
    ]),
    'james-short-latin': ('Short Latin passages on James', [
        ('sch', 286, 'p. 207', 'No. 1a, _Breviarium apostolorum_ (complete)'),
        ('sch', 287, 'p. 208', 'Nos. 1 and 1a, _Breviarium apostolorum_'),
        ('sch', 288, 'p. 209', 'No. 1a, _Breviarium apostolorum_ (complete)'),
        ('sch', 289, 'p. 210', 'No. 1a, _Breviarium apostolorum_ (complete)'),
        ('sch', 290, 'p. 211', 'Nos. 1a and 4, end of the _Breviarium_, title of no. 4'),
        ('sch', 291, 'p. 212', 'No. 4, feast days and places of the apostles'),
        ('sch', 292, 'p. 213', 'No. 5, anonymous list'),
        ('sch', 293, 'p. 214', 'No. 6, where the bodies of the apostles rest'),
        ('sch', 294, 'p. 215', 'Nos. 2–3 and 2a, memory verses and Venantius Fortunatus'),
        ('sch', 295, 'p. 216', 'No. 7, where each apostle lies'),
        ('sch', 297, 'p. 218', 'No. 8, Syriac list in Latin translation'),
        ('leo', 219, 'p. 184', 'No. 3a, Venantius Fortunatus in Leo\'s edition'),
        ('leo', 220, 'p. 185', 'No. 3a, Venantius Fortunatus in Leo\'s edition'),
    ]),
    'mozarabic-james-latin': ('The old Spanish (Mozarabic) liturgy of St James', [
        ('as', 96, "Pinius's treatise, p. 76", 'No. 2, hymn of Lauds'),
        ('as', 119, "Pinius's treatise, p. 99", 'Nos. 1 and 3, Vespers'),
        ('as', 120, "Pinius's treatise, p. 100", 'Nos. 1, 3 and 4, Vespers and Mass'),
        ('as', 121, "Pinius's treatise, p. 101", 'No. 4, Mass of St James'),
        ('as', 122, "Pinius's treatise, p. 102", 'No. 4: note a'),
    ] + run(411, 413, 'lopez', 4, 'No. 1: the other printing of the Vespers hymn') + [
        ('lopez', 414, 'p. 410', 'No. 1: end of the footnote on the hymn'),
        ('blume', 189, 'p. 185', 'No. 5b, hymn of Lauds'),
        ('blume', 190, 'p. 186', 'Nos. 5b and 5a, hymns of Lauds and Vespers'),
        ('blume', 191, 'p. 187', 'No. 5a, hymn of Vespers'),
        ('blume', 192, 'p. 188', 'No. 5a, hymn of Vespers'),
        ('ferotin', 132, 'cols. 71–72', 'No. 6, Mass: begins low in the right column'),
        ('ferotin', 133, 'cols. 73–74', 'No. 6, Mass'),
        ('ferotin', 134, 'cols. 75–76', 'No. 6, Mass: the blessing'),
        ('pl86', 787, 'cols. 1307–1308', 'No. 7, Matins: right column'),
        ('pl86', 788, 'cols. 1309–1310', 'No. 7, Matins: left column'),
    ]),
    # the Arabic is printed from right to left, so its pages run backwards through the PDF
    'acts-of-james-arabic': ('Acts and Martyrdom of James in Arabic', [
        ('lewar', 227, 'p. 26', 'Acts of James: begins below the red title, at line 16'),
    ] + [('lewar', 253 - p, f'p. {p}', 'Acts of James') for p in range(27, 30)] + [
        ('lewar', 223, 'p. 30', 'Martyrdom of James: begins below the red title'),
        ('lewar', 222, 'p. 31', 'Martyrdom of James: ends at line 19, above the red title'),
    ] + run(84, 88, 'lewen', 54, "Lewis's translation: the Acts")
      + run(89, 90, 'lewen', 54, "Lewis's translation: the Martyrdom")),
    'acts-of-james-ethiopic': ('Acts, Preaching and Martyrdom of James in Ethiopic', [
        ('budge1', 277, 'p. 247', 'Acts of James in India'),
    ] + run(278, 281, 'budge1', 30, 'Acts of James in India') + [
        ('budge1', 282, 'p. 252', 'Acts of James; the second part (the Preaching, by the running head of p. 253) begins halfway down'),
        ('budge1', 283, 'p. 253', 'Preaching of James: ends at the foot of the page'),
        ('budge1', 284, 'p. 254', 'Martyrdom of James: begins at the top'),
        ('budge1', 285, 'p. 255', 'Martyrdom of James'),
        ('budge1', 286, 'p. 256', 'Martyrdom of James'),
        ('budge1', 287, 'p. 257', 'Martyrdom of James: ends at line 8, before the Martyrdom of Mark'),
    ] + run(315, 320, 'budge2', 20, "Budge's translation: the Acts") + [
        ('budge2', 321, 'p. 301', "Budge's translation: the second part begins with \"And after these things\""),
        ('budge2', 322, 'p. 302', "Budge's translation: the second part"),
        ('budge2', 323, 'p. 303', "Budge's translation: the second part ends"),
    ] + run(324, 328, 'budge2', 20, "Budge's translation: the Martyrdom")),
    'acts-of-james-coptic': ('Acts and Martyrdom of James in Coptic', [
        ('lemm', 3, 'p. 1323', 'Von Lemm on the leaf Paris copte 12918, fol. 139 (he took it for an Apocalypse of Peter)'),
        ('lemm', 4, 'p. 1324', 'Von Lemm: his German translation'),
        ('lemm', 5, 'p. 1325', 'Von Lemm: the leaf, recto'),
        ('lemm', 6, 'p. 1326', 'Von Lemm: the leaf, verso'),
        ('lemm', 7, 'p. 1327', 'Von Lemm: end of the translation, and his notes'),
        ('lemm', 8, 'p. 1328', 'Von Lemm: end of the notes, at the rule'),
        ('guidi', 11, 'p. 53', 'Guidi: his introduction to the James texts begins at « Il N° CXXVI »'),
        ('guidi', 12, 'p. 54', 'Guidi: no. CXXVII alone, the part lost in no. CXXVI'),
        ('guidi', 13, 'p. 55', 'Guidi: no. CXXVII alone'),
        ('guidi', 14, 'p. 56', 'Guidi: no. CXXVII above the rule, no. CXXVI below it'),
        ('guidi', 15, 'p. 57', 'Guidi: no. CXXVII in the upper part, no. CXXVI in the lower'),
        ('guidi', 16, 'p. 58', 'Guidi: no. CXXVII in the upper part, no. CXXVI in the lower'),
        ('guidi', 17, 'p. 59', 'Guidi: end of the two versions; below the rule the Martyrdom (no. CXXVII); at the foot, an Arabic note in the manuscript'),
        ('guidi', 18, 'p. 60', 'Guidi: the Martyrdom, to the end of the page'),
        ('giorn', 38, 'p. 15', "Guidi's Italian translation: begins at « (Atti di San Giacomo.) »; his margins give the pages of the Coptic, e.g. p. 8 (54)"),
        ('giorn', 39, 'p. 16', "Guidi's Italian translation"),
        ('giorn', 40, 'p. 17', "Guidi's Italian translation: the two versions side by side from a third of the way down"),
        ('giorn', 41, 'p. 18', "Guidi's Italian translation: the two versions side by side, to their end"),
        ('giorn', 42, 'p. 19', "Guidi's Italian translation: the Martyrdom"),
        ('giorn', 43, 'p. 20', "Guidi's Italian translation: the Martyrdom ends at line 3, and footnote 1 belongs to it"),
        ('wess', 9, 'contents', 'Wessely: the list of contents, no. 196, K 361'),
        ('wess', 17, 'p. 7', 'Wessely: Vienna K 361, the opening of the Martyrdom, drawn by hand'),
        ('wess', 18, 'p. 8', 'Wessely: Vienna K 361, continued'),
    ]),
    'martyrdom-of-james-coptic': ('The opening of the Coptic Martyrdom of James (Vienna K 361)', [
        ('wess', 9, 'contents', 'Wessely: the list of contents, no. 196, K 361'),
        ('wess', 17, 'p. 7', 'Wessely: K 361, manuscript p. 47, drawn by hand'),
        ('wess', 18, 'p. 8', 'Wessely: K 361, manuscript p. 48; at the foot, the decorated title as it looks'),
    ]),
    'james-armenian': ('James in the Armenian apocryphal Acts', [
        ('arm', 17, 'preface, p. 8 (Ը)', 'Preface: homiliary no. 23 (ԻԳ), the manuscript both texts are printed from (lines 2–5)'),
        ('arm', 20, 'preface, p. 11 (ԺԱ)', 'Preface: the History of James (the entry at the top)'),
        ('arm', 21, 'preface, p. 12 (ԺԲ)', 'Preface: the History of James and John (the entry at the top)'),
    ] + run(199, 214, 'arm', 25, 'History of the apostle James, how he went to Spain')
      + run(318, 324, 'arm', 25, 'History of James and John, the sons of thunder') + [
        ('arm', 149, 'p. 124', 'Passing mention: the title of the text it is in, About the apostle Andrew'),
        ('arm', 158, 'p. 133', 'Passing mention: the Transfiguration'),
        ('arm', 19, 'preface, p. 10 (Ժ)', 'Preface: the manuscripts of the text about Andrew (entry Բ)'),
        ('arm', 396, 'p. 371', 'Passing mention: a list of the apostles'),
        ('arm', 428, 'p. 403', 'Passing mention: a list of the apostles'),
        ('arm', 22, 'preface, p. 13 (ԺԳ)', 'Preface: the manuscripts of the two texts about Thomas'),
    ]),
    'james-passing-mentions-latin': ('Passing mentions of James in Latin texts', [
        ('bonnet', 185, 'I (1891), p. 67', 'No. 1, Acts of Peter, ch. 20'),
        ('fab', 414, 'vol. I, p. 346', 'No. 2, Gospel of the Ebionites'),
        ('fab', 415, 'vol. I, p. 346\\*', 'No. 2, Gospel of the Ebionites'),
        ('fab', 516, 'vol. II, p. 403', 'No. 3, Pseudo-Abdias, Book I'),
        ('momb', 720, 'p. 710', "Nos. 3 and 8: the 1910 editors' notes"),
        ('fab', 644, 'vol. II, p. 531', 'No. 4, Pseudo-Abdias, Book V'),
        ('fab', 645, 'vol. II, p. 532', 'No. 4, Pseudo-Abdias, Book V'),
        ('momb', 71, 'p. 61', 'No. 5, Life of John'),
        ('momb', 678, 'p. 668', "No. 5: the 1910 editors' note"),
        ('momb', 244, 'p. 234', 'No. 6, Life of Martha'),
        ('momb', 802, 'p. 792', "No. 6: the book's index"),
        ('momb', 279, 'p. 269', 'No. 7, sermon on Matthias'),
        ('momb', 283, 'p. 273', 'No. 7, sermon on Matthias'),
        ('momb', 709, 'p. 699', "No. 7: the 1910 editors' notes"),
        ('momb', 710, 'p. 700', "No. 7: the 1910 editors' notes"),
        ('momb', 369, 'p. 359', 'No. 8, Acts and Passions of Peter and Paul'),
        ('fab', 522, 'vol. II, p. 409', 'No. 8: the same passage in Pseudo-Abdias'),
        ('momb', 418, 'p. 408', 'No. 9, St Peter in Chains'),
        ('momb', 726, 'p. 716', "No. 9: the 1910 editors' note"),
        ('momb', 519, 'p. 509', 'No. 10, Life of Sylvester'),
        ('fab', 45, 'vol. I, p. 26', "No. 11, James's family"),
        ('fab', 51, 'vol. I, p. 32', "No. 11, James's family"),
        ('fab', 128, 'vol. I, p. 109', "No. 11, James's family"),
        ('fab', 129, 'vol. I, p. 110', "No. 11, James's family"),
        ('fab', 144, 'vol. I, p. 125', 'No. 12, the persecution under Herod'),
        ('fab', 896, 'vol. II, p. 783', 'No. 13, the "book of the condemned"'),
        ('fab', 425, 'vol. I, p. 351\\*', 'No. 14, a "Gospel of James the Greater"'),
        ('fab', 426, 'vol. I, p. 352\\*', 'No. 14, a "Gospel of James the Greater"'),
    ] + run(1076, 1079, 'fab', 115, 'No. 15, an Apocalypse with a commentary by Caecilius', 'vol. II, p. ') + [
        ('fab', 1084, 'vol. II, p. 965', 'No. 15, an Apocalypse with a commentary by Caecilius'),
    ]),
}

TYP_HEAD = '''#set document(title: "{title}: the scan pages transcribed")
#set page(paper: "a4", margin: (x: 8mm, top: 14mm, bottom: 13mm), header-ascent: 3mm, footer-descent: 3mm)
#set text(font: "Libertinus Serif", size: 9pt, fill: luma(35%))
#let pg(file, n, left, right, foot) = page(
  header: [#text(size: 11pt, fill: black, left) #h(1fr) #right],
  footer: [#foot],
  align(center + horizon, image(file, page: n, width: 100%, height: 100%, fit: "contain")),
)
#let pgr(file, n, left, right, foot) = page(
  flipped: true,
  header: [#text(size: 11pt, fill: black, left) #h(1fr) #right],
  footer: [#foot],
  layout(size => align(center + horizon, rotate(90deg, reflow: true,
    image(file, page: n, width: size.height, height: size.width, fit: "contain")))),
)
'''

def text_layer(src, p):
    """One-page PDF with the page's text layer, black on white (Group 4). Cached."""
    out = f'{WORK}/clean/{src}-{p}.pdf'
    if os.path.exists(out):
        return out
    os.makedirs(f'{WORK}/clean', exist_ok=True)
    pdf = f'{REPO}/scans/{SRC[src][0]}'
    rows = [l.split() for l in subprocess.run(['pdfimages', '-list', '-f', str(p), '-l', str(p), pdf],
            capture_output=True, text=True, check=True).stdout.splitlines()[2:]]
    sm = [r for r in rows if r[2] in ('smask', 'mask')]
    assert len(sm) == 1 and len(rows) == 3, (src, p, rows)
    i, ppi = int(sm[0][1]), sm[0][12]
    tmp = f'{WORK}/clean/tmp'
    subprocess.run(['pdfimages', '-jp2', '-png', '-f', str(p), '-l', str(p), pdf, tmp], check=True)
    mask = np.asarray(Image.open(f'{tmp}-{i:03d}.png').convert('L')) > 127
    fgf = f'{tmp}-{i - 1:03d}.jp2'
    fg = np.asarray(Image.open(fgf if os.path.exists(fgf) else f'{tmp}-{i - 1:03d}.png').convert('RGB')).astype(int)
    if fg.shape[:2] == mask.shape:              # is the ink anything but dark grey? (red print, say)
        ink = fg[mask]
        chroma = ink.max(1) - ink.min(1)
        print(f'   {src} PDF {p}: ink mean {ink.mean():.0f}, coloured ink {100 * (chroma > 60).mean():.2f}%, '
              f'mask {100 * mask.mean():.1f}%', flush=True)
    if src in COLOUR:      # the letters in the colour of the letter layer, on white; 16 colours keep it small
        rgb = np.full(fg.shape, 255, np.uint8)
        rgb[mask] = fg[mask]
        Image.fromarray(rgb).save(f'{tmp}-bw.png')
        subprocess.run([MAGICK, f'{tmp}-bw.png', '+dither', '-colors', '16', '-fuzz', '4%', '-fill', 'white',
                        '-opaque', 'white', '-density', ppi, '-units', 'PixelsPerInch',
                        '-compress', 'Zip', out], check=True)
    else:
        Image.fromarray(~mask).save(f'{tmp}-bw.png')
        subprocess.run([MAGICK, f'{tmp}-bw.png', '-type', 'bilevel', '-density', ppi, '-units', 'PixelsPerInch',
                        '-compress', 'Group4', out], check=True)
    for f in os.listdir(f'{WORK}/clean'):
        if f.startswith('tmp-'):
            os.remove(f'{WORK}/clean/{f}')
    return out

def main(names):
    os.makedirs(WORK, exist_ok=True)
    for name in names:
        title, pages = DOCS[name]
        print(f'== {name}: {len(pages)} pages', flush=True)
        # one extract per source, in the order the pages first appear
        need = {}
        for src, p, _, _ in pages:
            if src in LAYERED:
                continue
            need.setdefault(src, [])
            if p not in need[src]:
                need[src].append(p)
        idx = {}
        for src, plist in need.items():
            f = f'{name}--{src}.pdf'
            subprocess.run(['qpdf', f'{REPO}/scans/{SRC[src][0]}', '--pages', '.',
                            ','.join(map(str, plist)), '--', f'{WORK}/{f}'], check=True)
            for i, p in enumerate(plist):
                idx[(src, p)] = (f, i + 1)
            print(f'   {src}: PDF pages {",".join(map(str, plist))}', flush=True)
        t = TYP_HEAD.format(title=title.replace('"', '\\"'))
        for src, p, label, note in pages:
            if src in LAYERED:
                f, i = os.path.relpath(text_layer(src, p), WORK), 1
                how = ('Letter layer of the scan only, in its own colours: the tinted paper layer is left out'
                       if src in COLOUR else 'Text layer of the scan only: the tinted paper layer is left out')
            else:
                f, i = idx[(src, p)]
                how = 'Page image as scanned, not altered'
            item = SRC[src][1].replace('_', '\\_')
            fn, note2 = ('pgr', note + ' (printed sideways; turned here)') if (src, p) in SIDEWAYS else ('pg', note)
            sep = ' ' if src in ('bonnet', 'lb1') else ', '     # "Acta apostolorum apocrypha II.1"
            t += (f'#{fn}("{f}", {i}, [{SRC[src][2]}{sep}{label}], [{note2}], '
                  f'[Source: archive.org, item {item}, PDF page {p} #h(1fr) {how}])\n')
        with open(f'{WORK}/{name}.typ', 'w') as fh:
            fh.write(t)
        out = f'{OUT}/{name}-scans.pdf'
        subprocess.run(['typst', 'compile', f'{WORK}/{name}.typ', out], check=True)
        print(f'   -> {out} ({os.path.getsize(out) / 1e6:.1f} MB)', flush=True)

if __name__ == '__main__':
    names = sys.argv[1:] or list(DOCS)
    unknown = [n for n in names if n not in DOCS]
    if unknown:
        sys.exit(f'unknown: {" ".join(unknown)}; known: {" ".join(DOCS)}')
    if not MAGICK:
        sys.exit('ImageMagick 7 not found: set MAGICK to the path of magick')
    main(names)
