<h1 align="center">
    icv – Academic CV LaTeX Class
</h1>

<p align="center">
    <a href="#features">🚀 Features</a> •
    <a href="#example-sections">📑 Example Sections</a> •
    <a href="#️-usage">🛠️ Usage</a> •
    <a href="#related-templates-tools">🔗 Related templates & tools</a> •
    <a href="#license">🔑 License</a>
</p>

**icv** is a lightweight LaTeX class for creating clean and structured academic CVs

The class focuses on readability, structured sections, and easy customization.

## 🚀 Features

- clean academic CV layout
- structured sections for research CVs
- timeline-style entries for experience and education
- support for academic activities (reviewing, editorial roles, grants)
- simple commands for consistent formatting
- clickable links (DOI, websites, ORCID)
- easy to extend and customize

## 📑 Example Sections

The template supports common academic CV sections such as:

- Profile
- Academic Positions
- Education
- Research Interests
- Publications
- Edited Books and Proceedings
- Grants
- Invited Talks
- Editorial Activities
- Journal and Conference Reviewing
- Professional Service
- Teaching
- Supervision
- Open Source Contributions
- Outreach and Science Communication

## 🛠️ Usage

Copy `icv.cls` next to your `.tex` file and compile with `pdflatex` (or `xelatex`/`lualatex`):

```bash
latexmk -pdf cv-en.tex
```

Required packages (all in TeX Live / MiKTeX): `babel`, `xcolor`, `geometry`, `enumitem`,
`needspace`, `hyperref`, `doi`, `fontawesome5`, `scalerel`, `tikz`, `accsupp`, `iftex`.

### Class options

| Option | Effect |
|---|---|
| `red` (default), `blue`, `green` | accent colour |
| `english` (default), `slovene` | document language (hyphenation, babel) |

### Commands

| Command | Description |
|---|---|
| `\title{Name}` , `\tagline{...}`, `\contactinfo{...}` | header data, printed by `\maketitle` |
| `\emaillink{addr}`, `\phonelink[uri]{shown}`, `\weblink{url}{text}`, `\githublink{url}{text}`, `\codeberglink{url}{text}`, `\linkedinlink{url}{text}`, `\orcidicon{id}`, `\locationtext{text}` | contact items, separated by `\contactsep` |
| `\cvsection{Title}` | section heading (also a PDF bookmark) |
| `\cventry{date}{title}{organisation}{place}{details}` | entry; empty fields are skipped, `{details}` is optional |
| `\cvitem{label}{text}`, `\cvaward{year}{name}`, `\cvmetric{label}{value}` | one-line items |
| `\doi{...}`, `\repo{url}{name}`, `\web{url}{text}` | links |

The width of the left column can be changed with `\setlength{\cvleftcolwidth}{3cm}`.

> **Note:** the last argument of `\cventry` is an optional brace group. A `{...}` group written
> directly after an entry is taken as its details — separate it with an empty line or `\relax`.

## 🔗 Related templates & tools

- [A cover letter template for a journal paper submission in LaTeX](https://github.com/firefly-cpp/cover-letter-latex)

- [A LaTeX template for a journal rebuttal letter (response to editors/reviewers)](https://github.com/firefly-cpp/latex-response-reviewers)

- [A tool that removes unused image files from a LaTeX project directory](https://github.com/firefly-cpp/latex-clean-fig)

## 🔑 License

This package is distributed under the European Union Public License (EUPL) v1.2.

## Disclaimer

This framework is provided as-is, and there are no guarantees that it fits your purposes or that it is bug-free. Use it at your own risk!
