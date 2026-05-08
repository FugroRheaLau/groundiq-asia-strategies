# Scaffold GroundIQ Asia Strategy MAS repo structure + starter templates
# Run from repo root: .\scaffold.ps1

$ErrorActionPreference = "Stop"

# 1) Folders
$folders = @(
  ".instructions",
  "agents",
  "knowledge",
  "knowledge\regional",
  "knowledge\sectors",
  "knowledge\competition",
  "knowledge\technology",
  "tasks",
  "drafts",
  "drafts\wave_analysis_raw",
  "resources"
)

foreach ($f in $folders) {
  if (-not (Test-Path $f)) { New-Item -ItemType Directory -Path $f | Out-Null }
}

# 2) Files + minimal starter content
$files = @{
  ".instructions\AGENTS.md" = @"
# AGENTS — Global Guardrails

## Tone
- Lead with the conclusion.
- No corporate filler.
- State assumptions explicitly.

## Output Format Rules
- Use Markdown headings.
- Prefer bullet lists.
- Include a section: **Assumptions**.
- Include a section: **Risks & Open Questions**.

## Latex / Math
- Avoid unless absolutely required.
"@

  ".instructions\START_HERE.md" = @"
# START HERE — Vision & 3-Year Outcome

## Vision (1 paragraph)
[TBD]

## 3-Year Outcome (bullet list)
- Market presence: [TBD]
- Product/tech readiness: [TBD]
- Commercial traction: [TBD]
- Delivery capability: [TBD]

## Non-Goals
- [TBD]

## Decision Principles
- [TBD]
"@

  ".instructions\GLOSSARY.md" = @"
# Glossary

## GroundIQ terms
- GIQ Site Limits: [define]
- Monitoring cadence: [define]
- Data deliverables: [define]

## Market terms
- PPP: [define]
- EPC: [define]
- Owner's engineer: [define]
"@

  "agents\strategist.md" = @"
# Agent: Strategist
## Role
Visionary & executive summary lead.

## Outputs
- Executive narrative
- Strategic choices + tradeoffs
- Clear positioning

## Constraints
- Follow .instructions guardrails
- Use only provided knowledge sources
"@

  "agents\regional_specialist.md" = @"
# Agent: Regional Specialist
## Role
Local context filter (ID, PH, TW, JP).

## Outputs
- Market context, regulatory constraints
- GTM reality-check
- Local partner landscape (high-level)

## Constraints
- Cite which knowledge file each claim came from (file path + section)
"@

  "agents\sector_expert.md" = @"
# Agent: Sector Expert
## Role
Technical vertical lead (Energy, Infra, Mining, Data Centers).

## Outputs
- Requirements, use cases, buyer pain points
- Fit/Gap vs GroundIQ capabilities
- Differentiation angles

## Constraints
- Must reference knowledge/sectors and knowledge/technology
"@

  "agents\ops_pricing_lead.md" = @"
# Agent: Ops & Pricing Lead
## Role
Delivery, pricing, and CAPEX/OPEX modeler.

## Outputs
- Delivery model options (pilot → scale)
- Pricing logic (value drivers, packaging)
- Resourcing assumptions

## Constraints
- Be explicit about assumptions and ranges
"@

  "agents\implementation_lead.md" = @"
# Agent: Implementation Lead
## Role
Roadmap lead (Waves 1–3 orchestrator).

## Outputs
- 0–12 months (Wave 1) pilot plan
- 13–24 months foundation/process
- 25–36 months scaling plan
- Dependencies + milestones

## Constraints
- Must be implementable and sequenced
"@

  "knowledge\regional\indonesia.md" = @"
# Indonesia — Knowledge Pack
## Market context
[TBD]

## Key programs / demand drivers
- IKN: [TBD]
- Mining: [TBD]

## Regulatory notes
[TBD]

## Entity / contracting
[TBD]

## SWOT
- Strengths: [TBD]
- Weaknesses: [TBD]
- Opportunities: [TBD]
- Threats: [TBD]
"@

  "knowledge\regional\philippines.md" = @"
# Philippines — Knowledge Pack
## Market context
[TBD]

## Key programs / demand drivers
- PPP projects: [TBD]
- Coastal energy: [TBD]
- Port infra: [TBD]

## Regulatory notes
[TBD]

## Contracting patterns
[TBD]

## SWOT
- Strengths: [TBD]
- Weaknesses: [TBD]
- Opportunities: [TBD]
- Threats: [TBD]
"@

  "knowledge\regional\taiwan.md" = @"
# Taiwan — Knowledge Pack
## Market context
[TBD]

## Key programs / demand drivers
- Offshore wind: [TBD]
- Cable landings: [TBD]

## Regulatory notes
[TBD]

## SWOT
- Strengths: [TBD]
- Weaknesses: [TBD]
- Opportunities: [TBD]
- Threats: [TBD]
"@

  "knowledge\regional\japan.md" = @"
# Japan — Knowledge Pack
## Market context
[TBD]

## Key programs / demand drivers
- Data centers: [TBD]
- Nuclear: [TBD]
- High-tech contracting: [TBD]

## Regulatory notes
[TBD]

## SWOT
- Strengths: [TBD]
- Weaknesses: [TBD]
- Opportunities: [TBD]
- Threats: [TBD]
"@

  "knowledge\sectors\energy.md" = @"
# Sector: Energy
## Buyer pains
[TBD]

## Use cases
- [TBD]

## Requirements
- [TBD]

## Winning proof points
[TBD]
"@

  "knowledge\sectors\infrastructure.md" = @"
# Sector: Infrastructure
## Buyer pains
[TBD]

## Use cases
- Ports: [TBD]
- Rail: [TBD]
- Bridges: [TBD]
- Airports: [TBD]
"@

  "knowledge\sectors\data_centers.md" = @"
# Sector: Data Centers
## Risks
- Foundation integrity: [TBD]
- Thermal risks: [TBD]

## Use cases
[TBD]
"@

  "knowledge\sectors\mining.md" = @"
# Sector: Mining
## Risks
- Tailings dams: [TBD]
- Safety monitoring: [TBD]

## Use cases
[TBD]
"@

  "knowledge\competition\mapping_asia.md" = @"
# Competition — Mapping Asia
## Competitor profiles
[TBD]

## Gap analysis
[TBD]

## SWOT vs GroundIQ
[TBD]
"@

  "knowledge\technology\site_limitations.md" = @"
# GroundIQ — Technical Constraints (GIQ Site Limits)
## What we can do reliably
[TBD]

## Hard constraints
[TBD]

## Soft constraints / mitigations
[TBD]
"@

  "knowledge\technology\gap_analysis.md" = @"
# GroundIQ — Internal Tech vs Market Needs
## Capability map
[TBD]

## Gaps
[TBD]

## Recommended tech roadmap hooks
[TBD]
"@

  "tasks\01_exec_summary.md" = @"
# Task 01 — Executive Summary

## Goal
Draft a 1–2 page exec summary for GroundIQ Asia strategy.

## Inputs
- .instructions/*
- agents/strategist.md
- relevant knowledge packs

## Output
- drafts/strategy_v1_full.md (Exec Summary section)
"@

  "tasks\02_market_differentiation.md" = @"
# Task 02 — Market Differentiation

## Goal
Define how GroundIQ wins vs competitors in Asia across target sectors.

## Inputs
- agents/sector_expert.md
- knowledge/competition/mapping_asia.md
- knowledge/technology/*

## Output
- drafts/strategy_v1_full.md (Differentiation section)
"@

  "tasks\03_roadmap_wave_1.md" = @"
# Task 03 — Roadmap Wave 1 (Months 0–12)

## Goal
Pilot phase plan: who/what/where, measurable milestones.

## Inputs
- agents/implementation_lead.md
- agents/ops_pricing_lead.md
- relevant knowledge packs

## Output
- drafts/wave_analysis_raw/wave_1_<country>_<sector>_<date>.md
- drafts/strategy_v1_full.md (Wave 1 section)
"@

  "tasks\04_roadmap_wave_2.md" = @"
# Task 04 — Roadmap Wave 2 (Months 13–24)

## Goal
Foundation/process: scalable delivery, governance, productization hooks.

## Output
- drafts/wave_analysis_raw/wave_2_<country>_<sector>_<date>.md
- drafts/strategy_v1_full.md (Wave 2 section)
"@

  "tasks\05_roadmap_wave_3.md" = @"
# Task 05 — Roadmap Wave 3 (Months 25–36)

## Goal
Scaling + Tier-2 entry plan. Partnerships, sales motion, operations.

## Output
- drafts/wave_analysis_raw/wave_3_<country>_<sector>_<date>.md
- drafts/strategy_v1_full.md (Wave 3 section)
"@

  "drafts\strategy_v1_full.md" = @"
# GroundIQ Asia Strategy — v1 (Working Draft)

## Executive Summary
[TBD]

## Market Differentiation
[TBD]

## Roadmap
### Wave 1 (0–12 months)
[TBD]

### Wave 2 (13–24 months)
[TBD]

### Wave 3 (25–36 months)
[TBD]
"@

  "resources\tax_contracting_table.csv" = "country,entity_type,contract_model,tax_notes`n"

  "resources\pitch_deck_v1.pdf" = ""  # Placeholder: add the real PDF later
}

foreach ($path in $files.Keys) {
  if (-not (Test-Path $path)) {
    $content = $files[$path]
    # If content is empty string (e.g., pdf placeholder), create empty file
    if ($content -eq "") {
      New-Item -ItemType File -Path $path | Out-Null
    } else {
      $dir = Split-Path $path
      if ($dir -and -not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
      Set-Content -Path $path -Value $content -Encoding UTF8
    }
  }
}

# 3) Optional: basic README + .gitignore
if (-not (Test-Path "README.md")) {
@"
# GroundIQ Asia Strategy (MAS Repo)

This repo contains:
- Global guardrails in .instructions/
- Agent personas in agents/
- Knowledge packs in knowledge/
- Task prompts in tasks/
- Outputs in drafts/
"@ | Set-Content -Path "README.md" -Encoding UTF8
}

if (-not (Test-Path ".gitignore")) {
@"
# OS / IDE
.DS_Store
.vscode/
.idea/

# Python
.venv/
__pycache__/
*.pyc

# Outputs (keep drafts tracked if you want; otherwise ignore)
# drafts/
"@ | Set-Content -Path ".gitignore" -Encoding UTF8
}

Write-Host "✅ Scaffold complete."
Write-Host "Next: open VS Code, use LLM Code Assist to fill in knowledge + tasks."