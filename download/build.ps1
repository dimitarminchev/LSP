# Builds the e-books (EPUB, PDF, MOBI) for both languages into ./download.
# Requires Pandoc and Calibre:
#   winget install JohnMacFarlane.Pandoc
#   winget install calibre.calibre
# Usage: pwsh ./download/build.ps1 [-Languages bg,en]

param([string[]]$Languages = @('bg', 'en'))

$ErrorActionPreference = 'Stop'
$out = $PSScriptRoot
$root = Split-Path $out -Parent
$repoRaw = 'https://github.com/dimitarminchev/LSP/raw/master'

function Find-Tool([string]$name, [string[]]$candidates) {
    $cmd = Get-Command $name -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    foreach ($c in $candidates) { if (Test-Path $c) { return $c } }
    throw "$name not found. Install it first (see the top of build.ps1)."
}

$pandoc = Find-Tool 'pandoc' @("$env:LOCALAPPDATA\Pandoc\pandoc.exe", "$env:ProgramFiles\Pandoc\pandoc.exe")
$ebookConvert = Find-Tool 'ebook-convert' @("$env:ProgramFiles\Calibre2\ebook-convert.exe")

$meta = @{
    bg = @{
        Title       = 'Линукс системно програмиране'
        Author      = 'Димитър Минчев'
        Publisher   = 'Бургаски свободен университет'
        Description = 'Практическо ръководство за програмиране на езика C в операционната система Линукс: основи на Линукс, компилиране, библиотеки и дебъгване, файлове и файлови системи, процеси, междупроцесна комуникация и синхронизация, мрежови сокети, нишки и демони. Всяка глава съдържа примери с изходен код и упражнения.'
        Toc         = 'Съдържание'
    }
    en = @{
        Title       = 'Linux System Programming'
        Author      = 'Dimitar Minchev'
        Publisher   = 'Burgas Free University'
        Description = 'A practical guide to programming in C on Linux: Linux basics, compiling, libraries and debugging, files and file systems, processes, inter-process communication and synchronization, network sockets, threads and daemons. Each chapter includes source code examples and exercises.'
        Toc         = 'Contents'
    }
}
$isbn = @{ pdf = '978-619-7126-69-3'; mobi = '978-619-7126-70-9'; epub = '978-619-7126-71-6' }

$css = @'
body { font-family: serif; line-height: 1.4; }
h1, h2, h3 { font-family: sans-serif; }
h1 { page-break-before: always; }
pre, code { font-family: "Consolas", "DejaVu Sans Mono", monospace; font-size: 0.85em; }
pre { background: #f4f4f4; border: 1px solid #ddd; padding: 0.5em; white-space: pre-wrap; word-wrap: break-word; }
img { max-width: 100%; }
table { border-collapse: collapse; }
th, td { border: 1px solid #999; padding: 0.2em 0.5em; }
'@

# Rewrites links in one Markdown file so they work inside a single combined book:
# images get their folder prefix; links to other local files point to GitHub.
function Convert-Links([string]$text, [string]$lang, [string]$dir) {
    $prefix = if ($dir) { "$dir/" } else { '' }
    $text = [regex]::Replace($text, '!\[([^\]]*)\]\((?!https?:)([^)\s]+)\)', { param($m) "![$($m.Groups[1].Value)]($prefix$($m.Groups[2].Value))" })
    $text = [regex]::Replace($text, '(?<!!)\[([^\]]*)\]\((?!https?:|mailto:|#)([^)\s]+)\)', {
            param($m) "[$($m.Groups[1].Value)]($repoRaw/$lang/$prefix$($m.Groups[2].Value))" })
    return $text
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) "lsp-build-$PID"
New-Item -ItemType Directory -Force $tmp | Out-Null
$utf8 = New-Object Text.UTF8Encoding($false)

try {
    foreach ($lang in $Languages) {
        $m = $meta[$lang]
        $src = Join-Path $root $lang
        $cover = Join-Path $out "${lang}_cover.png"
        Write-Host "== $lang =="

        # Assemble one Markdown document in the order of SUMMARY.md.
        $parts = New-Object Collections.Generic.List[string]
        foreach ($line in Get-Content (Join-Path $src 'SUMMARY.md') -Encoding UTF8) {
            if ($line -notmatch '^(\s*)\*\s+\[(.+)\]\((.+)\)\s*$') { continue }
            $indent, $title, $path = $Matches[1], $Matches[2], $Matches[3]
            $dir = Split-Path $path -Parent
            if ($indent.Length -eq 0 -and $path -ne 'README.md' -and (Split-Path $path -Leaf) -eq 'README.md') {
                # Chapter page: only its title, the link list duplicates the table of contents.
                $parts.Add("# $title")
                continue
            }
            $text = Get-Content (Join-Path $src $path) -Raw -Encoding UTF8
            if ($indent.Length -eq 0) {
                # Top-level page (introduction, presentations): make its first heading level 1.
                $text = ([regex]'(?m)^#{1,6}[ \t]+.*$').Replace($text, "# $title", 1)
            }
            $parts.Add((Convert-Links $text $lang ($dir -replace '\\', '/')))
        }
        $md = Join-Path $tmp "$lang.md"
        [IO.File]::WriteAllText($md, ($parts -join "`n`n"), $utf8)

        $cssFile = Join-Path $tmp 'book.css'
        [IO.File]::WriteAllText($cssFile, $css, $utf8)

        $common = @(
            '--from', 'markdown-yaml_metadata_block-implicit_figures', '--toc', '--toc-depth=2', '--split-level=1',
            '--resource-path', $src, '--css', $cssFile,
            '--metadata', "title=$($m.Title)", '--metadata', "author=$($m.Author)",
            '--metadata', "lang=$lang", '--metadata', "publisher=$($m.Publisher)",
            '--metadata', "description=$($m.Description)", '--metadata', "toc-title=$($m.Toc)",
            '--metadata', 'rights=CC BY-NC-SA 4.0', '--metadata', "date=$(Get-Date -Format yyyy)",
            '--epub-cover-image', $cover
        )

        # EPUB (with its own ISBN) is the final EPUB; a second EPUB per format carries that format's ISBN.
        foreach ($fmt in 'epub', 'pdf', 'mobi') {
            $epub = if ($fmt -eq 'epub') { Join-Path $out "${lang}_book.epub" } else { Join-Path $tmp "$lang-$fmt.epub" }
            & $pandoc $md @common '--metadata' "identifier=urn:isbn:$($isbn[$fmt])" -o $epub
            if ($LASTEXITCODE) { throw "pandoc failed for $lang $fmt" }
            if ($fmt -eq 'epub') { Write-Host "  $epub"; continue }

            $target = Join-Path $out "${lang}_book.$fmt"
            $convArgs = @($epub, $target, '--isbn', $isbn[$fmt], '--cover', $cover, '--language', $lang)
            if ($fmt -eq 'pdf') {
                $convArgs += @('--paper-size', 'a4', '--pdf-page-numbers',
                    '--pdf-default-font-size', '14', '--pdf-mono-font-size', '12',
                    '--pdf-page-margin-left', '54', '--pdf-page-margin-right', '54',
                    '--pdf-page-margin-top', '54', '--pdf-page-margin-bottom', '54')
            }
            & $ebookConvert @convArgs | Out-Null
            if ($LASTEXITCODE) { throw "ebook-convert failed for $lang $fmt" }
            Write-Host "  $target"
        }
    }
}
finally {
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
}
