#!/usr/bin/env python3
"""
generate_view.py
Generate XSLT stylesheet, pre-built HTML pages, and a navigation menu
for TEI XML conversation files.

Run from the directory containing the XML files:
    python3 generate_view.py

The XSLT transformation is applied here (via lxml/libxslt) so the resulting
HTML files open in any browser directly — no server needed, no browser XSLT quirks.
"""

import html as html_mod
import re
import sys
from pathlib import Path
from urllib.parse import quote
import xml.etree.ElementTree as ET
from lxml import etree

DIR = Path(__file__).parent
XSLT_NAME = "tei_conversation.xslt"
MENU_NAME = "menu.html"
TEI_NS = "http://www.tei-c.org/ns/1.0"
XML_NS = "http://www.w3.org/XML/1998/namespace"
# Unicode ranges for scripts that should NOT be auto-italicized even when
# tagged with a non-English xml:lang (Greek and Hebrew alphabets)
_GREEK_SCRIPT_RE = re.compile(r"[Ͱ-Ͽἀ-῿]")
_HEBREW_SCRIPT_RE = re.compile(r"[֐-׿]")
_CYRILLIC_SCRIPT_RE = re.compile(r"[Ѐ-ӿ]")
# xml:lang primary subtags that keep the small-caps <term> rendering
# regardless of script (Russian, Old Church Slavonic)
_SMALLCAPS_TERM_LANGS = {"ru", "chu", "cu"}

# Display names for xml:lang codes used on lexicon <entry> elements, shown
# in brackets after non-English headwords.
_LEXICON_LANG_NAMES = {
    "ae": "Avestan",
    "akk": "Akkadian",
    "ar": "Arabic",
    "de": "German",
    "fr": "French",
    "grc": "Ancient Greek",
    "la": "Latin",
    "pro": "Old Provençal",
    "sa": "Sanskrit",
    "sux": "Sumerian",
}


def _lexicon_lang_name(code: str) -> str:
    """Return a human-readable language name for an entry's xml:lang code,
    falling back to the raw code (uppercased) if it isn't in the table."""
    return _LEXICON_LANG_NAMES.get(code, code.upper())

# ──────────────────────────────────────────────────────────────────────────────
# XSLT STYLESHEET
# ──────────────────────────────────────────────────────────────────────────────

