import urllib.request
import zipfile
import os

url = "https://lottie.host/eb096be3-b630-4c10-9dea-e8c5ff1617cc/ULnYyOL4Cy.lottie"
save_path = "assets/animations/confirm.zip"
extract_path = "assets/animations/"

try:
    print(f"Downloading from {url}...")
    with urllib.request.urlopen(url) as response, open(save_path, 'wb') as out_file:
        out_file.write(response.read())
    print("Download complete.")

    if zipfile.is_zipfile(save_path):
        print("Extracting zip file...")
        with zipfile.ZipFile(save_path, 'r') as zip_ref:
            zip_ref.extractall(extract_path)
            # List extracted files
            print("Extracted files:")
            for file in zip_ref.namelist():
                print(f" - {file}")
                # Rename .json file to confirm.json for easier access
                if file.endswith('.json') and 'manifest' not in file:
                     os.rename(os.path.join(extract_path, file), os.path.join(extract_path, 'confirm.json'))
                     print(f"Renamed {file} to confirm.json")
    else:
        print("File is not a zip file.")

except Exception as e:
    print(f"Error: {e}")
