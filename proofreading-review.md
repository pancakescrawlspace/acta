# Proofreading: what it found, and a plan for the policy

Written by Claude on 2026-12-18 for a review of the proofreading policy. Nothing here has been decided yet. Section 6 lists the options.

## 1. The question

On 2026-12-16 the user agreed to one proofreading run: the Greek Acts of James, against full-size manuscript images that the user had supplied. After that, Claude treated proofreading as a standard step. Every new transcription got one or two "proofreading passes", and the file headers say how many ("proofread twice against the page images").

The log shows how the runs began:

- **Asked and approved, 3 runs:** the Acts of James ("Yes, please proofread the transcription against them"), the second pass over Nicetas ("yes"), and the second pass over the short Greek passages ("yes please").
- **Done without asking, all the others:**
  - first passes built into every transcription;
  - a quick second pass over Acts of John 87–91;
  - second passes over seven Latin texts, made while preparing their reading editions;
  - two passes each over Acts of John 92–105 and the Hymn of the Pearl;
  - one pass over the death of John.
- **Not started:** the Martyrdom of Peter was about to be proofread when the user stopped the work. It is committed and marked "not yet proofread".

The user's condition is that proofreading may go on, but every run must report what it gained. This file collects what earlier runs gained, as far as the records allow, and proposes how to measure and report future runs.

## 2. Where the data come from, and its limits

- **Git:** four commits hold proofreading changes:
  - `72bd84b` (Acts of James);
  - `4d0e3f7` (Nicetas, second pass);
  - `aec0859` (short Greek, second pass);
  - `e05e92f`, the Acts of John 87–91 reading edition, which carries fixes from a third look at that text.

  For these, the changes were counted word by word from the diff.
- **The session log:** every other run happened before its text was first committed, so git has no record of it. For these, the fixes were taken from the commands that made them, and the findings from Claude's reports at the time.
- **Not counted:**
  - For the Latin texts and Nicetas, the transcription started from the OCR layer, and the first pass was the line-by-line correction of that OCR. Nobody counted those corrections. It is better seen as part of transcribing than as proofreading.
  - The first readings of the Greek texts from Lipsius–Bonnet were made from the images. Errors fixed while reading are not separable from the reading itself.
- **Costs:** minutes are wall-clock time from the log's timestamps. They include rendering crops, editing files and Claude's own writing, not only reading. "Images" is the number of crops and comparison sheets Claude looked at. Token use rises with the number of images (my estimate), but per-run token counts in the log are not reliable enough to quote.
- **Fixes missing from reports:** two final reports left out fixes in the main text. For John 92–105, the report did not mention the two fixes on p. 201 in pass 1. For the Pearl, it named only the three fixes in the notes, not ἅρμασιν in the text. The counts below come from the commands that made the changes, not from the reports.

## 3. The runs, text by text

"Reading text" means what the reader of a reading edition sees. "Apparatus" means the editor's notes and variant readings, which only the transcription gives.

### Greek