XSLT = '''\
<?xml version="1.0" encoding="UTF-8"?>
<!--
  tei_conversation.xslt
  Transforms TEI-encoded human/AI chat transcripts and research reports into
  styled HTML.  Document formats supported:
    - Conversation:     body > div[@type='cycle'] / question / answer
    - Objection:        body > ... > div[@type='objection'] / sp / speaker+p
                         (alias of Conversation: objection~cycle, speaker~head;
                         only the first <sp> is italicized, no box)
    - Research report:  body > div[@type='section'] / div[@type='subsection']
    - Plain fallback:   body > div (untyped) - rendered generically via the
                         generic <div>/<head>/<p> templates below
-->
<xsl:stylesheet version="1.0"
    xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
    xmlns:tei="http://www.tei-c.org/ns/1.0"
    exclude-result-prefixes="tei">

  <xsl:output method="html" encoding="UTF-8" indent="yes"/>

  <!-- ROOT -->
  <xsl:template match="/">
    <html lang="en">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title><xsl:value-of select="//tei:titleStmt/tei:title[not(@type)]"/></title>
        <style>
          :root {
            --q-bg:     #dbeeff;
            --q-border: #91c4f2;
            --accent:   #1e4d8c;
            --muted:    #6b7280;
            --radius:   14px;
            --max-w:    860px;
          }
          *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
          body {
            font-family: Georgia, "Times New Roman", serif;
            font-size: 1rem;
            line-height: 1.8;
            color: #111827;
            background: #f4f7fb;
            padding: 2rem 1rem 4rem;
          }
          .doc-header {
            max-width: var(--max-w);
            margin: 0 auto 2.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid var(--q-border);
          }
          .doc-header h1 {
            font-size: 1.5rem;
            color: var(--accent);
            margin-bottom: 0.3rem;
          }
          .doc-subtitle {
            font-style: italic;
            font-size: 0.95rem;
            color: var(--muted);
            margin-bottom: 0.5rem;
          }
          .doc-meta { font-size: 0.82rem; color: var(--muted); }
          .back-link { margin-top: 0.7rem; font-size: 0.88rem; }
          .back-link a { color: var(--accent); text-decoration: none; }
          .back-link a:hover { text-decoration: underline; }
          main { max-width: var(--max-w); margin: 0 auto; }
          /* ── Conversation styles ── */
          .cycle { margin-bottom: 3rem; }
          .cycle-label {
            display: inline-block;
            font-size: 0.7rem;
            font-weight: bold;
            text-transform: uppercase;
            letter-spacing: 0.1em;
            color: var(--muted);
            border: 1px solid #d1d5db;
            border-radius: 4px;
            padding: 2px 8px;
            margin-bottom: 0.6rem;
          }
          .question {
            background: var(--q-bg);
            border: 1px solid var(--q-border);
            border-radius: var(--radius);
            padding: 0.9rem 1.25rem;
            margin-bottom: 1.25rem;
            font-style: italic;
          }
          .question p { margin: 0; }
          .answer p { margin-bottom: 1em; }
          .answer h3 {
            font-size: 1rem;
            font-weight: bold;
            font-style: normal;
            color: var(--accent);
            margin: 1.4em 0 0.5em;
            padding-left: 0.6em;
            border-left: 3px solid var(--q-border);
          }
          .objection-question { font-style: italic; }
          /* ── Research report styles ── */
          .report-section { margin-bottom: 2.8rem; }
          .report-subsection {
            margin: 1.4rem 0 1.4rem 1rem;
            padding-left: 1rem;
            border-left: 3px solid #d8e8f8;
          }
          h2.section-head {
            font-size: 1.2rem;
            color: var(--accent);
            margin: 0 0 0.9rem;
            padding-bottom: 0.35rem;
            border-bottom: 1px solid var(--q-border);
          }
          h3.subsection-head {
            font-size: 1rem;
            font-weight: bold;
            color: var(--accent);
            margin: 0 0 0.5em;
          }
          .report-section > p,
          .report-subsection > p { margin-bottom: 1em; }
          /* ── Scholarly inline elements ── */
          em.foreign { font-style: italic; color: #3a5f8a; }
          span.term  { font-variant: small-caps; font-weight: 600; }
          em.term-italic { font-style: italic; }
          span.term-plain { }
          span.reason { color: var(--muted); font-size: 0.88rem; font-style: italic; }
          cite       { font-style: italic; }
          /* ── Shared: lists ── */
          .answer ul, .answer ol,
          .report-section ul, .report-section ol,
          .report-subsection ul, .report-subsection ol { margin: 0.4em 0 1em 1.5em; }
          .answer li,
          .report-section li,
          .report-subsection li { margin-bottom: 0.35em; }
          /* ── Shared: tables ── */
          table {
            border-collapse: collapse;
            width: 100%;
            margin: 1em 0;
            font-size: 0.88rem;
          }
          th {
            background: var(--accent);
            color: #fff;
            padding: 0.5em 0.75em;
            text-align: left;
          }
          td {
            padding: 0.4em 0.75em;
            border: 1px solid #bfd7f0;
          }
          tr:nth-child(even) td { background: #eef5fd; }
          /* ── Shared: figures ── */
          figure {
            margin: 1.2em 0;
            padding: 0.5em 1em;
            background: #f0f4f8;
            border-left: 3px solid var(--q-border);
            border-radius: 4px;
          }
          figcaption {
            font-size: 0.8rem;
            color: var(--muted);
            font-style: italic;
          }
          q { font-style: italic; }
          /* ── Abstract ── */
          .abstract {
            margin-bottom: 2.6rem;
            padding-bottom: 1.4rem;
            border-bottom: 2px solid var(--q-border);
          }
          .abstract h2.section-head {
            text-align: center;
            border-bottom: none;
            padding-bottom: 0;
          }
          .abstract p {
            font-style: italic;
            color: #1f2937;
            margin-left: 2em;
            margin-right: 2em;
          }
          /* ── Block quotations (main text flow): original quote,
             transliteration and translation superposed as separate lines
             within a 2em-indented block. Each line has its own hanging
             indent, so every line starts flush at the block's left edge
             and only its own wrapped continuation is indented. ── */
          .cit-block {
            margin: 1.8em 0 1.8em 2em;
            line-height: 1.6;
            color: #1f2937;
            break-inside: avoid;
            page-break-inside: avoid;
          }
          .cit-block > div {
            padding-left: 1em;
            text-indent: -1em;
          }
          .cit-block .cit-translation {
            font-style: italic;
          }
          .cit-block .cit-note {
            margin-top: 0.6em;
            padding-left: 0;
            text-indent: 0;
          }
          .cit-block .cit-note p {
            font-size: 0.85em;
            font-style: normal;
          }
          /* A quote-only citation block (no transliteration/translation)
             reads as a plain block quotation: no hanging indent, italic. */
          .cit-block.cit-quote-only > div {
            padding-left: 0;
            text-indent: 0;
            font-style: italic;
          }
          /* ── Lexicon (glossary) ── */
          .lexicon-category { margin-bottom: 2.2rem; }
          .lexicon-list { margin: 0; }
          .lexicon-entry {
            margin-bottom: 0.9em;
            padding-bottom: 0.9em;
            border-bottom: 1px solid #e2eaf5;
          }
          .lexicon-entry dt {
            font-weight: bold;
            color: var(--accent);
          }
          .lexicon-entry dt .lexicon-lang {
            font-weight: normal;
            font-style: normal;
            color: var(--muted);
            font-size: 0.85em;
          }
          .lexicon-entry dd {
            margin: 0.2em 0 0;
            font-size: 0.95rem;
          }
          .lexicon-entry dd ol { margin: 0.3em 0 0 1.3em; }
          .lexicon-entry dd li { margin-bottom: 0.25em; }
          .lexicon-entry dd .lexicon-xr {
            display: block;
            margin-top: 0.3em;
            color: var(--muted);
            font-size: 0.85em;
          }
          .lexicon-entry dd .lexicon-xr em { font-style: italic; }
          /* ── Bibliography ── */
          .bibliography {
            margin-top: 3rem;
            padding-top: 1.4rem;
            border-top: 2px solid var(--q-border);
          }
          .bibl-entry {
            margin: 0 0 0.85em 1.75em;
            text-indent: -1.75em;
            font-size: 0.92rem;
            line-height: 1.65;
          }
          /* ── Endnotes ── */
          .footnote-ref a {
            color: var(--accent);
            text-decoration: none;
          }
          .footnote-ref a:hover { text-decoration: underline; }
          .endnotes {
            margin-top: 3rem;
            padding-top: 1.4rem;
            border-top: 2px solid var(--q-border);
          }
          .endnotes ol {
            margin-left: 1.4rem;
            font-size: 0.9rem;
            line-height: 1.6;
          }
          .endnotes li { margin-bottom: 0.6em; }
          .endnotes li p { display: inline; }
          .footnote-back {
            color: var(--accent);
            text-decoration: none;
            margin-left: 0.3em;
          }
          .footnote-back:hover { text-decoration: underline; }
        </style>
      </head>
      <body>
        <header class="doc-header">
          <h1><xsl:value-of select="//tei:titleStmt/tei:title[not(@type)]"/></h1>
          <xsl:if test="//tei:titleStmt/tei:title[@type='sub']">
            <p class="doc-subtitle"><xsl:value-of select="//tei:titleStmt/tei:title[@type='sub']"/></p>
          </xsl:if>
          <p class="doc-meta">
            <xsl:value-of select="//tei:titleStmt/tei:author"/>
            <xsl:if test="//tei:publicationStmt/tei:date">
              <xsl:text>&#160;&#183;&#160;</xsl:text>
              <xsl:value-of select="//tei:publicationStmt/tei:date"/>
            </xsl:if>
          </p>
          <div class="back-link"><a href="../menu.html">&#8592; Back to menu</a></div>
        </header>
        <main>
          <xsl:apply-templates select="//tei:front/tei:div[@type='abstract']"/>
          <xsl:choose>
            <xsl:when test="//tei:body/tei:div[@type='cycle']">
              <xsl:apply-templates select="//tei:body/tei:div[@type='cycle']"/>
            </xsl:when>
            <xsl:when test="//tei:body/tei:div[@type='section']">
              <xsl:apply-templates select="//tei:body/tei:div[@type='section']"/>
            </xsl:when>
            <xsl:otherwise>
              <xsl:apply-templates select="//tei:body/tei:div"/>
            </xsl:otherwise>
          </xsl:choose>
          <xsl:call-template name="endnotes"/>
          <xsl:apply-templates select="//tei:back/tei:div[@type='bibliography']"/>
        </main>
      </body>
    </html>
  </xsl:template>

  <!-- ── CONVERSATION FORMAT ── -->

  <xsl:template match="tei:div[@type='cycle']">
    <div class="cycle">
      <span class="cycle-label">
        <xsl:text>Exchange </xsl:text>
        <xsl:value-of select="@n"/>
      </span>
      <xsl:apply-templates select="tei:div[@type='question']"/>
      <xsl:apply-templates select="tei:div[@type='answer']"/>
    </div>
  </xsl:template>

  <xsl:template match="tei:div[@type='question']">
    <div class="question">
      <xsl:apply-templates/>
    </div>
  </xsl:template>

  <xsl:template match="tei:div[@type='answer']">
    <div class="answer">
      <xsl:apply-templates/>
    </div>
  </xsl:template>

  <!-- ── OBJECTION FORMAT (alias of Conversation format) ──
       div[@type='objection'] ~ div[@type='cycle']; only the first <sp> (the
       question side) is italicized, all others render plain; <speaker> is
       a <head>. -->

  <xsl:template match="tei:div[@type='objection']">
    <div class="cycle">
      <xsl:apply-templates select="tei:head"/>
      <xsl:apply-templates select="tei:sp"/>
    </div>
  </xsl:template>

  <xsl:template match="tei:div[@type='objection']/tei:head">
    <h3 class="subsection-head"><xsl:apply-templates/></h3>
  </xsl:template>

  <xsl:template match="tei:div[@type='objection']/tei:sp">
    <div>
      <xsl:attribute name="class">
        <xsl:text>answer</xsl:text>
        <xsl:if test="position() = 1"><xsl:text> objection-question</xsl:text></xsl:if>
      </xsl:attribute>
      <xsl:apply-templates/>
    </div>
  </xsl:template>

  <xsl:template match="tei:div[@type='objection']/tei:sp/tei:speaker">
    <h3><xsl:apply-templates/></h3>
  </xsl:template>

  <!-- ── RESEARCH REPORT FORMAT ── -->

  <xsl:template match="tei:div[@type='section']">
    <section class="report-section">
      <xsl:apply-templates/>
    </section>
  </xsl:template>

  <!-- Higher-priority head match inside a section → h2 -->
  <xsl:template match="tei:div[@type='section']/tei:head">
    <h2 class="section-head"><xsl:apply-templates/></h2>
  </xsl:template>

  <xsl:template match="tei:div[@type='subsection']">
    <section class="report-subsection">
      <xsl:apply-templates/>
    </section>
  </xsl:template>

  <!-- Higher-priority head match inside a subsection → h3 -->
  <xsl:template match="tei:div[@type='subsection']/tei:head">
    <h3 class="subsection-head"><xsl:apply-templates/></h3>
  </xsl:template>

  <!-- ── LEXICON FORMAT (glossary of terms/names) ──
       body > div[@type='lexicon'] > div[@type='category'] > entry, each
       entry a TEI dictionary-style form/orth + sense/def pair. -->

  <xsl:template match="tei:div[@type='lexicon']">
    <div class="lexicon">
      <xsl:apply-templates select="tei:head"/>
      <xsl:apply-templates select="tei:div[@type='category']"/>
    </div>
  </xsl:template>

  <xsl:template match="tei:div[@type='lexicon']/tei:head">
    <h2 class="section-head"><xsl:apply-templates/></h2>
  </xsl:template>

  <xsl:template match="tei:div[@type='category']">
    <section class="lexicon-category">
      <xsl:apply-templates select="tei:head"/>
      <dl class="lexicon-list">
        <xsl:apply-templates select="tei:entry"/>
      </dl>
    </section>
  </xsl:template>

  <xsl:template match="tei:div[@type='category']/tei:head">
    <h3 class="subsection-head"><xsl:apply-templates/></h3>
  </xsl:template>

  <xsl:template match="tei:entry">
    <div class="lexicon-entry" id="{@xml:id}">
      <dt>
        <xsl:choose>
          <xsl:when test="@xml:lang and @xml:lang != 'en'">
            <em><xsl:value-of select="tei:form[@type='lemma']/tei:orth"/></em>
            <xsl:text> </xsl:text>
            <span class="lexicon-lang">[<xsl:value-of select="@data-lang-name"/>]</span>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="tei:form[@type='lemma']/tei:orth"/>
          </xsl:otherwise>
        </xsl:choose>
      </dt>
      <dd>
        <xsl:choose>
          <xsl:when test="count(tei:sense) &gt; 1">
            <ol>
              <xsl:for-each select="tei:sense">
                <li><xsl:value-of select="tei:def"/></li>
              </xsl:for-each>
            </ol>
          </xsl:when>
          <xsl:otherwise>
            <xsl:value-of select="tei:sense[1]/tei:def"/>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:if test="tei:xr">
          <span class="lexicon-xr">First defined in: <em><xsl:value-of select="tei:xr/tei:ref"/></em></span>
        </xsl:if>
      </dd>
    </div>
  </xsl:template>

  <!-- ── FOOTNOTES → RENDERED AS ENDNOTES ── -->
  <!-- Two sources feed the same numbered endnote sequence: inline
       <note place="foot"> markers, and the citation <bibl> that closes a
       main-text <cit> block quotation. Both share one running counter so
       the superscript numbers stay in document order. -->

  <!-- Inline reference marker: superscript number linking to the endnote -->
  <xsl:template match="tei:note[@place='foot']">
    <sup class="footnote-ref">
      <a id="fnref-{generate-id()}" href="#fn-{generate-id()}">
        <xsl:number level="any" count="tei:note[@place='foot'] | tei:cit/tei:bibl"/>
      </a>
    </sup>
  </xsl:template>

  <!-- Citation closing a block quotation: also becomes an endnote reference -->
  <xsl:template match="tei:cit/tei:bibl">
    <sup class="footnote-ref">
      <a id="fnref-{generate-id()}" href="#fn-{generate-id()}">
        <xsl:number level="any" count="tei:note[@place='foot'] | tei:cit/tei:bibl"/>
      </a>
    </sup>
  </xsl:template>

  <!-- Endnotes list, appended after the main content -->
  <xsl:template name="endnotes">
    <xsl:if test="//tei:note[@place='foot'] or //tei:cit/tei:bibl">
      <section class="endnotes">
        <h2 class="section-head">Notes</h2>
        <ol>
          <xsl:for-each select="//tei:note[@place='foot'] | //tei:cit/tei:bibl">
            <li id="fn-{generate-id()}">
              <xsl:apply-templates/>
              <a href="#fnref-{generate-id()}" class="footnote-back" title="Back to text">&#8617;</a>
            </li>
          </xsl:for-each>
        </ol>
      </section>
    </xsl:if>
  </xsl:template>

  <!-- ── ABSTRACT (front matter) ── -->

  <xsl:template match="tei:front/tei:div[@type='abstract']">
    <section class="abstract">
      <h2 class="section-head">
        <xsl:choose>
          <xsl:when test="tei:head"><xsl:apply-templates select="tei:head/node()"/></xsl:when>
          <xsl:otherwise>Abstract</xsl:otherwise>
        </xsl:choose>
      </h2>
      <xsl:apply-templates select="tei:p"/>
    </section>
  </xsl:template>

  <!-- ── BIBLIOGRAPHY (back matter) ── -->

  <xsl:template match="tei:back/tei:div[@type='bibliography']">
    <section class="bibliography">
      <xsl:apply-templates select="tei:head"/>
      <xsl:apply-templates select="tei:listBibl"/>
    </section>
  </xsl:template>

  <xsl:template match="tei:back/tei:div[@type='bibliography']/tei:head">
    <h2 class="section-head"><xsl:apply-templates/></h2>
  </xsl:template>

  <xsl:template match="tei:listBibl">
    <xsl:apply-templates select="tei:bibl"/>
  </xsl:template>

  <xsl:template match="tei:listBibl/tei:bibl">
    <p class="bibl-entry"><xsl:apply-templates/></p>
  </xsl:template>

  <!-- Article/chapter titles inside a bibliography entry: quoted, not italicized -->
  <xsl:template match="tei:bibl//tei:title[@level='a']">
    <xsl:text>&#8220;</xsl:text><xsl:apply-templates/><xsl:text>&#8221;</xsl:text>
  </xsl:template>

  <!-- ── SUPPRESS HEADER AND METADATA ── -->
  <xsl:template match="tei:teiHeader"/>
  <xsl:template match="tei:note[@type='metadata']"/>
  <xsl:template match="tei:div[@type='metadata']"/>

  <!-- ── BLOCK ELEMENTS ── -->

  <!-- Use <div> when a <p> contains block-level children (e.g. lists) -->
  <xsl:template match="tei:p[tei:list or tei:table or tei:figure]">
    <div class="p"><xsl:apply-templates/></div>
  </xsl:template>
  <xsl:template match="tei:p">
    <p><xsl:apply-templates/></p>
  </xsl:template>

  <!-- Generic heading fallback (e.g. heads inside plain divs in conversations) -->
  <xsl:template match="tei:head">
    <h3><xsl:apply-templates/></h3>
  </xsl:template>

  <!-- ── INLINE FORMATTING ── -->
  <xsl:template match="tei:hi[@rend='bold']">
    <strong><xsl:apply-templates/></strong>
  </xsl:template>
  <xsl:template match="tei:hi[@rend='italic']">
    <em><xsl:apply-templates/></em>
  </xsl:template>
  <!-- Non-English words in roman script (outside <cit> blocks) are always
       italicized, regardless of @rend (combined with bold when @rend also
       calls for it). data-lang-italic is precomputed in Python: it excludes
       Greek/Hebrew-script text and anything inside a <cit>. -->
  <xsl:template match="tei:hi[@data-lang-italic='1']" priority="1">
    <xsl:choose>
      <xsl:when test="contains(concat(' ', @rend, ' '), ' bold ')">
        <strong><em><xsl:apply-templates/></em></strong>
      </xsl:when>
      <xsl:otherwise>
        <em><xsl:apply-templates/></em>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  <xsl:template match="tei:hi">
    <span><xsl:apply-templates/></span>
  </xsl:template>

  <!-- ── SCHOLARLY INLINE ELEMENTS ── -->
  <xsl:template match="tei:foreign[@data-lang-italic='1' or @rend='italic']" priority="1">
    <em class="foreign"><xsl:apply-templates/></em>
  </xsl:template>
  <xsl:template match="tei:foreign">
    <span><xsl:apply-templates/></span>
  </xsl:template>
  <xsl:template match="tei:term[@data-term-style='italic']" priority="1">
    <em class="term-italic"><xsl:apply-templates/></em>
  </xsl:template>
  <xsl:template match="tei:term[@data-term-style='plain']" priority="1">
    <span class="term-plain"><xsl:apply-templates/></span>
  </xsl:template>
  <xsl:template match="tei:term">
    <span class="term"><xsl:apply-templates/></span>
  </xsl:template>
  <xsl:template match="tei:span[@type='reason']">
    <span class="reason"><xsl:apply-templates/></span>
  </xsl:template>
  <!-- Bare <span xml:lang="..."> words (no @type): italicized only when
       they qualify under the language rule above, or when explicitly
       marked @rend="italic" -->
  <xsl:template match="tei:span[@data-lang-italic='1' or @rend='italic']" priority="1">
    <em><xsl:apply-templates/></em>
  </xsl:template>
  <xsl:template match="tei:span">
    <span><xsl:apply-templates/></span>
  </xsl:template>
  <!-- Inline book / work titles (teiHeader titles are already suppressed above) -->
  <xsl:template match="tei:title">
    <cite><xsl:apply-templates/></cite>
  </xsl:template>

  <!-- Inline quotations: curly double quotes, italicized only when
       explicitly marked @rend="italic" -->
  <xsl:template match="tei:q[@rend='italic']" priority="1">
    <xsl:text>&#8220;</xsl:text><em><xsl:apply-templates/></em><xsl:text>&#8221;</xsl:text>
  </xsl:template>
  <xsl:template match="tei:q">
    <xsl:text>&#8220;</xsl:text><xsl:apply-templates/><xsl:text>&#8221;</xsl:text>
  </xsl:template>

  <!-- ── LISTS ── -->
  <xsl:template match="tei:list[@type='ordered']">
    <ol><xsl:apply-templates select="tei:item"/></ol>
  </xsl:template>
  <xsl:template match="tei:list">
    <ul><xsl:apply-templates select="tei:item"/></ul>
  </xsl:template>
  <xsl:template match="tei:item">
    <li><xsl:apply-templates/></li>
  </xsl:template>

  <!-- ── TABLES ── -->
  <xsl:template match="tei:table">
    <table><xsl:apply-templates/></table>
  </xsl:template>
  <xsl:template match="tei:row[@role='label']">
    <tr><xsl:apply-templates select="tei:cell" mode="th"/></tr>
  </xsl:template>
  <xsl:template match="tei:row">
    <tr><xsl:apply-templates select="tei:cell"/></tr>
  </xsl:template>
  <xsl:template match="tei:cell" mode="th">
    <th><xsl:apply-templates/></th>
  </xsl:template>
  <xsl:template match="tei:cell">
    <td><xsl:apply-templates/></td>
  </xsl:template>

  <!-- ── FIGURES ── -->
  <xsl:template match="tei:figure">
    <figure>
      <figcaption>[Image: <xsl:value-of select="tei:figDesc"/>]</figcaption>
    </figure>
  </xsl:template>

  <!-- ── QUOTES ── -->
  <!-- Plain-text quote already wrapped in literal &#34; marks: strip the
       redundant pair so the <q> element's own quote marks aren't doubled -->
  <xsl:template match="tei:quote[not(*) and substring(., 1, 1) = '&#34;' and substring(., string-length(.), 1) = '&#34;' and string-length(.) &gt; 1]">
    <q><xsl:value-of select="substring(., 2, string-length(.) - 2)"/></q>
  </xsl:template>
  <!-- Non-English roman-script quotes, or quotes explicitly marked
       @rend="italic", are italicized -->
  <xsl:template match="tei:quote[not(*) and substring(., 1, 1) = '&#34;' and substring(., string-length(.), 1) = '&#34;' and string-length(.) &gt; 1 and (@data-lang-italic='1' or @rend='italic')]" priority="1">
    <q><em><xsl:value-of select="substring(., 2, string-length(.) - 2)"/></em></q>
  </xsl:template>
  <xsl:template match="tei:quote">
    <q><xsl:apply-templates/></q>
  </xsl:template>
  <xsl:template match="tei:quote[@data-lang-italic='1' or @rend='italic']" priority="1">
    <q><em><xsl:apply-templates/></em></q>
  </xsl:template>

  <!-- ── BLOCK QUOTATIONS (main text flow) ── -->
  <!-- Original <quote>, transliteration and translation <note>s are
       superposed as separate lines inside one 2em-indented block. Each
       line is its own <div> with its own hanging indent (see .cit-block
       > div), so every line starts flush at the block's left edge and
       only its own wrapped continuation is indented. Only the translation
       is italicized; the quote and transliteration are not, regardless of
       language - the automatic language-based italicization rule
       explicitly excludes content inside <cit> blocks. The closing <bibl>
       citation becomes an endnote reference (see tei:cit/tei:bibl above),
       attached to the original-language quote line (not the translation).
       When the <cit> holds only a <quote> (no transliteration/translation),
       it reads as a plain block quotation instead: no hanging indent,
       italicized (see .cit-block.cit-quote-only). A <cit-block> never
       breaks across a page. Any trailing <p> (commentary on the quote, not
       part of the original/transliteration/translation stack) renders
       below everything else in a smaller, non-italicized font (see
       .cit-block .cit-note). -->
  <xsl:template match="tei:cit">
    <div>
      <xsl:attribute name="class">
        <xsl:text>cit-block</xsl:text>
        <xsl:if test="not(tei:note[@type='transliteration']) and not(tei:note[@type='translation'])">
          <xsl:text> cit-quote-only</xsl:text>
        </xsl:if>
      </xsl:attribute>
      <div>
        <xsl:apply-templates select="tei:quote" mode="plain"/>
        <xsl:apply-templates select="tei:bibl"/>
      </div>
      <xsl:if test="tei:note[@type='transliteration']">
        <div>
          <xsl:apply-templates select="tei:note[@type='transliteration']" mode="cit"/>
        </div>
      </xsl:if>
      <xsl:if test="tei:note[@type='translation']">
        <div class="cit-translation">
          <xsl:apply-templates select="tei:note[@type='translation']" mode="cit"/>
        </div>
      </xsl:if>
      <xsl:if test="tei:p">
        <div class="cit-note">
          <xsl:apply-templates select="tei:p"/>
        </div>
      </xsl:if>
    </div>
  </xsl:template>

  <xsl:template match="tei:note[@type='transliteration' or @type='translation']" mode="cit">
    <xsl:apply-templates/>
  </xsl:template>

  <!-- Plain-text quote already wrapped in literal &#34; marks: strip them,
       no <q> wrapper (block quotations carry no quotation marks) -->
  <xsl:template match="tei:quote[not(*) and substring(., 1, 1) = '&#34;' and substring(., string-length(.), 1) = '&#34;' and string-length(.) &gt; 1]" mode="plain">
    <xsl:value-of select="substring(., 2, string-length(.) - 2)"/>
  </xsl:template>
  <xsl:template match="tei:quote" mode="plain">
    <xsl:apply-templates/>
  </xsl:template>

  <!-- Generic div fallback -->
  <xsl:template match="tei:div">
    <div><xsl:apply-templates/></div>
  </xsl:template>

  <!-- Generic safety net: any inline element carrying @rend="italic" that
       isn't already handled by a dedicated template above (e.g. <name>,
       <persName>, <date>) still renders italicized. Explicit low priority
       so every element-specific rend="italic" template above wins first. -->
  <xsl:template match="*[@rend='italic']" priority="-1">
    <em><xsl:apply-templates/></em>
  </xsl:template>

</xsl:stylesheet>
'''

