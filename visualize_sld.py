#!/usr/bin/env python3
"""
Visualisierung der SLD-Regeln
Dieses Skript zeigt eine textuelle Übersicht der im SLD definierten Regeln
"""

import xml.etree.ElementTree as ET

def visualize_sld(filename):
    """Parse und visualisiere die SLD Regeln"""
    
    tree = ET.parse(filename)
    root = tree.getroot()
    
    ns = {
        'sld': 'http://www.opengis.net/sld',
        'ogc': 'http://www.opengis.net/ogc'
    }
    
    print("=" * 80)
    print("SLD REGELN ÜBERSICHT")
    print("=" * 80)
    print()
    
    # Get NamedLayer info
    named_layer = root.find('sld:NamedLayer', ns)
    layer_name = named_layer.find('sld:Name', ns).text if named_layer else "N/A"
    print(f"Layer Name: {layer_name}")
    
    # Get UserStyle info
    user_style = named_layer.find('sld:UserStyle', ns) if named_layer else None
    if user_style:
        style_name = user_style.find('sld:Name', ns)
        style_title = user_style.find('sld:Title', ns)
        print(f"Style Name: {style_name.text if style_name is not None else 'N/A'}")
        print(f"Style Title: {style_title.text if style_title is not None else 'N/A'}")
    
    print()
    print("-" * 80)
    print()
    
    # Get all rules
    rules = root.findall('.//sld:Rule', ns)
    
    for idx, rule in enumerate(rules, 1):
        print(f"RULE {idx}")
        print("-" * 80)
        
        # Rule name and title
        name = rule.find('sld:Name', ns)
        title = rule.find('sld:Title', ns)
        abstract = rule.find('sld:Abstract', ns)
        
        if name is not None:
            print(f"Name:        {name.text}")
        if title is not None:
            print(f"Title:       {title.text}")
        if abstract is not None:
            print(f"Abstract:    {abstract.text}")
        
        # Check for ElseFilter (default rule)
        else_filter = rule.find('sld:ElseFilter', ns)
        if else_filter is not None:
            print(f"Filter:      <ElseFilter/> (DEFAULT REGEL)")
        else:
            # Regular filter
            filter_elem = rule.find('ogc:Filter', ns)
            if filter_elem is not None:
                prop_name = filter_elem.find('.//ogc:PropertyName', ns)
                literal = filter_elem.find('.//ogc:Literal', ns)
                if prop_name is not None and literal is not None:
                    print(f"Filter:      {prop_name.text} = '{literal.text}'")
        
        # Scale denominators
        min_scale = rule.find('sld:MinScaleDenominator', ns)
        max_scale = rule.find('sld:MaxScaleDenominator', ns)
        if min_scale is not None and max_scale is not None:
            print(f"Maßstab:     1:{min_scale.text} bis 1:{max_scale.text}")
        
        # Line symbolizer details
        line_sym = rule.find('sld:LineSymbolizer', ns)
        if line_sym is not None:
            stroke = line_sym.find('sld:Stroke', ns)
            if stroke is not None:
                print("Linienstil:")
                for param in stroke.findall('sld:CssParameter', ns):
                    param_name = param.get('name', 'unknown')
                    param_value = param.text
                    
                    # Format output based on parameter
                    if param_name == 'stroke':
                        print(f"  - Farbe:       {param_value}")
                    elif param_name == 'stroke-width':
                        print(f"  - Breite:      {param_value} px")
                    elif param_name == 'stroke-opacity':
                        print(f"  - Transparenz: {param_value}")
                    elif param_name == 'stroke-dasharray':
                        print(f"  - Strichmuster: {param_value}")
                    elif param_name == 'stroke-linejoin':
                        print(f"  - Verbindung:  {param_value}")
                    elif param_name == 'stroke-linecap':
                        print(f"  - Linienende:  {param_value}")
        
        print()
    
    print("=" * 80)
    print(f"Gesamt: {len(rules)} Regeln definiert")
    print("=" * 80)

if __name__ == '__main__':
    import sys
    
    filename = sys.argv[1] if len(sys.argv) > 1 else 'example_line_styles.sld'
    
    try:
        visualize_sld(filename)
    except Exception as e:
        print(f"Fehler beim Parsen der SLD-Datei: {e}")
        sys.exit(1)
