[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path,
    [string]$OutputPath = 'artifacts/week1-evidence',
    [switch]$InitializeOnly,
    [switch]$SkipSyntheticTests,
    [switch]$CreateReleaseDraft,
    [switch]$PromoteRelease,
    [string]$ReleaseId
)
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$script:RepositoryRoot = [System.IO.Path]::GetFullPath($RepositoryRoot)
$RepositoryRoot = $script:RepositoryRoot
$script:SourceRepositoryRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$script:TemplateDir = Join-Path $script:SourceRepositoryRoot 'docs/engineering/evidence-templates/week1'
$script:RunnerVersion = '1.3.0'
$script:Root = Join-Path $script:RepositoryRoot $OutputPath
$script:InputDir = Join-Path $script:Root 'input'
$script:ReportDir = Join-Path $script:Root 'reports'
$script:TestDir = Join-Path $script:Root 'test-results'
$script:LogLines = New-Object System.Collections.Generic.List[string]
$script:SpecFiles = @(
 'J01_ACCEPTANCE_TEST_SPEC.md','J02_ACCEPTANCE_TEST_SPEC.md',
 'J03_ACCEPTANCE_TEST_SPEC.md','J04_ACCEPTANCE_TEST_SPEC.md',
 'J05_ACCEPTANCE_TEST_SPEC.md','J06_ACCEPTANCE_TEST_SPEC.md'
)