# ──────────────────────────────────────────────────────────────────────────────
# HELPERS
# ──────────────────────────────────────────────────────────────────────────────

def _parse_tei_xml(xml_path: Path):
    """Parse a TEI XML file, tolerating the literal HTML entity &nbsp;.

    &nbsp; is not a predefined XML entity, so libxml2 treats it as a fatal
    undeclared-entity error; XMLParser(recover=True) then recovers by
    silently DROPPING the entity reference entirely (not just failing to
    resolve it), which deletes the intended non-breaking space from the
    text. Replacing the literal entity with its numeric equivalent
    (&#160;, valid in any XML document) before parsing turns it into a
    real U+00A0 character, which both output paths render correctly
    without further help: browsers already treat U+00A0 as non-breaking,
    and Typst's line breaker follows Unicode UAX #14, which classifies
    U+00A0 as non-breaking too (verified via local typst compile).

    XML comments are dropped at parse time (remove_comments=True) so they
    never leak into either the HTML or the Typst output.
    """
    raw = xml_path.read_text(encoding="utf-8")
    raw = raw.replace("&nbsp;", "&#160;")
    try:
        parser = etree.XMLParser(remove_comments=True)
        return etree.fromstring(raw.encode("utf-8"), parser).getroottree()
    except etree.XMLSyntaxError:
        parser = etree.XMLParser(recover=True, encoding="utf-8", remove_comments=True)
        return etree.fromstring(raw.encode("utf-8"), parser).getroottree()


