# Script pour corriger tous les imports dans le projet Vendor

$projectPath = "c:\Users\christ\Agbofy\agbofy\agbofy-vendor-v2-main"
$libPath = "$projectPath\lib"

Write-Host "🔧 Correction de tous les imports..." -ForegroundColor Green

# Fichiers à corriger
$filesToFix = @(
    "$libPath\Form\catalog_add_screen.dart",
    "$libPath\Form\category_add_screen.dart",
    "$libPath\Listing\catalog_screen.dart",
    "$libPath\Listing\orders_screen.dart",
    "$libPath\Record_view\orders_detail_screen.dart",
    "$libPath\customer_screens\shop\create_shop_screen.dart",
    "$libPath\customer_screens\shop\liste_shop_screen.dart",
    "$libPath\layout\customer_layout.dart",
    "$libPath\components\orders\orders_list.dart",
    "$libPath\core\state_manager\bloc\manage_shop_bloc.dart",
    "$libPath\core\state_manager\bloc\profile_user_bloc.dart",
    "$libPath\core\state_manager\bloc\shop_bloc.dart"
)

foreach ($file in $filesToFix) {
    if (Test-Path $file) {
        Write-Host "✏️  Correction: $file" -ForegroundColor Cyan
        
        # Lire le fichier
        $content = Get-Content $file -Raw
        
        # Remplacer les imports relatifs par des imports package
        $content = $content -replace "import '../../core/", "import 'package:agbofy_merchant_app/core/"
        $content = $content -replace "import '../core/", "import 'package:agbofy_merchant_app/core/"
        
        # Écrire le fichier
        Set-Content $file $content -Encoding UTF8
        
        Write-Host "✅ Corrigé" -ForegroundColor Green
    } else {
        Write-Host "⚠️  Fichier non trouvé: $file" -ForegroundColor Yellow
    }
}

Write-Host "`n✅ Correction terminée!" -ForegroundColor Green
Write-Host "Vous pouvez maintenant lancer: flutter clean et flutter run" -ForegroundColor Cyan
