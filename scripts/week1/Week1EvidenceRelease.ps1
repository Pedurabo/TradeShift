function Assert-Week1ReleaseId([string]$ReleaseId) {
 if([string]::IsNullOrWhiteSpace($ReleaseId) -or $ReleaseId -notmatch '^W1-[0-9]{8}-[A-Z0-9]{3,12}
function Get-Week1ReleaseFileRecords([string]$BasePath,[string[]]$Paths) {
 $baseFull=[System.IO.Path]::GetFullPath($BasePath).TrimEnd([char[]]@('\','/'))
 $rootPrefix=$baseFull+[System.IO.Path]::DirectorySeparatorChar
 $records=New-Object System.Collections.Generic.List[object]
 foreach($path in $Paths) {
  if(-not(Test-Path -LiteralPath $path -PathType Leaf)){throw "Release package file is missing: $path"}
  $fullPath=[System.IO.Path]::GetFullPath($path)
  if(-not $fullPath.StartsWith($rootPrefix,[System.StringComparison]::OrdinalIgnoreCase)) {
   throw 'Release package contains a file outside its staging directory.'
  }
  $relative=$fullPath.Substring($rootPrefix.Length).Replace('\','/')
  $records.Add([pscustomobject]@{
   Path=$relative
   Sha256=(Get-FileHash -LiteralPath $fullPath -Algorithm SHA256).Hash.ToLowerInvariant()
  })
 }
 return $records.ToArray()
}
function New-Week1EvidenceReleaseDraft {
 param(
  [Parameter(Mandatory)][string]$WorkspaceRoot,
  [Parameter(Mandatory)][string]$RepositoryRoot,
  [Parameter(Mandatory)][string]$ReleaseId,
  [Parameter(Mandatory)][string]$RunnerVersion
 )
 Assert-Week1ReleaseId $ReleaseId
 $relativeFiles=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 $workspaceManifest=Get-Content -LiteralPath (Join-Path $WorkspaceRoot 'manifest.json') -Raw | ConvertFrom-Json
 if($workspaceManifest.RunnerVersion -ne $RunnerVersion -or $workspaceManifest.SourceCommitSha -notmatch '^[0-9a-f]{40}$') {
  throw 'Workspace manifest is missing the expected runner version or source commit SHA.'
 }
 $stageParent=Join-Path $WorkspaceRoot 'release-staging'
 $stagePath=Join-Path $stageParent $ReleaseId
 if(Test-Path -LiteralPath $stagePath){throw "Release draft already exists and will not be overwritten: $ReleaseId"}
 foreach($relative in $relativeFiles) {
  if(-not(Test-Path -LiteralPath (Join-Path $WorkspaceRoot $relative) -PathType Leaf)){throw "Required release input is missing: $relative"}
 }
 if(-not(Test-Path -LiteralPath $stageParent)){New-Item -ItemType Directory -Path $stageParent -Force | Out-Null}
 New-Item -ItemType Directory -Path $stagePath -Force | Out-Null
 try {
  foreach($relative in $relativeFiles) {
   $source=Join-Path $WorkspaceRoot $relative
   $destination=Join-Path $stagePath $relative
   $destinationParent=Split-Path -Parent $destination
   if(-not(Test-Path -LiteralPath $destinationParent)){New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null}
   Copy-Item -LiteralPath $source -Destination $destination
  }
  $stagedFiles=@($relativeFiles | ForEach-Object {Join-Path $stagePath $_})
  $packageFiles=@(Get-Week1ReleaseFileRecords -BasePath $stagePath -Paths $stagedFiles)
  [pscustomobject]@{
   ReleaseId=$ReleaseId
   Status='DRAFT - NOT APPROVED FOR VERSION CONTROL'
   CreatedAt=(Get-Date).ToString('o')
   SourceCommitSha=$workspaceManifest.SourceCommitSha
   RunnerVersion=$workspaceManifest.RunnerVersion
   PackageFiles=$packageFiles
   Excluded='run.log, temporary backups, and unlisted local files'
  } | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $stagePath 'draft-manifest.json') -Encoding UTF8
  [ordered]@{
   ReleaseId=$ReleaseId
   Decision='NOT APPROVED'
   Reviewer='REQUIRED - named human reviewer'
   ApprovalReference='REQUIRED - traceable approval evidence reference'
   ApprovalDate='YYYY-MM-DD'
   SensitivityReview='NOT COMPLETED'
   SecretsReview='NOT COMPLETED'
   ScopeReview='NOT COMPLETED'
   Notes='Review every packaged file. This draft is local and is not approved for version control.'
  } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $stagePath 'approval.json') -Encoding UTF8
 } catch {
  if(Test-Path -LiteralPath $stagePath){Remove-Item -LiteralPath $stagePath -Recurse -Force}
  throw
 }
 Write-Host "Created local evidence release draft $ReleaseId. It is not approved for version control."
}
function Publish-Week1EvidenceRelease {
 param(
  [Parameter(Mandatory)][string]$WorkspaceRoot,
  [Parameter(Mandatory)][string]$RepositoryRoot,
  [Parameter(Mandatory)][string]$ReleaseId
 )
 Assert-Week1ReleaseId $ReleaseId
 $stagePath=Join-Path (Join-Path $WorkspaceRoot 'release-staging') $ReleaseId
 $draftManifestPath=Join-Path $stagePath 'draft-manifest.json'
 $approvalPath=Join-Path $stagePath 'approval.json'
 if(-not(Test-Path -LiteralPath $draftManifestPath -PathType Leaf) -or -not(Test-Path -LiteralPath $approvalPath -PathType Leaf)) {
  throw 'Release staging package, draft manifest, or approval record is missing.'
 }
 $draft=Get-Content -LiteralPath $draftManifestPath -Raw | ConvertFrom-Json
 $approval=Get-Content -LiteralPath $approvalPath -Raw | ConvertFrom-Json
 if($draft.ReleaseId -ne $ReleaseId -or $approval.ReleaseId -ne $ReleaseId){throw 'Release ID does not match the staged package and approval record.'}
 if($approval.Decision -ne 'APPROVED FOR VERSION CONTROL'){throw 'Approval decision must be APPROVED FOR VERSION CONTROL.'}
 foreach($field in @('Reviewer','ApprovalReference')) {
  $value=[string]$approval.$field
  if([string]::IsNullOrWhiteSpace($value) -or $value -match '(?i)^(REQUIRED|TBD|TO BE DETERMINED)'){throw "Release approval field is incomplete: $field"}
 }
 $approvalDate=[datetime]::MinValue
 if(-not [datetime]::TryParseExact([string]$approval.ApprovalDate,'yyyy-MM-dd',[Globalization.CultureInfo]::InvariantCulture,[Globalization.DateTimeStyles]::None,[ref]$approvalDate)) {
  throw 'ApprovalDate must be a valid ISO date (YYYY-MM-DD).'
 }
 foreach($field in @('SensitivityReview','SecretsReview','ScopeReview')) {
  if([string]$approval.$field -ne 'PASSED'){throw "Release review is incomplete or failed: $field"}
 }
 if($draft.Status -ne 'DRAFT - NOT APPROVED FOR VERSION CONTROL' -or $draft.SourceCommitSha -notmatch '^[0-9a-f]{40}$') {
  throw 'Draft manifest status or source commit SHA is invalid.'
 }
 $expectedByPath=@{}
 foreach($file in @($draft.PackageFiles)) {
  if([System.IO.Path]::IsPathRooted([string]$file.Path) -or [string]$file.Path -match '(^|/)\.\.(?:/|$)'){throw 'Draft manifest contains a non-relative or unsafe path.'}
  if([string]$file.Sha256 -notmatch '^[0-9a-f]{64}$'){throw 'Draft manifest contains an invalid SHA-256 digest.'}
  $expectedByPath[[string]$file.Path]=[string]$file.Sha256
 }
 $requiredPaths=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 foreach($requiredPath in $requiredPaths){if(-not $expectedByPath.ContainsKey($requiredPath)){throw "Draft package is incomplete: $requiredPath"}}
 $actualFiles=@(Get-ChildItem -LiteralPath $stagePath -File -Recurse | Where-Object {$_.Name -notin @('approval.json','draft-manifest.json')} | ForEach-Object {$_.FullName})
 $actualRecords=@(Get-Week1ReleaseFileRecords -BasePath $stagePath -Paths $actualFiles)
 if($actualRecords.Count -ne $expectedByPath.Count){throw 'Staged release file set changed after draft creation.'}
 foreach($actual in $actualRecords) {
  if(-not $expectedByPath.ContainsKey($actual.Path) -or $expectedByPath[$actual.Path] -ne $actual.Sha256){throw "Staged release content hash mismatch: $($actual.Path)"}
 }
 $releaseParent=Join-Path $RepositoryRoot 'evidence/releases/week1'
 $destination=Join-Path $releaseParent $ReleaseId
 if(Test-Path -LiteralPath $destination){throw "Release destination already exists and is immutable: $ReleaseId"}
 if(-not(Test-Path -LiteralPath $releaseParent)){New-Item -ItemType Directory -Path $releaseParent -Force | Out-Null}
 $temporaryDestination=Join-Path $releaseParent ('.'+$ReleaseId+'.publishing')
 if(Test-Path -LiteralPath $temporaryDestination){throw 'A previous incomplete publishing directory exists; inspect it before retrying.'}
 New-Item -ItemType Directory -Path $temporaryDestination -Force | Out-Null
 try {
  foreach($directory in @('input','reports','test-results')) {
   Copy-Item -LiteralPath (Join-Path $stagePath $directory) -Destination $temporaryDestination -Recurse
  }
  Copy-Item -LiteralPath (Join-Path $stagePath 'manifest.json') -Destination (Join-Path $temporaryDestination 'manifest.json')
  Copy-Item -LiteralPath $approvalPath -Destination (Join-Path $temporaryDestination 'approval.json')
  $approvalHash=(Get-FileHash -LiteralPath (Join-Path $temporaryDestination 'approval.json') -Algorithm SHA256).Hash.ToLowerInvariant()
  [pscustomobject]@{
   ReleaseId=$ReleaseId
   Status='APPROVED FOR VERSION CONTROL'
   ReleasedAt=(Get-Date).ToString('o')
   SourceCommitSha=$draft.SourceCommitSha
   RunnerVersion=$draft.RunnerVersion
   PackageFiles=@($draft.PackageFiles)
   ApprovalFile='approval.json'
   ApprovalFileSha256=$approvalHash
   Approval=[pscustomobject]@{
    Reviewer=[string]$approval.Reviewer
    ApprovalReference=[string]$approval.ApprovalReference
    ApprovalDate=[string]$approval.ApprovalDate
    SensitivityReview=[string]$approval.SensitivityReview
    SecretsReview=[string]$approval.SecretsReview
    ScopeReview=[string]$approval.ScopeReview
    Decision=[string]$approval.Decision
   }
  } | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $temporaryDestination 'release-manifest.json') -Encoding UTF8
  Move-Item -LiteralPath $temporaryDestination -Destination $destination
 } catch {
  if(Test-Path -LiteralPath $temporaryDestination){Remove-Item -LiteralPath $temporaryDestination -Recurse -Force}
  throw
 }
 Write-Host "Published reviewed evidence release $ReleaseId under evidence/releases/week1."
}
) {
  throw 'ReleaseId must match W1-YYYYMMDD-ALPHANUMERIC (3-12 characters).'
 }
 $releaseDate=[datetime]::MinValue
 if(-not [datetime]::TryParseExact($ReleaseId.Substring(3,8),'yyyyMMdd',[Globalization.CultureInfo]::InvariantCulture,[Globalization.DateTimeStyles]::None,[ref]$releaseDate)) {
  throw 'ReleaseId must contain a valid calendar date.'
 }
}
function Get-Week1ReleaseFileRecords([string]$BasePath,[string[]]$Paths) {
 $baseFull=[System.IO.Path]::GetFullPath($BasePath).TrimEnd([char[]]@('\','/'))
 $rootPrefix=$baseFull+[System.IO.Path]::DirectorySeparatorChar
 $records=New-Object System.Collections.Generic.List[object]
 foreach($path in $Paths) {
  if(-not(Test-Path -LiteralPath $path -PathType Leaf)){throw "Release package file is missing: $path"}
  $fullPath=[System.IO.Path]::GetFullPath($path)
  if(-not $fullPath.StartsWith($rootPrefix,[System.StringComparison]::OrdinalIgnoreCase)) {
   throw 'Release package contains a file outside its staging directory.'
  }
  $relative=$fullPath.Substring($rootPrefix.Length).Replace('\','/')
  $records.Add([pscustomobject]@{
   Path=$relative
   Sha256=(Get-FileHash -LiteralPath $fullPath -Algorithm SHA256).Hash.ToLowerInvariant()
  })
 }
 return $records.ToArray()
}
function New-Week1EvidenceReleaseDraft {
 param(
  [Parameter(Mandatory)][string]$WorkspaceRoot,
  [Parameter(Mandatory)][string]$RepositoryRoot,
  [Parameter(Mandatory)][string]$ReleaseId,
  [Parameter(Mandatory)][string]$RunnerVersion
 )
 Assert-Week1ReleaseId $ReleaseId
 $relativeFiles=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 $workspaceManifest=Get-Content -LiteralPath (Join-Path $WorkspaceRoot 'manifest.json') -Raw | ConvertFrom-Json
 if($workspaceManifest.RunnerVersion -ne $RunnerVersion -or $workspaceManifest.SourceCommitSha -notmatch '^[0-9a-f]{40}$') {
  throw 'Workspace manifest is missing the expected runner version or source commit SHA.'
 }
 $stageParent=Join-Path $WorkspaceRoot 'release-staging'
 $stagePath=Join-Path $stageParent $ReleaseId
 if(Test-Path -LiteralPath $stagePath){throw "Release draft already exists and will not be overwritten: $ReleaseId"}
 foreach($relative in $relativeFiles) {
  if(-not(Test-Path -LiteralPath (Join-Path $WorkspaceRoot $relative) -PathType Leaf)){throw "Required release input is missing: $relative"}
 }
 if(-not(Test-Path -LiteralPath $stageParent)){New-Item -ItemType Directory -Path $stageParent -Force | Out-Null}
 New-Item -ItemType Directory -Path $stagePath -Force | Out-Null
 try {
  foreach($relative in $relativeFiles) {
   $source=Join-Path $WorkspaceRoot $relative
   $destination=Join-Path $stagePath $relative
   $destinationParent=Split-Path -Parent $destination
   if(-not(Test-Path -LiteralPath $destinationParent)){New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null}
   Copy-Item -LiteralPath $source -Destination $destination
  }
  $stagedFiles=@($relativeFiles | ForEach-Object {Join-Path $stagePath $_})
  $packageFiles=@(Get-Week1ReleaseFileRecords -BasePath $stagePath -Paths $stagedFiles)
  [pscustomobject]@{
   ReleaseId=$ReleaseId
   Status='DRAFT - NOT APPROVED FOR VERSION CONTROL'
   CreatedAt=(Get-Date).ToString('o')
   SourceCommitSha=$workspaceManifest.SourceCommitSha
   RunnerVersion=$workspaceManifest.RunnerVersion
   PackageFiles=$packageFiles
   Excluded='run.log, temporary backups, and unlisted local files'
  } | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $stagePath 'draft-manifest.json') -Encoding UTF8
  [ordered]@{
   ReleaseId=$ReleaseId
   Decision='NOT APPROVED'
   Reviewer='REQUIRED - named human reviewer'
   ApprovalReference='REQUIRED - traceable approval evidence reference'
   ApprovalDate='YYYY-MM-DD'
   SensitivityReview='NOT COMPLETED'
   SecretsReview='NOT COMPLETED'
   ScopeReview='NOT COMPLETED'
   Notes='Review every packaged file. This draft is local and is not approved for version control.'
  } | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $stagePath 'approval.json') -Encoding UTF8
 } catch {
  if(Test-Path -LiteralPath $stagePath){Remove-Item -LiteralPath $stagePath -Recurse -Force}
  throw
 }
 Write-Host "Created local evidence release draft $ReleaseId. It is not approved for version control."
}
function Publish-Week1EvidenceRelease {
 param(
  [Parameter(Mandatory)][string]$WorkspaceRoot,
  [Parameter(Mandatory)][string]$RepositoryRoot,
  [Parameter(Mandatory)][string]$ReleaseId
 )
 Assert-Week1ReleaseId $ReleaseId
 $stagePath=Join-Path (Join-Path $WorkspaceRoot 'release-staging') $ReleaseId
 $draftManifestPath=Join-Path $stagePath 'draft-manifest.json'
 $approvalPath=Join-Path $stagePath 'approval.json'
 if(-not(Test-Path -LiteralPath $draftManifestPath -PathType Leaf) -or -not(Test-Path -LiteralPath $approvalPath -PathType Leaf)) {
  throw 'Release staging package, draft manifest, or approval record is missing.'
 }
 $draft=Get-Content -LiteralPath $draftManifestPath -Raw | ConvertFrom-Json
 $approval=Get-Content -LiteralPath $approvalPath -Raw | ConvertFrom-Json
 if($draft.ReleaseId -ne $ReleaseId -or $approval.ReleaseId -ne $ReleaseId){throw 'Release ID does not match the staged package and approval record.'}
 if($approval.Decision -ne 'APPROVED FOR VERSION CONTROL'){throw 'Approval decision must be APPROVED FOR VERSION CONTROL.'}
 foreach($field in @('Reviewer','ApprovalReference')) {
  $value=[string]$approval.$field
  if([string]::IsNullOrWhiteSpace($value) -or $value -match '(?i)^(REQUIRED|TBD|TO BE DETERMINED)'){throw "Release approval field is incomplete: $field"}
 }
 $approvalDate=[datetime]::MinValue
 if(-not [datetime]::TryParseExact([string]$approval.ApprovalDate,'yyyy-MM-dd',[Globalization.CultureInfo]::InvariantCulture,[Globalization.DateTimeStyles]::None,[ref]$approvalDate)) {
  throw 'ApprovalDate must be a valid ISO date (YYYY-MM-DD).'
 }
 foreach($field in @('SensitivityReview','SecretsReview','ScopeReview')) {
  if([string]$approval.$field -ne 'PASSED'){throw "Release review is incomplete or failed: $field"}
 }
 if($draft.Status -ne 'DRAFT - NOT APPROVED FOR VERSION CONTROL' -or $draft.SourceCommitSha -notmatch '^[0-9a-f]{40}$') {
  throw 'Draft manifest status or source commit SHA is invalid.'
 }
 $expectedByPath=@{}
 foreach($file in @($draft.PackageFiles)) {
  if([System.IO.Path]::IsPathRooted([string]$file.Path) -or [string]$file.Path -match '(^|/)\.\.(?:/|$)'){throw 'Draft manifest contains a non-relative or unsafe path.'}
  if([string]$file.Sha256 -notmatch '^[0-9a-f]{64}$'){throw 'Draft manifest contains an invalid SHA-256 digest.'}
  $expectedByPath[[string]$file.Path]=[string]$file.Sha256
 }
 $requiredPaths=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 foreach($requiredPath in $requiredPaths){if(-not $expectedByPath.ContainsKey($requiredPath)){throw "Draft package is incomplete: $requiredPath"}}
 $actualFiles=@(Get-ChildItem -LiteralPath $stagePath -File -Recurse | Where-Object {$_.Name -notin @('approval.json','draft-manifest.json')} | ForEach-Object {$_.FullName})
 $actualRecords=@(Get-Week1ReleaseFileRecords -BasePath $stagePath -Paths $actualFiles)
 if($actualRecords.Count -ne $expectedByPath.Count){throw 'Staged release file set changed after draft creation.'}
 foreach($actual in $actualRecords) {
  if(-not $expectedByPath.ContainsKey($actual.Path) -or $expectedByPath[$actual.Path] -ne $actual.Sha256){throw "Staged release content hash mismatch: $($actual.Path)"}
 }
 $releaseParent=Join-Path $RepositoryRoot 'evidence/releases/week1'
 $destination=Join-Path $releaseParent $ReleaseId
 if(Test-Path -LiteralPath $destination){throw "Release destination already exists and is immutable: $ReleaseId"}
 if(-not(Test-Path -LiteralPath $releaseParent)){New-Item -ItemType Directory -Path $releaseParent -Force | Out-Null}
 $temporaryDestination=Join-Path $releaseParent ('.'+$ReleaseId+'.publishing')
 if(Test-Path -LiteralPath $temporaryDestination){throw 'A previous incomplete publishing directory exists; inspect it before retrying.'}
 New-Item -ItemType Directory -Path $temporaryDestination -Force | Out-Null
 try {
  foreach($directory in @('input','reports','test-results')) {
   Copy-Item -LiteralPath (Join-Path $stagePath $directory) -Destination $temporaryDestination -Recurse
  }
  Copy-Item -LiteralPath (Join-Path $stagePath 'manifest.json') -Destination (Join-Path $temporaryDestination 'manifest.json')
  Copy-Item -LiteralPath $approvalPath -Destination (Join-Path $temporaryDestination 'approval.json')
  $approvalHash=(Get-FileHash -LiteralPath (Join-Path $temporaryDestination 'approval.json') -Algorithm SHA256).Hash.ToLowerInvariant()
  [pscustomobject]@{
   ReleaseId=$ReleaseId
   Status='APPROVED FOR VERSION CONTROL'
   ReleasedAt=(Get-Date).ToString('o')
   SourceCommitSha=$draft.SourceCommitSha
   RunnerVersion=$draft.RunnerVersion
   PackageFiles=@($draft.PackageFiles)
   ApprovalFile='approval.json'
   ApprovalFileSha256=$approvalHash
   Approval=[pscustomobject]@{
    Reviewer=[string]$approval.Reviewer
    ApprovalReference=[string]$approval.ApprovalReference
    ApprovalDate=[string]$approval.ApprovalDate
    SensitivityReview=[string]$approval.SensitivityReview
    SecretsReview=[string]$approval.SecretsReview
    ScopeReview=[string]$approval.ScopeReview
    Decision=[string]$approval.Decision
   }
  } | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $temporaryDestination 'release-manifest.json') -Encoding UTF8
  Move-Item -LiteralPath $temporaryDestination -Destination $destination
 } catch {
  if(Test-Path -LiteralPath $temporaryDestination){Remove-Item -LiteralPath $temporaryDestination -Recurse -Force}
  throw
 }
 Write-Host "Published reviewed evidence release $ReleaseId under evidence/releases/week1."
}