def get_title(xml_path: Path) -> str:
    """Return the TEI <title> text, or a cleaned file stem as fallback."""
    ns = {"tei": TEI_NS}
    # Try strict parse first, then lxml recovery mode
    for parse_fn in (
        lambda: ET.parse(str(xml_path)),
        lambda: etree.parse(str(xml_path), etree.XMLParser(recover=True)),
    ):
        try:
            tree = parse_fn()
            root = tree.getroot()
            # ElementTree uses Clark notation; lxml uses .find() with ns dict
            el = root.find(f"{{{TEI_NS}}}teiHeader"
                           f"//{{{TEI_NS}}}titleStmt"
                           f"/{{{TEI_NS}}}title")
            if el is None:
                el = root.find(f".//{{{TEI_NS}}}titleStmt/{{{TEI_NS}}}title")
            if el is not None:
                text = (el.text or "").strip()
                if text:
                    return text
        except Exception:
            pass
    # Final fallback: strip date from the filename stem
    return _DATE_PREFIX.sub("", xml_path.stem)


def _is_roman_foreign(el) -> bool:
    """True if el carries a non-English xml:lang and its text is written in
    roman script (i.e. contains no Greek or Hebrew characters)."""
    lang = el.get(f"{{{XML_NS}}}lang")
    if not lang or lang == "en":
        return False
    text = "".join(el.itertext())
    if _GREEK_SCRIPT_RE.search(text) or _HEBREW_SCRIPT_RE.search(text):
        return False
    return True


def _term_style(el) -> str:
    """Return 'smallcaps', 'italic', or 'plain' for a <term> element.

    Russian/OCS terms (xml:lang "ru"/"chu"/"cu") keep the small-caps
    rendering regardless of script. Otherwise, italic is applied only when
    the term explicitly carries rend="italic" (content in a non-Latin
    script such as Greek, Hebrew, or Cyrillic is still never italicized,
    even if rend="italic" is set); everything else gets no font effect."""
    lang = (el.get(f"{{{XML_NS}}}lang") or "").split("-")[0].lower()
    if lang in _SMALLCAPS_TERM_LANGS:
        return "smallcaps"
    if el.get("rend") == "italic":
        text = "".join(el.itertext())
        if not (_GREEK_SCRIPT_RE.search(text) or _HEBREW_SCRIPT_RE.search(text)
                or _CYRILLIC_SCRIPT_RE.search(text)):
            return "italic"
    return "plain"


def _in_cit(el) -> bool:
    """True if el is a descendant of a <cit> element."""
    p = el.getparent()
    while p is not None:
        tag = p.tag
        if isinstance(tag, str) and tag.endswith("}cit"):
            return True
        p = p.getparent()
    return False


def _mark_lang_italics(root) -> None:
    """Annotate elements that qualify for automatic language-based
    italicization (non-English xml:lang, roman-script text, outside a <cit>
    block) with data-lang-italic="1", so the XSLT can act on a plain
    attribute test instead of re-deriving script/ancestry logic."""
    for el in root.iter():
        if _is_roman_foreign(el) and not _in_cit(el):
            el.set("data-lang-italic", "1")


def _mark_term_styles(root) -> None:
    """Annotate <term> elements with data-term-style ('smallcaps' /
    'italic' / 'plain'), so the XSLT can act on a plain attribute test
    instead of re-deriving script/lang logic."""
    for el in root.iter(f"{{{TEI_NS}}}term"):
        el.set("data-term-style", _term_style(el))


def _mark_lexicon_lang_names(root) -> None:
    """Annotate non-English lexicon <entry> elements with data-lang-name
    (the human-readable language name), so the XSLT can render the
    "[Language]" bracket without needing its own code→name lookup table."""
    for el in root.iter(f"{{{TEI_NS}}}entry"):
        lang = el.get(f"{{{XML_NS}}}lang")
        if lang and lang != "en":
            el.set("data-lang-name", _lexicon_lang_name(lang))


