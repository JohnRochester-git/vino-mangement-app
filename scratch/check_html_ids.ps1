$html = Get-Content frontend/vino_cellar_dashboard.html -Raw
$matches = [regex]::Matches($html, 'id="([^"]+)"')
$ids = @($matches | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique)

$js = (Get-Content frontend/js/dashboard.js -Raw) + "`n" + (Get-Content frontend/js/api.js -Raw) + "`n" + (Get-Content frontend/js/storage.js -Raw)
$css = Get-Content frontend/css/dashboard.css -Raw

$unreferenced = @()

foreach ($id in $ids) {
    $inJs = $js.Contains("'$id'") -or $js.Contains("""$id""") -or $js.Contains("#$id")
    $inCss = $css.Contains("#$id")
    if (-not $inJs -and -not $inCss) {
        $unreferenced += $id
    }
}

Write-Host "Total IDs in HTML: $($ids.Count)"
Write-Host "Unreferenced IDs (neither in JS nor CSS): $($unreferenced.Count)"
$unreferenced | ForEach-Object { Write-Host "- $_" }