| Text (size) | Run | Minutes / images | What it found | Reading text changed? |
|---|---|---|---|---|
| **Acts of James**, Paris gr. 1534, 7 pages, 442 lines | One pass against the user's full-size images (approved) | 10 / 35 | **2 misread words:** ᾐτοῦντο ἀναιρεθῆναι (I had ᾔτουν τὸ ἀναιρεθῆναι) and βρενθυνόμενος (I had missed a ν). 1 accent (ἐστιν). In the line-by-line version 45 lines changed, mostly to follow the manuscript's own accents and punctuation; the first version had normalised them on purpose. The diff counts 35 accent or breathing changes, 15 punctuation, 5 letter changes. | **Yes**: 2 words, 1 accent |
| **Nicetas**, PG 105 cols. 80–100, about 2,900 words | Pass 1: OCR corrected against the images | 9 / 53 | It found that cutting the pages in half had hidden three lines that run across both columns. Other fixes were not counted. | (part of transcribing) |
| | Pass 2, enlarged images (approved) | 9 / 8 | No misread words. 2 accents (κήρυξ, καί σοι). One misprint I had silently corrected (Ἱεροσυλύμοις); one correct word I had listed as a misprint (ᾔτησας). 3 marks that do not show in the scan, now listed. 2 missing margin letters, 3 missing Scripture references, and a misleading "[12?]". In the reading edition: 2 stray margin letters in the Greek, 1 wrong vocabulary entry, 1 new note. | **Yes**: 2 accents, 2 stray letters, 1 vocabulary entry |
| **Acts of John 87–91**, Bonnet pp. 193–196 | Pass 2, quick | 1 / 15 | It changed one accent, οὓς to οὕς. The third look changed it back, so this run's only change was itself an error. | No (1 error introduced) |
| | Pass 3, enlarged, unplanned, while making the reading edition | 7.5 / 24 | **1 misread word:** τόπου ("place"), not τύπου ("form"). 4 accents, breathings or iota subscripts in the text (Ἰωάννῃ, Χρῄζω, ἑδράσωμεν, οὓς). 3 accents in the notes. 1 correction missing from the table (σκληρά). | **Yes**: 1 word, 4 accents |
| **Short Greek passages**, 18 passages | Pass 1 | 2 / 13 | Not recorded. | – |
| | Pass 2, enlarged images (approved) | 19 / 155 (includes a context summary) | 1 accent in a variant (Ἰσραήλ). 1 wrong statement in a note: the notes on a blotted page are blotted too. 2 margin letters moved to their lines. | No (no reading edition) |
| **Acts of John 92–105**, Bonnet pp. 196–203, 170 lines + notes | Transcription, for comparison | 10 / 59 | – | – |
| | Pass 1, text and notes | 4 / 42 | Text: αἰτῶν, as printed, which I had normalised to αὐτῶν, and the accents of τίνα δὲ ἔστιν. Notes: 3 manuscript spellings I had normalised (ἀμιλῶ, ἐβοῦτο, μορφῆν). | Indirectly: the edition still reads αὐτῶν, but now as a marked correction with a note |
| | Pass 2, text | 2 / 29 | 0 errors in 170 lines | No |
| | Pass 2, notes | 8 / 69 | About 12 fixes, all in the apparatus. Almost all are readings of manuscript C that I had normalised: iota subscripts added (αὐτῶ, ἐνεαὐτῶ, τῶ σταυρῶ, λόγῶ, καθ. τῶ]), accents (ἀκοῦεσ, ὅλωσσωματικῶ, υἱὸς], μὲνέ, σὺ ἐσὺ εἰσὺ, ἐμοὶ, μηδενὶ). | No |
| **Hymn of the Pearl**, Bonnet II.2 pp. 219–224, about 110 lines + notes | Pass 1, text and notes | 4 / 42 | Text: 1 breathing settled, ἅρμασιν. In this type rough and smooth breathings look alike, so this is a judgment, as the md says. Notes: 1 accent (ἥ), and 1 lemma brought into line with the text (ἐφ' ἅ.). | **Yes**: 1 breathing |
| | Pass 2, text and notes | 3 / 27 | Text: 0. Notes: 1 accent (ἔνδ.). | No |
| **Death of John**, Bonnet pp. 203–215, 172 lines + selected notes | Check of about ten doubtful spots during transcription | 1 / 4 | Οὐῆρι as printed (I had normalised it to Οὐῆρε), and ἄυλος without a diaeresis. | **Yes**: 1 word form, 1 mark |
| | Note on the other endings, at full size | 1 / 10 | 2 accents (ὀθώνην, θεόν) | No |
| | Comparison sheets, line by line | 3.5 / 19 | 0 errors in 172 lines. A mechanical check for words with no accent or two accents also found nothing. | No |
| **Martyrdom of Peter**, Lipsius pp. 78–102 | none | – | Seven doubtful points were noted during transcription and wait for a decision. See section 7. | – |

### Latin

All the Latin texts were transcribed from the OCR layer and corrected against the page images. The files call that correction the first proofreading. For the transfer texts and the passing mentions, the result was also compared by program with the scan's text layer. The second passes:

| Text | Second pass | Minutes / images | Found |
|---|---|---|---|
| Legend of Our Lady of the Pillar | Enlarged scans, unasked | 2.5 / 12 | 0 errors |
| Transfer texts in López Ferreiro (nos. 1a–1c, 2b, 3, 5) and in the *Acta Sanctorum* (nos. 1–8) | Enlarged scans, unasked | about 2.5 / 47 | 0 errors |
| Hymns on the transfer (López Ferreiro no. 7) | Enlarged scans, unasked | about 1.5 / 10 | 0 errors. Comparing Dreves's edition then found 8 misprints in López Ferreiro's printing: a gain from a better edition, not from proofreading. |
| Monk of Fleury (López Ferreiro no. 4), 11 pages | Unasked | 0.6 / 21 | 0 errors |
| Mozarabic texts (the printings) | Unasked | 1.4 / 19 | 0 errors |
| Short Latin lists (Schermann) | Unasked | about 1 | 0 errors |
| Latin Passion (Mombritius and the Calixtinus ending) | none | – | – |
| Passing mentions in Latin | none (word check against the text layers only) | – | – |

My assessment: several of these passes were too fast to count as a line-by-line reading. The worst is Fleury, 11 pages in 35 seconds. Their "0 errors" shows that nothing obvious was found, not that the texts are clean.

## 4. What the data show

**Totals.**

- **Misread or wrongly normalised words:** 5 in the transcriptions, 4 of which would have reached a reading text. The fifth, αἰτῶν, is corrected in the edition anyway.
  - 2 in James (sharper images);
  - 1 in John 87–91 (a third, enlarged look);
  - 1 in John 92–105 (pass 1);
  - 1 in the death of John (the doubtful-spot check).
- **Accents, breathings and other marks in the reading text:** about 10, in James, Nicetas, John 87–91, John 92–105, the Pearl and the death of John.
- **In the apparatus and notes:** about 40, almost all accents, manuscript spellings, and missing or misplaced marks and references.
- **Second passes over Latin:** 0 errors in 7 of 7 runs.
- **Second passes over Greek main text** after a first line-by-line pass:
  - 0 errors in John 92–105 and in the Pearl;
  - 2 accents in Nicetas;
  - 1 accent in a variant in the short Greek.

**Where the gains came from (my reading of the table).**

1. **Better images.** The one approved run, James against full-size images, found the most, including 2 of the 5 word errors. The gain came from the images more than from reading the text again.
2. **The first comparison with the scan.** In Greek, the first check after transcribing found roughly one error in the main text per 100 lines:
   - 2 in 170 lines of John 92–105;
   - 1 in about 110 lines of the Pearl;
   - 2 in 172 lines of the death of John.

   That is a small sample of three texts. A second pass over the same text found almost nothing more.
3. **Looking hard at doubtful spots.** The death-of-John check of about ten doubtful spots took about a minute and found two things. The full pass after it, over 172 lines, found none.
4. **The apparatus.** Second passes still found errors in the notes, because small type and the manuscripts' own spellings are where normalising creeps in.

**The main kind of error is normalising, not misreading.** Most errors are not letters read wrongly. They are places where the print has an unexpected form and the transcription silently gave the expected one: αὐτῶν for αἰτῶν, Οὐῆρε for Οὐῆρι, ἐβοᾶτο for ἐβοῦτο, Ἱεροσολύμοις for Ἱεροσυλύμοις, iota subscripts added to manuscript readings, and usual accents for unusual ones. Rereading the whole text is a slow way to find these. A list of the places where the transcription differs from the OCR layer, or from the forms one would expect, points straight at them; the Nicetas OCR comparison flagged πράπεζα that way.

**Quick passes are not worth much.** Some passes took under a minute for several pages: John 87–91, Fleury, the Mozarabic texts. They found nothing, or in John 87–91 introduced an error, and the slower enlarged look that followed found a misread word the quick pass had missed. A pass either takes the time to compare every line or should not be called a proofreading.

**Cost compared with transcription.** For John 92–105 the two passes took about 14 minutes, more than the 10 minutes of the transcription. For the death of John the checks took about 5 minutes, against 13 for the transcription. Full passes therefore cost 40–140 % of the transcription time, mostly in viewed images (estimate from these two texts). The targeted check in the death of John cost about 5 %.

## 5. What does not count as proofreading

These checks are mechanical, cheap and not reruns of the reading. My suggestion is to keep them whatever is decided:

- the word-by-word comparison of each reading edition with its transcription, which makes sure the only differences are the marked corrections;
- the check that every corrected word in an edition has its ° or ⟨ ⟩ mark and a note;
- comparison with the OCR or text layer, where one exists, with every difference looked at on the image;
- simple lists of suspicious forms: words with no accent or two accents, and stray margin letters.

## 6. Options for the policy (the user's decision)

- **A. No proofreading.** Transcribe, run the mechanical checks of section 5, and mark files "not proofread". The cheapest option. Going by the data, roughly one wrong word or accent per 100 lines of Greek main text would remain, and more in the apparatus.
- **B. Proofreading only on request.** As A, but a full line-by-line pass when the user asks for one for a given text, with a report of its gains (section 8).
- **C. Targeted checks by default, full passes on request.** During transcription, list every doubtful spot and every place where the print has an unexpected form, and check exactly those on enlarged images. Add the mechanical checks. A full pass only on request, as in B. The files say "checked at doubtful spots", not "proofread".
- **D. One full pass for Greek main texts only.** No second passes, no full passes over Latin prints or the apparatus.

My suggestion is C. It keeps the checks that found most of the errors (doubtful spots, unexpected forms, better images) and drops the second passes, which found almost nothing in main texts. The decision is the user's.

## 7. The Martyrdom of Peter

The Martyrdom of Peter is committed and marked "not yet proofread". The points noted during transcription are:

- p. 100, 2: πεντήκοντα,
- p. 96, 17: νοουμένῃ,
- p. 96, 20: γραφομένῃ,
- p. 94, 12: νοῆσαι
- p. 102: τινα
- single or double bars (p. 80, 3)
- γένονεν in the note to 92, 17

Under option C these seven points would be checked against both scans in a few minutes, and the file header would say so. Under B nothing happens unless the user asks. Under D the text gets one full pass against the second scan: 13 pages, at a guess 10–15 minutes.

## 8. How every future run is measured and reported

Whatever the decision, every check or pass from now on:

1. **Starts from a committed or saved copy**, so that its changes can be counted from a diff.
2. **Logs each fix** with its place, the form before and after, and its kind:
   - wrong word or letters;
   - normalised form;
   - accent or breathing;
   - punctuation;
   - margin or line mark;
   - apparatus;
   - statement in a note.

   The log also says whether the fix changes the reading text.
3. **Reports at the end:** lines or spots checked, minutes, images viewed, fixes by kind, and fixes that change the reading text. "0 found" is reported as 0, and any change a run reverses is reported too.
4. **Is committed separately** from the transcription, with the counts in the commit message, as in `72bd84b`.
5. **Gets a row in the table below**, so that the gains of each kind of check can be compared over time.
6. **Lists every fix in the final report**, including fixes made early in the run and fixes to the main text.

### Runs after this review

| Date | Text | Kind of check | Lines / spots | Minutes / images | Fixes by kind | Reading text changed |
|---|---|---|---|---|---|---|
| 2026-12-18 | Martyrdom of Peter ascribed to Linus, Latin ([martyrdom-of-peter-linus-latin.md](martyrdom-of-peter-linus-latin.md); 22 pages, 434 lines of text) | Doubtful spots only: spots noted while transcribing; words where the transcription differs from two OCRs (404 places, 17 taken to the images); points and commas where the OCRs differ (18 places, 2 taken to the images). Each spot was compared in crops from both copies of the book | 45 spots on 21 pages | 14 minutes, from the first comparison script to the last image, by the session log (listing the spots while transcribing is not counted) / 23 composite images | 9 fixes. Text: 1 letter (*vehementissima*, printed with v, which I had made u), 2 specks taken for marks (a point, an accent), 2 points that are commas (p. 7). Notes: 3 typographic (a double bar, italics, a space). Margin: 1 abbreviation written out. About 30 other spots were confirmed as transcribed | No word; 2 commas |
