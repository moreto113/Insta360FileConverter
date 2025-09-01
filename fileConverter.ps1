$directory = Read-Host "Please enter the full path to the directory (e.g., C:\Users\YourUsername\Documents)"

if (-not [string]::IsNullOrEmpty($directory))
{
    if (Test-Path -Path $directory -PathType Container){
        $files = Get-ChildItem -Path $directory -File

        foreach ($file in $files){
        $newExtension = $null
        switch ($file.Extension) {
                ".insv" {
                    $newExtension = ".mp4"
                }
                ".lrv" {
                    $newExtension = ".mp4"
                }
                ".insp" {
                    $newExtension = ".png"
                }
                default {
                    Write-Host "Skipping '$($file.Name)' because it's not a supported Insta360 file type."
                }
            }

            if ($newExtension){
                $newFile = "$($file.BaseName)$newExtension"

                Rename-Item -Path $file.FullName -NewName $newFile -Force
                Write-Host "Renamed '$($file.Name)' to '$newFile'."
            }
        }
        Write-Host "Finished renaming all files in '$directory'."
    } else {
        Write-Host "Directory does not exsist"
    } 
} else {
    Write-Host "Directory does not exsist"
}