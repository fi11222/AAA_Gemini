#set page(
  paper: "a4",
  margin: (x: 2cm, y: 2.5cm),
  header: align(right)[
    #text(8pt, weight: "light", fill: gray)[TEI Encoding Guidelines • Sovereignty Engine Project]
  ],
  numbering: "1",
)

#set text(
  font: ("Noto Sans"),
  size: 11pt
)

#set heading(numbering: "1.1.")
#show heading: it => block(above: 1.5em, below: 1em)[
  #text(weight: "bold", fill: rgb("#1e293b"))[#it]
]

// Styling for inline code
#show raw.where(block: false): it => box(
  fill: rgb("#f1f5f9"),
  inset: (x: 3pt, y: 0pt),
  outset: (y: 3pt),
  radius: 2pt,
)[#text(font: ("IBM 3270", "DejaVu Sans Mono"), size: 9.5pt, fill: rgb("#0f172a"))[#it]]

// Styling for code blocks (syntax highlighting)
#show raw.where(block: true): it => block(
  fill: rgb("#f8fafc"),
  inset: 12pt,
  radius: 6pt,
  stroke: 1pt + rgb("#e2e8f0"),
  width: 100%,
)[#text(font: ("IBM 3270", "DejaVu Sans Mono"), size: 9.5pt)[#it]]

// Custom warning/rule block
#let rule-box(body, title: "CRITICAL RULE") = block(
  fill: rgb("#fffbeb"),
  stroke: 1pt + rgb("#f59e0b"),
  inset: 12pt,
  radius: 4pt,
  width: 100%,
)[
  #text(weight: "bold", fill: rgb("#b45309"))[#title] \
  #v(4pt)
  #text(fill: rgb("#78350f"))[#body]
]


#align(center)[
  #block(text(weight: 700, 24pt, fill: rgb("#0f172a"))[TEI XML Encoding Conventions])
  #v(0.5em)
  #text(14pt, fill: rgb("#475569"))[Sovereignty Engine Framework]
  #v(2em)
]

= Introduction
This document defines the strict TEI (Text Encoding Initiative) XML conventions used for digitizing the analytical summary sheets of the Sovereignty Engine framework. It serves as a reference for structuring metadata, hierarchical divisions, bibliographic citations, and semantic inline tagging.

= The "First Occurrence" Paradigm
The most important convention in this project governs how domain-specific vocabulary and proper nouns are tagged. 

#rule-box(title: "THE FIRST OCCURRENCE RULE")[
  Semantic tags such as `<term>` and `<name>` MUST ONLY be used for the *very first occurrence* of that word or name in the entire sheet sequence (from 1 to 22). 
  
  For all subsequent occurrences of the same word (if it still requires formatting, such as italicization for foreign words), you must fall back to the generic `<hi>` (highlight) tag.
]

= Semantic Inline Tagging
== The `<name>` Tag
Used for the first occurrence of proper nouns and know artifacts like the "Uruk Vase", "Kheops Pyramid", etc. 
- *Attributes required:* 
  - `key`: The normalized, capitalized name of the entity except for author keys which are of the form: "LAST_NAME-First_Name" (spaces replaced by underscore, last name in all-caps, first name capitalized)
  - `type`: Must be one of:
    - `place`: Places and physical features (Rivers, Mountains, Seas, etc)
    - `deity` : Deities and heroes
    - `artifact`: Artifacts and buildings
    - `people`: All kinds of ethnic groups, e.g. "Sythians", "Gutians", etc
    - `event`: Battles, revolutions, coronations, etc.    
    - `ruler`: Rulers, nobles and their kin. Includes dynasties like "Ur III" or "the Capetians"
    - `source`: Either the name of a primary source (e.g. "Enuma Elish") or an ancient, possibly mythical author (e.g. "Homer") 
    - `Prophet`: Prophets and other religious-philosophical figures (Including Plato, Socrates, or even Karl Marx)
  - `xml:lang`: Included if the name is explicitly foreign (e.g., Sumerian `sux`, Akkadian `akk`).

```xml
<!-- First occurrence of Uruk (Place) -->
<name key="Uruk" type="place">Uruk</name>

<!-- First occurrence of a foreign deity name -->
<name xml:lang="sux" key="Inanna-Ishtar" type="deity">Inanna</name>

<!-- First occurrence of an artifact/building -->
<name key="Anu Ziggurat" type="artifact">Anu Ziggurat</name>
```

== The `<term>` Tag
Used for the first occurrence of domain-specific concepts, theoretical framework vocabulary, or important foreign nouns.
- *Attributes required:*
  - `key`: The normalized concept name (e.g., "Hieros Gamos"). Should be the lemma of the word if a conjugated or declined form is inside the tag
  - `rend="italic"`: If the term is foreign or requires emphasis.
  - `xml:lang`: If the term is foreign (e.g., `la`, `grc`, `sux`).

