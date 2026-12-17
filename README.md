# Rhyme book

A songwriting app for writing lyrics and finding rhymes, made for phones and computers.

It's a standalone web app you can install on your home screen. It's hosted on Netlify, and your songs are saved in your own Supabase project. There's no build step: Netlify serves the `public` folder as it is.

## Features

- **Song library**: every song has a title, a style (Pop, Country, Hip-hop, R&B, Ballad, Rock, Folk) and lyrics. You can search titles and lyrics, and changes save automatically.
- **Lyrics editor**: line numbers, a syllable count per line, and coloured letters that mark which lines rhyme (A, B, C…). There's also a word and line count.
- **Rhymes**: click a word or select a phrase, then use **Rhyme selection**, type in the box, or press **Ctrl + Enter** to rhyme your last line. Results come in three groups, perfect rhymes, near rhymes and multi-syllable rhymes, each with a syllable count. Tap a rhyme to insert it.
- **Favourites**: star a rhyme to keep it. The **Saved** tab groups starred words by the word they rhyme with.
- **Studio mode**: a near-black theme with larger lyrics, for writing at night. It's remembered on each device.
- **Phone layout**: one screen at a time, with Songs, Write and Rhymes tabs along the bottom. On a tablet the song list slides in from the side.
- **Works offline**: the app opens without signal and shows the copy of your songs on the device. Changes made offline are kept and synced when you're back online. Without signal, rhymes come from a small built-in word list.

## Where rhymes come from

| Where the app runs | Rhymes |
| --- | --- |
| Netlify, or any other website | [Datamuse API](https://www.datamuse.com/api/): free, no key needed. Only the word being rhymed is sent. |
| claude.ai (as a Claude artifact) | Claude, which also suggests next lines ("Line ideas") |
| Offline | The built-in word list |

The Line ideas tab only appears on claude.ai. Adding it to the standalone app would need a small Netlify function and a paid AI API key.

## Files

| Path | What it is |
| --- | --- |
| `public/index.html` | The whole app |
| `public/config.js` | Your Supabase project URL and anon key |
| `public/sw.js` | Service worker: keeps the app available offline |
| `public/manifest.webmanifest`, `public/icons/` | Home-screen name and icons |
| `supabase/schema.sql` | Database setup, with access rules |
| `netlify.toml` | Netlify settings |

## Setup

1. **Supabase**: create a free project at [supabase.com](https://supabase.com). In the SQL Editor, run `supabase/schema.sql`. The table is called `rhyme_docs`, so it can also go in an existing project. A separate project keeps accounts apart from your other apps.
2. **Config**: in Supabase → Project Settings → API, copy the Project URL and the `anon` public key into `public/config.js`. Never use the `service_role` key. With `config.js` left empty, the app saves songs on that one device only.
3. **Netlify**: Add new site → Import an existing project → GitHub → this repo. Netlify reads `netlify.toml`, so no build command is needed.
4. **Accounts**: the app has no sign-up screen. Create each account in Supabase → Authentication → Users → **Add user** → **Create new user**, with **Auto Confirm User** ticked. Then turn off **Allow new users to sign up** in Supabase → Authentication → Sign In / Providers.
5. **iPhone**: open the site in Safari → Share → **Add to Home Screen**. **Android**: open it in Chrome → menu ⋮ → **Install app**.

## How data is stored

Every record is one row in the `rhyme_docs` table: a collection, a document id and its JSON data. Row Level Security limits every row to the account that owns it.

| Collection | Document | Contents |
| --- | --- | --- |
| `songs` | random id | `title`, `style`, `lyrics`, `updated` (milliseconds since 1970) |
| `favs` | the word, lowercase with dashes | `word`, `rhymeFor`, `at` |

The device keeps a copy of your songs and a list of changes still waiting to upload, under keys that start with `rb:`. The same `index.html` also runs as a Claude artifact on claude.ai, where it uses the artifact's own storage instead of Supabase.

## Keeping your data safe

- **Supabase pauses free projects** after about a week without any use. Your data stays, but the app can't sync until you open the project in the Supabase dashboard and choose **Restore project**.
- **Copy** in the top bar copies the current song's title and lyrics. Paste them somewhere safe for songs you care about.
