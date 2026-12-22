$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
$size = 512
$bmp = New-Object System.Drawing.Bitmap($size, $size, [System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)
# Deep navy badge and cyan ring
$rect = New-Object System.Drawing.Rectangle(28,28,456,456)
$bg = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,8,15,35))
$g.FillEllipse($bg,$rect)
$ring = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255,0,190,255),12)
$g.DrawEllipse($ring,34,34,444,444)
# Angular A mark
$pts = [System.Drawing.Point[]]@(
 [System.Drawing.Point]::new(256,82),
 [System.Drawing.Point]::new(426,414),
 [System.Drawing.Point]::new(340,414),
 [System.Drawing.Point]::new(256,240),
 [System.Drawing.Point]::new(172,414),
 [System.Drawing.Point]::new(86,414)
)
$grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
 (New-Object System.Drawing.Rectangle(86,82,340,332)),
 [System.Drawing.Color]::FromArgb(255,245,252,255),
 [System.Drawing.Color]::FromArgb(255,0,135,255),
 [System.Drawing.Drawing2D.LinearGradientMode]::ForwardDiagonal)
$g.FillPolygon($grad,$pts)
# Dark triangular counter
$cut = [System.Drawing.Point[]]@(
 [System.Drawing.Point]::new(256,250),
 [System.Drawing.Point]::new(300,342),
 [System.Drawing.Point]::new(212,342)
)
$dark = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255,8,15,35))
$g.FillPolygon($dark,$cut)
# Orbital swoosh
$orb = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255,0,220,255),24)
$orb.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$orb.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$g.DrawArc($orb,45,185,430,230,195,155)
$g.DrawArc((New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(255,130,65,255),7)),48,190,420,220,195,155)
$outPng = 'D:\AminPS5\source\assets\images\AminPS5.png'
$outIco = 'D:\AminPS5\source\assets\images\AminPS5.ico'
$bmp.Save($outPng,[System.Drawing.Imaging.ImageFormat]::Png)
$icon = [System.Drawing.Icon]::FromHandle($bmp.GetHicon())
$stream = [System.IO.File]::Create($outIco)
$icon.Save($stream)
$stream.Dispose()
$icon.Dispose()
$g.Dispose(); $bmp.Dispose(); $bg.Dispose(); $ring.Dispose(); $grad.Dispose(); $dark.Dispose(); $orb.Dispose()
Write-Output "Created $outPng and $outIco"