function Get-WorkspaceRelativePath([string]$Path) {
 $fullPath=[System.IO.Path]::GetFullPath($Path)
 $rootPrefix=$script:Root.TrimEnd([char[]]@('\','/'))+[System.IO.Path]::DirectorySeparatorChar
 if(-not $fullPath.StartsWith($rootPrefix,[System.StringComparison]::OrdinalIgnoreCase)) {
  throw "Path is outside the evidence workspace: $Path"
 }
 return $fullPath.Substring($rootPrefix.Length).Replace('\','/')
}
function Get-FileHashRecords([string[]]$Paths) {
 $records=New-Object System.Collections.Generic.List[object]
 foreach($path in $Paths) {
  if(-not(Test-Path -LiteralPath $path -PathType Leaf)){throw "Expected file for hashing was not found: $path"}
  $records.Add([pscustomobject]@{
   Path=(Get-WorkspaceRelativePath $path)
   Sha256=(Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
  })
 }
 return $records.ToArray()
}
function Get-SourceCommitSha {
 try {
  $commit = & git -C $script:SourceRepositoryRoot rev-parse HEAD 2>$null
  if($LASTEXITCODE -eq 0 -and -not [string]::IsNullOrWhiteSpace(($commit -join '').Trim())) {
   return ($commit -join '').Trim()
  }
 } catch {}
 return $null
}
function Write-Log([string]$Message,[string]$Level='INFO') {
 $safeMessage=$Message
 foreach($localRoot in @($script:Root,$script:RepositoryRoot,$script:SourceRepositoryRoot)) {
  if(-not [string]::IsNullOrWhiteSpace($localRoot)) {
   $safeMessage=$safeMessage.Replace($localRoot,'<local-path>')
  }
 }
 $line='{0} [{1}] {2}' -f (Get-Date -Format 'yyyy-MM-ddTHH:mm:ssK'),$Level,$safeMessage
 $script:LogLines.Add($line); Write-Host $line
}
function Ensure-Dir([string]$Path) {
 if(-not(Test-Path -LiteralPath $Path)){New-Item -ItemType Directory -Path $Path -Force | Out-Null}
}
function Seed-Csv([string]$Path,[object[]]$Rows,[string[]]$Headers) {
 if(Test-Path -LiteralPath $Path){Write-Log "Preserving existing input $Path";return}
 $templatePath=Join-Path $script:TemplateDir ([System.IO.Path]::GetFileName($Path))
 if(-not(Test-Path -LiteralPath $templatePath -PathType Leaf)){throw "Canonical CSV template is missing: $([System.IO.Path]::GetFileName($Path))"}
 $headerLine=Get-Content -LiteralPath $templatePath -TotalCount 1
 if([string]::IsNullOrWhiteSpace($headerLine)){throw "Canonical CSV template has no header: $([System.IO.Path]::GetFileName($Path))"}
 $templateHeaders=@($headerLine.Split(','))
 if($templateHeaders.Count -ne @($templateHeaders | Select-Object -Unique).Count -or @($templateHeaders | Where-Object {[string]::IsNullOrWhiteSpace($_)}).Count -gt 0) {
  throw "Canonical CSV template has duplicate or empty columns: $([System.IO.Path]::GetFileName($Path))"
 }
 $headerDifferences=@(Compare-Object -ReferenceObject $Headers -DifferenceObject $templateHeaders)
 if($headerDifferences.Count -gt 0) {
  throw "Runner seed schema does not match canonical template: $([System.IO.Path]::GetFileName($Path))"
 }
 if($Rows.Count -gt 0) {
  $rowHeaders=@($Rows[0].PSObject.Properties.Name)
  $rowDifferences=@(Compare-Object -ReferenceObject $rowHeaders -DifferenceObject $templateHeaders)
  if($rowDifferences.Count -gt 0) {
   throw "Runner seed fields do not match canonical template: $([System.IO.Path]::GetFileName($Path))"
  }
  $orderedRows=@($Rows | Select-Object -Property $templateHeaders)
  $orderedRows | Export-Csv -LiteralPath $Path -NoTypeInformation -Encoding UTF8
 } else {
  Copy-Item -LiteralPath $templatePath -Destination $Path
 }
 Write-Log "Created input from canonical template: $([System.IO.Path]::GetFileName($Path))"
}
function Read-Csv([string]$Name) {
 $path=Join-Path $script:InputDir $Name
 if(Test-Path -LiteralPath $path){return @(Import-Csv -LiteralPath $path)}
 return @()
}
function Get-Field($Object,[string]$Name,[string]$Default='') {
 if($null -eq $Object){return $Default}
 $property=$Object.PSObject.Properties[$Name]
 if($null -eq $property -or $null -eq $property.Value){return $Default}
 return [string]$property.Value
}

function Initialize-Workspace {
 Ensure-Dir $script:Root;Ensure-Dir $script:InputDir;Ensure-Dir $script:ReportDir;Ensure-Dir $script:TestDir

 $owners=@(
  [pscustomobject]@{Role='Product owner';Journey='Cross-cutting';Name='TBD';Accountability='Product scope, policy decisions and gate acceptance';Authority='Product-owner authority only';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='D-048; no legal, finance or operational authority inferred.'},
  [pscustomobject]@{Role='Buyer journey operations lead';Journey='J-01/J-03';Name='TBD';Accountability='Buyer discovery and RFQ operations';Authority='Operational recommendation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Confirm capacity and delegation.'},
  [pscustomobject]@{Role='Supplier onboarding and review lead';Journey='J-02';Name='TBD';Accountability='Supplier evidence and review workflow';Authority='Within approved supplier policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Review and moderation are separate.'},
  [pscustomobject]@{Role='Global Trade and Live operations lead';Journey='J-04';Name='TBD';Accountability='Event coordination and trade records';Authority='Within approved event/trade policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No recording/provider authority.'},
  [pscustomobject]@{Role='Business Hub services lead';Journey='J-05';Name='TBD';Accountability='Service catalogue, capacity, quotations and delivery';Authority='Within approved commercial delegation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No pricing/spending authority inferred.'},
  [pscustomobject]@{Role='Staff operations and support lead';Journey='J-06';Name='TBD';Accountability='Staff queues, assignments, support and escalation';Authority='Within approved staff policy';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No broad privileged access.'},
  [pscustomobject]@{Role='Architecture and security reviewer';Journey='Cross-cutting';Name='TBD - qualified reviewer';Accountability='Architecture, threat model, tenancy and security';Authority='Specialist review/advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Record qualification, scope and conflicts.'},
  [pscustomobject]@{Role='Privacy/data-protection adviser';Journey='Cross-cutting';Name='TBD - qualified adviser';Accountability='Data roles, transfers, retention and incident review';Authority='Specialist advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Identify applicable jurisdictions.'},
  [pscustomobject]@{Role='Ugandan legal/company-secretarial adviser';Journey='Cross-cutting';Name='TBD - qualified adviser';Accountability='Entity, authority, terms, IP/brand, trade and regulatory review';Authority='Qualified legal advice';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='No incorporation or legal clearance inferred.'},
  [pscustomobject]@{Role='Finance and tax reviewer';Journey='Cross-cutting';Name='TBD - qualified reviewer';Accountability='Cost model, cash flow, tax, FX and commercial assumptions';Authority='Finance/tax review';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Separate estimates from quotations.'},
  [pscustomobject]@{Role='Market research lead';Journey='J-01 to J-05';Name='TBD';Accountability='Buyer/supplier interviews, demand and category evidence';Authority='Research recommendation';Availability='Unconfirmed';Status='Needs confirmation';EvidenceRef='';DueDate='';Notes='Record consent, date, sample and method.'}
 )
 $owners | ForEach-Object { $_ | Add-Member -NotePropertyName ConflictCheck -NotePropertyValue 'Unconfirmed' }
 Seed-Csv (Join-Path $script:InputDir 'owners.csv') $owners @('Role','Journey','Name','Accountability','Authority','Availability','Status','ConflictCheck','EvidenceRef','DueDate','Notes')

 $evidence=@(
  [pscustomobject]@{Id='EV-MKT-001';Stream='Market';Description='Ugandan buyer discovery';Required='Dated consented interviews, segment, need, frequency, alternatives and confidence';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-051/D-052/D-072';DueDate='';Notes='No demand inferred from strategy.'},
  [pscustomobject]@{Id='EV-MKT-002';Stream='Market';Description='China corridor supplier availability';Required='Traceable supplier longlist, capability, export experience and evidence feasibility';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-051/D-052/D-053/D-072';DueDate='';Notes='Directory entry is not verification.'},
  [pscustomobject]@{Id='EV-CAT-001';Stream='Category';Description='Category risk/evidence matrix';Required='Product scope, applicable controls, documents, logistics, capacity and qualified review';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-053/D-054';DueDate='';Notes='No category opening.'},
  [pscustomobject]@{Id='EV-CAT-002';Stream='Category';Description='Pilot category selection rationale';Required='Demand, supply, comparability, repeat purchase, risk and support capacity';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-072';DueDate='';Notes='Candidates only.'},
  [pscustomobject]@{Id='EV-BUD-001';Stream='Budget';Description='Three-scenario six-month re-cost';Required='Pilot/base/expanded scenarios, sourced line items, cash timing, taxes, FX and contingency';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-073';DueDate='';Notes='USD 5,500 is a historical estimate, not a quote or validated budget.'},
  [pscustomobject]@{Id='EV-BUD-002';Stream='Capacity';Description='Role/skill availability';Required='Named owners, availability, skill coverage, shadow labour and gaps';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-048/D-073';DueDate='';Notes='Unpaid labour is not free capacity.'},
  [pscustomobject]@{Id='EV-PRO-001';Stream='Provider';Description='Identity/authentication candidates';Required='Candidate comparison, mandatory gates, security/privacy/location/support/exit/TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='No account or data submission.'},
  [pscustomobject]@{Id='EV-PRO-002';Stream='Provider';Description='Hosting/infrastructure candidates';Required='Security, resilience, region, control, portability, usage and TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='No provisioning.'},
  [pscustomobject]@{Id='EV-PRO-003';Stream='Provider';Description='Database/data-access candidates';Required='Ownership, access, backup/restore, integrity, portability and TCO';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-074';DueDate='';Notes='Synthetic data only.'},
  [pscustomobject]@{Id='EV-PRO-004';Stream='Provider';Description='Storage/backup/recovery candidates';Required='Encryption, location, lifecycle, restore, portability and deletion';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-070/D-074';DueDate='';Notes='No restricted data in trials.'},
  [pscustomobject]@{Id='EV-PRO-005';Stream='Provider';Description='Managed video/event moderation candidates';Required='Access, region, privacy, moderation, recording defaults, resilience and exit';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-062/D-063/D-074';DueDate='';Notes='No recording/live event commitment.'},
  [pscustomobject]@{Id='EV-PRO-006';Stream='Provider';Description='Notification/email candidates';Required='Delivery, minimisation, security, region, subprocessors, failure and exit';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-069/D-074';DueDate='';Notes='No provider selected.'},
  [pscustomobject]@{Id='EV-LEG-001';Stream='Legal';Description='Ugandan entity/governance/contracting authority';Required='Qualified written advice and verified corporate/authority records where applicable';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-075';DueDate='';Notes='Do not imply incorporation.'},
  [pscustomobject]@{Id='EV-LEG-002';Stream='Brand/IP';Description='Global Tradeshift brand/IP permission';Required='Written permission or approved positioning from authorised global brand/legal contact';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-075';DueDate='';Notes='Concept subject to global approval.'},
  [pscustomobject]@{Id='EV-LEG-003';Stream='Privacy';Description='Data protection and cross-border transfer review';Required='Data map, roles, purposes, notices, transfer, retention and incident controls';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-070/D-075';DueDate='';Notes='Qualified jurisdiction-specific advice.'},
  [pscustomobject]@{Id='EV-LEG-004';Stream='Legal/trade';Description='Commercial, tax, trade and category review';Required='Scoped advice on terms, e-invoicing/tax, supplier claims, goods and corridor';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-052/D-066/D-075';DueDate='';Notes='No compliance declaration.'},
  [pscustomobject]@{Id='EV-SEC-001';Stream='Security';Description='Threat model, tenancy/RBAC and data-flow design';Required='Approved architecture, trust boundaries, abuse cases, access matrix and mitigations';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-049/D-050/D-057/D-058';DueDate='';Notes='No implementation test inferred.'},
  [pscustomobject]@{Id='EV-OPS-001';Stream='Operations';Description='Queue, moderation, support and incident coverage';Required='Named staff, rota, SOPs, escalation and exercise records';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-055/D-056/D-068/D-071';DueDate='';Notes='No SLA inferred.'},
  [pscustomobject]@{Id='EV-QA-001';Stream='Quality';Description='Non-production test environment and acceptance execution';Required='Approved environment, synthetic fixtures, logs, defects and reviewer sign-off';Source='';SourceDate='';Confidence='';Reviewer='';Owner='';Status='Not started';Decision='D-048 to D-071';DueDate='';Notes='Runner harness is not product acceptance.'}
 )
 Seed-Csv (Join-Path $script:InputDir 'evidence-register.csv') $evidence @('Id','Stream','Description','Required','Source','SourceDate','Confidence','Reviewer','Owner','Status','Decision','DueDate','Notes')

 $backlog=@(
  [pscustomobject]@{Id='W1-EV-001';Priority='P0';Journey='Cross-cutting';Work='Confirm named functional and specialist owners';DependsOn='';OwnerRole='Product owner';Acceptance='Name, authority, availability, conflicts and due date recorded';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-002';Priority='P0';Journey='All six';Work='Approve six-journey execution backlog and dependency graph';DependsOn='W1-EV-001';OwnerRole='Product owner';Acceptance='Prioritised owner-assigned backlog and acceptance criteria';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-003';Priority='P0';Journey='Cross-cutting';Work='Consolidate risks, dependencies and mitigation ownership';DependsOn='W1-EV-001';OwnerRole='Delivery lead';Acceptance='Risk owner, severity, mitigation, due date and evidence';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-004';Priority='P0';Journey='J-01/J-03';Work='Conduct Uganda buyer demand discovery';DependsOn='W1-EV-001';OwnerRole='Market research lead';Acceptance='Dated consented research and demand evidence';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-005';Priority='P0';Journey='J-02/J-04';Work='Validate China supplier availability and category fit';DependsOn='W1-EV-004';OwnerRole='Market research lead';Acceptance='Traceable supplier/category evidence and limitations';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-006';Priority='P0';Journey='J-02';Work='Complete category evidence and moderation controls';DependsOn='W1-EV-005';OwnerRole='Supplier review lead';Acceptance='Category matrix, SOP, capacity and specialist review';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-007';Priority='P0';Journey='Cross-cutting';Work='Obtain qualified company, brand, privacy, tax and trade advice';DependsOn='W1-EV-001';OwnerRole='Legal/privacy advisers';Acceptance='Scoped written advice, source/date and open issues';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-008';Priority='P0';Journey='Cross-cutting';Work='Complete provider category due diligence';DependsOn='W1-EV-007';OwnerRole='Architecture/security reviewer';Acceptance='Mandatory gates, candidate comparison and TCO';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-009';Priority='P0';Journey='Cross-cutting';Work='Complete three-scenario budget and capacity re-cost';DependsOn='W1-EV-001';OwnerRole='Finance/tax reviewer';Acceptance='Sourced costs, cash flow, capacity, FX and tax';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-010';Priority='P0';Journey='J-01/J-02/J-03/J-06';Work='Approve identity, organisation, tenancy and role architecture';DependsOn='W1-EV-007';OwnerRole='Architecture/security reviewer';Acceptance='Domain model, permissions, threat model and negative-test design';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-011';Priority='P0';Journey='All six';Work='Map acceptance scenarios to decisions, owners and evidence';DependsOn='W1-EV-001';OwnerRole='Quality lead';Acceptance='All J01-J06 scenarios trace to decisions and test status';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-012';Priority='P0';Journey='All six';Work='Execute approved synthetic product acceptance tests';DependsOn='W1-EV-010;W1-EV-011';OwnerRole='Quality lead';Acceptance='Approved non-production run, logs, defects and reviewer';Status='Not started';EvidenceRef=''},
  [pscustomobject]@{Id='W1-EV-013';Priority='P0';Journey='Cross-cutting';Work='Prepare Week 1 package for product-owner review';DependsOn='W1-EV-002;W1-EV-003;W1-EV-006;W1-EV-007;W1-EV-008;W1-EV-009;W1-EV-012';OwnerRole='Product owner';Acceptance='Evidence linked and explicit accept/defer/rework recorded';Status='Not started';EvidenceRef=''}
 )
 Seed-Csv (Join-Path $script:InputDir 'prioritized-backlog.csv') $backlog @('Id','Priority','Journey','Work','DependsOn','OwnerRole','Acceptance','Status','EvidenceRef')

 $risks=@(
  [pscustomobject]@{Id='RSK-W1-001';Category='Governance';Description='Named owners and capacity not confirmed';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Confirm accountable people, authority, conflicts and availability';Dependency='W1-EV-001';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-002';Category='Market';Description='Buyer demand and repeat-purchase assumptions unvalidated';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Conduct dated buyer discovery and quantify confidence';Dependency='W1-EV-004';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-003';Category='Supply';Description='Supplier availability and evidence feasibility unvalidated';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Build traceable supplier/category evidence; separate claims from verification';Dependency='W1-EV-005';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-004';Category='Legal/trade';Description='Entity, category, tax and trade applicability need qualified advice';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Obtain scoped written advice before category/pilot commitment';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-005';Category='Privacy';Description='Data roles, cross-border transfers and retention not cleared';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Map flows and obtain qualified privacy review; unknown fails closed';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-006';Category='Security';Description='Detailed tenancy/RBAC and threat model not approved';Likelihood='Medium';Impact='Critical';Severity='Critical';Owner='';Mitigation='Approve object-level access design and cross-tenant negative tests';Dependency='W1-EV-010';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-007';Category='Provider';Description='Provider security/privacy/resilience/exit gates remain unknown';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Evaluate candidates with D-074; unknown is not pass';Dependency='W1-EV-008';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-008';Category='Financial';Description='Historical USD 5,500 estimate may not fund expanded scope';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Complete three-scenario bottom-up re-cost and capacity model';Dependency='W1-EV-009';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-009';Category='Operations';Description='Moderation, support, queue and incident coverage not evidenced';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Confirm staffing, SOPs, escalation and exercises';Dependency='W1-EV-001';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-010';Category='Quality';Description='Acceptance specs exist but product execution evidence is absent';Likelihood='High';Impact='High';Severity='High';Owner='';Mitigation='Approve non-production environment and execute product suite';Dependency='W1-EV-012';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-011';Category='Brand/IP';Description='Global brand/IP permission not confirmed';Likelihood='Medium';Impact='High';Severity='High';Owner='';Mitigation='Obtain written authorised brand/legal decision';Dependency='W1-EV-007';Status='Open';EvidenceRef=''},
  [pscustomobject]@{Id='RSK-W1-012';Category='Schedule';Description='Six-month scope may exceed available delivery capacity';Likelihood='High';Impact='High';Severity='Critical';Owner='';Mitigation='Reconcile critical path, skills and scenario-based scope options';Dependency='W1-EV-009';Status='Open';EvidenceRef=''}
 )
 Seed-Csv (Join-Path $script:InputDir 'risk-register.csv') $risks @('Id','Category','Description','Likelihood','Impact','Severity','Owner','Mitigation','Dependency','Status','EvidenceRef')

 $providerRows=@(foreach($category in @('Identity/authentication','Hosting/infrastructure','Database/data access','File storage/backup/recovery','Managed video/event moderation','Notifications/email','Payments/FX - conditional scope only')) {
  [pscustomobject]@{Category=$category;Candidate='';Source='';SourceDate='';Region='';Security='Unknown';Privacy='Unknown';LegalContract='Unknown';DataOwnership='Unknown';Resilience='Unknown';BackupRecovery='Unknown';PortabilityExit='Unknown';Support='Unknown';TCO='';Reviewer='';Confidence='';Decision='Not evaluated';Notes='D-074: unknown mandatory gates cannot pass. No account, contract, provisioning or data submission.'}
 })
 Seed-Csv (Join-Path $script:InputDir 'provider-assessments.csv') $providerRows @('Category','Candidate','Source','SourceDate','Region','Security','Privacy','LegalContract','DataOwnership','Resilience','BackupRecovery','PortabilityExit','Support','TCO','Reviewer','Confidence','Decision','Notes')
 Seed-Csv (Join-Path $script:InputDir 'market-research.csv') @() @('ResearchId','Segment','Country','Category','ParticipantType','Method','Date','ConsentRecorded','NeedObserved','CurrentAlternative','PurchaseFrequency','IndicativeVolume','SourceRef','Confidence','Researcher','Notes')
 Seed-Csv (Join-Path $script:InputDir 'budget-lines.csv') @() @('LineId','Scenario','Deliverable','Month','CostType','RoleOrProvider','Quantity','Unit','Rate','Currency','TaxFees','Contingency','FXAssumption','CashTiming','SourceType','SourceRef','SourceDate','Confidence','Owner','Notes')
 Seed-Csv (Join-Path $script:InputDir 'legal-reviews.csv') @() @('ReviewId','Jurisdiction','Topic','Question','QualifiedAdviser','Qualification','EngagementScope','WrittenAdviceRef','AdviceDate','Applicability','OpenIssue','RiskRating','Owner','Status','Notes')
 Write-Log 'Templates initialized. Existing evidence files were preserved.'
}

function Get-Traceability {
 $journeyNames=@{
  J01='Public discovery, identity and organisation access'
  J02='Supplier onboarding, evidence, review and publication'
  J03='Buyer RFQ, supplier invitation and quotation lifecycle'
  J04='Tradeshift Live demonstrations and trade coordination'
  J05='Business Hub managed services and delivery'
  J06='Staff review, moderation, support and audit'
 }
 $decisionRefs=@{
  J01='D-048;D-049;D-050;D-058;D-069;D-070'
  J02='D-053;D-054;D-055;D-056;D-057;D-058'
  J03='D-059;D-060;D-061;D-064;D-069'
  J04='D-062;D-063;D-064;D-058'
  J05='D-065;D-066;D-067;D-068;D-071'
  J06='D-048;D-049;D-056;D-057;D-058;D-068;D-071'
 }
 $rows=New-Object System.Collections.Generic.List[object]
 foreach($file in $script:SpecFiles) {
  $journey=$file.Substring(0,3)
  $path=Join-Path $RepositoryRoot (Join-Path 'docs/product' $file)
  if(-not(Test-Path -LiteralPath $path)){throw "Missing acceptance specification: $file"}
  foreach($line in (Get-Content -LiteralPath $path)) {
   if($line -match '^\|\s*(J0[1-6]-AT-\d{3})\s*\|') {
    $clean=$line.Trim() -replace '^\|','' -replace '\|$',''
    $cells=@($clean.Split('|') | ForEach-Object {$_.Trim()})
    if($cells.Count -lt 3){continue}
    $sourceStatus=if($cells.Count -ge 4){$cells[-1]}else{''}
    $classification='Review required'
    if($sourceStatus -match '(?i)blocked'){$classification='Blocked by policy/dependency'}
    elseif($sourceStatus -match '(?i)policy-dependent'){$classification='Policy-dependent'}
    elseif($sourceStatus -match '(?i)invariant'){$classification='Invariant candidate'}
    $rows.Add([pscustomobject]@{TestId=$cells[0];Journey=$journey;JourneyName=$journeyNames[$journey];Scenario=$cells[1];ExpectedResult=$cells[2];SourceStatus=$sourceStatus;DecisionRefs=$decisionRefs[$journey];Classification=$classification;ProductExecutionStatus='Not executed';ExecutionEvidence='';Reviewer='';Notes='Specification-derived only; runner harness is not product execution.'})
   }
  }
 }
 return $rows.ToArray()
}

function Invoke-SyntheticHarness {
 $results=New-Object System.Collections.Generic.List[object]
 function Add-HarnessResult([string]$Id,[string]$Description,[bool]$Passed,[string]$Evidence) {
  $results.Add([pscustomobject]@{TestId=$Id;TestType='Synthetic governance harness only';Description=$Description;Result=$(if($Passed){'PASS'}else{'FAIL'});Evidence=$Evidence;ProductAcceptanceEvidence='No'})
 }
 $records=@([pscustomobject]@{Id='REC-A';Org='ORG-A'},[pscustomobject]@{Id='REC-B';Org='ORG-B'})
 $orgA=@($records | Where-Object {$_.Org -eq 'ORG-A'})
 Add-HarnessResult 'HARNESS-001' 'Tenant filter excludes other organisation records' (($orgA.Count -eq 1) -and ($orgA[0].Id -eq 'REC-A')) 'Synthetic ORG-A query excludes ORG-B.'
 $auditor=@('ReadAudit');$writes=@('Create','Update','Delete','Approve','Publish','AcceptQuote')
 $forbidden=@($writes | Where-Object {$auditor -contains $_})
 Add-HarnessResult 'HARNESS-002' 'Auditor role has no write or operational permissions' ($forbidden.Count -eq 0) 'Read-only synthetic permission set.'
 $versions=@('Q-01-v1','Q-01-v2')
 Add-HarnessResult 'HARNESS-003' 'Quotation versions retain distinct identifiers' (($versions.Count -eq 2) -and ($versions[0] -ne $versions[1])) 'Two synthetic immutable version labels.'
 $events=@{};$events['RETRY-KEY']='CREATED';$events['RETRY-KEY']='CREATED'
 Add-HarnessResult 'HARNESS-004' 'Duplicate idempotency key maps to one logical event' ($events.Count -eq 1) 'One key remains after simulated retry.'
 $recordingDefault=$false
 Add-HarnessResult 'HARNESS-005' 'Recording is disabled by default' ($recordingDefault -eq $false) 'Synthetic default flag false.'
 $audit=New-Object System.Collections.Generic.List[string];$audit.Add('CREATE|REC-A|ACTOR-A');$before=$audit.Count
 $mutationRejected=$true;$after=$audit.Count
 Add-HarnessResult 'HARNESS-006' 'Append-only audit fixture retains original event count' ($mutationRejected -and ($before -eq $after)) 'Rejected mutation leaves synthetic audit history unchanged.'
 $gateStates=@{Security='Unknown';Privacy='Unknown';Legal='Unknown';DataOwnership='Unknown';Resilience='Unknown';Recovery='Unknown';Portability='Unknown'}
 $eligible=@($gateStates.Values | Where-Object {$_ -ne 'Pass'}).Count -eq 0
 Add-HarnessResult 'HARNESS-007' 'Unknown provider mandatory gates fail closed' (-not $eligible) 'Unknown gates do not produce an eligible provider.'
 $source='';$verified=-not [string]::IsNullOrWhiteSpace($source)
 Add-HarnessResult 'HARNESS-008' 'Evidence without source cannot be verified' (-not $verified) 'Blank source remains unverified.'

 $validOwner=[pscustomobject]@{Role='Synthetic owner';Name='Synthetic Named Owner';Authority='Synthetic delegated review only';Availability='Confirmed';Status='Confirmed';ConflictCheck='Completed - no conflict';EvidenceRef='SYNTHETIC-OWNER-EVIDENCE-001';DueDate='2026-12-20'}
 $availabilityCase=$validOwner | Select-Object *
 $availabilityCase.Availability='Unconfirmed'
 $availabilityIssues=@(Get-OwnerConfirmationIssues $availabilityCase)
 Add-HarnessResult 'HARNESS-009' 'Named appointed Product Owner remains appointed with incomplete confirmation evidence' (($availabilityCase.Name -eq 'Synthetic Named Owner') -and ($availabilityCase.Status -eq 'Confirmed') -and ($availabilityIssues -contains 'Availability') -and ((Get-OwnerGapStatus $availabilityCase $availabilityIssues) -eq 'Appointed; confirmation evidence incomplete')) 'Appointment status is preserved while incomplete confirmation evidence remains a gap.'
 $conflictCase=$validOwner | Select-Object *
 $conflictCase.ConflictCheck=''
 $conflictIssues=@(Get-OwnerConfirmationIssues $conflictCase)
 Add-HarnessResult 'HARNESS-010' 'Named owner with missing conflict check remains incomplete' ($conflictIssues -contains 'ConflictCheck') 'Missing conflict-check outcome is detected.'
 $evidenceCase=$validOwner | Select-Object *
 $evidenceCase.EvidenceRef=''
 $evidenceIssues=@(Get-OwnerConfirmationIssues $evidenceCase)
 Add-HarnessResult 'HARNESS-011' 'Named owner with missing evidence reference remains incomplete' ($evidenceIssues -contains 'EvidenceRef') 'Missing appointment/confirmation evidence reference is detected.'
 return $results.ToArray()
}

function Get-DependencyRows($Backlog) {
 $byId=@{}
 foreach($item in $Backlog){$byId[(Get-Field $item 'Id')]=$item}
 $remaining=@{};$dependents=@{};$missing=New-Object System.Collections.Generic.List[string]
 $rows=New-Object System.Collections.Generic.List[object]
 foreach($item in $Backlog) {
  $id=Get-Field $item 'Id'
  $deps=@((Get-Field $item 'DependsOn') -split ';' | ForEach-Object {$_.Trim()} | Where-Object {$_})
  $remaining[$id]=0
  foreach($dep in $deps) {
   if(-not $byId.ContainsKey($dep)){$missing.Add("$id -> $dep")}
   else {
    $remaining[$id]++
    if(-not $dependents.ContainsKey($dep)){$dependents[$dep]=New-Object System.Collections.Generic.List[string]}
    $dependents[$dep].Add($id)
   }
  }
  $unmet=@($deps | Where-Object {$byId.ContainsKey($_) -and (Get-Field $byId[$_] 'Status') -notmatch '^(Complete|Accepted)$'})
  $state=if($unmet.Count -gt 0){'Blocked by prerequisites'}elseif($deps.Count -eq 0){'No prerequisite'}else{'Prerequisites complete'}
  $rows.Add([pscustomobject]@{WorkItemId=$id;DependsOn=($deps -join ';');DependencyStatus=$state;UnmetDependencies=($unmet -join ';');Status=(Get-Field $item 'Status')})
 }
 if($missing.Count -gt 0){throw ('Missing dependency IDs: '+($missing -join ', '))}
 $queue=New-Object System.Collections.Generic.Queue[string]
 foreach($id in $remaining.Keys){if($remaining[$id] -eq 0){$queue.Enqueue($id)}}
 $visited=0
 while($queue.Count -gt 0) {
  $current=$queue.Dequeue();$visited++
  if($dependents.ContainsKey($current)) {
   foreach($child in $dependents[$current]){$remaining[$child]--;if($remaining[$child] -eq 0){$queue.Enqueue($child)}}
  }
 }
 if($visited -ne $Backlog.Count){throw 'Dependency graph contains a cycle.'}
 return $rows.ToArray()
}

function Get-OwnerConfirmationIssues($Owner) {
 $issues=New-Object System.Collections.Generic.List[string]
 $name=Get-Field $Owner 'Name'
 if([string]::IsNullOrWhiteSpace($name) -or $name -match '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'){$issues.Add('Name')}
 $authority=Get-Field $Owner 'Authority'
 if([string]::IsNullOrWhiteSpace($authority) -or $authority -match '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'){$issues.Add('Authority')}
 if((Get-Field $Owner 'Availability') -notmatch '^(?i:Confirmed|Available|Committed)$'){$issues.Add('Availability')}
 if((Get-Field $Owner 'ConflictCheck') -notmatch '^(?i:Completed - no conflict|Completed - conflict disclosed and managed)$'){$issues.Add('ConflictCheck')}
 if([string]::IsNullOrWhiteSpace((Get-Field $Owner 'EvidenceRef'))){$issues.Add('EvidenceRef')}
 $dueDate=[datetime]::MinValue
 $dueDateText=Get-Field $Owner 'DueDate'
 if([string]::IsNullOrWhiteSpace($dueDateText) -or -not [datetime]::TryParse($dueDateText,[Globalization.CultureInfo]::InvariantCulture,[Globalization.DateTimeStyles]::AssumeLocal,[ref]$dueDate)){$issues.Add('DueDate')}
 if((Get-Field $Owner 'Status') -notmatch '^(?i:Confirmed|Active)$'){$issues.Add('AppointmentStatus')}
 return $issues.ToArray()
}

function Get-OwnerGapStatus($Owner,[string[]]$Issues) {
 $name=Get-Field $Owner 'Name'
 $named= -not [string]::IsNullOrWhiteSpace($name) -and $name -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'
 $appointed=$named -and (Get-Field $Owner 'Status') -match '^(?i:Confirmed|Active)$'
 if($appointed -and $Issues.Count -gt 0){return 'Appointed; confirmation evidence incomplete'}
 if($Issues.Count -eq 0){return 'Fully confirmed'}
 return 'Unconfirmed; appointment/confirmation incomplete'
}

function Get-EvidenceGaps($Owners,$Evidence,$Providers,$Legal,$Market,$Budget,$Risks) {
 $gaps=New-Object System.Collections.Generic.List[object]
 foreach($o in $Owners) {
  $ownerIssues=@(Get-OwnerConfirmationIssues $o)
  if($ownerIssues.Count -gt 0) {
   $ownerStatus=Get-OwnerGapStatus $o $ownerIssues
   $gaps.Add([pscustomobject]@{Type='Owner';Item=(Get-Field $o 'Role');Status=$ownerStatus;Required=('Complete: '+($ownerIssues -join ', '));MissingFields=($ownerIssues -join ';')})
  }
 }
 foreach($e in $Evidence) {
  if((Get-Field $e 'Status') -notmatch '^(Verified|Reviewed|Accepted)$' -or [string]::IsNullOrWhiteSpace((Get-Field $e 'Source'))) {
   $gaps.Add([pscustomobject]@{Type=(Get-Field $e 'Stream');Item=(Get-Field $e 'Id')+' '+(Get-Field $e 'Description');Status=(Get-Field $e 'Status' 'Not started');Required=(Get-Field $e 'Required')})
  }
 }
 foreach($p in $Providers) {
  if((Get-Field $p 'Category') -match 'conditional scope only'){continue}
  foreach($gate in @('Security','Privacy','LegalContract','DataOwnership','Resilience','BackupRecovery','PortabilityExit','Support')) {
   if((Get-Field $p $gate 'Unknown') -ne 'Pass'){$gaps.Add([pscustomobject]@{Type='Provider gate';Item=(Get-Field $p 'Category')+'/'+$gate;Status=(Get-Field $p $gate 'Unknown');Required='Source-backed evidence and qualified review; unknown is not pass'})}
  }
 }
 foreach($l in $Legal) {
  if((Get-Field $l 'Status') -notmatch '^(Cleared|Accepted)$' -or [string]::IsNullOrWhiteSpace((Get-Field $l 'WrittenAdviceRef'))) {
   $gaps.Add([pscustomobject]@{Type='Legal review';Item=(Get-Field $l 'ReviewId')+'/'+(Get-Field $l 'Topic');Status=(Get-Field $l 'Status' 'Not started');Required='Qualified written advice, scope, jurisdiction and open issues'})
  }
 }
 if($Market.Count -eq 0){$gaps.Add([pscustomobject]@{Type='Market';Item='Buyer/supplier discovery';Status='No research rows';Required='Dated consented research with traceable sources and confidence'})}
 if($Budget.Count -eq 0){$gaps.Add([pscustomobject]@{Type='Budget';Item='Three-scenario re-cost';Status='No cost rows';Required='Itemised cost, source, date, confidence, cash timing and capacity'})}
 foreach($risk in $Risks) {
  if([string]::IsNullOrWhiteSpace((Get-Field $risk 'Owner')) -or (Get-Field $risk 'Status') -eq 'Open') {
   $gaps.Add([pscustomobject]@{Type='Risk';Item=(Get-Field $risk 'Id')+' '+(Get-Field $risk 'Description');Status=(Get-Field $risk 'Status');Required='Named owner, mitigation, due date and evidence-backed disposition'})
  }
 }
 return $gaps.ToArray()
}

function Export-ReportCsv([string]$Name,[object[]]$Rows) {
 $path=Join-Path $script:ReportDir $Name
 if($Rows.Count -gt 0){$Rows | Export-Csv -LiteralPath $path -NoTypeInformation -Encoding UTF8}
 else{'NoRows' | Set-Content -LiteralPath $path -Encoding UTF8}
 return $path
}


function Assert-ReleaseId([string]$Value) {
 if([string]::IsNullOrWhiteSpace($Value) -or $Value -notmatch '^W1-[0-9]{8}-[A-Z0-9]{3,12}
 Write-Log "Repository root: $RepositoryRoot"
 Initialize-Workspace
 if($InitializeOnly){Write-Log 'Initialization complete; no evidence or gate status changed.';return}

 $owners=@(Read-Csv 'owners.csv');$evidence=@(Read-Csv 'evidence-register.csv');$backlog=@(Read-Csv 'prioritized-backlog.csv')
 $risks=@(Read-Csv 'risk-register.csv');$providers=@(Read-Csv 'provider-assessments.csv');$legal=@(Read-Csv 'legal-reviews.csv')
 $market=@(Read-Csv 'market-research.csv');$budget=@(Read-Csv 'budget-lines.csv')
 $trace=@(Get-Traceability)
 if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed.'}
 $harness=@()
 if(-not $SkipSyntheticTests) {
  $harness=@(Invoke-SyntheticHarness)
  $harness | Export-Csv -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
  $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.json') -Encoding UTF8
 }
 $dependencies=@(Get-DependencyRows $backlog)
 $gaps=@(Get-EvidenceGaps $owners $evidence $providers $legal $market $budget $risks)
 $tracePath=Export-ReportCsv 'acceptance-test-traceability.csv' $trace
 $backlogPath=Export-ReportCsv 'prioritized-backlog.csv' $backlog
 $riskPath=Export-ReportCsv 'risk-register.csv' $risks
 $dependencyPath=Export-ReportCsv 'dependency-register.csv' $dependencies
 $gapPath=Export-ReportCsv 'evidence-gap-register.csv' $gaps

 $appointedOwners=@($owners | Where-Object {(Get-Field $_ 'Status') -match '^(?i:Confirmed|Active)$' -and (Get-Field $_ 'Name') -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'}).Count
 $confirmedOwners=@($owners | Where-Object {@(Get-OwnerConfirmationIssues $_).Count -eq 0}).Count
 $ownerConfirmationGaps=$owners.Count-$confirmedOwners
 $openRisks=@($risks | Where-Object {(Get-Field $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count
 $harnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count
 $harnessFail=@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count
 $lines=New-Object System.Collections.Generic.List[string]
 $lines.Add('# Week 1 evidence package');$lines.Add('')
 $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
 $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
 $lines.Add(('- Owners appointed (named with appointment status): {0}/{1}.' -f $appointedOwners,$owners.Count))
 $lines.Add(('- Owners fully confirmed (all required evidence complete): {0}/{1}.' -f $confirmedOwners,$owners.Count))
 $lines.Add(('- Owner confirmation gaps: {0}.' -f $ownerConfirmationGaps))
 $lines.Add(('- Open risks: {0}/{1}.' -f $openRisks,$risks.Count))
 $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
 $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f $harnessPass,$harnessFail))
 $lines.Add(('- Evidence gaps detected: {0}.' -f $gaps.Count));$lines.Add('')
 $lines.Add('> Harness checks validate synthetic control examples and the evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
 $lines.Add('## G1 criteria');$lines.Add('')
 $lines.Add('| Criterion | Status | Required closure evidence |');$lines.Add('|---|---|---|')
 $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
 $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
 $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
 $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
 $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
 $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
 $lines.Add('');$lines.Add('## Manual completion');$lines.Add('')
 $lines.Add('1. Confirm real people, authority, availability, conflict-check outcome, evidence reference and due date in input/owners.csv. Use ConflictCheck values: Completed - no conflict; or Completed - conflict disclosed and managed. Keep supporting detail in Notes and cite the evidence in EvidenceRef.')
 $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
 $lines.Add('3. Enter sourced quotations or labelled estimates in input/budget-lines.csv.')
 $lines.Add('4. Complete provider mandatory gates in input/provider-assessments.csv; Unknown/Fail blocks selection.')
 $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
 $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
 $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
 $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
 $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
 $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
 $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
 $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
 $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
 $lines.Add('- Owner confirmation is complete only when name, authority, confirmed availability, recorded conflict-check outcome, evidence reference and valid due date are present, and appointment status is Confirmed/Active. Appointment and complete confirmation evidence are reported separately.')
 $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
 $reportPath=Join-Path $script:ReportDir 'WEEK_1_EVIDENCE_PACKAGE.md'
 [System.IO.File]::WriteAllText($reportPath,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
 $outputFiles=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$reportPath)
 if(-not $SkipSyntheticTests) {
  $outputFiles+=@(
   (Join-Path $script:TestDir 'synthetic-governance-harness.csv'),
   (Join-Path $script:TestDir 'synthetic-governance-harness.json')
  )
 }
 $inputFiles=@(Get-ChildItem -LiteralPath $script:InputDir -File -Filter '*.csv' | Sort-Object Name | ForEach-Object {$_.FullName})
 $inputHashes=@(Get-FileHashRecords $inputFiles)
 $outputHashes=@(Get-FileHashRecords $outputFiles)
 $sourceCommitSha=Get-SourceCommitSha
 $manifest=[pscustomobject]@{
  GeneratedAt=(Get-Date).ToString('o');RunnerVersion=$script:RunnerVersion;SourceCommitSha=$sourceCommitSha
  OwnerRows=$owners.Count;AppointedOwners=$appointedOwners;ConfirmedOwners=$confirmedOwners;OwnerConfirmationGaps=$ownerConfirmationGaps
  EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;OpenRisks=$openRisks
  MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count
  AcceptanceScenarios=$trace.Count;HarnessPass=$harnessPass;HarnessFail=$harnessFail;OwnerValidationRegressionPass=@($harness | Where-Object {$_.TestId -in @('HARNESS-009','HARNESS-010','HARNESS-011') -and $_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count
  GateStatus='NOT PASSED - evidence and product-owner acceptance required'
  Inputs=$inputHashes
  Outputs=@($outputFiles | ForEach-Object {Get-WorkspaceRelativePath $_})
  OutputHashes=$outputHashes
 }
 $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
 Write-Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
 Write-Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 if($harnessFail -gt 0){throw 'One or more synthetic governance harness tests failed.'}
 if(-not $SkipSyntheticTests -and $harness.Count -ne 11){throw ('Expected 11 synthetic governance checks; found '+$harness.Count)}
}
catch {
 Write-Log $_.Exception.Message 'ERROR'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 throw
}
) {
  throw 'ReleaseId must match W1-YYYYMMDD-ALPHANUMERIC (3-12 characters).'
 }
}
function Get-ReleaseFileRecords([string]$BasePath,[string[]]$Paths) {
 $baseFull=[System.IO.Path]::GetFullPath($BasePath).TrimEnd([char[]]@('\','/'))
 $rootPrefix=$baseFull+[System.IO.Path]::DirectorySeparatorChar
 $records=New-Object System.Collections.Generic.List[object]
 foreach($path in $Paths) {
  if(-not(Test-Path -LiteralPath $path -PathType Leaf)){throw "Release package file is missing: $path"}
  $fullPath=[System.IO.Path]::GetFullPath($path)
  if(-not $fullPath.StartsWith($rootPrefix,[System.StringComparison]::OrdinalIgnoreCase)) {throw 'Release package contains a file outside its staging directory.'}
  $relative=$fullPath.Substring($rootPrefix.Length).Replace('\','/')
  $records.Add([pscustomobject]@{Path=$relative;Sha256=(Get-FileHash -LiteralPath $fullPath -Algorithm SHA256).Hash.ToLowerInvariant()})
 }
 return $records.ToArray()
}
function New-EvidenceReleaseDraft {
 Assert-ReleaseId $ReleaseId
 if($SkipSyntheticTests){throw 'Evidence release drafts require the full synthetic regression run.'}
 $relativeFiles=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 $workspaceManifest=Get-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Raw | ConvertFrom-Json
 if($workspaceManifest.RunnerVersion -ne $script:RunnerVersion -or $workspaceManifest.SourceCommitSha -notmatch '^[0-9a-f]{40}
 Write-Log "Repository root: $RepositoryRoot"
 Initialize-Workspace
 if($InitializeOnly){Write-Log 'Initialization complete; no evidence or gate status changed.';return}

 $owners=@(Read-Csv 'owners.csv');$evidence=@(Read-Csv 'evidence-register.csv');$backlog=@(Read-Csv 'prioritized-backlog.csv')
 $risks=@(Read-Csv 'risk-register.csv');$providers=@(Read-Csv 'provider-assessments.csv');$legal=@(Read-Csv 'legal-reviews.csv')
 $market=@(Read-Csv 'market-research.csv');$budget=@(Read-Csv 'budget-lines.csv')
 $trace=@(Get-Traceability)
 if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed.'}
 $harness=@()
 if(-not $SkipSyntheticTests) {
  $harness=@(Invoke-SyntheticHarness)
  $harness | Export-Csv -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
  $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.json') -Encoding UTF8
 }
 $dependencies=@(Get-DependencyRows $backlog)
 $gaps=@(Get-EvidenceGaps $owners $evidence $providers $legal $market $budget $risks)
 $tracePath=Export-ReportCsv 'acceptance-test-traceability.csv' $trace
 $backlogPath=Export-ReportCsv 'prioritized-backlog.csv' $backlog
 $riskPath=Export-ReportCsv 'risk-register.csv' $risks
 $dependencyPath=Export-ReportCsv 'dependency-register.csv' $dependencies
 $gapPath=Export-ReportCsv 'evidence-gap-register.csv' $gaps

 $appointedOwners=@($owners | Where-Object {(Get-Field $_ 'Status') -match '^(?i:Confirmed|Active)$' -and (Get-Field $_ 'Name') -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'}).Count
 $confirmedOwners=@($owners | Where-Object {@(Get-OwnerConfirmationIssues $_).Count -eq 0}).Count
 $ownerConfirmationGaps=$owners.Count-$confirmedOwners
 $openRisks=@($risks | Where-Object {(Get-Field $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count
 $harnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count
 $harnessFail=@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count
 $lines=New-Object System.Collections.Generic.List[string]
 $lines.Add('# Week 1 evidence package');$lines.Add('')
 $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
 $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
 $lines.Add(('- Owners appointed (named with appointment status): {0}/{1}.' -f $appointedOwners,$owners.Count))
 $lines.Add(('- Owners fully confirmed (all required evidence complete): {0}/{1}.' -f $confirmedOwners,$owners.Count))
 $lines.Add(('- Owner confirmation gaps: {0}.' -f $ownerConfirmationGaps))
 $lines.Add(('- Open risks: {0}/{1}.' -f $openRisks,$risks.Count))
 $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
 $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f $harnessPass,$harnessFail))
 $lines.Add(('- Evidence gaps detected: {0}.' -f $gaps.Count));$lines.Add('')
 $lines.Add('> Harness checks validate synthetic control examples and the evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
 $lines.Add('## G1 criteria');$lines.Add('')
 $lines.Add('| Criterion | Status | Required closure evidence |');$lines.Add('|---|---|---|')
 $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
 $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
 $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
 $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
 $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
 $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
 $lines.Add('');$lines.Add('## Manual completion');$lines.Add('')
 $lines.Add('1. Confirm real people, authority, availability, conflict-check outcome, evidence reference and due date in input/owners.csv. Use ConflictCheck values: Completed - no conflict; or Completed - conflict disclosed and managed. Keep supporting detail in Notes and cite the evidence in EvidenceRef.')
 $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
 $lines.Add('3. Enter sourced quotations or labelled estimates in input/budget-lines.csv.')
 $lines.Add('4. Complete provider mandatory gates in input/provider-assessments.csv; Unknown/Fail blocks selection.')
 $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
 $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
 $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
 $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
 $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
 $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
 $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
 $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
 $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
 $lines.Add('- Owner confirmation is complete only when name, authority, confirmed availability, recorded conflict-check outcome, evidence reference and valid due date are present, and appointment status is Confirmed/Active. Appointment and complete confirmation evidence are reported separately.')
 $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
 $reportPath=Join-Path $script:ReportDir 'WEEK_1_EVIDENCE_PACKAGE.md'
 [System.IO.File]::WriteAllText($reportPath,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
 $outputFiles=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$reportPath)
 if(-not $SkipSyntheticTests) {
  $outputFiles+=@(
   (Join-Path $script:TestDir 'synthetic-governance-harness.csv'),
   (Join-Path $script:TestDir 'synthetic-governance-harness.json')
  )
 }
 $inputFiles=@(Get-ChildItem -LiteralPath $script:InputDir -File -Filter '*.csv' | Sort-Object Name | ForEach-Object {$_.FullName})
 $inputHashes=@(Get-FileHashRecords $inputFiles)
 $outputHashes=@(Get-FileHashRecords $outputFiles)
 $sourceCommitSha=Get-SourceCommitSha
 $manifest=[pscustomobject]@{
  GeneratedAt=(Get-Date).ToString('o');RunnerVersion=$script:RunnerVersion;SourceCommitSha=$sourceCommitSha
  OwnerRows=$owners.Count;AppointedOwners=$appointedOwners;ConfirmedOwners=$confirmedOwners;OwnerConfirmationGaps=$ownerConfirmationGaps
  EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;OpenRisks=$openRisks
  MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count
  AcceptanceScenarios=$trace.Count;HarnessPass=$harnessPass;HarnessFail=$harnessFail;OwnerValidationRegressionPass=@($harness | Where-Object {$_.TestId -in @('HARNESS-009','HARNESS-010','HARNESS-011') -and $_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count
  GateStatus='NOT PASSED - evidence and product-owner acceptance required'
  Inputs=$inputHashes
  Outputs=@($outputFiles | ForEach-Object {Get-WorkspaceRelativePath $_})
  OutputHashes=$outputHashes
 }
 $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
 Write-Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
 Write-Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 if($harnessFail -gt 0){throw 'One or more synthetic governance harness tests failed.'}
 if(-not $SkipSyntheticTests -and $harness.Count -ne 11){throw ('Expected 11 synthetic governance checks; found '+$harness.Count)}
}
catch {
 Write-Log $_.Exception.Message 'ERROR'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 throw
}
) {throw 'Workspace manifest is missing the expected runner version or source commit SHA.'}
 $stageParent=Join-Path $script:Root 'release-staging'
 $stagePath=Join-Path $stageParent $ReleaseId
 if(Test-Path -LiteralPath $stagePath){throw "Release draft already exists and will not be overwritten: $ReleaseId"}
 foreach($relative in $relativeFiles) {
  if(-not(Test-Path -LiteralPath (Join-Path $script:Root $relative) -PathType Leaf)){throw "Required release input is missing: $relative"}
 }
 Ensure-Dir $stageParent
 Ensure-Dir $stagePath
 try {
  foreach($relative in $relativeFiles) {
   $source=Join-Path $script:Root $relative
   $destination=Join-Path $stagePath $relative
   Ensure-Dir (Split-Path -Parent $destination)
   Copy-Item -LiteralPath $source -Destination $destination
  }
  $stagedFiles=@($relativeFiles | ForEach-Object {Join-Path $stagePath $_})
  $packageFiles=@(Get-ReleaseFileRecords $stagePath $stagedFiles)
  $draftManifest=[pscustomobject]@{
   ReleaseId=$ReleaseId;Status='DRAFT - NOT APPROVED FOR VERSION CONTROL'
   CreatedAt=(Get-Date).ToString('o');SourceCommitSha=$workspaceManifest.SourceCommitSha
   RunnerVersion=$workspaceManifest.RunnerVersion;PackageFiles=$packageFiles
   Excluded='run.log, temporary backups, and unlisted local files'
  }
  $draftManifest | ConvertTo-Json -Depth 12 | Set-Content -LiteralPath (Join-Path $stagePath 'draft-manifest.json') -Encoding UTF8
  $approvalTemplate=[ordered]@{
   ReleaseId=$ReleaseId;Decision='NOT APPROVED'
   Reviewer='REQUIRED - named human reviewer'
   ApprovalReference='REQUIRED - traceable approval evidence reference'
   ApprovalDate='YYYY-MM-DD'
   SensitivityReview='NOT COMPLETED';SecretsReview='NOT COMPLETED';ScopeReview='NOT COMPLETED'
   Notes='Review every packaged file. This draft is local and is not approved for version control.'
  }
  $approvalTemplate | ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $stagePath 'approval.json') -Encoding UTF8
 } catch {
  if(Test-Path -LiteralPath $stagePath){Remove-Item -LiteralPath $stagePath -Recurse -Force}
  throw
 }
 Write-Log "Created local evidence release draft $ReleaseId; approval and sensitivity review are still required."
}
function Publish-EvidenceRelease {
 Assert-ReleaseId $ReleaseId
 if($SkipSyntheticTests){throw 'Evidence release promotion requires the full synthetic regression run.'}
 $stagePath=Join-Path (Join-Path $script:Root 'release-staging') $ReleaseId
 $draftManifestPath=Join-Path $stagePath 'draft-manifest.json'
 $approvalPath=Join-Path $stagePath 'approval.json'
 if(-not(Test-Path -LiteralPath $draftManifestPath -PathType Leaf) -or -not(Test-Path -LiteralPath $approvalPath -PathType Leaf)) {throw 'Release staging package, draft manifest, or approval record is missing.'}
 $draft=Get-Content -LiteralPath $draftManifestPath -Raw | ConvertFrom-Json
 $approval=Get-Content -LiteralPath $approvalPath -Raw | ConvertFrom-Json
 if($draft.ReleaseId -ne $ReleaseId -or $approval.ReleaseId -ne $ReleaseId) {throw 'Release ID does not match the staged package and approval record.'}
 if($approval.Decision -ne 'APPROVED FOR VERSION CONTROL') {throw 'Approval decision must be APPROVED FOR VERSION CONTROL.'}
 foreach($field in @('Reviewer','ApprovalReference')) {
  $value=[string]$approval.$field
  if([string]::IsNullOrWhiteSpace($value) -or $value -match '(?i)^(REQUIRED|TBD|TO BE DETERMINED)') {throw "Release approval field is incomplete: $field"}
 }
 $approvalDate=[datetime]::MinValue
 if(-not [datetime]::TryParseExact([string]$approval.ApprovalDate,'yyyy-MM-dd',[Globalization.CultureInfo]::InvariantCulture,[Globalization.DateTimeStyles]::None,[ref]$approvalDate)) {throw 'ApprovalDate must be a valid ISO date (YYYY-MM-DD).'}
 foreach($field in @('SensitivityReview','SecretsReview','ScopeReview')) {
  if([string]$approval.$field -ne 'PASSED') {throw "Release review is incomplete or failed: $field"}
 }
 if($draft.Status -ne 'DRAFT - NOT APPROVED FOR VERSION CONTROL' -or $draft.SourceCommitSha -notmatch '^[0-9a-f]{40}
 Write-Log "Repository root: $RepositoryRoot"
 Initialize-Workspace
 if($InitializeOnly){Write-Log 'Initialization complete; no evidence or gate status changed.';return}

 $owners=@(Read-Csv 'owners.csv');$evidence=@(Read-Csv 'evidence-register.csv');$backlog=@(Read-Csv 'prioritized-backlog.csv')
 $risks=@(Read-Csv 'risk-register.csv');$providers=@(Read-Csv 'provider-assessments.csv');$legal=@(Read-Csv 'legal-reviews.csv')
 $market=@(Read-Csv 'market-research.csv');$budget=@(Read-Csv 'budget-lines.csv')
 $trace=@(Get-Traceability)
 if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed.'}
 $harness=@()
 if(-not $SkipSyntheticTests) {
  $harness=@(Invoke-SyntheticHarness)
  $harness | Export-Csv -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
  $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.json') -Encoding UTF8
 }
 $dependencies=@(Get-DependencyRows $backlog)
 $gaps=@(Get-EvidenceGaps $owners $evidence $providers $legal $market $budget $risks)
 $tracePath=Export-ReportCsv 'acceptance-test-traceability.csv' $trace
 $backlogPath=Export-ReportCsv 'prioritized-backlog.csv' $backlog
 $riskPath=Export-ReportCsv 'risk-register.csv' $risks
 $dependencyPath=Export-ReportCsv 'dependency-register.csv' $dependencies
 $gapPath=Export-ReportCsv 'evidence-gap-register.csv' $gaps

 $appointedOwners=@($owners | Where-Object {(Get-Field $_ 'Status') -match '^(?i:Confirmed|Active)$' -and (Get-Field $_ 'Name') -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'}).Count
 $confirmedOwners=@($owners | Where-Object {@(Get-OwnerConfirmationIssues $_).Count -eq 0}).Count
 $ownerConfirmationGaps=$owners.Count-$confirmedOwners
 $openRisks=@($risks | Where-Object {(Get-Field $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count
 $harnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count
 $harnessFail=@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count
 $lines=New-Object System.Collections.Generic.List[string]
 $lines.Add('# Week 1 evidence package');$lines.Add('')
 $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
 $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
 $lines.Add(('- Owners appointed (named with appointment status): {0}/{1}.' -f $appointedOwners,$owners.Count))
 $lines.Add(('- Owners fully confirmed (all required evidence complete): {0}/{1}.' -f $confirmedOwners,$owners.Count))
 $lines.Add(('- Owner confirmation gaps: {0}.' -f $ownerConfirmationGaps))
 $lines.Add(('- Open risks: {0}/{1}.' -f $openRisks,$risks.Count))
 $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
 $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f $harnessPass,$harnessFail))
 $lines.Add(('- Evidence gaps detected: {0}.' -f $gaps.Count));$lines.Add('')
 $lines.Add('> Harness checks validate synthetic control examples and the evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
 $lines.Add('## G1 criteria');$lines.Add('')
 $lines.Add('| Criterion | Status | Required closure evidence |');$lines.Add('|---|---|---|')
 $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
 $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
 $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
 $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
 $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
 $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
 $lines.Add('');$lines.Add('## Manual completion');$lines.Add('')
 $lines.Add('1. Confirm real people, authority, availability, conflict-check outcome, evidence reference and due date in input/owners.csv. Use ConflictCheck values: Completed - no conflict; or Completed - conflict disclosed and managed. Keep supporting detail in Notes and cite the evidence in EvidenceRef.')
 $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
 $lines.Add('3. Enter sourced quotations or labelled estimates in input/budget-lines.csv.')
 $lines.Add('4. Complete provider mandatory gates in input/provider-assessments.csv; Unknown/Fail blocks selection.')
 $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
 $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
 $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
 $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
 $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
 $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
 $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
 $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
 $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
 $lines.Add('- Owner confirmation is complete only when name, authority, confirmed availability, recorded conflict-check outcome, evidence reference and valid due date are present, and appointment status is Confirmed/Active. Appointment and complete confirmation evidence are reported separately.')
 $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
 $reportPath=Join-Path $script:ReportDir 'WEEK_1_EVIDENCE_PACKAGE.md'
 [System.IO.File]::WriteAllText($reportPath,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
 $outputFiles=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$reportPath)
 if(-not $SkipSyntheticTests) {
  $outputFiles+=@(
   (Join-Path $script:TestDir 'synthetic-governance-harness.csv'),
   (Join-Path $script:TestDir 'synthetic-governance-harness.json')
  )
 }
 $inputFiles=@(Get-ChildItem -LiteralPath $script:InputDir -File -Filter '*.csv' | Sort-Object Name | ForEach-Object {$_.FullName})
 $inputHashes=@(Get-FileHashRecords $inputFiles)
 $outputHashes=@(Get-FileHashRecords $outputFiles)
 $sourceCommitSha=Get-SourceCommitSha
 $manifest=[pscustomobject]@{
  GeneratedAt=(Get-Date).ToString('o');RunnerVersion=$script:RunnerVersion;SourceCommitSha=$sourceCommitSha
  OwnerRows=$owners.Count;AppointedOwners=$appointedOwners;ConfirmedOwners=$confirmedOwners;OwnerConfirmationGaps=$ownerConfirmationGaps
  EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;OpenRisks=$openRisks
  MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count
  AcceptanceScenarios=$trace.Count;HarnessPass=$harnessPass;HarnessFail=$harnessFail;OwnerValidationRegressionPass=@($harness | Where-Object {$_.TestId -in @('HARNESS-009','HARNESS-010','HARNESS-011') -and $_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count
  GateStatus='NOT PASSED - evidence and product-owner acceptance required'
  Inputs=$inputHashes
  Outputs=@($outputFiles | ForEach-Object {Get-WorkspaceRelativePath $_})
  OutputHashes=$outputHashes
 }
 $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
 Write-Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
 Write-Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 if($harnessFail -gt 0){throw 'One or more synthetic governance harness tests failed.'}
 if(-not $SkipSyntheticTests -and $harness.Count -ne 11){throw ('Expected 11 synthetic governance checks; found '+$harness.Count)}
}
catch {
 Write-Log $_.Exception.Message 'ERROR'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 throw
}
) {throw 'Draft manifest status or source commit SHA is invalid.'}
 $expectedByPath=@{}
 foreach($file in @($draft.PackageFiles)) {
  if([System.IO.Path]::IsPathRooted([string]$file.Path) -or [string]$file.Path -match '(^|/)\.\.(?:/|$)') {throw 'Draft manifest contains a non-relative or unsafe path.'}
  if([string]$file.Sha256 -notmatch '^[0-9a-f]{64}
 Write-Log "Repository root: $RepositoryRoot"
 Initialize-Workspace
 if($InitializeOnly){Write-Log 'Initialization complete; no evidence or gate status changed.';return}

 $owners=@(Read-Csv 'owners.csv');$evidence=@(Read-Csv 'evidence-register.csv');$backlog=@(Read-Csv 'prioritized-backlog.csv')
 $risks=@(Read-Csv 'risk-register.csv');$providers=@(Read-Csv 'provider-assessments.csv');$legal=@(Read-Csv 'legal-reviews.csv')
 $market=@(Read-Csv 'market-research.csv');$budget=@(Read-Csv 'budget-lines.csv')
 $trace=@(Get-Traceability)
 if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed.'}
 $harness=@()
 if(-not $SkipSyntheticTests) {
  $harness=@(Invoke-SyntheticHarness)
  $harness | Export-Csv -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
  $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.json') -Encoding UTF8
 }
 $dependencies=@(Get-DependencyRows $backlog)
 $gaps=@(Get-EvidenceGaps $owners $evidence $providers $legal $market $budget $risks)
 $tracePath=Export-ReportCsv 'acceptance-test-traceability.csv' $trace
 $backlogPath=Export-ReportCsv 'prioritized-backlog.csv' $backlog
 $riskPath=Export-ReportCsv 'risk-register.csv' $risks
 $dependencyPath=Export-ReportCsv 'dependency-register.csv' $dependencies
 $gapPath=Export-ReportCsv 'evidence-gap-register.csv' $gaps

 $appointedOwners=@($owners | Where-Object {(Get-Field $_ 'Status') -match '^(?i:Confirmed|Active)$' -and (Get-Field $_ 'Name') -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'}).Count
 $confirmedOwners=@($owners | Where-Object {@(Get-OwnerConfirmationIssues $_).Count -eq 0}).Count
 $ownerConfirmationGaps=$owners.Count-$confirmedOwners
 $openRisks=@($risks | Where-Object {(Get-Field $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count
 $harnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count
 $harnessFail=@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count
 $lines=New-Object System.Collections.Generic.List[string]
 $lines.Add('# Week 1 evidence package');$lines.Add('')
 $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
 $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
 $lines.Add(('- Owners appointed (named with appointment status): {0}/{1}.' -f $appointedOwners,$owners.Count))
 $lines.Add(('- Owners fully confirmed (all required evidence complete): {0}/{1}.' -f $confirmedOwners,$owners.Count))
 $lines.Add(('- Owner confirmation gaps: {0}.' -f $ownerConfirmationGaps))
 $lines.Add(('- Open risks: {0}/{1}.' -f $openRisks,$risks.Count))
 $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
 $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f $harnessPass,$harnessFail))
 $lines.Add(('- Evidence gaps detected: {0}.' -f $gaps.Count));$lines.Add('')
 $lines.Add('> Harness checks validate synthetic control examples and the evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
 $lines.Add('## G1 criteria');$lines.Add('')
 $lines.Add('| Criterion | Status | Required closure evidence |');$lines.Add('|---|---|---|')
 $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
 $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
 $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
 $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
 $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
 $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
 $lines.Add('');$lines.Add('## Manual completion');$lines.Add('')
 $lines.Add('1. Confirm real people, authority, availability, conflict-check outcome, evidence reference and due date in input/owners.csv. Use ConflictCheck values: Completed - no conflict; or Completed - conflict disclosed and managed. Keep supporting detail in Notes and cite the evidence in EvidenceRef.')
 $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
 $lines.Add('3. Enter sourced quotations or labelled estimates in input/budget-lines.csv.')
 $lines.Add('4. Complete provider mandatory gates in input/provider-assessments.csv; Unknown/Fail blocks selection.')
 $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
 $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
 $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
 $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
 $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
 $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
 $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
 $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
 $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
 $lines.Add('- Owner confirmation is complete only when name, authority, confirmed availability, recorded conflict-check outcome, evidence reference and valid due date are present, and appointment status is Confirmed/Active. Appointment and complete confirmation evidence are reported separately.')
 $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
 $reportPath=Join-Path $script:ReportDir 'WEEK_1_EVIDENCE_PACKAGE.md'
 [System.IO.File]::WriteAllText($reportPath,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
 $outputFiles=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$reportPath)
 if(-not $SkipSyntheticTests) {
  $outputFiles+=@(
   (Join-Path $script:TestDir 'synthetic-governance-harness.csv'),
   (Join-Path $script:TestDir 'synthetic-governance-harness.json')
  )
 }
 $inputFiles=@(Get-ChildItem -LiteralPath $script:InputDir -File -Filter '*.csv' | Sort-Object Name | ForEach-Object {$_.FullName})
 $inputHashes=@(Get-FileHashRecords $inputFiles)
 $outputHashes=@(Get-FileHashRecords $outputFiles)
 $sourceCommitSha=Get-SourceCommitSha
 $manifest=[pscustomobject]@{
  GeneratedAt=(Get-Date).ToString('o');RunnerVersion=$script:RunnerVersion;SourceCommitSha=$sourceCommitSha
  OwnerRows=$owners.Count;AppointedOwners=$appointedOwners;ConfirmedOwners=$confirmedOwners;OwnerConfirmationGaps=$ownerConfirmationGaps
  EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;OpenRisks=$openRisks
  MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count
  AcceptanceScenarios=$trace.Count;HarnessPass=$harnessPass;HarnessFail=$harnessFail;OwnerValidationRegressionPass=@($harness | Where-Object {$_.TestId -in @('HARNESS-009','HARNESS-010','HARNESS-011') -and $_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count
  GateStatus='NOT PASSED - evidence and product-owner acceptance required'
  Inputs=$inputHashes
  Outputs=@($outputFiles | ForEach-Object {Get-WorkspaceRelativePath $_})
  OutputHashes=$outputHashes
 }
 $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
 Write-Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
 Write-Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 if($harnessFail -gt 0){throw 'One or more synthetic governance harness tests failed.'}
 if(-not $SkipSyntheticTests -and $harness.Count -ne 11){throw ('Expected 11 synthetic governance checks; found '+$harness.Count)}
}
catch {
 Write-Log $_.Exception.Message 'ERROR'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 throw
}
) {throw 'Draft manifest contains an invalid SHA-256 digest.'}
  $expectedByPath[[string]$file.Path]=[string]$file.Sha256
 }
 $requiredPaths=@(
  'input/owners.csv','input/evidence-register.csv','input/prioritized-backlog.csv','input/risk-register.csv',
  'input/provider-assessments.csv','input/market-research.csv','input/budget-lines.csv','input/legal-reviews.csv',
  'reports/acceptance-test-traceability.csv','reports/prioritized-backlog.csv','reports/risk-register.csv',
  'reports/dependency-register.csv','reports/evidence-gap-register.csv','reports/WEEK_1_EVIDENCE_PACKAGE.md',
  'test-results/synthetic-governance-harness.csv','test-results/synthetic-governance-harness.json','manifest.json'
 )
 foreach($requiredPath in $requiredPaths) {if(-not $expectedByPath.ContainsKey($requiredPath)){throw "Draft package is incomplete: $requiredPath"}}
 $actualFiles=@(Get-ChildItem -LiteralPath $stagePath -File -Recurse | Where-Object {$_.Name -notin @('approval.json','draft-manifest.json')} | ForEach-Object {$_.FullName})
 $actualRecords=@(Get-ReleaseFileRecords $stagePath $actualFiles)
 if($actualRecords.Count -ne $expectedByPath.Count){throw 'Staged release file set changed after draft creation.'}
 foreach($actual in $actualRecords) {
  if(-not $expectedByPath.ContainsKey($actual.Path) -or $expectedByPath[$actual.Path] -ne $actual.Sha256) {throw "Staged release content hash mismatch: $($actual.Path)"}
 }
 $releaseParent=Join-Path $script:RepositoryRoot 'evidence/releases/week1'
 $destination=Join-Path $releaseParent $ReleaseId
 if(Test-Path -LiteralPath $destination){throw "Release destination already exists and is immutable: $ReleaseId"}
 Ensure-Dir $releaseParent
 $temporaryDestination=Join-Path $releaseParent ('.'+$ReleaseId+'.publishing')
 if(Test-Path -LiteralPath $temporaryDestination){throw 'A previous incomplete publishing directory exists; inspect it before retrying.'}
 Ensure-Dir $temporaryDestination
 try {
  foreach($directory in @('input','reports','test-results')) {Copy-Item -LiteralPath (Join-Path $stagePath $directory) -Destination $temporaryDestination -Recurse}
  Copy-Item -LiteralPath (Join-Path $stagePath 'manifest.json') -Destination (Join-Path $temporaryDestination 'manifest.json')
  Copy-Item -LiteralPath $approvalPath -Destination (Join-Path $temporaryDestination 'approval.json')
  $approvalHash=(Get-FileHash -LiteralPath (Join-Path $temporaryDestination 'approval.json') -Algorithm SHA256).Hash.ToLowerInvariant()
  $releaseManifest=[pscustomobject]@{
   ReleaseId=$ReleaseId;Status='APPROVED FOR VERSION CONTROL';ReleasedAt=(Get-Date).ToString('o')
   SourceCommitSha=$draft.SourceCommitSha;RunnerVersion=$draft.RunnerVersion;PackageFiles=@($draft.PackageFiles)
   ApprovalFile='approval.json';ApprovalFileSha256=$approvalHash
   Approval=[pscustomobject]@{
    Reviewer=[string]$approval.Reviewer;ApprovalReference=[string]$approval.ApprovalReference
    ApprovalDate=[string]$approval.ApprovalDate;SensitivityReview=[string]$approval.SensitivityReview
    SecretsReview=[string]$approval.SecretsReview;ScopeReview=[string]$approval.ScopeReview
    Decision=[string]$approval.Decision
   }
  }
  $releaseManifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $temporaryDestination 'release-manifest.json') -Encoding UTF8
  Move-Item -LiteralPath $temporaryDestination -Destination $destination
 } catch {
  if(Test-Path -LiteralPath $temporaryDestination){Remove-Item -LiteralPath $temporaryDestination -Recurse -Force}
  throw
 }
 Write-Log "Published reviewed evidence release $ReleaseId under evidence/releases/week1."
}

try {
 if(-not(Test-Path -LiteralPath $RepositoryRoot)){throw "Repository root not found: $RepositoryRoot"}
 Write-Log "Repository root: $RepositoryRoot"
 Initialize-Workspace
 if($InitializeOnly){Write-Log 'Initialization complete; no evidence or gate status changed.';return}

 $owners=@(Read-Csv 'owners.csv');$evidence=@(Read-Csv 'evidence-register.csv');$backlog=@(Read-Csv 'prioritized-backlog.csv')
 $risks=@(Read-Csv 'risk-register.csv');$providers=@(Read-Csv 'provider-assessments.csv');$legal=@(Read-Csv 'legal-reviews.csv')
 $market=@(Read-Csv 'market-research.csv');$budget=@(Read-Csv 'budget-lines.csv')
 $trace=@(Get-Traceability)
 if($trace.Count -eq 0){throw 'No J01-J06 acceptance scenarios parsed.'}
 $harness=@()
 if(-not $SkipSyntheticTests) {
  $harness=@(Invoke-SyntheticHarness)
  $harness | Export-Csv -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.csv') -NoTypeInformation -Encoding UTF8
  $harness | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath (Join-Path $script:TestDir 'synthetic-governance-harness.json') -Encoding UTF8
 }
 $dependencies=@(Get-DependencyRows $backlog)
 $gaps=@(Get-EvidenceGaps $owners $evidence $providers $legal $market $budget $risks)
 $tracePath=Export-ReportCsv 'acceptance-test-traceability.csv' $trace
 $backlogPath=Export-ReportCsv 'prioritized-backlog.csv' $backlog
 $riskPath=Export-ReportCsv 'risk-register.csv' $risks
 $dependencyPath=Export-ReportCsv 'dependency-register.csv' $dependencies
 $gapPath=Export-ReportCsv 'evidence-gap-register.csv' $gaps

 $appointedOwners=@($owners | Where-Object {(Get-Field $_ 'Status') -match '^(?i:Confirmed|Active)$' -and (Get-Field $_ 'Name') -notmatch '(?i)^\s*(TBD|TO BE DETERMINED)(\b|$)'}).Count
 $confirmedOwners=@($owners | Where-Object {@(Get-OwnerConfirmationIssues $_).Count -eq 0}).Count
 $ownerConfirmationGaps=$owners.Count-$confirmedOwners
 $openRisks=@($risks | Where-Object {(Get-Field $_ 'Status') -notmatch '^(Closed|Accepted)$'}).Count
 $harnessPass=@($harness | Where-Object {$_.Result -eq 'PASS'}).Count
 $harnessFail=@($harness | Where-Object {$_.Result -eq 'FAIL'}).Count
 $lines=New-Object System.Collections.Generic.List[string]
 $lines.Add('# Week 1 evidence package');$lines.Add('')
 $lines.Add(('Generated: {0}' -f (Get-Date -Format 'yyyy-MM-dd HH:mm:ss K')))
 $lines.Add('**Week 1: IN PROGRESS — NOT ACCEPTED. Month 1/G1: NOT PASSED.**');$lines.Add('')
 $lines.Add(('- Owners appointed (named with appointment status): {0}/{1}.' -f $appointedOwners,$owners.Count))
 $lines.Add(('- Owners fully confirmed (all required evidence complete): {0}/{1}.' -f $confirmedOwners,$owners.Count))
 $lines.Add(('- Owner confirmation gaps: {0}.' -f $ownerConfirmationGaps))
 $lines.Add(('- Open risks: {0}/{1}.' -f $openRisks,$risks.Count))
 $lines.Add(('- J01-J06 scenarios mapped: {0}.' -f $trace.Count))
 $lines.Add(('- Synthetic governance harness: {0} passed, {1} failed.' -f $harnessPass,$harnessFail))
 $lines.Add(('- Evidence gaps detected: {0}.' -f $gaps.Count));$lines.Add('')
 $lines.Add('> Harness checks validate synthetic control examples and the evidence workflow only. They do not execute TradeShift application functionality and are not product acceptance evidence.');$lines.Add('')
 $lines.Add('## G1 criteria');$lines.Add('')
 $lines.Add('| Criterion | Status | Required closure evidence |');$lines.Add('|---|---|---|')
 $lines.Add('| MVP scope and exclusions signed off | Not demonstrated | Versioned scope and explicit product-owner sign-off |')
 $lines.Add('| Costed plan, owners and capacity | Not demonstrated | Three-scenario cost/cash model and named role capacity |')
 $lines.Add('| Buyer/supplier discovery and pilot categories | Not demonstrated | Research, category evidence, capacity and separate opening decision |')
 $lines.Add('| Legal/provider risks owned and mitigated | Not demonstrated | Qualified advice, provider gates, named owners and mitigations |')
 $lines.Add('| Architecture/security design approved | Not demonstrated | Domain design, identity/tenancy/RBAC, data flows and threat model |')
 $lines.Add('| No critical unlawful/unsafe pilot issue | Not demonstrated | Evidence-backed disposition and qualified specialist review |')
 $lines.Add('');$lines.Add('## Manual completion');$lines.Add('')
 $lines.Add('1. Confirm real people, authority, availability, conflict-check outcome, evidence reference and due date in input/owners.csv. Use ConflictCheck values: Completed - no conflict; or Completed - conflict disclosed and managed. Keep supporting detail in Notes and cite the evidence in EvidenceRef.')
 $lines.Add('2. Record actual consented buyer/supplier research in input/market-research.csv.')
 $lines.Add('3. Enter sourced quotations or labelled estimates in input/budget-lines.csv.')
 $lines.Add('4. Complete provider mandatory gates in input/provider-assessments.csv; Unknown/Fail blocks selection.')
 $lines.Add('5. Record qualified scoped legal advice in input/legal-reviews.csv; do not self-certify compliance.')
 $lines.Add('6. Assign risk owners and evidence; update backlog only when acceptance evidence exists.')
 $lines.Add('7. Execute product acceptance tests only in an approved non-production app environment.')
 $lines.Add('8. Submit the package for explicit product-owner accept/defer/rework; G1 remains separate.')
 $lines.Add('');$lines.Add('## Guardrails');$lines.Add('')
 $lines.Add('- No category opening, supplier approval, provider selection, account creation, contract, expenditure, provisioning, customer commitment or deployment is authorised.')
 $lines.Add('- No legal, tax, privacy, security or regulatory compliance determination is made.')
 $lines.Add('- Synthetic fixtures contain no real personal, supplier, buyer or commercial data.')
 $lines.Add('- Existing input CSVs are preserved on reruns. Review generated files before sharing or committing.')
 $lines.Add('- Owner confirmation is complete only when name, authority, confirmed availability, recorded conflict-check outcome, evidence reference and valid due date are present, and appointment status is Confirmed/Active. Appointment and complete confirmation evidence are reported separately.')
 $lines.Add('');$lines.Add('**Result: Week 1 not accepted; G1 not passed.**')
 $reportPath=Join-Path $script:ReportDir 'WEEK_1_EVIDENCE_PACKAGE.md'
 [System.IO.File]::WriteAllText($reportPath,($lines -join [Environment]::NewLine),[System.Text.Encoding]::UTF8)
 $outputFiles=@($tracePath,$backlogPath,$riskPath,$dependencyPath,$gapPath,$reportPath)
 if(-not $SkipSyntheticTests) {
  $outputFiles+=@(
   (Join-Path $script:TestDir 'synthetic-governance-harness.csv'),
   (Join-Path $script:TestDir 'synthetic-governance-harness.json')
  )
 }
 $inputFiles=@(Get-ChildItem -LiteralPath $script:InputDir -File -Filter '*.csv' | Sort-Object Name | ForEach-Object {$_.FullName})
 $inputHashes=@(Get-FileHashRecords $inputFiles)
 $outputHashes=@(Get-FileHashRecords $outputFiles)
 $sourceCommitSha=Get-SourceCommitSha
 $manifest=[pscustomobject]@{
  GeneratedAt=(Get-Date).ToString('o');RunnerVersion=$script:RunnerVersion;SourceCommitSha=$sourceCommitSha
  OwnerRows=$owners.Count;AppointedOwners=$appointedOwners;ConfirmedOwners=$confirmedOwners;OwnerConfirmationGaps=$ownerConfirmationGaps
  EvidenceRows=$evidence.Count;BacklogRows=$backlog.Count;RiskRows=$risks.Count;OpenRisks=$openRisks
  MarketRows=$market.Count;BudgetRows=$budget.Count;ProviderRows=$providers.Count;LegalRows=$legal.Count
  AcceptanceScenarios=$trace.Count;HarnessPass=$harnessPass;HarnessFail=$harnessFail;OwnerValidationRegressionPass=@($harness | Where-Object {$_.TestId -in @('HARNESS-009','HARNESS-010','HARNESS-011') -and $_.Result -eq 'PASS'}).Count;EvidenceGaps=$gaps.Count
  GateStatus='NOT PASSED - evidence and product-owner acceptance required'
  Inputs=$inputHashes
  Outputs=@($outputFiles | ForEach-Object {Get-WorkspaceRelativePath $_})
  OutputHashes=$outputHashes
 }
 $manifest | ConvertTo-Json -Depth 15 | Set-Content -LiteralPath (Join-Path $script:Root 'manifest.json') -Encoding UTF8
 Write-Log ("Mapped {0} acceptance scenarios; identified {1} evidence gaps." -f $trace.Count,$gaps.Count)
 Write-Log 'Synthetic harness is not product acceptance evidence. Week 1 remains open; G1 is NOT PASSED.'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 if($harnessFail -gt 0){throw 'One or more synthetic governance harness tests failed.'}
 if(-not $SkipSyntheticTests -and $harness.Count -ne 11){throw ('Expected 11 synthetic governance checks; found '+$harness.Count)}
}
catch {
 Write-Log $_.Exception.Message 'ERROR'
 $script:LogLines | Set-Content -LiteralPath (Join-Path $script:Root 'run.log') -Encoding UTF8
 throw
}
