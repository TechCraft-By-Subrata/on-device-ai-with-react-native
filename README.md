# On-Device AI with React Native

This repository contains the source for the **On-Device AI with React Native** book and course material.

The course focuses on Gemma 4 E2B as an on-device teaching model. Google DeepMind positions Gemma 4 E2B and E4B as efficient open models for mobile and IoT devices, which aligns well with a beginner React Native course centered on offline inference.

## Read Online

The full book is intended to be published as a static website on GitHub Pages.

- GitHub Pages URL: `https://<your-github-username>.github.io/<your-repository-name>/`

## Buy The PDF

The PDF edition is intended to be sold separately.

- Topmate PDF link: `https://topmate.io/<your-handle>/<your-product-or-session>`

## Repository Structure

- `README.md` is the GitHub landing page
- `index.md` is the Quarto book landing page
- `book/course-draft.md` is the main course/book source
- `_quarto.yml` configures HTML and PDF output

## Local Commands

```bash
make preview
make render
make render-html
make render-pdf
```

## GitHub Pages

This repository is configured to deploy the Quarto HTML build with GitHub Actions.

In GitHub, set:

- `Settings -> Pages -> Source` to `GitHub Actions`
