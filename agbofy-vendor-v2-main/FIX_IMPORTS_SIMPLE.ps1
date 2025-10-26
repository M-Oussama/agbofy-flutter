# Script simple pour corriger les imports

$projectPath = "c:\Users\christ\Agbofy\agbofy\agbofy-vendor-v2-main"
$libPath = "$projectPath\lib"

Write-Host "Correction des imports..." -ForegroundColor Green

$files = @(
    "$libPath\Form\catalog_add_screen.dart",
    "$libPath\Form\category_add_screen.dart",
    "$libPath\Listing\catalog_screen.dart",
    "$libPath\Listing\orders_screen.dart"
)

foreach ($file in $files) {
    if (Test-Path $file) {
        Write-Host "Correction: $file"
        $content = Get-Content $file -Raw
        $content = $content -replace "import '../../core/", "import 'package:agbofy_merchant_app/core/"
        Set-Content $file $content -Encoding UTF8
    }
}

Write-Host "Termine"
