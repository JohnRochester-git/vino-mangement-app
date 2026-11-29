$css = Get-Content frontend/css/dashboard.css -Raw
$html = Get-Content frontend/vino_cellar_dashboard.html -Raw
$js = Get-Content frontend/js/dashboard.js -Raw

# Match CSS class selectors like .class-name
$matches = [regex]::Matches($css, '(?m)^\s*\.([a-zA-Z0-9_-]+)\s*[{,.:]')
$classes = @($matches | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)

$unused = @()
foreach ($cls in $classes) {
    # Skip state pseudo/dynamic classes like active, show, selected, etc.
    if ($cls -in @('active', 'show', 'selected', 'visible', 'hidden', 'loading', 'disabled', 'open', 'gold-active', 'red', 'white', 'rose', 'sparkling', 'dessert', 'fortified', 'orange')) {
        continue
    }
    $inHtml = $html.Contains($cls)
    $inJs = $js.Contains($cls)
    if (-not $inHtml -and -not $inJs) {
        $unused += $cls
    }
}

Write-Host "Total CSS classes analyzed: $($classes.Count)"
Write-Host "Unreferenced CSS classes: $($unused.Count)"
$unused | ForEach-Object { Write-Host "- $_" }
