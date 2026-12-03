# optimise-12-kings.ps1: Kings Dental 9427798225, written 23 Nov 2026 (session handoff1).
# Replace the "cheap" RSAs that invite price shoppers to a private specialist clinic.
# NO budget, keyword or bidding changes.
#
# Evidence (data\ads.json, leads export 23 Nov, live /main-page/):
#   Since Sep, 2 of 91 leads booked; reached leads say "too expensive", "looking for NHS",
#   "booked elsewhere". The page says NHS is not available, yet the ads say:
#     Extraction 729355289218 + 760290339563 (identical copy): "Cheapest Extractions Nearby",
#       "Affordable Tooth Removal", "Affordable, pain-free tooth removal..."
#     Endo 760290339572 (best Endo ad): "Affordable Root Canals", "Affordable root canal and decay..."
#   The harness can't edit ad text, so: create a new RSA (same copy minus the cheap lines, plus
#   facts from the live page: private specialist clinic, 0% finance over 12 months, no hidden fees),
#   enable it, and only then pause the old ad(s). If anything fails, the old ads stay live.
#   Not touched: Endo 823001723959, Gum Recession ads, Tooth Replacement ads (no cheap wording).
#
#   .\optimise-12-kings.ps1                 # dry run (Google validates, nothing changes)
#   .\optimise-12-kings.ps1 -Confirm        # apply
#   .\optimise-12-kings.ps1 -KeepOldEndo    # replace Extraction only; leave the Endo workhorse alone
# Risk: the Endo ad 760290339572 is the account's best ad (about GBP 11 per enquiry). Its
# replacement starts with no history; expect a week or two of noisier Endo results.
# After applying: .\pull-all.ps1 -NoHistory and check ads.json (new ads ENABLED, old PAUSED).

param(
  [string]$Token = $env:MCC_API_SECRET,
  [switch]$Confirm,
  [switch]$KeepOldEndo,
  [string]$CustomerId = "9427798225",
  [string]$Url = "https://mcc-manager.netlify.app/.netlify/functions/manage"
)
if (-not $Token) { Write-Error "Set `$env:MCC_API_SECRET first."; exit 1 }
if ($CustomerId -ne "9427798225") { Write-Error "This script is for Kings Dental 9427798225 only."; exit 1 }
$h = @{ "x-mcc-token" = $Token }
$apply = [bool]$Confirm
$fails = 0
$URL_MAIN = "https://kingstonendodontist.com/main-page/"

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

# Create new RSA -> enable it -> pause the old ad(s). Old ads are paused only if the new one is ENABLED.
function Replace($label, $adGroupId, $headlines, $descriptions, $oldAdIds){
  Write-Host "`n-- $label --"
  $r = Send @{ action="create_ad"; adGroupId=$adGroupId; headlines=$headlines; descriptions=$descriptions; finalUrl=$URL_MAIN; exemptPolicyViolations=$true }
  Show "create new RSA (PAUSED)" $r
  if(-not $r.ok){ Write-Host "   Stopped: old ad(s) left ENABLED."; return }
  if(-not $apply){
    Write-Host "   (apply: enable the new RSA, then pause the old ad(s) below)"
    foreach($old in $oldAdIds){ Show ("pause old ad " + $old) (Send @{ action="set_ad_status"; adGroupId=$adGroupId; adId=$old; status="PAUSED" }) }
    return
  }
  $rn = $r.result.results[0].resourceName
  $newId = if($rn){ ($rn -split "~")[-1] } else { $null }
  if(-not $newId){ $script:fails++; Write-Host "   Could not read the new ad id. Old ad(s) left ENABLED. Response:"; $r | ConvertTo-Json -Depth 8 | Write-Host; return }
  Write-Host "   new ad id = $newId"
  $e = Send @{ action="set_ad_status"; adGroupId=$adGroupId; adId=$newId; status="ENABLED" }
  Show ("enable new ad " + $newId) $e
  if(-not $e.ok){ Write-Host "   Stopped: new ad stays PAUSED, old ad(s) left ENABLED."; return }
  foreach($old in $oldAdIds){ Show ("pause old ad " + $old) (Send @{ action="set_ad_status"; adGroupId=$adGroupId; adId=$old; status="PAUSED" }) }
}

Write-Host ("=== MODE: {0} ===" -f $(if($apply){"APPLY"}else{"DRY RUN (nothing changes)"}))

# A. Extraction (172946086545): one new RSA replaces the two identical cheap ones.
$exH = @("Specialist Tooth Extraction","Kings Dental Specialists","Wisdom Teeth Experts","Make An Appointment",
  "Upper Molar Extraction","Lower Molar Teeth Removal","Tooth Removal Near Me","Pain-Free Extractions",
  "Expert Molar Extractions","Get In Touch Today","Emergency Tooth Pulled","Private Specialist Clinic",
  "Convenient Location","0% Finance Available","No Hidden Fees")
$exD = @("Upper or lower molar extractions done quickly and painlessly. Book now",
  "Private specialist clinic in Kingston. 0% finance over 12 months. No hidden fees.",
  "Expert wisdom teeth extractions by specialists",
  "Ask our specialists first whether your tooth can be saved. Book a consultation.")
Replace "A. Extraction: replace 729355289218 + 760290339563" "172946086545" $exH $exD @("729355289218","760290339563")

# B. Endo (173619569236): same copy as 760290339572 minus the two "Affordable" lines.
if($KeepOldEndo){ Write-Host "`n-- B. Endo skipped (-KeepOldEndo) --" } else {
  $enH = @("Specialist Root Canals","Kings Dental Specialists","Dental Decay Treatment","Make An Appointment",
    "Treatment of Teeth Cavity","Crown Replacement Experts","Top Dentist for Tooth Decay","High-Quality Root Canals",
    "Same-Day Appointments","Get In Touch Today","Finance Options Available","Exceptional Service",
    "Convenient Location","Seen By Specialists","Smile Brighter Today")
  $enD = @("Expert root canal and cavity treatments. Save your teeth today",
    "Pain-free tooth decay treatments by specialists",
    "Restore decayed teeth with advanced cavity care",
    "Private specialist root canal care. 0% finance over 12 months.")
  Replace "B. Endo: replace 760290339572" "173619569236" $enH $enD @("760290339572")
}

Write-Host ""
if($fails){ Write-Host "$fails item(s) failed - paste the output." }
if(-not $apply){ Write-Host "DRY RUN. Re-run with -Confirm to apply." }
else { Write-Host "Applied. Now: .\pull-all.ps1 -NoHistory and check ads.json (new ENABLED, old PAUSED)." }
