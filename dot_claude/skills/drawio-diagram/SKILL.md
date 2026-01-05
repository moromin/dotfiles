---
name: drawio-diagram
description: draw.io形式（.drawio/.xml）でアーキテクチャ図、システム構成図、フローチャートなどを作成するスキル。XMLを直接編集して図を生成する。Use when: 「draw.ioで図を作成して」「システム構成図を描いて」「アーキテクチャ図を作って」「フローチャートを作成して」「シーケンス図をdrawioで」などdraw.io形式での図作成を求められたとき。 (user)
---

# draw.io Diagram Skill

draw.io形式のXMLを直接編集して各種図を作成する。

## Workflow

### Step 1: Determine Diagram Type

| Type | Use Case |
|------|----------|
| System/Architecture | インフラ構成、コンポーネント関係 |
| Flowchart | プロセス、ワークフロー、判断フロー |
| Sequence | API呼び出し、時系列のやりとり |
| ER Diagram | データモデル、エンティティ関係 |
| Network | ネットワーク構成、セキュリティ境界 |

### Step 2: Create XML Structure

Base template:

```xml
<mxfile host="app.diagrams.net" modified="2024-01-01T00:00:00.000Z" agent="Claude" version="21.0.0">
  <diagram name="Page-1" id="page1">
    <mxGraphModel dx="1000" dy="600" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="827" pageHeight="1169" math="0" shadow="0">
      <root>
        <mxCell id="0"/>
        <mxCell id="1" parent="0"/>
        <!-- Components here -->
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```

### Step 3: Add Components

See [references/xml-format.md](references/xml-format.md) for mxCell syntax.

**Basic shape:**
```xml
<mxCell id="2" value="Component" style="rounded=1;whiteSpace=wrap;html=1;fontFamily=Helvetica;fontSize=14;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="120" height="60" as="geometry"/>
</mxCell>
```

**Connection (arrow):**
```xml
<mxCell id="3" style="edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;endArrow=classic;" edge="1" parent="1" source="2" target="4">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
```

### Step 4: Apply Layout Rules

See [references/layout-rules.md](references/layout-rules.md) for best practices.

**Key rules:**
- **All text in English**: Labels, titles, and annotations must be in English
- Grid alignment: Use 10px grid increments
- Font size: Use 14-18px for readability
- Arrows first: Place edge elements before shapes in XML for proper layering
- Always specify `fontFamily` in each element's style

### Step 5: Output & Verify

Save as `.drawio` file (XML format), then export to PNG for verification.

**Default output directory:** `001_Images/` (unless otherwise specified)

```bash
drawio -x -f png -s 2 -t -o 001_Images/diagram.drawio.png diagram.drawio
```

| Option | Description |
|--------|-------------|
| `-x` | Export mode (no GUI) |
| `-f png` | Output format (png, pdf, svg, jpg) |
| `-s 2` | Scale factor (2x for high resolution) |
| `-t` | Transparent background |
| `-o` | Output file path (default: `001_Images/`) |

**Always verify PNG output** to check:
- Font rendering
- Arrow connections and layering
- Spacing and alignment
- Text readability at export size

## Quick Examples

### Simple Flow
```xml
<!-- Arrow (背面に配置) -->
<mxCell id="e1" style="edgeStyle=orthogonalEdgeStyle;rounded=0;endArrow=classic;fontFamily=Helvetica;" edge="1" parent="1" source="n1" target="n2">
  <mxGeometry relative="1" as="geometry"/>
</mxCell>
<!-- Nodes -->
<mxCell id="n1" value="Start" style="ellipse;whiteSpace=wrap;html=1;fontFamily=Helvetica;fontSize=14;" vertex="1" parent="1">
  <mxGeometry x="100" y="100" width="80" height="40" as="geometry"/>
</mxCell>
<mxCell id="n2" value="End" style="ellipse;whiteSpace=wrap;html=1;fontFamily=Helvetica;fontSize=14;" vertex="1" parent="1">
  <mxGeometry x="250" y="100" width="80" height="40" as="geometry"/>
</mxCell>
```

### Container with Children
```xml
<mxCell id="c1" value="Container" style="swimlane;fontFamily=Helvetica;fontSize=14;" vertex="1" parent="1">
  <mxGeometry x="50" y="50" width="300" height="200" as="geometry"/>
</mxCell>
<mxCell id="c1-child" value="Child" style="rounded=1;whiteSpace=wrap;html=1;fontFamily=Helvetica;" vertex="1" parent="c1">
  <mxGeometry x="20" y="40" width="100" height="40" as="geometry"/>
</mxCell>
```

## Resources

- [XML Format Reference](references/xml-format.md) - mxCell syntax details
- [Layout Rules](references/layout-rules.md) - Design principles and best practices