_WHITESPACE_RUN_RE = re.compile(r"\s+")


def _iter_text_holders(el):
    """Yield (holder, attr) for every text position in document order within
    el's subtree: el.text, then each child's own subtree, then that child's
    tail. Mutating via setattr(holder, attr, ...) edits the live tree."""
    yield (el, "text")
    for child in el:
        yield from _iter_text_holders(child)
        yield (child, "tail")


def _collapse_ws_subtree(container) -> None:
    """Normalize whitespace across an entire element subtree so pretty-print
    indentation never leaks into rendered output, however deeply it's
    nested: every text/tail fragment has its whitespace runs (incl.
    newlines) collapsed to a single space — including fragments that are
    pure indentation between tags, which collapse to a lone space rather
    than being stripped to nothing. (Stripping pure-indentation fragments
    to "" was tried and reverted: it makes some elements the literal first
    content of their parent with no leading text node at all, which trips
    an lxml/libxslt HTML indent="yes" serializer quirk that reinserts its
    own stray newline there — a single leading/trailing space is harmless
    since HTML/Typst both collapse it visually, so it's the safer default.)
    A second pass then dedupes the seam wherever two independently
    collapsed fragments meet back to back (e.g. a child's own leading
    whitespace right after its parent's trailing whitespace) — otherwise
    each contributes its own single space and two end up adjacent."""
    holders = list(_iter_text_holders(container))
    for holder, attr in holders:
        s = getattr(holder, attr)
        if not s:
            continue
        setattr(holder, attr, _WHITESPACE_RUN_RE.sub(" ", s))

    prev = None
    for holder, attr in holders:
        s = getattr(holder, attr)
        if not s:
            continue
        if prev is not None:
            p_holder, p_attr = prev
            p_val = getattr(p_holder, p_attr)
            if p_val.endswith(" ") and s.startswith(" "):
                s = s[1:]
                setattr(holder, attr, s)
        if s:
            prev = (holder, attr)


def _normalize_bibl_whitespace(root) -> None:
    """Clean up whitespace around every <bibl> so pretty-printed subtags
    (<author>/<title>/<pubPlace>/<publisher>/<date>/<citedRange>, etc.)
    never leak a source newline or a run of spaces into the HTML/Typst
    output. Normalizes the whole enclosing <note place="foot">/<cit> (bibl
    plus any surrounding citation commentary), since that's the span that
    gets pretty-printed together; falls back to just <bibl> itself when it
    isn't inside one of those (e.g. a <listBibl> bibliography entry).
    Deliberately doesn't dedupe containers shared by multiple <bibl>
    siblings: lxml element proxies aren't stable enough to key a "seen" set
    by id() (a freed proxy's address can get reused by an unrelated later
    element, causing false-positive skips), and _collapse_ws_subtree is
    idempotent, so re-running it on an already-clean container is harmless."""
    for bibl in root.iter(f"{{{TEI_NS}}}bibl"):
        container = bibl
        p = bibl.getparent()
        while p is not None:
            if _local(p) in ("note", "cit"):
                container = p
                break
            p = p.getparent()
        _collapse_ws_subtree(container)


def apply_xslt(transform: etree.XSLT, xml_path: Path, html_path: Path) -> bool:
    """Transform an XML file to HTML via XSLT. Returns True on success."""
    try:
        xml_doc = _parse_tei_xml(xml_path)
        _mark_lang_italics(xml_doc.getroot())
        _mark_term_styles(xml_doc.getroot())
        _mark_lexicon_lang_names(xml_doc.getroot())
        _normalize_bibl_whitespace(xml_doc.getroot())
        result = transform(xml_doc)
        html_bytes = etree.tostring(result, method="html", encoding="unicode")
        html_path.write_text("<!DOCTYPE html>\n" + html_bytes, encoding="utf-8")
        return True
    except Exception as e:
        print(f"    ERROR transforming {xml_path.name}: {e}")
        return False


# ──────────────────────────────────────────────────────────────────────────────
# TYPST GENERATION
# ──────────────────────────────────────────────────────────────────────────────

_TYPST_ESC = re.compile(r'([#*_`$@\\~\[\]])')

def _tescape(text):
    """Escape Typst markup-mode special characters in plain text."""
    if not text:
        return ""
    return _TYPST_ESC.sub(r'\\\1', text)


def _typst_str(text):
    """Escape for use inside a Typst double-quoted string literal."""
    return text.replace("\\", "\\\\").replace('"', '\\"')


def _local(node):
    """Return the local (namespace-stripped) tag name of an lxml element."""
    tag = node.tag
    if not isinstance(tag, str):
        return ""
    brace = tag.find("}")
    return tag[brace + 1:] if brace != -1 else tag


_TEI_FMT = f"{{{TEI_NS}}}"


def _inline(node):
    """Render element and its descendants as Typst inline content."""
    return _inline_run(node.text, list(node))


def _inline_run(lead_text, children):
    """Render a run of mixed content (leading text, then inline elements
    each followed by its tail) as Typst inline content."""
    parts = [_tescape(lead_text or "")]
    for child in children:
        t = _local(child)
        inner = _inline(child)
        rend = child.get("rend", "")
        rend_words = rend.split()
        rend_italic = "italic" in rend_words
        lang_italic = _is_roman_foreign(child) and not _in_cit(child)
        already_italic = False

        if t == "hi":
            is_bold = "bold" in rend_words
            is_italic = rend_italic or lang_italic
            out = inner
            if is_italic:
                out = f"#emph[{out}]"
                already_italic = True
            if is_bold:
                out = f"#strong[{out}]"
        elif t == "foreign":
            if lang_italic:
                out = f'#text(style: "italic", fill: rgb("#3a5f8a"))[{inner}]'
                already_italic = True
            else:
                out = inner
        elif t == "term":
            # _term_style() already factors in @rend="italic" (with its own
            # script-based exceptions), so it fully owns italic handling here.
            style = _term_style(child)
            if style == "smallcaps":
                out = f"#smallcaps[{inner}]"
            elif style == "italic":
                out = f"#emph[{inner}]"
            else:
                out = inner
            already_italic = True
        elif t == "title":
            if child.get("level") == "a":
                out = f'"{inner}"'
            else:
                out = f"#emph[{inner}]"
                already_italic = True
        elif t == "quote":
            q = inner
            if len(q) > 1 and q.startswith('"') and q.endswith('"'):
                q = q[1:-1]
            if lang_italic or rend_italic:
                out = f'#text(style: "italic")["{q}"]'
                already_italic = True
            else:
                out = f'"{q}"'
        elif t == "q":
            out = f'"{inner}"'
        elif t == "span":
            if child.get("type") == "reason":
                out = f'#text(fill: muted, size: 0.9em, style: "italic")[{inner}]'
                already_italic = True
            elif lang_italic:
                out = f"#emph[{inner}]"
                already_italic = True
            else:
                out = inner
        elif t == "note":
            if child.get("place") == "foot":
                out = f"#footnote[{inner}]"
            else:
                out = ""
            already_italic = True
        elif t == "measure":
            out = ""
            already_italic = True
        else:
            out = inner

        if rend_italic and not already_italic:
            out = f"#emph[{out}]"

        parts.append(out)
        parts.append(_tescape(child.tail or ""))
    return "".join(parts)


def _typst_table(node):
    """Render a TEI <table> to a Typst #table(...)."""
    rows = [c for c in node if _local(c) == "row"]
    if not rows:
        return ""
    ncols = max(
        (sum(1 for c in row if _local(c) == "cell") for row in rows),
        default=0,
    )
    if not ncols:
        return ""

    header_cells = []
    body_cells = []
    for row in rows:
        is_hdr = row.get("role") == "label"
        for cell in row:
            if _local(cell) != "cell":
                continue
            inner = _inline(cell)
            if is_hdr:
                header_cells.append(
                    f'  table.cell(fill: rgb("#1e4d8c"))'
                    f'[#text(fill: white, weight: "bold")[{inner}]]'
                )
            else:
                body_cells.append(f"  [{inner}]")

    # Wide tables (more than 3 columns) get their own landscape page
    # sequence so they have room to breathe; the header row repeats on
    # every page the table spans across.
    wide = ncols > 3

    if wide and header_cells:
        cell_lines = (
            "    table.header(\n"
            + ",\n".join("    " + s for s in header_cells)
            + "\n    ),\n"
            + ",\n".join("  " + s for s in body_cells)
        )
    else:
        cell_lines = ",\n".join("  " + s for s in header_cells + body_cells)

    table_call = (
        "#table(\n"
        f"  columns: {ncols},\n"
        '  align: left,\n'
        '  stroke: (paint: rgb("#bfd7f0"), thickness: 0.5pt),\n'
        + cell_lines
        + "\n)"
    )

    if wide:
        return (
            "#page(flipped: true)[\n"
            '  #set text(size: 9pt)\n'
            '  #set par(justify: false)\n'
            f"  {table_call}\n"
            "]"
        )

    return (
        "#block[\n"
        '  #set text(size: 9pt)\n'
        '  #set par(justify: false)\n'
        f"  {table_call}\n"
        "]"
    )


