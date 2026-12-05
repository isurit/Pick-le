# Agent instructions

- Maintain the static GitHub Pages site in `docs/`; no build dependencies unless justified.
- Keep research in Korean, with technical terms in English when helpful.
- Distinguish public reports, verified hands-on results, hypotheses, and unknowns. Never claim an experiment without evidence.
- For new findings record date, source URL, observation, reproduction steps and limitations.
- Never publish private user data, company code, credentials or tokens. Use synthetic PoC data.
- Preserve browser-local checklist state and stable IDs; if schema changes, migrate existing data.
- Test JS syntax (`node --check docs/app.js`), internal anchors and responsive behavior before committing.
- Check current repo and Pages settings before changing them. Deploy from main /docs unless an existing configuration requires otherwise.
- Do not reverse engineer private APIs or bypass platform restrictions.
