# cmus_cover

A simple script that exracts the cover of the playing song from the file, puts it in `/tmp/cover_file`.
Accompanied by a KDE Widget that diplays that cover.


# Usage

Clone the repository. Install the widget as appropriate.  
Make the `extractor.sh` executable: `chmod +x extractor.sh`.

Set the extractor as a `status_display_program` in cmus:

in cmus: `:set status_display_program=/path/to/extractor.sh`

