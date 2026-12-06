# Hush: setup

[Русская версия](README.ru.md)

Hush keeps your tasks, call recordings with transcripts and digests, people
and a dictionary.

There are two ways to run it:

- **This computer only**, the simplest. Install the app, choose "This
  computer only" at the first start, and that's it. The data stays on this
  Mac or PC, no server or Docker needed. Hush works while the app is open (a
  closed window is fine). See [One computer](#one-computer).
- **Own hub on a server**, if you need Hush on several devices (say, record
  on a Mac and transcribe on a PC). The data lives on your own server (the
  "hub") and the apps connect to it. The hub is one Docker container with
  SQLite inside. Start at [step 1](#1-start-the-hub).

You will need:

- to transcribe calls: a Mac with Apple Silicon or a PC with an NVIDIA GPU.
  Transcription runs there;
- to digest calls, one of: Claude Code (a Claude subscription), Codex CLI (a
  ChatGPT subscription) or an API key (OpenAI, Gemini, OpenRouter,
  Perplexity, or your own model in Ollama);
- for your own hub only: a machine with Docker (a NAS, a mini PC or a VPS;
  amd64 or arm64). 1 GB of memory is enough.

The app's interface is in Russian or English (Settings). Below, settings
are named as in the English interface.

## What Hush does

### Tasks

- **The island:** a quick input window on a global hotkey, over any app,
  on any monitor. It reads the whole line:
  - due date: "tomorrow", "fri", "in 3 days";
  - project: `#project`;
  - who you are waiting on: `@Anna`;
  - who the task is for: "for @Oleg";
  - repeat: "every Friday", "weekdays", "monthly".

  Before you save, it shows what you will get. Without a connection to the
  hub, the task waits in a local queue and is never lost.
- **Contexts and projects:** two levels. Tasks without a context go to
  the Inbox.
- **Today and Week:** overdue, reminders, stale tasks, your own work and
  what you wait for; Week is today and the next six days.
- **Waiting on people:** a task you wait for from someone can have a
  reminder (you can snooze it) and an "asked" mark. Separately, you can
  note who waits for a task from you.
- **Recurring tasks:** when a task is done, the next one appears with the
  date from its rule. Missed dates do not pile up.
- **Also:** task notes, search by words in any of their forms, archive,
  closed tasks, light and dark themes, Russian and English.

### Calls

- **Recording** on Mac and Windows: your microphone and the other side,
  separately.
  - Hush offers to record when a call app takes the microphone.
  - It can record calendar meetings by itself and stop when the call ends.
  - A "Mark moment" hotkey puts a mark in the recording.
  - You can upload an existing recording or a video: Hush extracts the
    sound itself.
- **Transcription on your own computer:** a Mac with Apple Silicon or a PC
  with NVIDIA, never on the hub.
  - Hush splits speech by speaker and fills in participant names (Teams)
    and voices it knows.
  - You can choose which computer transcribes first. While the PC is
    online, the call waits for it.
  - Game mode: while the graphics card is busy with a game, the PC does
    not start transcribing.
- **Call digest** (Claude Code, Codex or an API, your choice):
  - a detailed summary by section, each point with its time; a click jumps
    to that place in the transcript;
  - proposed tasks, which become tasks only after "Confirm";
  - a proposed title and project for the call;
  - people's promises and requests;
  - "Since last time": what changed compared with the earlier calls of the
    series or project;
  - "Seems done": open tasks the call says are done, closed with one press;
  - new terms for the dictionary;
  - your own instructions for the digest.
- **Chats and emails:** pasted text gets the same digest as a call.
- **What you can do with a digest:** copy it, copy a follow-up (decisions,
  actions and questions as a message), save it as `.md` or write it as a
  note into an Obsidian folder. In Obsidian a confirmed digest can be
  written by itself.
- **Calendar:** the week with its meetings and recordings. On a Mac it
  reads macOS Calendar, on Windows secret iCal links.

### People

- **A page for each person:** aliases and merging, your note, projects.
- **On that page:**
  - tasks you wait for from them;
  - tasks they wait for from you;
  - their promises and requests from calls in the last two weeks (you can
    turn one into a task or mark it "not needed");
  - calls with them.
- **"To discuss":** points to bring up when you meet. They show in meeting
  prep, and a call digest marks the discussed ones by itself.

### Dictionary

Your terms, system names and names, spelled right, with what they mean.
The dictionary tells transcription how words are spelled and tells the
digest what they mean.

### Insights

- **Meeting prep:** before a calendar meeting, its people, the open tasks
  with them, their promises and what you wanted to discuss.
- **Week review:** what was closed, overdue, waited for, promises without
  a task, unconfirmed digests and next week's due dates. "How it went"
  shows:
  - how many digest items you accepted, edited and rejected;
  - how many deadlines held.
- **Questions about calls:** a question in plain words; the answer links
  to places in the calls.
- **Readiness:** who transcribes and digests calls, and what is in the
  way.

### Claude Code and other MCP clients

The hub has MCP tools:
- tasks: read, search, create, change;
- calls: list, transcript with digest, search by words and by meaning;
- people, projects and the dictionary: read only.

A digest cannot be confirmed through MCP, only in the app.

### Search by meaning

A small model on your Mac's or PC's processor finds what was said in other
words in calls. For example, a search for "deadlines" finds "we push the
due date to March". You can turn it off: Settings → "Worker" → "Search by
meaning".

### Updates

The app updates itself. The hub takes new versions from this repository.

## One computer

1. Install the app as in [step 2](#2-install-the-app).
2. At the first start choose "This computer only" → "Start". Then a short
   setup: your contexts, your time zone and how you are called on calls.
3. Turn on call transcription and digests as in steps
   [3](#3-call-transcription) and [4](#4-call-digests). No `worker` token to
   enter: the app makes it.

Everything else is in Settings → "Connection":

- **Backups:** daily at 03:00, the last 14 are kept. Pick a folder in iCloud
  Drive or Dropbox so the data survives a broken computer. There is "Back up
  now".
- **Claude Code:** "Show the connect command" gives a ready `claude mcp add …`
  command for the terminal.
- **Updates** come by themselves, as with a server.
- **Move to a server:** if you need several devices later, the app saves a
  copy of the database and instructions: start a hub as in step 1, put the
  copy in place of its database as in [Backups](#7-backups), and switch the
  app to "Own hub on a server".

While the app is quit ("Quit"), neither transcription nor Claude Code can
reach the data.

Steps 1, 5 and 7 below are for your own hub on a server only.

## 1. Start the hub

Copy `docker-compose.yml`, `.env.example` and `setup.sh` into a folder on
the server, then run in that folder:

```sh
./setup.sh              # once: writes .env with three tokens and prints them
docker compose up -d
curl http://localhost:8080/healthz    # → {"status":"ok","version":"…"}
```

The tokens are in `.env` and open all your data: keep the file private.

| Token | Where it goes |
|---|---|
| `HUB_TOKEN_DESKTOP` | Hush → "Connection" |
| `HUB_TOKEN_WORKER` | Hush → Settings → "Call transcription" (on the computer that transcribes) |
| `HUB_TOKEN_MCP` | Claude Code and other MCP clients (section 6) |

### Access from outside (HTTPS)

On a home network, `http://<server address>:8080` is enough. If the server
is on the internet, do not expose port 8080: put HTTPS in front of it. The
simplest way is Caddy on the same machine. Set `HUB_PORT=127.0.0.1:8080`
in `.env`, and in the `Caddyfile`:

```
hush.example.com {
	reverse_proxy 127.0.0.1:8080
	request_body {
		max_size 2GB
	}
}
```

Caddy gets the certificate by itself. Call recordings are uploaded whole,
so the request size limit must be large. Another option is Tailscale: the
server is visible only to your own devices, and no HTTPS is needed.

## 2. Install the app

The builds are on this repository's Releases page:

- **Mac (Apple Silicon):** `Hush_<version>_aarch64.zip`. Unzip it and move
  Hush to Applications. The app is not notarized by Apple, so macOS will
  refuse to open it the first time. To open it, right-click Hush → Open →
  Open. If that does not work either, run in Terminal:

  ```sh
  xattr -dr com.apple.quarantine /Applications/Hush.app
  ```

- **Windows:** `Hush_<version>_x64-setup.exe`. If SmartScreen warns you,
  click "More info" → "Run anyway".

On the first start Hush asks where it runs. For your own hub choose "Own hub
on a server" and enter the hub address (`http://…:8080` or your
`https://…`) and the `HUB_TOKEN_DESKTOP` token. A short setup follows: your
contexts (for example "Work" and "Personal"), your time zone and what people
call you in calls. You can change all of this later in Settings.

App updates arrive by themselves. Every 6 hours your hub fetches the new
version from the Releases page; the app gets it from the hub and offers to
install it.

## 3. Call transcription

Calls are transcribed on your computers: a Mac with Apple Silicon or a PC
with an NVIDIA GPU. Turn transcription on for one of them or for several;
your other computers only record.

1. Install **uv** (Hush installs transcription with it):
   - Mac: `curl -LsSf https://astral.sh/uv/install.sh | sh`
   - Windows: `winget install --id astral-sh.uv -e`
2. The model that tells the speakers apart comes under a licence:
   - sign in at <https://huggingface.co>;
   - open <https://huggingface.co/pyannote/speaker-diarization-community-1>
     and accept the conditions;
   - create a token with the **Read** role at
     <https://huggingface.co/settings/tokens>.
3. In Hush → Settings → "Call transcription", turn the switch on and paste
   `HUB_TOKEN_WORKER` and the Hugging Face token.

The first install downloads several gigabytes; the models download on the
first start. The status is shown in the same place in Settings.

**Several computers.** When transcription is on for two or more, Settings →
"Worker" shows "Transcribes first". Pick the computer that does it best
(usually a PC with a GPU): a new call waits for it while it is online,
even when it is busy. Others take the call only when it is offline.
"Whichever is free": the first free computer takes the call. By default a
Windows PC goes first.

**Game mode (a PC with NVIDIA).** While the graphics card is busy with a
game, the PC does not start transcribing: the call waits and is
transcribed a few minutes after the game. Turn it off in Settings →
"Worker" → "Wait while the graphics card is busy".

## 4. Call digests

A digest is a summary of the call, with tasks and promises, names and
terms. A language model writes it, on the computer where transcription is
on. Set it up in Hush → Settings → "Call digests" → "Digests on this
computer":

| Option | What it needs |
|---|---|
| **Claude Code** | `claude` installed and signed in. The email is optional: when it is set, only that account digests. |
| **Codex CLI (ChatGPT)** | `npm install -g @openai/codex`, then `codex login`. The model is optional. |
| **Cloud API** | Pick a service (OpenAI, Google Gemini, OpenRouter, Perplexity) or enter another OpenAI-compatible address, then set the model and the key. |
| **Local model (Ollama, LM Studio)** | A model server on this computer or in your local network, no key. Pick Ollama or LM Studio or enter its address (`http://…/v1`), then the model, e.g. `qwen3:32b`. |

The model gets the instructions and the transcript, nothing else: no files,
no internet, no tools. The transcript is passed as data, not as
instructions.

A digest is long and detailed, so use a strong model (for a local one,
something like Qwen 3 32B or Llama 3.3 70B with a long context window) with strict JSON
schema output (structured outputs). Weaker models get the format wrong more
often. The call then shows "Didn't work" with the reason, and you can run
the digest again.

After saving, press **Check** under the digest setup: it digests a short
made-up call the chosen way and says "Works" with the time and the model,
or what is wrong (not signed in, the key is not accepted, the model does not
keep the format). Transcription has to be on for it: the check runs through
it. Nothing of your calls is sent by the check.

**Your own instructions** are in Settings → "Call digests" → "My digest
instructions". For example: the language of the digest, what to focus on,
which sections matter most. They cannot change the digest's format or its
safety rules.

**A follow-up after the call**: the "Follow-up" button above the digest (and
"Copy follow-up" in the call's menu). It copies a short message: what was
decided, who does what, the open questions and the materials, ready to paste
into a chat or an email. It is built from the digest with no model, so it is
instant and works even when the digesting computer is off.

**Meeting prep**: the "Prep" block in a calendar event's detail, and, from 15
minutes before a meeting with a call link or people, a line at the top of
"Today". It shows the last call of the same series (what was decided, who does
what, the open tasks) and, for each person you know: what you wait on them
for, what you owe them, what they promised or asked for on calls. People are
recognised by the name or e-mail the calendar gives, as they are in "People".
No model either.

**Week in review**: the entry under "Week" on the left. What you closed this
week, what is overdue, who you wait on and what you owe, promises from the
week's calls with no task, calls whose digest is not confirmed, and what is due
next week. "‹ Previous" goes back. The same is in Claude Code over MCP
(`week_review`): "what does my week look like?".

**Questions about calls**: the "Questions" entry on the left, under "Calls".
Ask in your own words ("what did we decide on the database migration?") and,
if you like, pick a place and a period. The hub finds calls by the words of
the question (in any of their forms), and the computer that makes digests
answers, with the same provider and the same isolation. The answer links to
the calls it relies on: a click opens the call at that moment. A call that
said it in other words may be missed. When no computer makes digests now, the
question waits and is answered when one comes online. Questions need a hub of
the same version as the app.

## 5. Update the hub

```sh
docker compose pull && docker compose up -d
```

Before it changes the database, the hub takes a snapshot of it in
`backup/pre-migrate`.

## 6. Claude Code and other MCP clients

You can read and change your tasks, calls, people and dictionary from
Claude Code:

```sh
read -rs HUB_TOKEN_MCP   # paste the token, press Enter
claude mcp add --scope user --transport http hush https://hush.example.com/mcp \
  --header "Authorization: Bearer $HUB_TOKEN_MCP"
unset HUB_TOKEN_MCP
```

If Claude Code gets `EHOSTUNREACH` for a hub on your local network while
`curl` reaches it: on a Mac, allow your terminal in System Settings →
Privacy & Security → Local Network.

## 7. Backups

Every day at `HUB_BACKUP_TIME` (in the time zone set in Hush) the hub puts
a copy of the database in `backup/`, keeping the last `HUB_BACKUP_KEEP`
copies. Copy the `backup/` folder somewhere else as well: a copy on the same
disk will not survive that disk failing.

To restore a copy:

```sh
docker compose down
cp backup/hub-<time>.db data/hub.db
rm -f data/hub.db-wal data/hub.db-shm
docker compose up -d
```

Call audio (`audio/`) is kept until the call is digested and for 7 days
after that. It is not in the backups.

## If something is wrong

- Settings → "Readiness" (the first section): one line per part — the hub,
  transcription and digests on this computer, which computers the hub sees,
  the calendar — each with what to do. "Support report" saves a zip with
  that list and this computer's logs (tokens, keys, emails and the hub
  address removed, no call text); nothing is sent, send the file yourself.
- `docker compose logs -f hub`: the hub's log.
- The transcription log: its path is shown in Hush → Settings → "Call
  transcription".
- "Transcribed, nobody to digest it" on a call: no computer with digests
  set up is online, or the digest is not ready there. Check the digest
  setup and the status under it.

## Feedback

Found a bug, have an idea or a setup question? Open an issue:
[new issue](https://github.com/dzmitryafanasenka/hush-selfhost/issues/new/choose).
There are three forms — "Bug", "Idea or feedback" and "Setup problem" — in
English and Russian; write in either. For a bug, attach the "Support report"
(see above). This repository is public: no call text, client names, tokens
or keys in an issue. Even a one-line "this helped" or "this got in the way"
is welcome.

## Terms

Hush is free for personal use. It is shared with a few people as a favour,
not sold as a product: no warranty, no promise of support. The author may
stop publishing new versions or end this access at any time. Your data
always stays on your server and is yours: the backups (section 7) are plain
SQLite files you can keep and read without Hush.
