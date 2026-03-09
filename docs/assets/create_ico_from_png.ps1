param(
    [string]$src = "kasper_logo.png",
    [string]$dest = "kasper_icon.ico"
)

if (!(Test-Path $src)) {
    Write-Error "Source not found: $src"
    exit 1
}

try {
    $png = [System.IO.File]::ReadAllBytes($src)
} catch {
    Write-Error "Failed to read PNG: $($_.ToString())"
    exit 1
}

# ICONDIR: Reserved(2) Type(2) Count(2)
$ms = New-Object System.IO.MemoryStream
$bw = New-Object System.IO.BinaryWriter($ms)
$bw.Write([System.UInt16]0)   # reserved
$bw.Write([System.UInt16]1)   # type (1 = icon)
$bw.Write([System.UInt16]1)   # count

# ICONDIRENTRY (16 bytes)
# Width (1), Height (1), ColorCount(1), Reserved(1), Planes(2), BitCount(2), BytesInRes(4), ImageOffset(4)
$widthByte = 0 # 0 = 256
$heightByte = 0
$bw.Write([byte]$widthByte)
$bw.Write([byte]$heightByte)
$bw.Write([byte]0) # color count
$bw.Write([byte]0) # reserved
$bw.Write([System.UInt16]1) # planes
$bw.Write([System.UInt16]32) # bitcount
$bw.Write([System.UInt32]($png.Length)) # bytes in resource
$bw.Write([System.UInt32]22) # image offset (6 + 16)

# Write PNG bytes
$bw.Write($png)

# Flush and write file
$bw.Flush()
[System.IO.File]::WriteAllBytes($dest, $ms.ToArray())
Write-Host "Created ICO: $dest (contains PNG data)"

$bw.Close()
$ms.Close()
exit 0
