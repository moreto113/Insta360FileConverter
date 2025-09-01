$directory = Read-Host "Please enter the full path to the directory (e.g., C:\Users\YourUsername\Documents)"

if (-not [string]::IsNullOrEmpty($directory))
{
    if (Test-Path -Path $directory -PathType Container){
        $files = Get-ChildItem -Path $directory -File

        foreach ($file in $files){
            $newFileName = "$($file.BaseName).mp4"
            $newFilePath = Join-Path -Path $directory -ChildPath $newFileName
            Rename-Item -Path $file.FullName -NewName $newFilePath -Force
            Write-Host "Renamed '$($file.Name)' to '$newFileName'."
        }
        Write-Host "Finished renaming all files in '$directory'."
    } else {
        Write-Host "Directory does not exsist"
    } 
} else {
    Write-Host "Directory does not exsist"
}