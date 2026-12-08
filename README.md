# The AmCAT book, revised for AmCAT 4.2.11

This is a working copy of the [AmCAT book](https://amcat.nl/book/) ([source](https://github.com/JBGruber/amcat-book), by Johannes Gruber, Sofia Gil-Clavel, Wouter van Atteveldt and others), revised so its instructions match **AmCAT 4.2.11**, the last release of AmCAT that uses Elasticsearch (tag [`v4.2.11`](https://github.com/ccs-amsterdam/amcat4/releases/tag/v4.2.11), 6 May 2026).
It is not the official book, and it changes nothing there.

## What changed

- **Chapter 2, Getting started**, rewritten:
  - Docker installation per system, with the Windows `.exe` installer and a check that Docker itself works (`docker compose version`, `docker run hello-world`).
  - Download of the two release files `docker-compose.yml` and `default.env.example` (saved as `.env`) instead of the outdated `amcat4docker` file; the `.env` file is needed, otherwise nothing starts.
  - `docker compose up -d` instead of `# docker-compose up --pull="missing" -d`.
  - Settings through `.env` (`AMCAT4_VERSION`, `AMCAT4_URL`, `amcat4_auth`, `amcat4_admin_email`, `ELASTIC_MEMORY`, data and snapshot storage); update, stop and backup steps.
  - Login modes of 4.2.11 (`no_auth`, `allow_guests`, `allow_authenticated_guests`); `create-test-index` for the test project.
  - The outdated non-Docker setup (Elasticsearch 7, `amcat4client`, nginx) replaced by a short pointer to the AmCAT README.
  - R and Python clients: API address `/api`, `amcat_login()` and API keys instead of passwords, R-universe install.
- **Chapter 3, Storage**: all API addresses `/amcat` → `/api`; API docs at `/api/docs`; API keys (`X-API-Key` header) for cURL; the removed `GET .../documents` call replaced by a query; field types of 4.2.11.
- **Chapter 4, Sharing**: five roles including Observer, guest role per project, R functions without passwords and with their arguments.
- **Chapter 1 and the welcome page**: the web interface now ships with `amcat4`; `amcat4py` instead of `amcat4apiclient`.
- **Build**: `makefile` uses the 4.2.11 release compose file; the publish workflow no longer publishes (manual render only).

## Still to do

Screenshots and diagrams that show the old AmCAT 4.0 interface are marked in the text with a **"needs a retake"** box. They need new pictures taken from a running AmCAT 4.2.11. The Windows steps should also be tried once on a Windows computer.

## Build

You need [Quarto](https://quarto.org) and R to render the book (see `renv.lock`). `make all` starts an AmCAT 4.2.11 in Docker, loads the test data and renders the book.

## Ready-made versions

- [rendered/amcat-book.pdf](rendered/amcat-book.pdf): the whole book as PDF (57 pages).
- [rendered/amcat-book.md](rendered/amcat-book.md): the whole book as one Markdown file (pictures from `media/`).

Both were made with `tools/render-static.sh` (Quarto 1.12, Typst for the PDF, no R or LaTeX needed). Code is shown but not run. Run the script again after changing the chapters.
