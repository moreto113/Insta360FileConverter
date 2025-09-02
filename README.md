This is a simple PowerShell script created to help you quickly organize and convert media files from an Insta360 camera. It automatically renames specific file types to more common video and image formats.
Features
    Video Conversion: Converts .insv (original video) and .lrv (low-resolution video proxy) files into standard .mp4 files.
    Photo Conversion: Renames .insp (Insta360 photo) files to the standard .png format.
    Smart Processing: The script only processes the specified Insta360 file types and skips any unsupported files in the directory, so you can run it without worrying about other files.
How to Use
    Save the Script: Copy the code and save it as a file named convert_insta360.ps1 on your computer.
    Open PowerShell: Search for "PowerShell" in your Start Menu and open the application.
    Run the Script:
        Navigate to the directory where you saved the script. For example, if you saved it on your Desktop, you would type cd C:\Users\YourUsername\Desktop and press Enter.
        Run the script by typing .\convert_insta360.ps1 and pressing Enter.
    Follow the Prompt: The script will ask you to enter the full path to the folder containing your Insta360 files. Paste the path (e.g., D:\DCIM\Camera01) and press Enter.
The script will then automatically rename all supported files in that directory.
