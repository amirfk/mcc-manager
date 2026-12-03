# pull-window-kings.ps1: read-only (GET only) weekly pulls for Kings Dental 9427798225.
# Purpose: track Patients-Leads-LP01's "Book appointment new" (form 32, /main-page/) week by week
# since 14 Oct, to settle whether its form conversion broke after optimise-10 (21 Oct 15:52 UTC).
# Weeks run Wed-Tue from 14 Oct. Last window is partial (18-22 Nov, latest full day on 23 Nov).
# 21 Oct (optimise-10 day) sits inside wk2. Writes JSON to .\data\window\ (gitignored).
# Written 28 Oct 2026 (session "handoff1"); dates updated 23 Nov 2026. Edit $weeks for reuse.
$ErrorActionPreference = 'Stop'
if (-not $env:MCC_API_SECRET) { Write-Error 'Set $env:MCC_API_SECRET first.'; exit 1 }
$h = @{ 'x-mcc-token' = $env:MCC_API_SECRET }
$B = 'https://mcc-manager.netlify.app/.netlify/functions'
$C = '9427798225'
$out = Join-Path (Join-Path $PSScriptRoot 'data') 'window'   # works on Windows and Linux
New-Item -ItemType Directory -Force -Path $out | Out-Null
$weeks = [ordered]@{
  'wk1-1014' = @('2026-10-14','2026-10-20')
  'wk2-1021' = @('2026-10-21','2026-10-27')
  'wk3-1028' = @('2026-10-28','2026-11-03')
  'wk4-1104' = @('2026-11-04','2026-11-10')
  'wk5-1111' = @('2026-11-11','2026-11-17')
  'wk6-1118' = @('2026-11-18','2026-11-22')
}
$reads = [ordered]@{}
foreach ($w in $weeks.Keys) {
  $f = $weeks[$w][0]; $t = $weeks[$w][1]
  $reads["campaign-$w"] = "$B/report?customerId=$C&level=campaign&from=$f&to=$t"
  $reads["conv-$w"]     = "$B/report-conversions?customerId=$C&from=$f&to=$t&byCampaign=1"
}
# Latest weeks in more detail, plus fresh search terms for optimise-11.
$reads['adgroup-wk5-1111'] = "$B/report?customerId=$C&level=ad_group&from=2026-11-11&to=2026-11-22"
$reads['ad-wk5-1111']      = "$B/report?customerId=$C&level=ad&from=2026-11-11&to=2026-11-22"
$reads['splits-wk5-1111']  = "$B/report-splits?customerId=$C&type=all&from=2026-11-11&to=2026-11-22"
$reads['terms-30d']        = "$B/list-search-terms?customerId=$C&days=30&limit=500"
$reads['terms-14d']        = "$B/list-search-terms?customerId=$C&days=14&limit=500"
foreach ($k in $reads.Keys) {
  try {
    Invoke-RestMethod -Uri $reads[$k] -Headers $h | ConvertTo-Json -Depth 20 | Out-File (Join-Path $out "$k.json") -Encoding utf8
    "OK    $k"
  } catch { "FAIL  $k  $($_.Exception.Message)" }
}
