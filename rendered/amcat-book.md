# The AmCAT book
AmCAT team

- [Welcome](#welcome)
  - [Welcome](#welcome-1)
- [Why amcat](#why-amcat)
- [Getting started](#getting-started)
- [Document Storage](#document-storage)
- [Access Management and Document
  Sharing](#access-management-and-document-sharing)
- [Public Document Presentation](#public-document-presentation)
- [Fast searches in amcat databses](#fast-searches-in-amcat-databses)
- [amcat for document annotation](#amcat-for-document-annotation)
- [Preprocessing and machine
  learning](#preprocessing-and-machine-learning)
- [About amcat](#about-amcat)

# Welcome

## Welcome

Welcome to the amcat manual.

### Acknowledgments

This version of the book describes AmCAT 4.2.11, the last release of
AmCAT that uses Elasticsearch.

# Why amcat

> [!TIP]
>
> ### An example workflow
>
> Say, there has been a media frenzy recently about a political scandal.
> You know that it started with a revelation by an anonymous poster on
> Reddit, spread through social media, and was investigated by
> respectable media outlets, which created public pressure until the
> topic was discussed in your country’s parliament and a minister or two
> had to step down. You quickly realise that the case is a treasure
> trove for investigating your political system and testing several
> media theories in the process.
>
> You spin up a new instance of the amcat suite on your research server
> or a new cloud instance and start to collect data through APIs of
> social media websites, media monitoring sites and scrapers and store
> everything in the amcat database. You share your data with
> collaborators, using fine-grained data access control since some of
> the scraped content is copyrighted. A new research assistant with some
> knowledge about the case but no technical training starts digging
> through the data using amcat’s user interface and publicly available
> dashboard to search for potentially relevant terms and queries. One of
> your collaborators builds on this by producing time-series models and
> plots in `R`.
>
> You decide to dig deeper into the content and start training coders
> and deploy coding tasks through amcat’s annotation tool. Coders get
> through the task quickly as they can access the interface on their
> phones and code on their bus commutes or whenever else they feel like
> it. You use your amcat server to preprocess the data and train and
> validate a heap of advanced machine learning models that complete the
> coding task of all documents. Your analysis reveals new mechanisms and
> confirms some of the theories you worked with.
>
> After writing up a paper, you submit your results to a journal. The
> editor asks for replication code and data, so you simply share your R
> or Python scripts and grant temporary access to your amcat server for
> a researcher tasked with replicating your results.
>
> After publication, a newspaper picks up your results, leading some
> interested citizens to play with your dashboard. Even though users do
> not have access to the full text for copyright reasons, they can query
> different combinations of keywords, which makes your research
> transparent for a wider audience. Since the annotations and the
> preprocessed texts are also available, someone finds they get even
> better validation scores using a newly created algorithm.

### What is amcat?

The `amcat`-suite consists of several packages for text analysis. It has
two main goals: to **standardize** text analysis tasks with **easy to
use** software, while offering quality-of-life features for power users.
It consists of several different software packages, which are usually
used together:

- [`amcat4`](https://github.com/ccs-amsterdam/amcat4) takes care of
  **document storage** and, since version 4.2, also contains the **web
  interface**. It, provides fine-grained **data access control** (e.g.,
  to restrict access to the parts of a dataset which are copyrighted,
  proprietary or (privacy-)sensitive) and supports fast queries using
  [Elasticsearch](https://www.elastic.co/what-is/elasticsearch). The web
  interface makes it easy to **query documents via your browser**, share
  data with collaborators or the public and present your corpora to
  stakeholders, the community or the public
- [`middlecat`](https://github.com/ccs-amsterdam/middlecat) provides
  **authentication methods** (an OIDC login provider can be used
  instead) to support the fine-grained **data access control** built
  into `amcat4` (e.g., to make datasets available for which data owners
  have restricted full text access)
- [`amcat4py`](https://github.com/ccs-amsterdam/amcat4py) provides
  bindings to **manage and query corpora from the `Python` programming
  language** via `amcat4`’s REST API
- [`amcat4r`](https://github.com/ccs-amsterdam/amcat4r) provides
  bindings to **manage and query corpora from the `R` programming
  language** via `amcat4`’s REST API

These core packages can be extended by powerful addons which provide
additional features:

- [`annotinder`](https://github.com/ccs-amsterdam/annotinder-server)
  which let’s you **manually annotate documents** with an appealing web
  interface (which also looks great on mobile!) and the possibility to
  deploy it to the web. There is also an [R
  client](https://github.com/ccs-amsterdam/annotinder-r)!
- [`nlpipe`](https://github.com/ccs-amsterdam/nlpipe) can be used for
  **advanced document pre-processing and machine learning** tasks. You
  can’t share your full text? How about letting `nlpipe` apply word
  embeddings on your corpus and share the embedding instead of the full
  text!

You can use many of these packages individually or you create a full
setup, which would look something like this:

![amcat-framework](../media/amcat-flow.drawio.png)

> [!WARNING]
>
> ### Picture needs a retake
>
> This diagram still shows `amcat4client` as a separate part. Since
> AmCAT 4.2 the web interface ships with `amcat4`.

It might seem like this is overly complicated, given that all of the
features are also available in other software packages, some of which
you will also be familiar with already. However, the main reason that
functions are split between different software modules is to make
development easier and more transparent. **If you are only interested in
amcat’s capabilities, you can use it on [our
servers](#run-on-our-servers) or conveniently install everything at once
through [docker](#amcat-in-your-personal-computer).**

If you want to learn more about the project, have a look at the [about
chapter](#about-amcat).

# Getting started

> [!NOTE]
>
> ### Which AmCAT version this chapter describes
>
> This chapter describes **AmCAT 4.2.11**, the last release of AmCAT
> that uses Elasticsearch (released 6 May 2026). It uses the Docker
> images `ccsamsterdam/amcat4_backend:4.2.11` and
> `ccsamsterdam/amcat4_frontend:4.2.11`. Older guides that mention
> `amcat4docker`, `amcat4client`, `ngincat` or `http://localhost/amcat`
> describe AmCAT 4.0 and 4.1 and no longer apply.

In this chapter, we show you how to download, set up, and start AmCAT.

![AmCAT instance after following this
chapter](../media/amcat-flow-getting-started.drawio.png)

> [!WARNING]
>
> ### Picture needs a retake
>
> This diagram still shows the old setup with a separate client
> container. In AmCAT 4.2 there are three parts: the Caddy web server
> with the web interface (`amcat4_frontend`), the AmCAT API
> (`amcat4_backend`) and Elasticsearch.

In the [Installing and accessing AmCAT](#installing-and-accessing-amcat)
section, it is sufficient if you choose one of the sub-sections to
follow. We explain how you can run AmCAT

- [on our servers](#run-on-our-servers), which we recommend for trying
  AmCAT out;
- [on your own computer or server with
  Docker](#amcat-in-your-personal-computer), which we recommend for most
  people who want to conduct a research project and/or share data
  online;
- [or install AmCAT directly on your system](#setup-on-your-own-server),
  which we only recommend for developers.

Then you can install the [R or Python client](#api-client).

### Installing and accessing AmCAT

#### Run on our servers

The Societal Analytics Lab at VU Amsterdam runs an AmCAT server at
<https://amcat4.labs.vu.nl>. You can sign in with any valid email
address, but most projects require authorization to see and use. Lab
members can also create their own projects and upload their own data.
Contact the lab at <analytics-lab.fsw@vu.nl> for access.

#### AmCAT in your personal computer

To install AmCAT on your computer you need to:

1.  install Docker,
2.  download two files, `docker-compose.yml` and `.env`, into one
    folder, and
3.  start AmCAT with one command.

It sounds hard, but do not worry, we will walk you through each step.

##### Install Docker

> [!TIP]
>
> ### Why do we use Docker for installation?
>
> Functionally, Docker containers are a cross-platform installation
> format that makes it trivially easy to install software packages on
> Linux, MacOS and Windows without needing users to deal with dependency
> issues or installation quirks on different systems.[^1] A side effect
> is that we can easily develop AmCAT for all operating systems at once
> and you can be sure that we do not fall behind on developing AmCAT for
> your operating system of choice.

Docker is a software that allows easy creation and portability of
software in something called containers. AmCAT runs in such containers.
You do NOT need a Docker account.

- **Windows:** download the installer (`Docker Desktop Installer.exe`)
  from the [Docker Desktop for Windows
  page](https://docs.docker.com/desktop/setup/install/windows-install/)
  and double-click it. Use the installer, not a terminal command. Keep
  the option to use WSL 2 switched on, and restart your computer if the
  installer asks for it.
- **MacOS:** download Docker Desktop for your chip (Apple silicon or
  Intel) from the [Docker Desktop for Mac
  page](https://docs.docker.com/desktop/setup/install/mac-install/) and
  drag it to Applications.
- **Linux:** install the [Docker
  Engine](https://docs.docker.com/engine/install/) with the Compose
  plugin following the instructions for your distribution, or Docker
  Desktop for Linux.

For a visual guide, you can check the video Johannes Gruber (2024) made:
<https://www.youtube.com/watch?v=iMyCdd5nP5U>.

Docker Desktop looks like this:

<img src="../media/amcat-2.1.2_1.png" width="600" alt="Docker_Desktop" />

> [!IMPORTANT]
>
> ### Check that Docker itself works before you continue
>
> Start Docker Desktop and wait until it says that the Docker Engine is
> running. Then open a terminal (on Windows: *Windows PowerShell*) and
> type:
>
> ``` bash
> docker compose version
> docker run hello-world
> ```
>
> The first command should print a version number (v2 or higher). The
> second should print “Hello from Docker!”. If either of them fails, or
> containers stay at “Created” or “Creating” forever, the problem is in
> Docker, not in AmCAT. On Windows, the usual fixes are: restart Docker
> Desktop, check that virtualization is switched on in your computer’s
> BIOS, run `wsl --update` in PowerShell, or reinstall Docker Desktop
> with the `.exe` installer.

##### Download the two AmCAT files

AmCAT needs two files, which must sit together in one folder:

- `docker-compose.yml` says which containers to start;
- `.env` holds your settings. **Without this file nothing starts**,
  because it tells Docker to run the full AmCAT stack
  (`COMPOSE_PROFILES=deploy`).

1.  Make a new folder, for example `amcat4` in your Documents folder.
2.  Open the [AmCAT 4.2.11 release
    page](https://github.com/ccs-amsterdam/amcat4/releases/tag/v4.2.11).
3.  Under **Assets**, click `docker-compose.yml` and
    `default.env.example` to download them. Move both into your new
    folder.
4.  Rename `default.env.example` to `.env` (a dot, then `env`, nothing
    after it).

On Windows, Explorer hides file extensions by default, so a file can
quietly end up as `.env.txt` or `docker-compose.yml.txt`. To see the
real names, press *View / Show / File name extensions* in Explorer:

<img src="../media/amcat-2.1.2_7.png" width="600"
alt="Show file name extensions" />

Now you can see the full names, and delete any extra `.txt`:

<img src="../media/amcat-2.1.2_8.png" width="600"
alt="File with an extra .txt" />

<img src="../media/amcat-2.1.2_9.png" width="600"
alt="Delete the extra .txt" />

> [!WARNING]
>
> ### Screenshots need a retake
>
> These Explorer screenshots show the old `docker-compose.yml` from the
> `amcat4docker` repository. The steps are the same, but the pictures
> should be retaken with the two files from the 4.2.11 release.

On Linux or MacOS you can do the same in a terminal:

``` bash
mkdir amcat4 && cd amcat4
curl -L -o docker-compose.yml https://github.com/ccs-amsterdam/amcat4/releases/download/v4.2.11/docker-compose.yml
curl -L -o .env https://github.com/ccs-amsterdam/amcat4/releases/download/v4.2.11/default.env.example
```

##### Start AmCAT

Open a terminal. On Windows, open *Windows PowerShell*:

<img src="../media/amcat-2.1.2_10.png" width="600"
alt="Windows Power Shell" />

Go to the folder with the two files with `cd` followed by the folder’s
path, for example:

``` bash
cd ~/Documents/amcat4
```

Then start AmCAT:

``` bash
docker compose up -d
```

Type the command exactly like this: `docker compose`, with a space, not
`docker-compose`, and nothing in front of it. The first time, Docker
downloads the images, so this can take a few minutes.

> [!TIP]
>
> ### “no service selected”
>
> If Docker answers `no service selected` or starts nothing, it did not
> find your `.env` file. Check that the file is called exactly `.env`
> and sits next to `docker-compose.yml`, or start AmCAT with
> `docker compose --profile deploy up -d`.

Check that the containers are running:

``` bash
docker compose ps
```

You should see three running containers: `katty` (the web server with
the web interface), `amcat4` (the AmCAT API) and one for Elasticsearch,
named after your folder (for example `amcat4-elasticsearch-1`). A fourth
container, for `elasticsearch-init`, runs once at the start and then
stops; that is normal. It can take up to a minute before Elasticsearch
is ready.

In Docker Desktop you will see the same containers, grouped under the
name of your folder.

> [!WARNING]
>
> ### Screenshots need a retake
>
> The old screenshots of this step (`docker-compose up` in PowerShell,
> and Docker Desktop with `elastic7`, `amcat4` and `amcat4client`) show
> AmCAT 4.0 and were removed. New screenshots of `cd`,
> `docker compose up -d` and Docker Desktop with the 4.2.11 containers
> should be added here.

> [!NOTE]
>
> ### Customization
>
> You change AmCAT’s settings in the `.env` file, not in
> `docker-compose.yml`. After editing `.env`, run `docker compose up -d`
> again to apply the changes. The most important settings are:
>
> | Setting in `.env` | Default | What it does |
> |----|----|----|
> | `AMCAT4_VERSION` | `latest` | Which AmCAT version to run. Set `AMCAT4_VERSION=4.2.11` to stay on this version. |
> | `AMCAT4_URL` | `http://localhost` | The address of your AmCAT. On a server use its `https://` address, without a trailing slash. |
> | `amcat4_auth` | `no_auth` | Who may use AmCAT. See [Authentication options](#authentication-options). |
> | `amcat4_admin_email` | none | An email address that is always admin, useful for setup and recovery. |
> | `ELASTIC_MEMORY` | `1g` | How much memory Elasticsearch may use, for example `4g`. Use at most half your computer’s memory and at most `32g`. |
> | `ELASTIC_DATA_STORAGE` | Docker volume `elasticsearch_data` | Store the data in a folder of your choice instead (on Linux, the folder must be owned by user id 1000). |
> | `ELASTIC_SNAPSHOT_PATH` | Docker volume `snapshot_data` | Where Elasticsearch snapshots (backups) go. |
>
> Your data is kept in a Docker volume, so it survives stopping,
> removing and updating the containers. It is only deleted if you remove
> the volume yourself, for example with `docker compose down -v`.
>
> AmCAT uses ports 80 and 443 on your computer. If another program
> already uses port 80, change the line `- "80:80"` in
> `docker-compose.yml` to, for example, `- "8080:80"`, set
> `AMCAT4_URL=http://localhost:8080` in `.env`, and open
> <http://localhost:8080>.
>
> On Linux servers, Elasticsearch needs `vm.max_map_count` to be at
> least 262144. Check it with `sysctl vm.max_map_count`; if it is lower,
> run `sudo sysctl -w vm.max_map_count=262144` and add the line
> `vm.max_map_count=262144` to `/etc/sysctl.conf`.

##### Update, stop and back up

- **Stop AmCAT:** `docker compose stop` in the AmCAT folder, or stop it
  in Docker Desktop.
- **Start it again:** `docker compose up -d`.
- **Update:** `docker compose pull`, then `docker compose up -d`. Your
  data stays.
- **Back up:** as an administrator, use the *Snapshots* page in the web
  interface. Snapshots are stored in `ELASTIC_SNAPSHOT_PATH`.

> [!NOTE]
>
> ### Starting AmCAT from R
>
> The `amcat4r` function `run_amcat_docker()` still downloads an old
> AmCAT 4.0 setup. Do not use it for AmCAT 4.2; use the steps above
> instead.

### Access AmCAT

AmCAT can be accessed via its web interface and via its Application
Programming Interface (API).

> [!IMPORTANT]
>
> For AmCAT to work on Windows and Mac, Docker Desktop has to be
> running.

#### Accessing the web interface

Open your favorite browser (e.g. Chrome, Firefox, or Edge) and go to
<http://localhost>.

With the default setting `amcat4_auth=no_auth` you do not need to log
in: everyone who can reach your AmCAT can use it, which is fine on your
own computer. Click *Projects* to see your projects, and *Create
project* to make a new one.

> [!WARNING]
>
> ### Screenshots need a retake
>
> The old screenshots of this step (the start page with “Indices”, “Log
> in” and “Continue as Guest”, the MiddleCat login and the Authorize
> window) show the AmCAT 4.0 interface and were removed. New screenshots
> of the 4.2.11 start page and the Projects page should be added here.

##### Test data

To try AmCAT with example data, create the *State of the Union* test
project with the State of the Union speeches of US presidents:

``` bash
docker exec amcat4 amcat4 create-test-index
```

This downloads the speeches and creates a project called
`state_of_the_union`, which we use in the [next
chapter](#document-storage).

##### Authentication options

If you want to give others access to your AmCAT, set up authentication
first. In Docker, you do this in the `.env` file, for example:

``` bash
amcat4_auth=allow_authenticated_guests
amcat4_admin_email=you@example.com
```

Then run `docker compose up -d` again. The options for `amcat4_auth`
are:

- `no_auth`: everyone who can reach the server can do anything;
- `allow_guests`: everyone can use the server, depending on the guest
  role that each project sets;
- `allow_authenticated_guests`: everyone can use the server if they sign
  in, depending on the guest role that each project sets.

Users sign in through [MiddleCat](https://middlecat.net) with their
email address.

You can also make someone an administrator from the command line:

``` bash
docker exec amcat4 amcat4 add-admin admin@example.com
```

> [!NOTE]
>
> The interactive menu `docker exec -it amcat4 amcat4 config` from older
> guides writes its settings inside the container, where they are lost
> at the next update. With Docker, use the `.env` file instead.

### Setup on your own server

If you decide not to go with Docker, you can also run AmCAT directly on
your system. We do not recommend this, and we run our own servers with
the Docker images.

The [AmCAT repository](https://github.com/ccs-amsterdam/amcat4) holds
both the API (`backend/`, Python with FastAPI) and the web interface
(`frontend/`, React with Vite). You need Python 3.11 or newer, Node.js
20 or newer, `pnpm`, `uv`, and Elasticsearch 8. For a development setup,
follow the “Development” section of the [AmCAT
README](https://github.com/ccs-amsterdam/amcat4#development):

``` bash
git clone https://github.com/ccs-amsterdam/amcat4
cd amcat4
git checkout v4.2.11
pnpm install
pnpm dev:install
pnpm dev:config   # creates the .env file
pnpm start:db     # starts Elasticsearch (and optional S3 storage) in Docker
pnpm dev          # starts the API and the web interface
```

For a production server without Docker, serve the built web interface
(`frontend/`) with a web server such as Caddy or nginx, and pass the
`/api` path to the AmCAT API on port 5000. The
[Caddyfile](https://github.com/ccs-amsterdam/amcat4/blob/v4.2.11/frontend/Caddyfile)
in the repository shows the routes. The API already serves everything
under `/api`, so do not add a `--root-path` or rewrite the path.

#### API Client

Most screens of the web interface have a *Show code* button that writes
the matching R or Python code for you.

<div class="panel-tabset">

#### R

The `R` client is called `amcat4r`. Install it from R-universe:

``` r
install.packages("amcat4r", repos = c("https://ccs-amsterdam.r-universe.dev", "https://cloud.r-project.org"))
```

Then log in to your AmCAT. The API address is the AmCAT address followed
by `/api`:

``` r
library(amcat4r)
amcat_login("http://localhost/api")
```

On a server that requires login, create an API key under *API Keys* in
your account menu in the web interface, and use it:

``` r
amcat_login("https://amcat4.labs.vu.nl/api", api_key = "your_api_key")
```

If this does not throw an error, you have set everything up correctly.

#### Python

Install `amcat4py` from the command line through `pip`:

``` bash
pip install amcat4py
```

Then you can open Python and log in:

``` python
from amcat4py import AmcatClient

amcat = AmcatClient("http://localhost/api")
```

On a server that requires login, use an API key from *API Keys* in your
account menu:

``` python
amcat = AmcatClient("https://amcat4.labs.vu.nl/api", api_key="your_api_key")
```

If this does not throw an error, you have set everything up correctly.

</div>

# Document Storage

This chapter covers how you can upload, change, query, and delete
documents and indexes in AmCAT. Some basic tasks are implemented in the
[Web user interface](#manage-documents-with-the-graphic-user-interface),
for the rest you need to use [one of the
clients](#manage-documents-with-the-api) in `R` or `Python` or another
means to call the API (e.g., through
[cURL](https://en.wikipedia.org/wiki/CURL) as shown below). You can also
use the API calls to build your own client.

More information on the API can be found on every AmCAT instance at
`/api/docs` (e.g., <http://localhost/api/docs>).

Let us know about it and we will promote your new API wrapper package
here.

### Manage Documents with the Graphic User Interface

#### Upload

From the Graphic User Interface (GUI), you can create a project and
upload a csv file into it.

> [!WARNING]
>
> ### Screenshots need a retake
>
> The screenshots in this section show the AmCAT 4.0 interface, which
> spoke of “indices”. In AmCAT 4.2.11 you click *Projects* and *Create
> project*, and then upload the csv file on the *Data* page of the
> project (tab *Upload*). The steps below (prepare a csv, choose field
> types, choose the identifier column, upload) still apply, but the
> screenshots and some button names should be retaken.

Navigate to your favorite spreadsheet (e.g. Excel) and create something
that resembles the following:

![](../media/amcat-3.1-1.png)

Save it as csv utf-8:

![](../media/amcat-3.1-2.png)

Upload it to AmCAT:

![](../media/amcat-3.1-3.png)

Fill out each option and press “Create”:

![](../media/amcat-3.1-4.png)

That will display a window with the following information:

![](../media/amcat-3.1-5.png)

Now, you can just drag and drop the csv file into the window:

![](../media/amcat-3.1-6.png)

This will display a window with the following information:

![](../media/amcat-3.1-7.png)

From there, you can either choose the type of field by clicking “Select
field” or let AmCAT do it for you by clicking “automate”. If in doubt,
then choose “automate”. Clicking “automate” on all gives the following
result:

![](../media/amcat-3.1-8.png)

You have to explicitly choose the column(s) that will be used to create
the unique identifier. In this example, I explicitly created a column
named “id”. So, that is the one I chose as identifier:

![](../media/amcat-3.1-9.png)

Now, you can press “Upload 15 documents”, which is the number of rows in
the csv file.

![](../media/amcat-3.1-10.png)

Now you can go to *Projects* and find your new project:

![](../media/amcat-3.1-11.png)

#### Visualize

One of AmCAT features is that it allows you to perform some basic
visualizations. To do so in the main window, you first need to enable
them.

> [!WARNING]
>
> ### Screenshots need a retake
>
> These screenshots show the AmCAT 4.0 interface. In AmCAT 4.2.11 the
> display options are on the *Fields* page of the project, and the
> results on its *Dashboard* page.

For this, you just need to click on “Enable visualizations in field
settings”.

![](../media/amcat-3.2-1.png)

That will open the following window:

![](../media/amcat-3.2-2.png)

From there, you just need to click on the fields
![](../media/amcat-3.2-3.png), under the column “Display”, and choose the
options “show as heading” and/or “visualize in list”.

![](../media/amcat-3.2-4.png)

You can go back to the main window by clicking on “Dashboard”
![](../media/amcat-3.2-5.png). There you can see the visualizations you
have enabled:

![](../media/amcat-3.2-6.png)

### Manage Documents with the API

For this overview, we log into a local AmCAT (i.e.,
`http://localhost/api`). Replace this with the address of the AmCAT
instance you are working with, followed by `/api` (e.g.,
`https://amcat4.labs.vu.nl/api`). On a server that requires login,
create an API key under *API Keys* in your account menu in the web
interface and pass it to the login function (`api_key = "..."` in R,
`api_key="..."` in Python).

We first need to log in:

<div class="panel-tabset">

#### R

``` r
library(amcat4r)
amcat_login("http://localhost/api")
```

#### Python

``` python
from amcat4py import AmcatClient
amcat = AmcatClient("http://localhost/api")
if amcat.login_required():
    amcat.login()
```

#### cURL

On instances that do not require authentication (such as a local AmCAT
with `no_auth`) you need no key. On other instances, create an API key
under *API Keys* in your account menu in the web interface, and send it
with every request in the `X-API-Key` header, for example:

``` bash
AMCAT_API_KEY="YOUR_API_KEY"
curl -s http://localhost/api/index/ \
  -H "X-API-Key: ${AMCAT_API_KEY}"
```

</div>

We can first list all available indexes, as a document collection is
called in Elasticsearch and thus in AmCAT:

<div class="panel-tabset">

#### R

``` r
list_indexes()
```

#### Python

``` python
amcat.list_indices()
```

#### cURL

``` bash
curl -s http://localhost/api/index/
```

</div>

You can see that the test project we added in the [Test
data](#test-data) section is here and that it is called
“state_of_the_union”.
<!-- The `role` information here refers to the guest role, which means what access to the index a user has if they are granted no specific rights. -->
<!-- For this special case of an index, a guest user can do everything to this index, including deleting in. -->
To see everyone who has been granted access to an index we can use:

<div class="panel-tabset">

#### R

``` r
list_index_users(index = "state_of_the_union")
```

#### Python

``` python
amcat.list_index_users(index="state_of_the_union")
```

#### cURL

``` bash
curl -s http://localhost/api/index/state_of_the_union/users
```

</div>

We will learn more about these roles in the chapter on [access
management](#access-management). To see what an index looks like, we can
query it leaving all fields blank to request all data at once:

<div class="panel-tabset">

#### R

``` r
sotu <- query_documents(index = "state_of_the_union", queries = NULL, fields = NULL)
str(sotu)
```

#### Python

``` python
sotu = list(amcat.query("state_of_the_union", fields=None))
print(len(sotu))
for k, v in sotu[1].items():
  print(k + "(" + str(type(v)) + "): " + str(v)[0:100] + "...")
```

#### cURL

To not clog the output, we save it into file and display only the
beginning:

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' -d '{}' > sotu.json
## show the first few characters only
head -c 150 sotu.json
```

</div>

Knowing now what a document should look like in this index, we can
upload a new document to get familiar with the process:

<div class="panel-tabset">

#### R

``` r
new_doc <- data.frame(
  title = "test",
  text = "test",
  date = as.Date("2022-01-01"),
  president = "test",
  year = "2022",
  party = "test"
)
upload_documents(index = "state_of_the_union", new_doc)
```

#### Python

``` python
from datetime import datetime
new_doc = {
  "title": "test",
  "text": "test",
  "date": datetime.strptime("2022-01-01", '%Y-%m-%d'),
  "president": "test",
  "year": "2022",
  "party": "test"
}
amcat.upload_documents("state_of_the_union", [new_doc])
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/documents \
  -H "Content-Type: application/json" \
  -d '{
         "documents":[
            {
               "title":"test",
               "text":"test",
               "date":"2022-01-01",
               "president":"test",
               "year":"2022",
               "party":"test"
            }
         ]
      }'
```

</div>

Let’s see if the the new document is in the index:

<div class="panel-tabset">

#### R

``` r
query_documents(index = "state_of_the_union", fields = NULL, filters = list(title = "test"))
```

#### Python

``` python
import pprint
pp = pprint.PrettyPrinter(depth=4)
res=list(amcat.query("state_of_the_union", fields=None, filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

We will learn more about queries later on in the chapter on searching.

Instead of adding whole documents, you can also change fields in an
index. Fields are similar to columns in a table in Excel. However, you
need to define the type of a field upon its creation and make sure that
you later only add data which adheres to the specifications of the type
(otherwise you will get an error). To learn more about the fields in the
test index, you can use:

<div class="panel-tabset">

#### R

``` r
get_fields(index = "state_of_the_union")
```

#### Python

``` python
amcat.get_fields("state_of_the_union")
```

#### cURL

``` bash
curl -s http://localhost/api/index/state_of_the_union/fields
```

</div>

You can see that there are four different types in this index: date,
keyword, text and integer. Keyword and text are essentially the same
type in `R`, namely character strings. AmCAT 4.2.11 knows these field
types: text, keyword, date, number, integer, boolean, url, tag, image,
video, audio, object, vector and geo_point. The date needs to be a
`POSIXct` class, which you can create with `as.Date`. Year should be an
integer, i.e., a whole number.

You can add new fields to this, for example, if you want to add a
keyword to the documents:

<div class="panel-tabset">

#### R

``` r
set_fields(index = "state_of_the_union", list(keyword = "keyword"))
```

#### Python

``` python
amcat.set_fields("state_of_the_union", {"keyword":"keyword"})
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/fields \
  -H 'Content-Type: application/json' \
  -d '{"keyword":"keyword"}'
```

</div>

When you now query a document, however, you will not see this new field:

<div class="panel-tabset">

#### R

``` r
query_documents(index = "state_of_the_union", fields = NULL, filters = list(title = "test"))
```

#### Python

``` python
res = list(amcat.query("state_of_the_union", fields=None, filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

This is because it is empty for this document, just as it is for all
other documents in this index. We can add something to the new field and
see if it shows up:

<div class="panel-tabset">

#### R

``` r
update_tags(index = "state_of_the_union", 
            action = "add", 
            field = "keyword", 
            tag = "test", 
            filters = list(title = "test"))
```

``` r
query_documents(index = "state_of_the_union", 
                fields = c("title", "keyword"),
                filters = list(title = "test"))
```

#### Python

``` python
test_doc = list(amcat.query("state_of_the_union", fields=["id"], filters={"title": "test"}))[0]
amcat.update_document("state_of_the_union", doc_id=test_doc["_id"], body={"keyword": "test"})
```

``` python
res=list(amcat.query("state_of_the_union", fields=["title", "keyword"], filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
test_doc=$(curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results[]._id")
curl -s -X PUT http://localhost/api/index/state_of_the_union/documents/${test_doc} \
  -H 'Content-Type: application/json' \
  -d '{"keyword": "test"}'
```

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

Now that we have a better idea of what an index is and how it looks
like, we can create a new one\>

<div class="panel-tabset">

#### R

``` r
create_index(index = "new_index", guest_role = "admin")
list_indexes()
get_fields(index = "new_index")
```

#### Python

``` python
amcat.create_index(index="new_index", guest_role="admin")
```

``` python
amcat.list_indices()
amcat.get_fields("new_index")
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/ \
  -H 'Content-Type: application/json' \
  -d '{
        "name": "new_index",
        "guest_role": "ADMIN"
      }'
```

``` bash
curl -s http://localhost/api/index/
curl -s http://localhost/api/index/new_index/fields
```

</div>

As you can see, the newly created index already contains fields. You
could now manually define new fields to fit your data. Or you can simply
start uploading data:

<div class="panel-tabset">

#### R

``` r
new_doc <- data.frame(
  title = "test",
  text = "test",
  date = as.Date("2022-01-01"),
  president = "test",
  year = "2022",
  party = "test",
  url = "test"
)
upload_documents(index = "new_index", new_doc)
```

``` r
get_fields(index = "new_index")
```

#### Python

``` python
new_doc = {
  "title": "test",
  "text": "test",
  "date": datetime.strptime("2022-01-01", '%Y-%m-%d'),
  "president": "test",
  "year": "2022",
  "party": "test",
  "url": "test"
}
amcat.upload_documents("new_index", [new_doc])
```

``` python
amcat.get_fields("new_index")
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/new_index/documents \
  -H "Content-Type: application/json" \
  -d '{
         "documents":[
            {
               "title":"test",
               "text":"test",
               "date":"2022-01-01",
               "president":"test",
               "year":"2022",
               "party":"test",
               "url":"test"
            }
         ]
      }'
```

``` bash
curl -s http://localhost/api/index/new_index/fields
```

</div>

`amcat4` guesses the types of fields based on the data. You can see here
that this might not be the best option if you care about data types:
party and president have been created as text, when they should be
keywords; year is now a long type instead of double or integer.
<!-- TODO: Why should people care about types? -->

Finally, we can also delete an index:

<div class="panel-tabset">

#### R

``` r
delete_index(index = "new_index")
```

#### Python

``` python
amcat.delete_index("new_index")
```

#### cURL

``` bash
curl -s -X DELETE http://localhost/api/index/new_index
```

</div>

#### A Note on the ID Field and Duplicated Documents

AmCAT indexes can have all kinds of fields, yet one special field must
be present in every document of every index: a unique ID. This ID is
usually not that noteworthy, since the user does not really need to take
care of it. This changes, however, with the special case of duplicated
documents, that is, a document with the exact same information in the
same fields. AmCAT does not normally check if your documents are
duplicated when you upload them. However, when no ID is present in an
uploaded document, as in the example we uploaded above, AmCAT will
construct a unique ID from the available data of a document. Let us have
another look at that document we titled “test”:

<div class="panel-tabset">

#### R

``` r
query_documents(index = "state_of_the_union", fields = NULL, filters = list(title = "test"))
```

#### Python

``` python
res=list(amcat.query("state_of_the_union", fields=None, filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

Note that AmCAT has automatically added an `_id` field (in `R` it is
`.id` due to naming conventions) to the document. If we would upload the
same document again, the algorithm that constructs the `_id` field would
come up with the same value and the document would be replaced by the
newly uploaded document. If we wanted to keep a duplicate for some
reason, we could accomplish that by either changing at least one value
in a field or by assigning an ID column manually:

<div class="panel-tabset">

#### R

``` r
new_doc <- data.frame(
  .id = "1",
  title = "test",
  text = "test",
  date = as.Date("2022-01-01"),
  president = "test",
  year = "2022",
  party = "test",
  url = "test"
)
upload_documents(index = "state_of_the_union", new_doc)
```

``` r
query_documents(index = "state_of_the_union", fields = NULL, filters = list(title = "test"))
```

#### Python

``` python
from datetime import datetime
new_doc = {
  "_id": "1",
  "title": "test",
  "text": "test",
  "date": datetime.strptime("2022-01-01", '%Y-%m-%d'),
  "president": "test",
  "year": "2022",
  "party": "test",
  "url": "test"
}
amcat.upload_documents("state_of_the_union", [new_doc])
```

``` python
res=list(amcat.query("state_of_the_union", fields=None, filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/documents \
  -H "Content-Type: application/json" \
  -d '{
        "documents":[
          {
            "_id": "1",
            "title":"test",
            "text":"test",
            "date":"2022-01-01",
            "president":"test",
            "year":"2022",
            "party":"test",
            "url":"test"
          }
        ]
      }'
```

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

As you can see, we now have the example document in the index twice –
although with different IDs. To simulate what would have happened
without an ID, or rather if the ID had been constructed automatically,
we can upload different data, but with the same ID to see what changes:

<div class="panel-tabset">

#### R

``` r
new_doc <- data.frame(
  .id = "1",
  title = "test",
  text = "A second test",
  date = as.Date("2022-01-02"),
  president = "test",
  year = "2022"
)
upload_documents(index = "state_of_the_union", new_doc)
```

``` r
query_documents(index = "state_of_the_union", fields = NULL, filters = list(title = "test"))
```

#### Python

``` python
from datetime import datetime
new_doc = {
  "_id": "1",
  "title": "test",
  "text": "A second test",
  "date": datetime.strptime("2022-01-02", '%Y-%m-%d'),
  "president": "test",
  "year": "2022"
}
amcat.upload_documents("state_of_the_union", [new_doc])
```

``` python
res=list(amcat.query("state_of_the_union", fields=None, filters={"title": "test"}))
pp.pprint(res)
```

#### cURL

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/documents \
  -H "Content-Type: application/json" \
  -d '{
        "documents":[
          {
            "_id": "1",
            "title":"test",
            "text":"A second test",
            "date":"2022-01-02",
            "president":"test",
            "year":"2022"
          }
        ]
      }'
```

``` bash
curl -s -X POST http://localhost/api/index/state_of_the_union/query \
  -H 'Content-Type: application/json' \
  -d '{"filters":{"title":["test"]}}' | jq -r ".results"
```

</div>

The document with the ID 1 has been replaced with the new data. This is
the normal behaviour of AmCAT: when we tell it to add data to an already
present document, identified by the ID, it will be replaced. If a field
was present in the old document, but not in the data it is replaced
with, this field will be empty afterwards.

# Access Management and Document Sharing

In this chapter, we describe the different roles you can get a give to
access your projects, and how to use them to safely share your data.
Roles are important because they determine how much users can view and
modify in your data.

### Access Management

In AmCAT 4.2.11, a user can have one of five roles on a project (or no
role at all):

- Admin: can manage users, edit project settings and change everything.
- Writer: can upload and edit documents.
- Reader: can view all document data.
- Metareader: can search documents, but only view document metadata.
  Project admins control which fields count as metadata, and can allow
  snippets (a limited number of characters) of other fields.
- Observer: can find the project and see project metadata, but cannot
  search documents.

Each project also has a guest role: the role that every user without an
explicit role gets (for example none, observer or metareader).

You can add users with their respective roles using the [Graphic User
Interface (GUI)](#access-managament-via-the-graphic-user-interface) or
via the [Application Programming Interface
(API)](#access-managament-via-the-application-programming-interface).

#### Access Managament via the Graphic User Interface

To modify the access to a project, the project has to already exist. For
this example, I will refer to the project “Example Index” that we
created in chapter 3 [Document Storage](#document-storage).
Nevertheless, all the steps apply to any other project.

> [!WARNING]
>
> ### Screenshots need a retake
>
> The screenshots in this section show the AmCAT 4.0 interface. In AmCAT
> 4.2.11 you open the project from *Projects*, and manage access on its
> *Users* page (people and their roles) and *Settings* page (the guest
> role). Each role is explained by the help icon on the Users page.

Go ahead and open the project by clicking on it:

![](../media/amcat-4.1-1.png)

From there navigate to the project settings ![](../media/amcat-4.1-2.png).
There you will find two pages: Settings and Users.

![](../media/amcat-4.1-3.png)

On the Settings page you choose the guest role, the role of everyone who
has no explicit role in this project.

To change these roles, you can navigate to “Users”. This will open the
following window:

![](../media/amcat-4.1-4.png) From there, you can add a user by clicking
“Add user” ![](../media/amcat-4.1-5.png), which will pop up the following
window:

![](../media/amcat-4.1-6.png)

Now, you can add all the users’ emails, including your, with their
respective roles. Click “Create” when you are done.

#### Access Managament via the Application Programming Interface

In `R`, list the users of the server:

``` r
list_users()
```

Give someone a role on the server (there are no passwords; users sign in
with their email address):

``` r
create_user(email = "user@example.com", role = "writer")
modify_user(email = "user@example.com", role = "reader")
```

Give someone a role on one project, change it, or take it away:

``` r
add_index_user(index = "state_of_the_union", email = "user@example.com", role = "metareader")
modify_index_user(index = "state_of_the_union", email = "user@example.com", role = "reader")
delete_index_user(index = "state_of_the_union", email = "user@example.com")
list_index_users(index = "state_of_the_union")
```

The Python client has the same functions (`add_index_user`,
`modify_index_user`, `delete_index_user`, `list_index_users`).

### Document Sharing

# Public Document Presentation

Sharing documents with your collaborators and research assistants is not
the only scenario in which you want to make documents available to
others. Sometimes, you want to share a document collection with a wider
public. Whether you want to make the full-text documents available or
just let users discover frequencies of terms and word combinations in
your text, a dashboard built on top of amcat can be the solution. This
chapter introduces you to how you can build a dashboard on top of amcat.

> [!IMPORTANT]
>
> ### Coming soon…

# Fast searches in amcat databses

<!-- http://wiki.amcat.nl/3.4:Creating_search_strings -->

Now that we have covered basic filtering in AmCAT, we can turn to the
next task: identifying all terms that represent a broader concept. Some
concepts, such as Ukraine or President Obama, are relatively easy to
define using a simple keyword search. Other concepts such as emotions
like fear or anger, or general sentiments like positive and negative are
difficult to capture with keywords alone.

Other concepts are more manageable. For example, when searching for
references to terrorism, it is usually sufficient to include variations
such as terror, terrorist, and terrorists. More complex concepts, such
as crime, require a wider set of terms because they appear in many
different forms and contexts.

AmCAT provides several tools to support the construction of effective
search strings. These options are summarized in the table below. Note
that all search terms must be written in lowercase, while Boolean
operators (AND, OR) must be written in uppercase.

| Notation in query screen | Description |
|:---|:---|
| obama terrorism; obama OR terrorism | Searches articles that contain obama or terrorism. (A space automatically functions as OR.) |
| obama AND terrorism | Articles containing obama and terrorism |
| obama NOT terrorism | Articles containing obama, but not terrorism |
| “obama fights terrorism” | Searches the exact phrase “obama fights terrorism” |
| “obama israel”~10 | Finds Obama and Israel within 10 words of each other. 10 is a random number, you can choose any other numbers which are higher than 2. |
| (obama OR Israel) AND (iran OR terroris\*) | This search finds articles that contain either Obama or Israel, and at the same time either Iran or any word starting with “terroris” (e.g., terrorism, terrorist). |
| (“obama iran”~10 OR “obama terrorism”~10 OR “biden iran”~10 OR “biden terrorism”~10) | This search looks for anything where Obama or Biden appears close to Iran or terrorism (maximum 10 words apart). |
| \* or ? (wildcards) | A ? in a search term indicates that the place of ? can be changed in a another character. For example: terroris?, can be terrorism, or terrorist. The place of a \* can be changed in a character either in a couple of characters. For example: Economi\*, can be changed in economic, economical, economic state, but also in longer words too. Note: you can’t put a wildcard at the beginning of a word. |

# amcat for document annotation

> [!IMPORTANT]
>
> ### Coming soon…

# Preprocessing and machine learning

> [!IMPORTANT]
>
> ### Coming soon…

### Why nlpipe?

<!-- - run on server hardware -->

<!-- - non consumptive research: can offer people that their data is preprocessed in amcat without them having access to the fulltext column -->

# About amcat

AmCAT has been in development in various guises since about 2001 as a
text research / content analysis platform at the VU. From the start, the
core has been a **database** of news articles, an **API** allows other
programs and power users to connect to it directly from e.g. Python or R
and an intuitive **query interface** for performing quantitative
analysis. The screenshots below give some indication of the database and
query interface of AmCAT 3.5. 

![](../media/amcat3.5.png)

In the last 20 years, the availability of user friendly tools for text
analysis has greatly increased. Many proprietary platforms like
LexisNexis or Coosto allow basic text analysis directly on the
dashboard, while R and Python based toolkits like *quanteda*
\[@quanteda2018\] and *scikit-learn* \[@scikitlearn2011\] have put very
powerful analysis possibilities within the reach of a technically
inclined social scientist. However, even with those advances we believe
that a tool such as AmCAT can still play an important role for text
analysis in the social sciences:

- An intuitive user interface gives a visual overview of the stored
  texts and **allows non-technical users to interact with the system**,
  without restricting its use to a single proprietary platform. This
  also makes it a **valuable resource in teaching** quantitative content
  analysis.
- A shared storage format, and API makes it easier to **share and
  reuse** tools and analysis scripts. It also aids **reproducible
  science** by allowing analyses and data to be shared and validated
  based on immutable data sets.
- Finally, as communication science data is often proprietary,
  fine-grained access control allows results to be shared and validated
  without giving access to the underlying data using **non-consumptive
  research**.

This is, why AmCAT was redesigned within work package 7 of the [OPTED
(Observatory for Political Texts in European Democracies: A European
research
infrastructure)](https://opted.eu/team/wp7-pre-processing-storage-and-data-sharing/)
project. The goal of the redesign is to create an infrastructure that is
simple and flexible enough to be adapted for various projects at OPTED
partner universities, other research insitutions and by basically
everyone interested in text analysis.

[^1]:  Technically, it is a little more complicated, as Docker
    containers have many similarities to virtual machines. However, for
    most users that technical background is not really important. If you
    want to learn more, have a look
    [here](https://www.docker.com/resources/what-container/).
