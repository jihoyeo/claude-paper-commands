# New Paper Project Setup

Create a new academic paper project with LaTeX template, GitHub repo, and Overleaf-ready structure.

## Input

Parse the following arguments: $ARGUMENTS

The arguments should contain:
- **Paper title** (required)
- **Journal name** (required) — e.g., "Transportation Research Part C", "CEUS", "Nature Cities"
- **Authors** (optional, default: "Jiho Yeo")
- **Affiliation** (optional, default: "Gachon University, Dept. of Smart City Convergence")
- **Repo name** (optional, auto-generate from title if not given, prefix with "paper-")
- **Base path** (optional, default: "~/Library/CloudStorage/OneDrive-개인/research/2026/")

If the arguments are incomplete, ask the user for the missing required fields (title and journal).

## Steps

### 1. Create Project Directory

Create the project directory at `{base_path}/{repo_name}/`.

### 2. Generate LaTeX Template Files

Create the following files:

#### `main.tex`
Use the Elsevier `elsarticle` document class with Harvard (author-year) citation style. Structure:

```latex
% !TEX root = main.tex
% !TEX program = pdflatex
%% Elsevier article template — Harvard (author-year) citation style
%% {journal_name}

\documentclass[preprint,12pt,authoryear]{elsarticle}

\usepackage{amssymb}
\usepackage{amsmath}
\usepackage{booktabs}
\usepackage{multirow}
\usepackage{url}
\usepackage{hyperref}
\usepackage{graphicx}

\journal{{journal_name}}

\begin{document}

\begin{frontmatter}

\title{{paper_title}}

\author[inst1]{{author_name}\corref{cor1}}
\ead{{author_email}}
\cortext[cor1]{Corresponding author}

\affiliation[inst1]{organization={{affiliation}},
            city={Seongnam-si},
            state={Gyeonggi-do},
            country={Republic of Korea}}

\begin{abstract}
% TODO: Write abstract
\end{abstract}

\begin{graphicalabstract}
%\includegraphics{grabs}
\end{graphicalabstract}

\begin{highlights}
\item Highlight 1
\item Highlight 2
\item Highlight 3
\end{highlights}

\begin{keyword}
Keyword1 \sep Keyword2 \sep Keyword3
\end{keyword}

\end{frontmatter}

%% ============================================================
\section{Introduction}
\label{sec:introduction}

%% ============================================================
\section{Literature Review}
\label{sec:literature}

%% ============================================================
\section{Methodology}
\label{sec:methodology}

%% ============================================================
\section{Results}
\label{sec:results}

%% ============================================================
\section{Discussion}
\label{sec:discussion}

%% ============================================================
\section{Conclusion}
\label{sec:conclusion}

%% References
\bibliographystyle{elsarticle-harv}
\bibliography{cas-refs}

\end{document}
```

Adjust the template based on the journal. For non-Elsevier journals, use the appropriate document class.

#### `cas-refs.bib`
Create an empty bibliography file with a header comment:

```bibtex
%% Bibliography for: {paper_title}
%% Created: {date}
```

#### Copy Required Style Files
Copy `elsarticle.cls` and `elsarticle-harv.bst` from any existing paper project in the base path. If not found, notify the user to download them from Elsevier.

#### Create directories
- `figures/` — for paper figures
- `plan/` — for Korean planning documents

#### `.gitignore`
Create a LaTeX-specific `.gitignore`:

```
## LaTeX build artifacts
*.aux
*.bbl
*.blg
*.fdb_latexmk
*.fls
*.log
*.out
*.spl
*.synctex.gz
*.toc
*.lof
*.lot
*.nav
*.snm
*.vrb
*.pdf

## OS files
.DS_Store
Thumbs.db

## Editor files
*.swp
*.swo
*~
```

#### `CLAUDE.md`
Create a project-specific CLAUDE.md with:
- Project overview (title, journal, authors)
- Repository structure
- Build commands (`latexmk -pdf main.tex`)
- Citation style notes
- Current status checklist
- Language note (Paper in English, notes in Korean)

#### `README.md`
Create a minimal README with the paper title and build instructions.

### 3. Initialize Git & Create GitHub Repo

```bash
cd {project_dir}
git init
git add .
git commit -m "Initial paper template for: {paper_title}"
```

Then create a **private** GitHub repository and push:

```bash
gh repo create {repo_name} --private --source=. --push
```

### 4. Provide Overleaf Sync Instructions

After everything is set up, tell the user:

> **Overleaf 연동 방법:**
> 1. Overleaf에서 "New Project" → "Import from GitHub" 선택
> 2. GitHub repo `{repo_name}`를 선택하여 import
> 3. 이후 Overleaf 메뉴에서 GitHub sync (pull/push) 사용 가능
>
> **주의:** Overleaf 무료 플랜은 GitHub 연동이 안 됩니다. Premium 이상 필요합니다.

### 5. Summary

Print a summary of what was created:
- Project path
- GitHub repo URL
- Files created
- Next steps (write abstract, add references, connect Overleaf)
