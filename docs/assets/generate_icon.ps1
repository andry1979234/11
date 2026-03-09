<#
    Генерация ICO из PNG для KASPER Analytics
    Запускать из папки resources/app/assets или передавать путь к исходному файлу.
#>

param(
    [string]$src = "kasper_logo.png",
    [string]$dest = "kasper_icon.ico"
)

if (!(Test-Path $src)) {
    Write-Error "Source image not found: $src"
    exit 1
}

Add-Type -AssemblyName System.Drawing
try {
    $bmpOrig = [System.Drawing.Bitmap]::FromFile($src)
} catch {
    Write-Error "Не удалось открыть изображение: $($_.ToString())"
    exit 1
}

$sizes = @(256,128,64,48,32,16)
$first = $null
foreach ($s in $sizes) {
    try {
        $bmp = New-Object System.Drawing.Bitmap $s, $s
        $g = [System.Drawing.Graphics]::FromImage($bmp)
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.DrawImage($bmpOrig, 0, 0, $s, $s)
        $g.Dispose()
        if (-not $first) { $first = $bmp }
    } catch {
        Write-Warning ("Не удалось создать размер {0}: {1}" -f $s, $_.ToString())
    }
}

if (-not $first) {
    Write-Error "Не удалось подготовить изображение для ICO."
    exit 1
}

try {
    $stream = [System.IO.File]::Create($dest)
    $first.Save($stream, [System.Drawing.Imaging.ImageFormat]::Icon)
    $stream.Close()
    Write-Host "ICO создан: $dest"
} catch {
    Write-Error ("Не удалось сохранить ICO: {0}" -f $_.ToString())
} finally {
    try { $bmpOrig.Dispose() } catch {}
    try { $first.Dispose() } catch {}
}

exit 0