def _typst_cit(node):
    """Render a <cit> block: the original <quote>, and the transliteration
    and translation <note>s, superposed as separate lines inside a
    2em-indented block. Each line is its own paragraph with its own hanging
    indent, so every line starts flush at the block's left edge and only
    its own wrapped continuation (if it exceeds the page width) is indented.
    Only the translation is italicized; the automatic language-based
    italicization rule explicitly excludes content inside <cit> blocks, so
    the quote and transliteration never are. The closing <bibl> citation
    becomes a footnote attached to the original-language quote line
    (not the translation).

    When the <cit> holds only a <quote> (no transliteration/translation),
    it reads as a plain block quotation instead: no hanging indent, and
    the quote itself is italicized. The block never breaks across a page,
    regardless of which case applies. Any trailing <p> (commentary on the
    quote) renders below everything else, in a smaller non-italicized font
    with no hanging indent of its own."""
    quote_el = node.find(f"{_TEI_FMT}quote")
    if quote_el is None:
        return None
    quote_content = _inline(quote_el)
    if len(quote_content) > 1 and quote_content.startswith('"') and quote_content.endswith('"'):
        quote_content = quote_content[1:-1]
    if not quote_content.strip():
        return None

    translit_el = node.find(f"{_TEI_FMT}note[@type='transliteration']")
    translit_content = _inline(translit_el).strip() if translit_el is not None else ""

    translation_el = node.find(f"{_TEI_FMT}note[@type='translation']")
    translation_content = _inline(translation_el).strip() if translation_el is not None else ""

    quote_only = not translit_content and not translation_content

    if quote_only:
        quote_content = f'#text(style: "italic")[{quote_content}]'

    lines = [quote_content]
    if translit_content:
        lines.append(translit_content)
    if translation_content:
        lines.append(f'#text(style: "italic")[{translation_content}]')

    bibl_el = node.find(f"{_TEI_FMT}bibl")
    if bibl_el is not None:
        bibl_content = _inline(bibl_el)
        if bibl_content.strip():
            lines[0] += f'#footnote[#text(style: "normal")[{bibl_content}]]'

    pars = "\n  ".join(f"#par[{line}]" for line in lines)
    hanging_indent = "0em" if quote_only else "1em"

    note_pars = [
        content for p_el in node.findall(f"{_TEI_FMT}p")
        if (content := _inline(p_el).strip())
    ]
    note_block = ""
    if note_pars:
        note_content = "\n\n  ".join(note_pars)
        note_block = (
            "\n  #block(above: 0.6em, below: 0em)[\n"
            '    #set text(size: 0.85em, style: "normal")\n'
            '    #set par(hanging-indent: 0em)\n'
            f"    {note_content}\n"
            "  ]"
        )

    return (
        "#block(inset: (left: 2em), above: 1.5em, below: 1.5em, breakable: false)[\n"
        f'  #set par(hanging-indent: {hanging_indent}, spacing: 0.3em, leading: 0.5em)\n'
        f"  {pars}\n"
        f"{note_block}\n"
        "]"
    )


_ITEM_BLOCK_TAGS = {"head", "p", "list", "table", "figure"}


def _typst_list_item(item, heading_level):
    """Render an <item> that has block-level children (head/p/...) to a
    Typst list-item body: a <head> becomes a bold lead-in line, each <p>
    becomes its own paragraph, and everything after the first line is
    indented so Typst's markup-mode list parser keeps it inside the same
    item instead of leaking the source XML's raw whitespace/newlines into
    the item text (which read as stray indentation in the .typ output)."""
    parts = []
    # Mixed content: plain text and inline elements (hi/term/formula/...)
    # between block children are gathered into a single paragraph run, so
    # an item like "<hi>Lead:</hi> text ... <list>...</list>" keeps its
    # text instead of dropping it or splitting each inline element apart.
    run_text, run_children = item.text, []

    def flush():
        content = _inline_run(run_text, run_children).strip()
        if content:
            parts.append(content)

    for child in item:
        ct = _local(child)
        if ct not in _ITEM_BLOCK_TAGS:
            run_children.append(child)
            continue
        flush()
        run_text, run_children = child.tail, []
        if ct == "head":
            content = _inline(child)
            if content.strip():
                parts.append(f"*{content}*")
        elif ct == "p":
            content = _inline(child)
            if content.strip():
                parts.append(content)
        else:
            chunk = _block_el(child, heading_level)
            if chunk:
                parts.append(chunk)
    flush()
    if not parts:
        return None

    first, *rest = parts
    if not rest:
        return first
    indented_rest = "\n\n".join("  " + p.replace("\n", "\n  ") for p in rest)
    return f"{first}\n\n{indented_rest}"


def _block_el(node, heading_level=3):
    """Render a single block-level TEI element to Typst. Returns None to skip."""
    t = _local(node)

    if t == "p":
        content = _inline(node)
        return content if content.strip() else None

    if t == "head" or t == "speaker":
        prefix = "=" * heading_level
        return f"{prefix} {_inline(node)}"

    if t == "sp":
        return _blocks(node, heading_level) or None

    if t == "list":
        list_type = node.get("type", "")
        bullet = "+" if list_type == "ordered" else "-"
        lines = []
        for item in node:
            if _local(item) != "item":
                continue
            if any(_local(c) in _ITEM_BLOCK_TAGS for c in item):
                body = _typst_list_item(item, heading_level)
                if body:
                    lines.append(f"{bullet} {body}")
            else:
                content = _inline(item)
                if content.strip():
                    lines.append(f"{bullet} {content}")
        return "\n\n".join(lines) if lines else None

    if t == "table":
        return _typst_table(node) or None

    if t == "listBibl":
        return _typst_listbibl(node)

    if t == "figure":
        desc_el = node.find(f"{_TEI_FMT}figDesc")
        desc = _tescape((desc_el.text or "").strip()) if desc_el is not None else ""
        return f"#figure(caption: [{desc}])"

    if t == "cit":
        return _typst_cit(node)

    if t == "div":
        dtype = node.get("type")
        if dtype == "metadata":
            return None
        if dtype == "objection":
            return _typst_objection(node, heading_level) or None
        if dtype == "lexicon":
            return _typst_lexicon(node) or None
        return _blocks(node, heading_level) or None

    if t in ("note", "measure", "teiHeader"):
        return None

    content = _inline(node)
    return content if content.strip() else None


def _blocks(node, heading_level=3):
    """Render the block-level children of a TEI element to Typst."""
    parts = []
    if node.text and node.text.strip():
        parts.append(_tescape(node.text.strip()))
    for child in node:
        chunk = _block_el(child, heading_level)
        if chunk:
            parts.append(chunk)
        if child.tail and child.tail.strip():
            parts.append(_tescape(child.tail.strip()))
    return "\n\n".join(p for p in parts if p and p.strip())


def _typst_listbibl(listbibl_node):
    """Render a <listBibl> to a Typst hanging-indent entry block (or None if empty)."""
    entries = listbibl_node.findall(f"{_TEI_FMT}bibl")
    entry_strs = [c for c in (_inline(b).strip() for b in entries) if c]
    if not entry_strs:
        return None
    return (
        "#block[\n"
        '  #set par(hanging-indent: 1.5em, justify: false, leading: 0.65em)\n'
        '  #set text(size: 10pt)\n'
        + "\n\n".join(entry_strs)
        + "\n]"
    )


def _typst_bibliography(div_node):
    """Render a <back><div type='bibliography'> to Typst (hanging-indent entries)."""
    head_el = div_node.find(f"{_TEI_FMT}head")
    parts = []
    if head_el is not None:
        parts.append(f"= {_inline(head_el)}")

    listbibl = div_node.find(f"{_TEI_FMT}listBibl")
    if listbibl is not None:
        block = _typst_listbibl(listbibl)
        if block:
            parts.append(block)

    return "\n\n".join(parts)


def _typst_abstract(div_node):
    """Render a <front><div type='abstract'> to Typst: italicized, as per
    usual academic practice."""
    head_el = div_node.find(f"{_TEI_FMT}head")
    heading_text = _inline(head_el) if head_el is not None else "Abstract"

    body_parts = []
    for child in div_node:
        if _local(child) == "head":
            continue
        chunk = _block_el(child, heading_level=2)
        if chunk:
            body_parts.append(chunk)
    body = "\n\n".join(p for p in body_parts if p.strip())
    if not body.strip():
        return ""

    return (
        '#v(1.6em, weak: true)\n'
        f'#align(center)[#text(size: 16pt, weight: "bold", fill: accent)[{heading_text}]]\n'
        '#v(0.9em, weak: true)\n\n'
        "#block(inset: (left: 2em, right: 2em))[\n"
        '  #set text(style: "italic")\n'
        f"  {body}\n"
        "]"
    )


