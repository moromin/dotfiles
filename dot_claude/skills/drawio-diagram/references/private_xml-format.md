# draw.io XML Format Reference

## mxCell Element

All shapes and connections are `mxCell` elements.

### Vertex (Shape)

```xml
<mxCell id="unique-id" value="Label Text" style="style-string" vertex="1" parent="parent-id">
  <mxGeometry x="0" y="0" width="100" height="50" as="geometry"/>
</mxCell>
```

| Attribute | Description |
|-----------|-------------|
| `id` | Unique identifier (string) |
| `value` | Display text (supports HTML) |
| `style` | Semicolon-separated style properties |
| `vertex="1"` | Marks as shape (required for shapes) |
| `parent` | Parent cell ID ("1" = root, or container ID) |

### Edge (Connection)

```xml
<mxCell id="unique-id" style="style-string" edge="1" parent="1" source="source-id" target="target-id">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

| Attribute | Description |
|-----------|-------------|
| `edge="1"` | Marks as connection |
| `source` | Source cell ID |
| `target` | Target cell ID |

## Common Style Properties

### Shape Styles

| Property | Values | Description |
|----------|--------|-------------|
| `shape` | `rectangle`, `ellipse`, `rhombus`, `hexagon`, `cylinder`, `actor`, `cloud` | Shape type |
| `rounded` | `0`, `1` | Rounded corners |
| `whiteSpace` | `wrap` | Enable text wrapping |
| `html` | `1` | Enable HTML in labels |
| `fillColor` | `#RRGGBB`, `none` | Background color |
| `strokeColor` | `#RRGGBB`, `none` | Border color |
| `strokeWidth` | Number | Border thickness |
| `fontFamily` | Font name | **Always specify!** |
| `fontSize` | Number | Font size in px |
| `fontColor` | `#RRGGBB` | Text color |
| `fontStyle` | `0`=normal, `1`=bold, `2`=italic, `3`=bold+italic | Text style |
| `align` | `left`, `center`, `right` | Horizontal alignment |
| `verticalAlign` | `top`, `middle`, `bottom` | Vertical alignment |
| `opacity` | `0-100` | Transparency |
| `dashed` | `0`, `1` | Dashed border |

### Edge Styles

| Property | Values | Description |
|----------|--------|-------------|
| `edgeStyle` | `orthogonalEdgeStyle`, `entityRelationEdgeStyle`, `elbowEdgeStyle`, `none` | Connection routing |
| `curved` | `0`, `1` | Curved lines |
| `endArrow` | `classic`, `block`, `open`, `oval`, `diamond`, `none` | Arrow head |
| `startArrow` | Same as endArrow | Arrow tail |
| `endFill` | `0`, `1` | Fill arrow head |
| `exitX`, `exitY` | `0-1` | Exit point on source |
| `entryX`, `entryY` | `0-1` | Entry point on target |

### Special Shapes

**Swimlane (Container):**
```xml
style="swimlane;horizontal=1;startSize=30;fontFamily=Helvetica;"
```

**Decision (Diamond):**
```xml
style="rhombus;whiteSpace=wrap;html=1;fontFamily=Helvetica;"
```

**Database (Cylinder):**
```xml
style="shape=cylinder3;whiteSpace=wrap;html=1;fontFamily=Helvetica;"
```

**Actor:**
```xml
style="shape=umlActor;verticalLabelPosition=bottom;fontFamily=Helvetica;"
```

**Cloud:**
```xml
style="ellipse;shape=cloud;whiteSpace=wrap;html=1;fontFamily=Helvetica;"
```

## mxGeometry

### For Vertices
```xml
<mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
```

### For Edges (relative)
```xml
<mxGeometry relative="1" as="geometry">
  <mxPoint x="200" y="150" as="sourcePoint"/>
  <mxPoint x="300" y="150" as="targetPoint"/>
</mxGeometry>
```

### Waypoints (Edge routing)
```xml
<mxGeometry relative="1" as="geometry">
  <Array as="points">
    <mxPoint x="200" y="100"/>
    <mxPoint x="200" y="200"/>
  </Array>
</mxGeometry>
```

## Color Palette (Recommended)

| Use | Color | Hex |
|-----|-------|-----|
| Primary | Blue | `#1E88E5` |
| Success | Green | `#43A047` |
| Warning | Orange | `#FB8C00` |
| Error | Red | `#E53935` |
| Neutral | Gray | `#757575` |
| Background | Light Gray | `#F5F5F5` |
| Border | Dark Gray | `#424242` |