```xml
<!-- Framework concept -->
<term key="Overt Ishtarism">Overt Ishtarism</term>

<!-- Foreign concept requiring italics -->
<term xml:lang="grc" key="Hieros Gamos" rend="italic">hieros gamos</term>

<!-- Latin concept -->
<term xml:lang="la" key="Deus Otiosus" rend="italic">deus otiosus</term>
```

== The `<hi>` Tag (Subsequent Occurrences)
Used for formatting words that have *already* been tagged with `<term>` or `<name>` earlier in the document, but structurally still require typographic formatting (like italics for foreign words). Do *not* use `key` or `type` here.

```xml
<!-- Second time mentioning hieros gamos -->
This bridging was achieved through the <hi rend="italic" xml:lang="grc">hieros gamos</hi>.

<!-- Second time mentioning the Sumerian word 'Ensi' -->
The <hi rend="italic" xml:lang="sux">Ensi</hi> had to leave his realm...
```

= Structural Tags
== Divisions (`<div>`)
The body of the document is divided into sheets and sections using the `<div>` tag.
- *Sheet Level:* The root container for a single analytical topic.
  - Attributes: `type="sheet"`, `n="[Number]"`, `xml:id="[Normalized_Title_String]"`.
- *Section Level:* Sub-sections within a sheet.
  - Attributes: `type="section"`, `n="[Number]"`.

```xml
<div type="sheet" n="1" xml:id="Ziggurat_E-Anna_Sheet_01_Sumer-Akkad">
  <head>Sumer/Akkad (Original Uruk & Sacred Precincts)</head>
  <head type="sub">How it fits into the Anu Ziggurat/E-Anna Model</head>
  
  <p>Introductory text...</p>
  
  <div type="section" n="1">
    <head>The Anu Ziggurat</head>
    <p>Section text...</p>
  </div>
</div>
```

= Citations and Quotations
== Block Quotations (`<cit>`)
For long quotes accompanied by a bibliographic reference, wrap the entire structure in a `<cit>` (citation) tag. Inside, use `<quote>` for the text and `<bibl>` for the source.

```xml
<cit>
  <quote>Anu is the father and king of the gods...</quote>
  <bibl>
    <author key="JACOBSEN-Thorkild">Thorkild Jacobsen</author>, 
    <title level="m" rend="italic">The Treasures of Darkness</title> 
    (<pubPlace>New Haven</pubPlace>: 
    <publisher>Yale University Press</publisher>, 
    <date when="1976">1976</date>), 
    p. <citedRange unit="page">95</citedRange>.
  </bibl>
</cit>
```

== Inline Quotations (`<q>`)
For short, inline quotes without an immediate, integrated `<bibl>` block, use the `<q>` tag.
```xml
Leick notes, <q>Inanna is the only deity...</q>
```
`<q>` must also always be used instead of single or double quotes.

== Footnotes (`<note>`)
Use `<note place="foot">` for footnotes. They usually contain text explaining the reference, accompanied by a `<bibl>` tag for the structural bibliographic data.

```xml
<note place="foot">
  <bibl>
    <author key="LEICK-Gwendolyn">Gwendolyn Leick</author>, 
    <title level="m" rend="italic">Sex and Eroticism...</title> 
    (London: Routledge, 1994), p. 58.
  </bibl> 
  Leick highlights how Inanna operates outside domestic fertility...
</note>
```

= Bibliographic Structure (`<bibl>`)
Whenever a source is cited, the `<bibl>` tag should be strictly structured with the following child tags (where applicable):
- `<author>`: Must include a `key` attribute in the format `LASTNAME-Firstname`. Multiple authors get their own tags.
- `<title>`: Must include `level="m"` (for monograph/book) or `level="a"` (for article), and `rend="italic"` (for books).
- `<pubPlace>`: City of publication.
- `<publisher>`: Name of the publishing house.
- `<date>`: Must include the `when="YYYY"` attribute.
- `<citedRange>`: Must include the `unit="page"` attribute.

```xml
<bibl>
  <author key="ASHER-GREVE-Julia">Julia M. Asher-Greve</author> and 
  <author key="GOODNICK_WESTENHOLZ-Joan">Joan Goodnick Westenholz</author>, 
  <title level="m" rend="italic">Goddesses in Context</title> 
  (<pubPlace>Fribourg</pubPlace>: 
  <publisher>Fribourg Academic Press</publisher>, 
  <date when="2013">2013</date>), 
  pp. <citedRange unit="page">45-50</citedRange>.
</bibl>

```
= Miscellaneous rules

- `?` and `!` must be preceded by `&nbsp;`
- use `<hi rend="italic>` to denote emphasis. Never use stars (`*`) for that purpose