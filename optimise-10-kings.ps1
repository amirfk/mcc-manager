# optimise-10-kings.ps1 — Kings Dental, 21 Oct 2026. Total daily budget UNCHANGED (36.70).
#
# Evidence (report-campaign-after.json Oct 14-20, report-ad.json 30d, audit-report.md):
#   A. Move half of Performance Max into Patients-Leads-LP01.
#        PMax: 0 conversions Oct 14-20 (GBP56.80); 30-day CPA ~5x Search.
#        Patients: CPA GBP18.98, still losing 32% of impressions to budget.
#        Patients 21.72 -> 25.92, PMax 8.40 -> 4.20  (same 36.70 total)
#   B. Pause Endo ad 816652128686: 49 clicks, 0 conversions (sibling 760290339572 = GBP11.26 CPA).
#   C. Patients phrase negatives for the 'free' searches still getting through.
#      Broad 'free' is deliberately NOT re-added: it would block "dentist pain free".
#
#   .\optimise-10-kings.ps1            # dry run
#   .\optimise-10-kings.ps1 -Confirm   # apply

param(
  [string]$Token = $env:MCC_API_SECRET,
  [switch]$Confirm,
  [string]$CustomerId = "9427798225",
  [string]$Url = "https://mcc-manager.netlify.app/.netlify/functions/manage"
)
if (-not $Token) { Write-Error "Set `$env:MCC_API_SECRET first."; exit 1 }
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
  Write-Host ("   {0,-48} ok={1}  {2} -> {3}" -f $label, $r.ok, $r.preview.old, $r.preview.new)
  if(-not $r.ok){ $script:fails++; Write-Host ("      -> " + ($r | ConvertTo-Json -Depth 6 -Compress)) }
}

Write-Host ("=== MODE: {0} ===" -f $(if($apply){"APPLY"}else{"DRY RUN (nothing changes)"}))

Write-Host "`n-- A. Budget shift (total unchanged at 36.70/day) --"
Show "Patients-Leads-LP01 budget" (Send @{ action="update_campaign_budget"; budgetId="14252314246"; amount=25.92 })
Show "Performance Max budget"     (Send @{ action="update_campaign_budget"; budgetId="14835227033"; amount=4.20 })

Write-Host "`n-- B. Pause Endo ad with 49 clicks / 0 conversions --"
Show "Endo ad 816652128686" (Send @{ action="set_ad_status"; adGroupId="173619569236"; adId="816652128686"; status="PAUSED" })

Write-Host "`n-- C. Patients phrase negatives --"
foreach($t in @("appointment free","free teeth","free nhs","free dentist")){
  Show ("[PHRASE] " + $t) (Send @{ action="add_negative_keyword"; campaignId="22124766621"; text=$t; matchType="PHRASE" })
}

Write-Host ""
if($fails){ Write-Host "$fails item(s) failed - paste the output." }
if(-not $apply){ Write-Host "DRY RUN. Re-run with -Confirm to apply." }
else { Write-Host "Applied. Verify: list-campaigns budgets 25.92 / 4.20 / 6.58." }
