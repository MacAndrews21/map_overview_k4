<?xml version="1.0" encoding="UTF-8"?>
<StyledLayerDescriptor version="1.0.0" 
    xmlns="http://www.opengis.net/sld" 
    xmlns:ogc="http://www.opengis.net/ogc" 
    xmlns:xlink="http://www.w3.org/1999/xlink" 
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="http://www.opengis.net/sld http://schemas.opengis.net/sld/1.0.0/StyledLayerDescriptor.xsd">
  
  <NamedLayer>
    <Name>Straßen und Wege</Name>
    <UserStyle>
      <Name>Linien mit mehreren Regeln</Name>
      <Title>Beispiel für Linien-Styling mit verschiedenen Regeln</Title>
      <Abstract>Dieses SLD demonstriert mehrere Rules für die Darstellung von Linien mit unterschiedlichen Stilen basierend auf Attributen. Es enthält auch eine Default-Rule für alle nicht explizit gefilterten Linien.</Abstract>
      
      <FeatureTypeStyle>
        
        <!-- Rule 1: Autobahnen (Highways) - Dicke rote Linien -->
        <Rule>
          <Name>Autobahn</Name>
          <Title>Autobahnen</Title>
          <Abstract>Darstellung von Autobahnen mit dicken roten Linien</Abstract>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>typ</ogc:PropertyName>
              <ogc:Literal>autobahn</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>100000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#FF0000</CssParameter>
              <CssParameter name="stroke-width">6</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">round</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
        <!-- Rule 2: Bundesstraßen - Mitteldicke orange Linien -->
        <Rule>
          <Name>Bundesstrasse</Name>
          <Title>Bundesstraßen</Title>
          <Abstract>Darstellung von Bundesstraßen mit mitteldicken orangen Linien</Abstract>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>typ</ogc:PropertyName>
              <ogc:Literal>bundesstrasse</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>100000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#FF8800</CssParameter>
              <CssParameter name="stroke-width">4</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">round</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
        <!-- Rule 3: Hauptstraßen - Gelbe Linien -->
        <Rule>
          <Name>Hauptstrasse</Name>
          <Title>Hauptstraßen</Title>
          <Abstract>Darstellung von Hauptstraßen mit gelben Linien</Abstract>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>typ</ogc:PropertyName>
              <ogc:Literal>hauptstrasse</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>50000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#FFFF00</CssParameter>
              <CssParameter name="stroke-width">3</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">round</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
        <!-- Rule 4: Nebenstraßen - Dünne weiße Linien -->
        <Rule>
          <Name>Nebenstrasse</Name>
          <Title>Nebenstraßen</Title>
          <Abstract>Darstellung von Nebenstraßen mit dünnen weißen Linien</Abstract>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>typ</ogc:PropertyName>
              <ogc:Literal>nebenstrasse</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>25000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#FFFFFF</CssParameter>
              <CssParameter name="stroke-width">2</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">round</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
        <!-- Rule 5: Fußwege - Gestrichelte braune Linien -->
        <Rule>
          <Name>Fussweg</Name>
          <Title>Fußwege</Title>
          <Abstract>Darstellung von Fußwegen mit gestrichelten braunen Linien</Abstract>
          <ogc:Filter>
            <ogc:PropertyIsEqualTo>
              <ogc:PropertyName>typ</ogc:PropertyName>
              <ogc:Literal>fussweg</ogc:Literal>
            </ogc:PropertyIsEqualTo>
          </ogc:Filter>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>10000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#8B4513</CssParameter>
              <CssParameter name="stroke-width">1.5</CssParameter>
              <CssParameter name="stroke-dasharray">5 2</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">round</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
        <!-- Rule 6: Default-Regel - Für alle anderen Linien -->
        <Rule>
          <Name>Default</Name>
          <Title>Sonstige Linien</Title>
          <Abstract>Default-Stil für alle Linien, die nicht von den anderen Regeln erfasst werden</Abstract>
          <!-- Keine Filter-Definition bedeutet, dass diese Regel für alle Features gilt -->
          <!-- Diese Regel wird nur angewendet, wenn keine der obigen Regeln zutrifft -->
          <ElseFilter/>
          <MinScaleDenominator>1</MinScaleDenominator>
          <MaxScaleDenominator>100000</MaxScaleDenominator>
          <LineSymbolizer>
            <Stroke>
              <CssParameter name="stroke">#808080</CssParameter>
              <CssParameter name="stroke-width">1</CssParameter>
              <CssParameter name="stroke-opacity">0.7</CssParameter>
              <CssParameter name="stroke-linejoin">round</CssParameter>
              <CssParameter name="stroke-linecap">butt</CssParameter>
            </Stroke>
          </LineSymbolizer>
        </Rule>
        
      </FeatureTypeStyle>
    </UserStyle>
  </NamedLayer>
</StyledLayerDescriptor>
