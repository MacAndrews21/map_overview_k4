```mermaid
flowchart TD
    Start["Scriptstart"] --> OpenCSV["Öffne CSV-Datei"]
    OpenCSV --> WriteHeader["Schreibe Header"]
    WriteHeader --> firstSector["firstSector(kb)"]
    WriteHeader --> secondSector["secondSector(kb)"]
    WriteHeader --> thirdSector["thirdSector(kb)"]
    WriteHeader --> fourthSector["fourthSector(kb)"]

    firstSector --> xToTheEast["xToTheEast(sheet)"]
    firstSector --> yUp["yUp(sheet)"]
    firstSector --> WritePolygon["Schreibe Polygon in CSV"]

    secondSector --> xToTheEast
    secondSector --> yDown["yDown(sheet)"]
    secondSector --> WritePolygon

    thirdSector --> xToTheWest["xToTheWest(sheet)"]
    thirdSector --> yDown
    thirdSector --> WritePolygon

    fourthSector --> xToTheWest
    fourthSector --> yUp
    fourthSector --> WritePolygon

    WritePolygon --> CloseCSV["Schließe CSV-Datei"]
```
