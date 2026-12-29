# Working in this repository

- Follow [the review guide](CONTRIBUTING.md). Keep the scope to assigned IDs and distinguish cataloging, literature review and proof work.
- Verify the identifier and page in the book when available. Otherwise mark the attribution as indirect, cite the number and leave unknown pages null. The owner supplied the scan in book/arnolds-problems.pdf for this private repository. Keep other source files, OCR dumps and papers under private/. Use original summaries and precise citations.
- Keep the book assessment independent of the later literature. Missing evidence never proves a problem is open. Document unresolved subparts and conflicting sources.
- Write attempts under `work/ID/`. Do not treat an experiment or an unchecked argument as a resolution.
- Edit individual records. Regenerate the three catalog views with `python3 tools/catalog.py index` after merging changes. Run `python3 tools/catalog.py check` and `python3 -m unittest discover -s tests` before committing.
