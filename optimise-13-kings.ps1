# optimise-13-kings.ps1: Kings Dental 9427798225, written 2 Dec 2026 (session handoff1).
# Lead flow after optimise-11/12 (23 Nov). NO budget changes.
#
# Evidence (data\window\daily\*, adgroup-1110/1124.json, terms-7d-1202.json, leads export 2 Dec):
#   Last form lead 29 Nov (sheet and Google agree); 0 on 30 Nov, 1 Dec, 2 Dec.
#   Page, form 32, Google tag and both GTM containers load fine (checked 2 Dec, no submission).
#   Ads serve normally: Patients about GBP26/day, budget spent.
#   Extraction ad group fell from GBP11.7/day, 8.5 clicks/day, 8 enquiries (10-22 Nov) to GBP3.0/day,
#   2.8 clicks/day, 1 enquiry (24 Nov-2 Dec), because BROAD "dentist in kingston" was paused (E in
#   optimise-11). Its money moved to Endo (GBP4.7 -> 12.8/day), as intended.
#   Since 23 Nov: 6 sheet leads, 1 booked (28 Nov). Before: about 1 in 45 booked since Sep.
#
#   A. Mop-up PHRASE negatives on Patients: other clinics still leaking (sns dental, lavender dental,
#      fab smile) and "orthodontist" (not a service here). Default ON.
#   B. -RestoreGeneral: re-enable BROAD "dentist in kingston" (305218129138). The 23 other-clinic
#      negatives from optimise-11 now block most of its junk. Brings back about 2-3 enquiries a week
#      of general-dentist searchers. Default OFF.
#
#   .\optimise-13-kings.ps1                        # dry run of A
#   .\optimise-13-kings.ps1 -RestoreGeneral        # dry run of A + B
#   add -Confirm to apply. Then .\pull-all.ps1 -NoHistory and verify.

param(
  [string]$Token = $env:MCC_API_SECRET,
  [switch]$Confirm,
  [switch]$RestoreGeneral,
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
  $p = if($r.change){$r.change}else{$r.preview}
  Write-Host ("   {0,-40} ok={1}  {2} -> {3}" -f $label, $r.ok, $p.old, $p.new)
  if(-not $r.ok){ $script:fails++; Write-Host ("      -> " + ($r | ConvertTo-Json -Depth 6 -Compress)) }
}

$Patients = "22124766621"
Write-Host ("=== MODE: {0} ===" -f $(if($apply){"APPLY"}else{"DRY RUN (nothing changes)"}))

Write-Host "`n-- A. Mop-up PHRASE negatives (Patients) --"
foreach($t in @("sns dental","lavender dental","fab smile","orthodontist")){
  Show ("[PHRASE] " + $t) (Send @{ action="add_negative_keyword"; campaignId=$Patients; text=$t; matchType="PHRASE" })
}

if($RestoreGeneral){
  Write-Host "`n-- B. Re-enable BROAD 'dentist in kingston' (Extraction) --"
  Show "dentist in kingston 305218129138" (Send @{ action="set_keyword_status"; adGroupId="172946086545"; criterionId="305218129138"; status="ENABLED" })
} else { Write-Host "`n-- B. not included (add -RestoreGeneral) --" }

Write-Host ""
if($fails){ Write-Host "$fails item(s) failed - paste the output." }
if(-not $apply){ Write-Host "DRY RUN. Re-run with -Confirm to apply." }
else { Write-Host "Applied. Now: .\pull-all.ps1 -NoHistory and verify negatives.json / keywords.json." }
