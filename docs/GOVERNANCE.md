# Scientific and methodological governance

These are the principles behind the vocabularies and the manifest of the package.

## Rules
1. **Descriptive, not evaluative.** Indicators describe practices and outputs. They are not turned into a composite score, a ranking of people or a judgement of research quality.
2. **Unverifiable is not zero.** A result that the sources cannot establish is `unverifiable`; something not found is `absent_in_sources`, never "does not exist".
3. **Versioned methods.** Each definition has a methodology version bound to the code that implements it, and a regression test with a stored expected output.
4. **Provenance with every result.** Reports state the sources consulted (and whether they answered), the methodology versions, software versions and limitations (`ms_manifest()`).
5. **Coverage is part of the result.** Differences across disciplines, languages, regions and database coverage are documented in each indicator card's limitations and in reports.

## Research integrity
- **An anomaly is not misconduct.** Every finding carries an evidence level: `signal`, `pattern`, `documentary` or `established` (`ms_vocabulary("evidence_level")`). A lower level is never worded as a higher one.
- Reports list alternative explanations next to every signal (field norms, collaboration size, database errors, name disambiguation, language).
- No automated blacklists and no rankings of individual researchers. Unit of analysis by default: publications, journals and clusters; individuals appear only as part of a documented case.
- `established` is reserved for findings by an independent competent body (retraction notice with stated cause, institutional or judicial decision), cited, not restated.

## AI in research
- Statements about AI use carry their basis: `declared`, `inferred` or `verified` (`ms_vocabulary("ai_use_basis")`).
- Automated AI-text detection is never presented as proof of authorship.
