# SLD Beispiel für Linien-Styling

## Überblick

Diese Datei (`example_line_styles.sld`) enthält ein vollständiges Beispiel für ein Styled Layer Descriptor (SLD) Dokument nach der OGC SLD 1.0.0 Spezifikation.

**Spezifikation:** http://www.opengis.net/sld  
**Schema:** http://schemas.opengis.net/sld/1.0.0/StyledLayerDescriptor.xsd

## Beschreibung

Das SLD definiert verschiedene Darstellungsregeln für Linien-Features (z.B. Straßen, Wege). Es demonstriert:

- **Mehrere Rules** mit unterschiedlichen Filtern und Stilen
- **Attribut-basierte Filterung** (über das Attribut `typ`)
- **Eine Default-Rule** für alle Linien, die nicht von den anderen Regeln erfasst werden

## Struktur der Rules

Das SLD enthält folgende 6 Rules:

### 1. Autobahn
- **Filter:** `typ = 'autobahn'`
- **Stil:** Dicke rote Linie (6px, #FF0000)
- **Maßstab:** 1:1 bis 1:100.000

### 2. Bundesstraße
- **Filter:** `typ = 'bundesstrasse'`
- **Stil:** Mitteldicke orange Linie (4px, #FF8800)
- **Maßstab:** 1:1 bis 1:100.000

### 3. Hauptstraße
- **Filter:** `typ = 'hauptstrasse'`
- **Stil:** Gelbe Linie (3px, #FFFF00)
- **Maßstab:** 1:1 bis 1:50.000

### 4. Nebenstraße
- **Filter:** `typ = 'nebenstrasse'`
- **Stil:** Dünne weiße Linie (2px, #FFFFFF)
- **Maßstab:** 1:1 bis 1:25.000

### 5. Fußweg
- **Filter:** `typ = 'fussweg'`
- **Stil:** Gestrichelte braune Linie (1.5px, #8B4513, dasharray: 5 2)
- **Maßstab:** 1:1 bis 1:10.000

### 6. Default (Sonstige Linien)
- **Filter:** `<ElseFilter/>` - Greift für alle anderen Features
- **Stil:** Halbtransparente graue Linie (1px, #808080, Opacity: 0.7)
- **Maßstab:** 1:1 bis 1:100.000

## Verwendung

### Mit GeoServer
1. Laden Sie die SLD-Datei in GeoServer hoch
2. Weisen Sie sie einem Layer mit Linien-Geometrien zu
3. Stellen Sie sicher, dass Ihr Layer ein Attribut `typ` besitzt

### Mit QGIS
1. Laden Sie Ihren Linien-Layer
2. Öffnen Sie die Layer-Eigenschaften → Symbologie
3. Wählen Sie "Stil laden" und importieren Sie die SLD-Datei

### Mit MapServer
Fügen Sie in Ihrer Mapfile hinzu:
```
LAYER
  NAME "strassen"
  TYPE LINE
  CONNECTIONTYPE ...
  DATA ...
  CLASS
    STYLE
      # Verweis auf die SLD-Datei
    END
  END
END
```

## Technische Details

### Verwendete OGC Filter
- `<ogc:PropertyIsEqualTo>` - Gleichheitsvergleich für Attributwerte
- `<ElseFilter/>` - Catch-all für nicht gefilterte Features

### Stroke-Parameter
- `stroke` - Linienfarbe (Hex-Wert)
- `stroke-width` - Linienbreite in Pixeln
- `stroke-opacity` - Transparenz (0.0 bis 1.0)
- `stroke-linejoin` - Verbindungsstil an Ecken (round, miter, bevel)
- `stroke-linecap` - Linienendentyp (round, butt, square)
- `stroke-dasharray` - Strichmuster (z.B. "5 2" = 5px Strich, 2px Lücke)

### Maßstabsbereiche
Die `MinScaleDenominator` und `MaxScaleDenominator` Elemente definieren, bei welchen Maßstäben eine Rule aktiv ist:
- Kleinere Werte = größere Maßstäbe (näher herangezoomt)
- Größere Werte = kleinere Maßstäbe (weiter herausgezoomt)

## Anpassung

Um das SLD an Ihre Daten anzupassen:

1. **Attributname ändern:** Ersetzen Sie `<ogc:PropertyName>typ</ogc:PropertyName>` durch Ihren Attributnamen
2. **Attributwerte ändern:** Passen Sie die `<ogc:Literal>` Werte in den Filtern an
3. **Farben ändern:** Ändern Sie die Hex-Werte in den `stroke` Parametern
4. **Linienbreiten anpassen:** Ändern Sie die `stroke-width` Werte
5. **Maßstäbe anpassen:** Ändern Sie die `MinScaleDenominator` und `MaxScaleDenominator` Werte

## Validierung

Um zu überprüfen, ob das SLD valide ist:

```bash
# Mit xmllint (falls installiert)
xmllint --noout --schema http://schemas.opengis.net/sld/1.0.0/StyledLayerDescriptor.xsd example_line_styles.sld

# Mit Python
python3 -c "import xml.etree.ElementTree as ET; ET.parse('example_line_styles.sld'); print('Valid XML')"
```

## Weitere Informationen

- [OGC SLD Specification](https://www.ogc.org/standards/sld)
- [GeoServer SLD Documentation](https://docs.geoserver.org/stable/en/user/styling/sld/index.html)
- [OGC Filter Encoding Specification](https://www.ogc.org/standards/filter)
