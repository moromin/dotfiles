# Layout Rules & Design Principles

## Core Principles

### 1. Clarity & Simplicity
- Keep diagrams easy to read
- Remove unnecessary complexity
- One diagram = one purpose

### 2. Consistency
- Uniform colors, sizes, fonts across all diagrams
- Standardized icon sizes and line weights
- Consistent taxonomy and naming

### 3. Proper Labeling
- Label every component clearly
- Use legends for specialized notation
- Include title, description, and metadata

## Layout Guidelines

### Grid & Alignment

| Rule | Value |
|------|-------|
| Grid size | 10px |
| Minimum spacing | 20px between elements |
| Standard shape width | 100-150px |
| Standard shape height | 40-60px |

### Text & Fonts

| Rule | Value |
|------|-------|
| Language | **All text must be in English** |
| Font family | Always specify `fontFamily=Helvetica` |
| Font size | 14-18px for readability |
| Label position | Center or below shape |

### Arrows & Connections

| Rule | Description |
|------|-------------|
| Direction | Always use directional arrows (not lines) |
| Bidirectional | Use two separate arrows, not double-ended |
| Labels | Add labels when relationship isn't obvious |
| Routing | Use orthogonal (right-angle) edges |
| XML order | Place edges BEFORE shapes for proper layering |

## Diagram Hierarchy (C4 Model)

Use progressive disclosure - start broad, narrow progressively:

```
Level 1: Context Diagram
├── External systems, personas, boundaries
│
Level 2: Container Diagram
├── High-level components, data flows
│
Level 3: Component Diagram
├── Specific technologies, integration points
│
Level 4: Code/Deployment Diagram
└── Implementation details
```

## Container Patterns

### AWS-style Grouping
```
AWS Cloud (outermost)
├── Region
│   ├── VPC
│   │   ├── Availability Zone
│   │   │   ├── Public Subnet
│   │   │   └── Private Subnet
```

### Functional Grouping
```
System Boundary
├── Frontend Layer
├── API Layer
├── Business Logic Layer
└── Data Layer
```

## Data Flow Direction

| Pattern | Direction |
|---------|-----------|
| User interaction | Left → Right |
| Data flow | Top → Bottom |
| Request/Response | Left → Right (request), Right → Left (response) |
| Hierarchy | Top → Bottom |

## Accessibility

- Ensure sufficient color contrast
- Use color + pattern (not color alone)
- Provide legends for notation
- Avoid red/green only distinctions

## Verification Checklist

Before finalizing:
- [ ] All text in English
- [ ] All fonts explicitly specified
- [ ] Grid-aligned positions
- [ ] Sufficient spacing between elements
- [ ] Arrows ordered before shapes in XML
- [ ] Consistent styling throughout
- [ ] Labels readable at export size
