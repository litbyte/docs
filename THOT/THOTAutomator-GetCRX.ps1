$ErrorActionPreference = "Stop"

$ExtensionId = "nkglpgcpgfpiigpkhlfjnndifnpgfngg"
$DownloadUrl = "https://edge.microsoft.com/extensionwebstorebase/v1/crx?response=redirect&x=id%3D$ExtensionId%26installsource%3Dondemand%26uc"
$TempFile = Join-Path ([System.IO.Path]::GetTempPath()) "$ExtensionId.crx"

Add-Type -AssemblyName System.IO.Compression

function Read-ZipJson($Zip, $EntryName) {
    $Entry = $Zip.GetEntry($EntryName)
    if (-not $Entry) { throw "$EntryName not found in the CRX package." }

    $Reader = New-Object System.IO.StreamReader($Entry.Open(), [System.Text.Encoding]::UTF8)
    try { $Reader.ReadToEnd() | ConvertFrom-Json }
    finally { $Reader.Dispose() }
}

Invoke-WebRequest -Uri $DownloadUrl -OutFile $TempFile -UseBasicParsing

$Bytes = [System.IO.File]::ReadAllBytes($TempFile)
if ($Bytes.Length -lt 16 -or [System.Text.Encoding]::ASCII.GetString($Bytes, 0, 4) -ne "Cr24") {
    throw "The downloaded file is not a valid CRX package."
}
if ([System.BitConverter]::ToUInt32($Bytes, 4) -ne 3) {
    throw "Only CRX3 packages are supported."
}

# CRX3 layout: 12-byte preamble + header + ZIP archive
$ZipOffset = 12 + [System.BitConverter]::ToUInt32($Bytes, 8)
$Stream = New-Object System.IO.MemoryStream($Bytes, $ZipOffset, ($Bytes.Length - $ZipOffset))
$Zip = New-Object System.IO.Compression.ZipArchive($Stream)

try {
    $Manifest = Read-ZipJson $Zip "manifest.json"
    $Name = $Manifest.name
    $Version = $Manifest.version

    # Resolve localized names such as __MSG_extName__
    if ($Name -match '^__MSG_(.+)__$') {
        $Key = $Matches[1]
        $Messages = Read-ZipJson $Zip "_locales/$($Manifest.default_locale)/messages.json"
        $Name = $Messages.$Key.message
    }
}
finally {
    $Zip.Dispose()
}

$InvalidChars = "[{0}]" -f [regex]::Escape(-join [System.IO.Path]::GetInvalidFileNameChars())
$FileName = "$Name - v$Version.crx" -replace $InvalidChars, "_"
$OutputFile = Join-Path $PWD.Path $FileName

Move-Item -LiteralPath $TempFile -Destination $OutputFile -Force

$File = Get-Item -LiteralPath $OutputFile
Write-Host "Download completed!"
Write-Host "File: $($File.FullName)"
Write-Host "Size: $($File.Length) bytes"