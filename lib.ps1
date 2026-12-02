# Variables / Parameters
$originals = ".\originals\"
$images = ".\images\"
$lib = ".\lib\"

# folder checks
if(!(Test-Path $lib))
{
    New-Item -ItemType Directory -Path $lib
}