param(
    [string]$src = "kasper_logo.jpg",
    [string]$dest = "kasper_logo.png",
    [int]$tolerance = 30
)

if (!(Test-Path $src)) {
    Write-Error "Source not found: $src"
    exit 1
}

Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile($src)
$w = $bmp.Width; $h = $bmp.Height

# sample background color from corners (top-left)
$bg = $bmp.GetPixel(0,0)

function ColorDistance($c1, $c2) {
    $dr = $c1.R - $c2.R
    $dg = $c1.G - $c2.G
    $db = $c1.B - $c2.B
    return [math]::Sqrt($dr*$dr + $dg*$dg + $db*$db)
}

$tol = [int]$tolerance
$bmp32 = New-Object System.Drawing.Bitmap $w, $h, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb
$g = [System.Drawing.Graphics]::FromImage($bmp32)
$g.DrawImage($bmp, 0, 0, $w, $h)
$g.Dispose()

for ($y=0; $y -lt $h; $y++) {
    for ($x=0; $x -lt $w; $x++) {
        $c = $bmp32.GetPixel($x,$y)
        $dist = ColorDistance $c $bg
        if ($dist -le $tol) {
            $c = [System.Drawing.Color]::FromArgb(0, $c.R, $c.G, $c.B)
            $bmp32.SetPixel($x,$y,$c)
        }
    }
}

$bmp32.Save($dest, [System.Drawing.Imaging.ImageFormat]::Png)
$bmp.Dispose(); $bmp32.Dispose()
Write-Host "Saved transparent PNG: $dest"
exit 0
