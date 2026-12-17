# Rhyme book

A songwriting app for writing lyrics and finding rhymes. It's a single `index.html` file.

## Features

- Song library with search and auto-save
- Lyrics editor with line numbers, syllable counts and colour-coded rhyme groups
- Rhyme suggestions: perfect rhymes, near rhymes, multi-syllable rhymes and next-line ideas
- Star rhymes to keep them in a Saved list
- Dark Studio mode
- Phone layout with tabs along the bottom

## Current limits

The app was first built as a Claude artifact. Two features depend on claude.ai and don't work when the file is opened anywhere else:

- AI rhyme suggestions (`claude.use("sample")`)
- Saving songs and favourites to your account (`claude.use("db")`)

Opened anywhere else, the app runs in preview mode. It uses a small built-in word list for rhymes and doesn't save anything.

## Next steps

- Replace the AI suggestions with a rhyme service (for example the Datamuse API) or a small backend
- Save songs and favourites in the browser (localStorage or IndexedDB)
- Add a web app manifest and a service worker so it can be installed on a phone
- Host it on GitHub Pages
