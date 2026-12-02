# Variables / Parameters
$originals = ".\originals\"
$images = ".\images\"
$lib = ".\lib\"
$jsonFile = ".\images.json"
$baseUrl = "http://www.bgc-jena.mpg.de/~freiland/biodiv/images/Bio"

# Images Download
$currentDate = Get-Date -date "2026-12-01"
$today = Get-Date

# folder checks
if(!(Test-Path $originals))
{
    New-Item -ItemType Directory -Path $originals
}

if(!(Test-Path $images))
{
    New-Item -ItemType Directory -Path $images
}

while($currentDate -le $today)
{
    # Write-Output (Get-Date -format "yyyyMMdd" -date $currentDate)
    try 
    {
        $source = $baseUrl+$(Get-Date -format "yyyyMMdd" -date $currentDate)+"1400.jpg"
        $contentType = (Invoke-WebRequest $source -Method Head).Headers.'Content-Type'

        if($contentType -eq "image/jpeg")
        {
            $destination = $images+$(Get-Date -format "yyyy-MM-dd" -date $currentDate)+".jpg"
            if(Test-Path $destination)
            {
                Write-Output "The image for $(Get-Date -format "yyyy-MM-dd" -date $currentDate) was downloaded already."
                continue;
            }

            Invoke-WebRequest $source -OutFile $destination

            # image copy to originals
            Copy-Item $destination -Destination $originals -Force
            
            # image resolution
            .\lib\ffmpeg.exe -i $destination -vf "scale=1280:720:force_original_aspect_ratio=decrease" $destination -y

            # image optimization
            .\lib\jpegtran.exe -optimize $destination $destination
            #.\lib\jpegoptim.exe --max=55 -o --strip-all $destination
            
        }
        else
        {
            Write-Output "There is no image for $(Get-Date -format "yyyy-MM-dd" -date $currentDate)."
        }
    } 
    catch 
    {
	Write-Warning $Error[0]
        Write-Output "Cannot find image for $(Get-Date -format "yyyy-MM-dd" -date $currentDate)"
    }
    finally
    {
        $currentDate = (Get-Date -date $currentDate).AddDays(1)
    }

    
}

# JSON File

$jsonBase = @{}
$list = New-Object System.Collections.ArrayList

foreach($file in (Get-ChildItem $images | Sort-Object -Property Name))
{
    $list.Add($file.Name) | Out-Null
}

$jsonBase.Add("images",$list)

$jsonBase | ConvertTo-Json -Depth 10 | Out-File $jsonFile -Encoding Default