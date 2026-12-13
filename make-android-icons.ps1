param([string]$OutDir)
Add-Type -AssemblyName System.Drawing
$src = "C:\Users\Caner_Kayacan\PlyLauncher\src-tauri\icons\android"
$dark = [System.Drawing.Color]::FromArgb(255, 10, 13, 19)
$density = @{
  "mdpi"   = @(48, 108)
  "hdpi"   = @(72, 162)
  "xhdpi"  = @(96, 216)
  "xxhdpi" = @(144, 324)
  "xxxhdpi" = @(192, 432)
}

function Make-Circular([System.Drawing.Bitmap]$bmp) {
  $w = $bmp.Width; $h = $bmp.Height
  $cx = ($w - 1) / 2.0; $cy = ($h - 1) / 2.0; $r = $w / 2.0
  for ($x = 0; $x -lt $w; $x++) {
    for ($y = 0; $y -lt $h; $y++) {
      $dx = $x - $cx; $dy = $y - $cy
      if (([math]::Sqrt($dx * $dx + $dy * $dy)) -gt $r) {
        $bmp.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0))
      }
    }
  }
}

function Flood-Fill-Transparent([System.Drawing.Bitmap]$bmp) {
  $w = $bmp.Width; $h = $bmp.Height
  $visited = New-Object 'bool[,]' $w, $h
  $stack = New-Object System.Collections.Generic.Stack[System.Drawing.Point]
  $w1 = $w - 1; $h1 = $h - 1
  $stack.Push((New-Object System.Drawing.Point -ArgumentList 0, 0))
  $stack.Push((New-Object System.Drawing.Point -ArgumentList $w1, 0))
  $stack.Push((New-Object System.Drawing.Point -ArgumentList 0, $h1))
  $stack.Push((New-Object System.Drawing.Point -ArgumentList $w1, $h1))
  $tol = 45
  while ($stack.Count -gt 0) {
    $p = $stack.Pop()
    if ($p.X -lt 0 -or $p.Y -lt 0 -or $p.X -ge $w -or $p.Y -ge $h) { continue }
    if ($visited[$p.X, $p.Y]) { continue }
    $c = $bmp.GetPixel($p.X, $p.Y)
    if ($c.R -le $tol -and $c.G -le $tol -and $c.B -le $tol) {
      $visited[$p.X, $p.Y] = $true
      $bmp.SetPixel($p.X, $p.Y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0))
      $stack.Push((New-Object System.Drawing.Point -ArgumentList ($p.X + 1), $p.Y))
      $stack.Push((New-Object System.Drawing.Point -ArgumentList ($p.X - 1), $p.Y))
      $stack.Push((New-Object System.Drawing.Point -ArgumentList $p.X, ($p.Y + 1)))
      $stack.Push((New-Object System.Drawing.Point -ArgumentList $p.X, ($p.Y - 1)))
    }
  }
}

foreach ($d in $density.Keys) {
  $legacy = $density[$d][0]; $fgSize = $density[$d][1]
  $dst = Join-Path $OutDir "mipmap-$d"
  New-Item -ItemType Directory -Force -Path $dst | Out-Null
  $srcIcon = (Resolve-Path (Join-Path $src "mipmap-$d\ic_launcher.png")).Path
  Copy-Item $srcIcon (Join-Path $dst "ic_launcher.png") -Force

  # Round: circular mask of legacy icon
  $bmp = [System.Drawing.Bitmap]::new($srcIcon)
  $out = [System.Drawing.Bitmap]::new($legacy, $legacy)
  $g = [System.Drawing.Graphics]::FromImage($out)
  $g.InterpolationMode = 'HighQualityBicubic'
  $g.SmoothingMode = 'AntiAlias'
  $g.Clear([System.Drawing.Color]::Transparent)
  $g.DrawImage($bmp, 0, 0, $legacy, $legacy)
  $g.Dispose(); $bmp.Dispose()
  Make-Circular $out
  $out.Save((Join-Path $dst "ic_launcher_round.png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $out.Dispose()

  # Background: solid dark square at fg size
  $bg = [System.Drawing.Bitmap]::new($fgSize, $fgSize)
  $g2 = [System.Drawing.Graphics]::FromImage($bg)
  $g2.Clear($dark)
  $g2.Dispose()
  $bg.Save((Join-Path $dst "ic_launcher_background.png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $bg.Dispose()

  # Foreground: flood-fill transparent on Ply foreground
  $srcFgPath = (Resolve-Path (Join-Path $src "mipmap-$d\ic_launcher_foreground.png")).Path
  $srcFg = [System.Drawing.Bitmap]::new($srcFgPath)
  $fgb = [System.Drawing.Bitmap]::new($fgSize, $fgSize)
  $g3 = [System.Drawing.Graphics]::FromImage($fgb)
  $g3.InterpolationMode = 'HighQualityBicubic'
  $g3.SmoothingMode = 'AntiAlias'
  $g3.Clear([System.Drawing.Color]::Transparent)
  $g3.DrawImage($srcFg, 0, 0, $fgSize, $fgSize)
  $g3.Dispose(); $srcFg.Dispose()
  Flood-Fill-Transparent $fgb
  $fgb.Save((Join-Path $dst "ic_launcher_foreground.png"), [System.Drawing.Imaging.ImageFormat]::Png)
  $fgb.Dispose()
  "mipmap-$d done"
}
