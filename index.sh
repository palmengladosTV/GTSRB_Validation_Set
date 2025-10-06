#!/bin/bash

# Datei im Miniset-Ordner anlegen/leeren
> Miniset/index.txt

# über alle Dateien in Miniset iterieren
for file in Miniset/*; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")       # kompletter Dateiname
        prefix=${filename:0:2}             # die ersten beiden Zeichen
        echo "$filename $prefix" >> Miniset/index.txt
    fi
done

echo "index.txt wurde in Miniset erstellt."
