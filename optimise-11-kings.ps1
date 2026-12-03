# optimise-11-kings.ps1: Kings Dental 9427798225, written 23 Nov 2026 (session handoff1).
# Negatives + two keyword pauses. NO budget changes (total stays 36.70/day).
#
# Evidence (data\window\terms-30d.json, data\window\monthly\keyword-*.json, leads export 23 Nov):
#   Since Sep, 2 of 91 leads booked (Jul-Aug: 7 of 56). Google counts enquiries, not bookings.
#   About GBP 180 of GBP 605 30-day search-term spend went on other clinics' names and wrong towns.
#   A. PHRASE negatives (Patients 22124766621): other clinics with 0 conversions in 30 days.
#      "my dentist" is NOT added as a phrase: it would block "my dentist referred me...". Only
#      "mydentist" (the chain) and "my dentist surbiton".
#   B. PHRASE negatives (Patients): other clinics that DO record "conversions" (Banning GBP 51.99 / 2,
#      Dental Beauty GBP 33.50 / 3, Damira, Knights Hill). Those are enquiries from people
#      looking for that clinic, not bookings. On by default; -SkipConverting leaves them out.
#   C. Pause BROAD "kings dental clinic" (Gum Recession): GBP 51.31, 44 clicks, 0 conversions in 30 days.
#   D. Wrong towns: "bournemouth" (Patients), "preston" (Tooth Replacement 24203222393).
#   E. Pause BROAD "dentist in kingston" (Extraction): general-dentist searches. GBP 0/month Jun-Aug,
#      GBP 143 in 1-22 Nov, while bookings collapsed. Reversible: set back to ENABLED.
#   Checked 23 Nov: no duplicates with existing negatives; no enabled keyword contains these words.
#   Risk: Patients may underspend its 25.92 budget for a while. The budget is not touched.
#
#   .\optimise-11-kings.ps1                    # dry run (Google validates, nothing changes)
#   .\optimise-11-kings.ps1 -Confirm           # apply
#   .\optimise-11-kings.ps1 -SkipConverting    # leave out group B
# After applying: .\pull-all.ps1 -NoHistory, then check negatives.json / keywords.json.

param(
  [string]$Token = $env:MCC_API_SECRET,
  [switch]$Confirm,
  [switch]$SkipConverting,
  [string]$CustomerId = "9427798225",
  [string]$Url = "https://mcc-manager.netlify.app/.netlify/functions/manage"
)
if (-not $Token) { Write-Error "Set `$env:MCC_API_SECRET first."; exit 1 }
if ($CustomerId -ne "9427798225") { Write-Error "This script is for Kings Dental 9427798225 only."; exit 1 }
$h = @{ "x-mcc-token" = $Token }
$apply = [bool]$Confirm
$fails = 0

function Send($o){ $o["customerId"]=$CustomerId; if($apply){$o["confirm"]=$true}
  $b = $o | ConvertTo-Json -Depth 8 -Compress
  try { return Invoke-RestMethod -Uri $Url -Method Post -Headers $h -Body $b -ContentType "application/json" -TimeoutSec 120 -ErrorAction Stop }
  catch {
    $resp=$_.Exception.Response
    if($resp -and ($resp|Get-Member -Name GetResponseStream)){ $sr=New-Object System.IO.StreamReader($resp.GetResponseStream()); return ($sr.ReadToEnd()|ConvertFrom-Json) }
    elseif($_.ErrorDetails -and $_.ErrorDetails.Message){ try{return ($_.ErrorDetails.Message|ConvertFrom-Json)}catch{return [pscustomobject]@{ok=$false;error=$_.ErrorDetails.Message}} }
    else{ return [pscustomobject]@{ok=$false;error=$_.Exception.Message} } } }
function Show($label, $r){
  Write-Host ("   {0,-44} ok={1}  {2} -> {3}" -f $label, $r.ok, $r.preview.old, $r.preview.new)
  if(-not $r.ok){ $script:fails++; Write-Host ("      -> " + ($r | ConvertTo-Json -Depth 6 -Compress)) }
}

$Patients = "22124766621"; $Tooth = "24203222393"
Write-Host ("=== MODE: {0} ===" -f $(if($apply){"APPLY"}else{"DRY RUN (nothing changes)"}))

Write-Host "`n-- A. Other clinics, 0 conversions (PHRASE, Patients) --"
foreach($t in @("pearl dental","pearl dentist","brightsmile","bright smile","aura dental","fabulous smile",
                "dhiman","sage dental","triangle dental","manor road dental","dental suite","a&e dental",
                "kingsend","love teeth","courtyard dental","mydentist","my dentist surbiton",
                "cherry dental","sns kingston")){
  Show ("[PHRASE] " + $t) (Send @{ action="add_negative_keyword"; campaignId=$Patients; text=$t; matchType="PHRASE" })
}

if($SkipConverting){ Write-Host "`n-- B. skipped (-SkipConverting) --" } else {
  Write-Host "`n-- B. Other clinics that record enquiries (PHRASE, Patients) --"
  foreach($t in @("banning","dental beauty","damira","knights hill")){
    Show ("[PHRASE] " + $t) (Send @{ action="add_negative_keyword"; campaignId=$Patients; text=$t; matchType="PHRASE" })
  }
}

Write-Host "`n-- C. Pause BROAD 'kings dental clinic' (Gum Recession) --"
Show "kings dental clinic 324204983735" (Send @{ action="set_keyword_status"; adGroupId="172777892319"; criterionId="324204983735"; status="PAUSED" })

Write-Host "`n-- D. Wrong towns (PHRASE) --"
Show "[PHRASE] bournemouth (Patients)" (Send @{ action="add_negative_keyword"; campaignId=$Patients; text="bournemouth"; matchType="PHRASE" })
Show "[PHRASE] preston (Tooth)"        (Send @{ action="add_negative_keyword"; campaignId=$Tooth;    text="preston";     matchType="PHRASE" })

Write-Host "`n-- E. Pause BROAD 'dentist in kingston' (Extraction) --"
Show "dentist in kingston 305218129138" (Send @{ action="set_keyword_status"; adGroupId="172946086545"; criterionId="305218129138"; status="PAUSED" })

Write-Host ""
if($fails){ Write-Host "$fails item(s) failed - paste the output." }
if(-not $apply){ Write-Host "DRY RUN. Re-run with -Confirm to apply." }
else { Write-Host "Applied. Now: .\pull-all.ps1 -NoHistory and verify negatives.json / keywords.json." }