def _typst_section(section_node):
    """Render a <div type='section'> (research report format) to Typst."""
    parts = []
    head_el = section_node.find(f"{_TEI_FMT}head")
    if head_el is not None:
        parts.append(f"= {_inline(head_el)}")

    for child in section_node:
        t = _local(child)
        if t == "head":
            continue
        if t == "div" and child.get("type") == "subsection":
            sub_parts = []
            sub_head = child.find(f"{_TEI_FMT}head")
            if sub_head is not None:
                sub_parts.append(f"== {_inline(sub_head)}")
            # Render subsection body, skipping its own <head>
            sub_body_parts = []
            for grandchild in child:
                if _local(grandchild) == "head":
                    continue
                chunk = _block_el(grandchild, heading_level=3)
                if chunk:
                    sub_body_parts.append(chunk)
                if grandchild.tail and grandchild.tail.strip():
                    sub_body_parts.append(_tescape(grandchild.tail.strip()))
            sub_body = "\n\n".join(p for p in sub_body_parts if p and p.strip())
            if sub_body.strip():
                sub_parts.append(sub_body)
            parts.append("\n\n".join(p for p in sub_parts if p.strip()))
        elif t == "div" and child.get("type") == "metadata":
            continue
        else:
            chunk = _block_el(child, heading_level=3)
            if chunk:
                parts.append(chunk)
        if child.tail and child.tail.strip():
            parts.append(_tescape(child.tail.strip()))

    return "\n\n".join(p for p in parts if p and p.strip())


def _typst_objection(objection_node, heading_level=3):
    """Render a <div type='objection'> (alias of the cycle format) to Typst.

    Only the first <sp> (the question side) is italicized; all others
    (the answer side and beyond) render plain. <speaker> renders as a
    level-3 heading via _block_el's "speaker" case; the objection's own
    <head> is a level-4 heading (styled by the "heading.where(level: 4)"
    show rule), one level below <speaker>, so it reads as a subordinate
    marker rather than competing with it. Spacing between objections comes
    entirely from that heading's own weak #v() rules, not a hardcoded gap.
    """
    parts = []
    head_el = objection_node.find(f"{_TEI_FMT}head")
    if head_el is not None:
        parts.append(f"==== {_inline(head_el)}")

    for i, sp in enumerate(objection_node.findall(f"{_TEI_FMT}sp")):
        sp_content = _blocks(sp, heading_level)
        if not sp_content.strip():
            continue
        if i == 0:
            parts.append(
                '#[\n'
                '  #set text(style: "italic")\n'
                f'  {sp_content}\n'
                ']'
            )
        else:
            parts.append(sp_content)

    return "\n\n".join(p for p in parts if p and p.strip())


def _typst_lexicon_entry(entry):
    """Render a lexicon <entry> (form/orth + sense/def) to Typst: a bold
    headword (italicized as well when its xml:lang marks it non-English,
    matching the corpus-wide convention of italicizing roman-script foreign
    terms) followed by its definition(s)."""
    orth_el = entry.find(f"{_TEI_FMT}form[@type='lemma']/{_TEI_FMT}orth")
    if orth_el is None:
        return None
    orth = _tescape(" ".join((orth_el.text or "").split()))
    if not orth:
        return None
    lang = entry.get(f"{{{XML_NS}}}lang")
    if lang and lang != "en":
        lang_name = _tescape(_lexicon_lang_name(lang))
        term = f'*_{orth}_* #text(fill: muted, size: 0.85em)[[{lang_name}]]'
    else:
        term = f"*{orth}*"

    defs = []
    for sense in entry.findall(f"{_TEI_FMT}sense"):
        def_el = sense.find(f"{_TEI_FMT}def")
        if def_el is not None:
            text = _tescape(" ".join((def_el.text or "").split()))
            if text:
                defs.append(text)
    if not defs:
        return None

    xr_el = entry.find(f"{_TEI_FMT}xr/{_TEI_FMT}ref")
    xr_line = ""
    if xr_el is not None:
        title = _tescape(" ".join((xr_el.text or "").split()))
        if title:
            xr_line = (
                f'\n  #text(fill: muted, size: 0.85em)'
                f'[First defined in: #text(style: "italic")[{title}]]'
            )

    if len(defs) > 1:
        items = ",\n    ".join(f"[{d}]" for d in defs)
        return f"{term}\n  #enum(\n    {items},\n  ){xr_line}"
    return f"{term} --- {defs[0]}{xr_line}"


def _typst_lexicon_category(category_node):
    """Render a lexicon <div type='category'> to Typst: a level-2 heading
    followed by its <entry> children."""
    parts = []
    head_el = category_node.find(f"{_TEI_FMT}head")
    if head_el is not None:
        parts.append(f"== {_inline(head_el)}")

    entries = [
        r for r in (
            _typst_lexicon_entry(e)
            for e in category_node.findall(f"{_TEI_FMT}entry")
        )
        if r
    ]
    if entries:
        parts.append("\n\n".join(entries))

    return "\n\n".join(p for p in parts if p and p.strip())


def _typst_lexicon(lexicon_node):
    """Render a <div type='lexicon'> (glossary format) to Typst: a level-1
    heading followed by each <div type='category'> child."""
    parts = []
    head_el = lexicon_node.find(f"{_TEI_FMT}head")
    if head_el is not None:
        parts.append(f"= {_inline(head_el)}")

    for category in lexicon_node.findall(f"{_TEI_FMT}div[@type='category']"):
        chunk = _typst_lexicon_category(category)
        if chunk:
            parts.append(chunk)

    return "\n\n".join(p for p in parts if p and p.strip())


def generate_typst_doc(xml_path):
    """Parse a TEI XML file and return a complete Typst document string."""
    try:
        doc = _parse_tei_xml(xml_path)
    except Exception as e:
        return f"// ERROR: could not parse {xml_path.name}: {e}\n"

    root = doc.getroot()
    _normalize_bibl_whitespace(root)

    title_stmt_titles = root.findall(f".//{_TEI_FMT}titleStmt/{_TEI_FMT}title")
    title_el = next((t for t in title_stmt_titles if t.get("type") != "sub"), None)
    raw_title = (title_el.text or "").strip() if title_el is not None else xml_path.stem

    subtitle_el = next((t for t in title_stmt_titles if t.get("type") == "sub"), None)
    raw_subtitle = (subtitle_el.text or "").strip() if subtitle_el is not None else ""

    author_el = root.find(f".//{_TEI_FMT}titleStmt/{_TEI_FMT}author")
    raw_author = (author_el.text or "").strip() if author_el is not None else ""

    date_el = root.find(f".//{_TEI_FMT}publicationStmt/{_TEI_FMT}date")
    raw_date = (date_el.text or "").strip() if date_el is not None else ""

    title_markup = _tescape(raw_title)
    subtitle_markup = _tescape(raw_subtitle)
    meta_parts = [_tescape(x) for x in [raw_author, raw_date] if x]
    meta_line = " · ".join(meta_parts)

    body = root.find(f".//{_TEI_FMT}body")
    cycles   = body.findall(f"{_TEI_FMT}div[@type='cycle']")   if body is not None else []
    sections = body.findall(f"{_TEI_FMT}div[@type='section']") if body is not None else []

    body_parts = []

    front = root.find(f".//{_TEI_FMT}front")
    abstract_div = front.find(f"{_TEI_FMT}div[@type='abstract']") if front is not None else None
    if abstract_div is not None:
        abstract_str = _typst_abstract(abstract_div)
        if abstract_str.strip():
            body_parts.append(abstract_str)

    if cycles:
        for i, cycle in enumerate(cycles):
            n = cycle.get("n", str(i + 1))
            q_div = cycle.find(f"{_TEI_FMT}div[@type='question']")
            a_div = cycle.find(f"{_TEI_FMT}div[@type='answer']")

            body_parts.append(
                f'#text(size: 7pt, weight: "bold", fill: muted, tracking: 1.5pt)'
                f'[EXCHANGE {_tescape(n)}]\n#v(0.3em)'
            )

            if q_div is not None:
                q_content = _blocks(q_div, heading_level=3)
                body_parts.append(
                    '#block(fill: q-bg, stroke: 0.5pt + q-border, radius: 7pt,'
                    ' width: 100%, inset: (x: 1em, y: 0.7em), breakable: true)[\n'
                    '  #set text(style: "italic")\n'
                    f'  {q_content}\n'
                    ']'
                )

            if a_div is not None:
                a_content = _blocks(a_div, heading_level=3)
                if a_content.strip():
                    body_parts.append(a_content)

            body_parts.append('#v(2em)')

    elif sections:
        for section in sections:
            body_parts.append(_typst_section(section))

    else:
        if body is not None:
            body_parts.append(_blocks(body))

    back = root.find(f".//{_TEI_FMT}back")
    bib_div = back.find(f"{_TEI_FMT}div[@type='bibliography']") if back is not None else None
    if bib_div is not None:
        bib_str = _typst_bibliography(bib_div)
        if bib_str.strip():
            body_parts.append(bib_str)

    body_str = "\n\n".join(p for p in body_parts if p.strip())

    preamble = (
        f'#set document(title: "{_typst_str(raw_title)}")\n'
        '#set page(paper: "a4", margin: (x: 2.5cm, y: 3cm), numbering: "1")\n'
        '#set text(font: "New Computer Modern", size: 11pt, lang: "en")\n'
        '#set par(justify: true, leading: 0.75em, spacing: 1.2em)\n'
        '\n'
        '#let accent  = rgb("#1e4d8c")\n'
        '#let q-bg    = rgb("#dbeeff")\n'
        '#let q-border = rgb("#91c4f2")\n'
        '#let muted   = rgb("#6b7280")\n'
        '\n'
        '#show heading.where(level: 1): it => [\n'
        '  #v(1.6em, weak: true)\n'
        '  #text(size: 16pt, weight: "bold", fill: accent)[#it]\n'
        '  #v(0.2em, weak: true)\n'
        '  #line(length: 100%, stroke: 0.5pt + q-border)\n'
        '  #v(0.9em, weak: true)\n'
        ']\n'
        '#show heading.where(level: 2): it => [\n'
        '  #v(1.4em, weak: true)\n'
        '  #text(size: 14pt, weight: "bold", fill: accent)[#it]\n'
        '  #v(1.3em, weak: true)\n'
        ']\n'
        '#show heading.where(level: 3): it => [\n'
        '  #v(1.4em, weak: true)\n'
        '  #text(size: 12pt, weight: "regular", fill: accent)[#it]\n'
        '  #v(1em, weak: true)\n'
        ']\n'
        '#show heading.where(level: 4): it => [\n'
        '  #v(1.6em, weak: true)\n'
        '  #line(length: 35%, stroke: 0.6pt + q-border)\n'
        '  #v(0.5em, weak: true)\n'
        '  #text(size: 11pt, weight: "bold", fill: accent)[#it]\n'
        '  #v(0.7em, weak: true)\n'
        ']\n'
        '\n'
        f'#text(size: 16pt, weight: "bold", fill: accent)[{title_markup}]\n'
        '#linebreak()\n'
        + (
            f'#text(size: 12pt, fill: muted, style: "italic")[{subtitle_markup}]\n'
            '#linebreak()\n'
            if subtitle_markup else ""
        )
        + f'#text(size: 9pt, fill: muted)[{meta_line}]\n'
        '#v(0.5em)\n'
        '#line(length: 100%, stroke: 1.5pt + q-border)\n'
        '#v(1.5em)\n'
        '\n'
    )

    return preamble + body_str + "\n"


