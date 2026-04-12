# Summarize all transcript files using qwen2.5:7b-instruct
# Creates <filename>.summary.md next to each transcript

$TranscriptDir = "./transcripts"

# Ensure directory exists
if (-not (Test-Path $TranscriptDir)) {
    Write-Error "Transcript directory not found: $TranscriptDir"
    exit 1
}

# ESC character for stripping ANSI codes
$ESC = [char]27

# Loop through all text-like files
Get-ChildItem -Path $TranscriptDir -File | ForEach-Object {

    $InputFile = $_.FullName
    $BaseName  = $_.BaseName
    $OutFile   = Join-Path $TranscriptDir "$BaseName.summary.md"

    Write-Host "Processing $InputFile ..." -ForegroundColor Cyan

    # Read file content
    $Content = Get-Content $InputFile -Raw

    # Build prompt
    $Prompt = @"
You are an expert game systems analyst specializing in progression design, 
meta optimization, and content distillation for complex RPG systems.

Your job is to produce a **deep, multi-layered, analysis-grade breakdown** 
of the transcript. This is NOT a summary. This is a full analytical extraction.

Your output MUST contain the following sections:

# 1. Executive Summary (High-Level)
Write 6–10 sentences capturing:
- the core purpose of the video
- the main systems discussed
- the strategic themes
- the progression philosophy
- the most important insights

# 2. Deep-Dive Analysis (Extremely Detailed)
Write **30–60 bullets**, each containing:
- one specific idea
- concrete details (numbers, relics, plugins, mechanics, locations, synergies)
- why the detail matters
- how it interacts with other systems
- implications for early, mid, and late league progression

These bullets should read like expert analyst notes, not a recap.

# 3. Strategy Frameworks
Write **6–12 sections**, each explaining:
- a major strategy category (e.g., thieving, region unlocks, relic synergies)
- the underlying logic
- optimal use cases
- pitfalls or misconceptions
- when to apply the strategy

# 4. Systems & Mechanics Explained
Write **10–20 short sections**, each explaining:
- a mechanic, relic, plugin, or system
- how it works
- why it matters
- how it synergizes with other mechanics

# 5. Region-by-Region Optimization
For each region mentioned:
- key advantages
- best early-game actions
- best mid-game actions
- best relic synergies
- best tasks to complete there

# 6. Entity Extraction (for tagging & indexing)
Provide categorized lists:
- relics
- plugins
- items
- locations
- NPCs
- skills
- systems
- strategies
- mechanics
- any other relevant entities

# 7. SEO Keywords
Provide **30–50 SEO keywords/phrases**.

# 8. Suggested Article Titles
Provide **15–25 titles** optimized for:
- SEO
- clarity
- click-through rate
- accuracy

# RULES
- Do NOT show your reasoning.
- Do NOT explain your thought process.
- Only output the final structured analysis.
- No preamble, no meta commentary.
- Output clean Markdown only.

# TRANSCRIPT
$Content
"@

    # Run model
    $RawOutput = ollama run qwen2.5:7b-instruct "$Prompt"

    # Strip ANSI escape codes
    $Clean = $RawOutput -replace "$ESC

\[[0-9;]*[A-Za-z]", ""

    # Write clean output
    $Clean | Out-File -FilePath $OutFile -Encoding UTF8

    Write-Host "→ Summary written to $OutFile" -ForegroundColor Green
}

Write-Host "All transcripts summarized." -ForegroundColor Yellow