# ──────────────────────────────────────────────────────────────────────────────

_DATE_PREFIX = re.compile(r"^\d{4}-\d{2}-\d{2}\s+")
_TITLE_PREFIX = re.compile(r"^Conversation Transcript:\s*", re.IGNORECASE)


def display_name(html_name: str) -> str:
    """Strip leading date and .html extension from a filename."""
    stem = Path(html_name).stem          # remove .html
    return _DATE_PREFIX.sub("", stem)    # remove YYYY-MM-DD prefix


def display_title(raw_title: str) -> str:
    """Strip leading 'Conversation Transcript: ' from a TEI title."""
    return _TITLE_PREFIX.sub("", raw_title)


_PDF_ICON = (
    '<svg class="pdf-icon" viewBox="0 0 16 16" width="14" height="14" aria-label="PDF">'
    '<path d="M3 1h7l3 3v11H3z" fill="#fff" stroke="#c0392b" stroke-width="1.2"/>'
    '<path d="M10 1v3h3" fill="none" stroke="#c0392b" stroke-width="1.2"/>'
    '<rect x="1" y="8" width="11" height="5" rx="1" fill="#c0392b"/>'
    '<text x="6.5" y="12" font-size="4.2" font-family="sans-serif" font-weight="bold" '
    'fill="#fff" text-anchor="middle">PDF</text>'
    '</svg>'
)


def generate_menu(entries: list, menu_path: Path) -> None:
    """Write the HTML navigation menu. entries = [(href, title), ...]

    A title of None marks a standalone PDF entry (no XML source): it gets a
    PDF icon and no title part.
    """
    count = len(entries)

    def _item(href, title):
        if title is None:
            return (
                f'    <li>'
                f'<a href="{quote(href)}" class="entry">'
                f'{_PDF_ICON}'
                f'<strong class="entry-name">{html_mod.escape(display_name(href))}</strong>'
                f'</a></li>'
            )
        return (
            f'    <li>'
            f'<a href="{quote(href)}" class="entry">'
            f'<strong class="entry-name">{html_mod.escape(display_name(href))}</strong>'
            f'<span class="entry-sep"> &mdash; </span>'
            f'<span class="entry-title">{html_mod.escape(display_title(title))}</span>'
            f'</a></li>'
        )

    items_html = "\n".join(_item(href, title) for href, title in entries)

    page = f"""\
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>TEI Conversation Archive</title>
  <style>
    :root {{
      --accent:   #1e4d8c;
      --q-bg:     #dbeeff;
      --q-border: #91c4f2;
      --muted:    #6b7280;
    }}
    *, *::before, *::after {{ box-sizing: border-box; margin: 0; padding: 0; }}
    body {{
      font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
      background: #f4f7fb;
      color: #111827;
      padding: 2rem 1rem 4rem;
    }}
    header {{
      max-width: 860px;
      margin: 0 auto 1.5rem;
      padding-bottom: 0.9rem;
      border-bottom: 2px solid var(--q-border);
    }}
    header h1 {{ font-size: 1.5rem; color: var(--accent); }}
    header p  {{ font-size: 0.82rem; color: var(--muted); margin-top: 0.3rem; }}
    ul {{
      max-width: 860px;
      margin: 0 auto;
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 2px;
    }}
    a.entry {{
      display: block;
      background: #fff;
      border: 1px solid #e2eaf5;
      border-radius: 6px;
      padding: 0.45rem 1rem;
      text-decoration: none;
      transition: background 0.12s;
    }}
    a.entry:hover {{
      background: var(--q-bg);
      border-color: var(--q-border);
    }}
    .entry-name {{
      font-weight: bold;
      color: var(--accent);
      font-size: 0.92rem;
    }}
    .entry-sep {{
      color: #c0c8d8;
      font-size: 0.85rem;
    }}
    .pdf-icon {{
      vertical-align: -2px;
      margin-right: 0.4rem;
    }}
    .entry-title {{
      font-size: 0.78rem;
      color: var(--muted);
    }}
  </style>
</head>
<body>
  <header>
    <h1>TEI Conversation Archive</h1>
    <p>{count} conversation{'s' if count != 1 else ''}</p>
  </header>
  <ul>
{items_html}
  </ul>
</body>
</html>
"""
    menu_path.write_text(page, encoding="utf-8")


# ──────────────────────────────────────────────────────────────────────────────
# MAIN
# ──────────────────────────────────────────────────────────────────────────────

def main():
    xml_files = sorted(
        f for f in DIR.glob("*.xml")
        if f.name not in {XSLT_NAME, MENU_NAME}
    )

    if not xml_files:
        print("No .xml files found in", DIR)
        sys.exit(1)

    # 1. Write XSLT stylesheet
    xslt_path = DIR / XSLT_NAME
    xslt_path.write_text(XSLT, encoding="utf-8")
    print(f"  [XSLT] {XSLT_NAME}")

    # 2. Compile the XSLT once
    xslt_doc = etree.parse(str(xslt_path))
    transform = etree.XSLT(xslt_doc)

    # 3. Apply XSLT to each XML file → save as html_files/<stem>.html
    html_dir = DIR / "html_files"
    html_dir.mkdir(exist_ok=True)
    menu_entries = []
    for xml_path in xml_files:
        html_name = xml_path.stem + ".html"
        html_path = html_dir / html_name
        title = get_title(xml_path)
        ok = apply_xslt(transform, xml_path, html_path)
        tag = "ok" if ok else "FAILED"
        print(f"  [HTML] html_files/{html_name}  ({tag})")
        if ok:
            menu_entries.append(("html_files/" + html_name, title))

    # Standalone PDFs (YYYY-MM-DD xxx.pdf with no matching .xml) link directly
    xml_stems = {f.stem for f in xml_files}
    for pdf_path in sorted(DIR.glob("*.pdf")):
        if _DATE_PREFIX.match(pdf_path.name) and pdf_path.stem not in xml_stems:
            menu_entries.append((pdf_path.name, None))
            print(f"  [PDF]  {pdf_path.name}")

    menu_entries.sort(key=lambda x: Path(x[0]).name)

    # 4. Write navigation menu
    menu_path = DIR / MENU_NAME
    generate_menu(menu_entries, menu_path)
    print(f"  [MENU] {MENU_NAME}  ({len(menu_entries)} entries)")

    # 5. Generate Typst files
    typst_dir = DIR / "typst_files"
    typst_dir.mkdir(exist_ok=True)
    for xml_path in xml_files:
        typ_name = xml_path.stem + ".typ"
        typ_path = typst_dir / typ_name
        content = generate_typst_doc(xml_path)
        typ_path.write_text(content, encoding="utf-8")
        print(f"  [TYPST] typst_files/{typ_name}")

    print()
    print("Done. Open menu.html in any browser:")
    print(f"  {DIR / MENU_NAME}")


if __name__ == "__main__":
    main()
