#set document(title: "Kullaba / E-Anna 07 — The Epic of Gilgamesh")
#set page(paper: "a4", margin: (x: 2.5cm, y: 3cm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.75em, spacing: 1.2em)
#set heading(numbering: "1.1")

#let accent = rgb("#1e4d8c")
#let q-know = rgb("#ff0000")
#let q-green = rgb("#008800")
#let q-border = rgb("#91c4f2")

#show heading.where(level: 1): it => [
  #v(1.6em, weak: true)
  #text(size: 13pt, weight: "bold", fill: accent)[#it]
  #v(0.2em, weak: true)
  #line(length: 100%, stroke: 0.5pt + q-border)
  #v(0.9em, weak: true)
]
#show heading.where(level: 2): it => [
  #v(1.4em, weak: true)
  #text(size: 11pt, weight: "bold", fill: accent)[#it]
  #v(1.3em, weak: true)
]
#show heading.where(level: 3): it => [
  #v(1.4em, weak: true)
  #text(size: 10pt, weight: "regular", fill: accent)[#it]
  #v(1em, weak: true)
]
#show heading.where(level: 4): it => [
  #v(1.6em, weak: true)
  #line(length: 35%, stroke: 0.6pt + q-border)
  #v(0.5em, weak: true)
  #text(size: 9pt, weight: "bold", fill: accent)[#it]
  #v(0.7em, weak: true)
]
= Translating words in the "to know" family

== Principles

  #set text(size: 9pt)
  #set par(justify: false)
  #table(
  columns: 4,
  fill: (none, none, rgb("eaf2f8"), none),
  align: (left + top, left + top, center + horizon, left + horizon),
  stroke: (paint: rgb("#bfd7f0"), thickness: 0.5pt),
    table.header(
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Phrase]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Replacement]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Verb]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Meaning]]
    ),
    [I #text(q-know)[*know*] him],
    [I #text(q-green)[*acquaint*] him],
    [to acquaint],
    [to be acquainted with someone (persons only)],
    [I #text(q-know)[*know*] that he will come tomorrow, he sent me an email],
    [I #text(q-green)[*info*] that he will come tomorrow],
    table.cell(rowspan: 2)[to info],
    table.cell(rowspan: 2)[to have received some content through communication (including photography and video/sound transmission) and to believe it],
    [I #text(q-know)[*know*] that our solar system is part of a galaxy],
    [I #text(q-green)[*info*] that our solar system is part of a galaxy],
    [I #text(q-know)[*know*] that an engine dropped from the plane (I was at the crash site)],
    [I #text(q-green)[*aware*] that an engine dropped from the plane],
    table.cell(rowspan: 2)[to aware],
    table.cell(rowspan: 2)[to preceived something with one's own senses (i.e. to believe our sensory memory)],
    [I #text(q-know)[*know*] that something was burning, I smelled it],
    [I #text(q-green)[*aware*] that something was burning],
    [I #text(q-know)[*know*] the Book of Psalms (by heart)],
    [I #text(q-green)[*rote*] the Book of Psalms],
    table.cell(rowspan: 2)[to rote],
    table.cell(rowspan: 2)[tape-recorder learning],
    [I #text(q-know)[*know*] the multiplication tables up to 10],
    [I #text(q-green)[*rote*] the multiplication tables up to 10],
    [I #text(q-know)[*know*] Python],
    [I #text(q-green)[*skill*] Python],
    table.cell(rowspan: 2)[to skill],
    table.cell(rowspan: 2)[to have acquired some skill in a given area (know how)],
    [I #text(q-know)[*know*] how to fix a car],
    [I #text(q-green)[*skill*] how to fix a car],
    [I #text(q-know)[*know*] that Platonic Forms exist],
    [I #text(q-green)[*corresp*] that Platonic Forms exist],
    table.cell(rowspan: 2)[to corresp],
    table.cell(rowspan: 2)[making a JTB claim according to the correspondence theory of truth / metphysical claim],
    [I #text(q-know)[*know*] that numbers are the basis of everything],
    [I #text(q-green)[*corresp*] that numbers are the basis of everything],
  )
All verbs above can prefixed with "#text(q-green)[*well-*]" as an intensifier, for example to differentiate between εἴδω and γινώσκω in the NT.

== Examples

#table(
  columns: 2,
  fill: (none, rgb("eaf2f8")),
  align: (left + top, center + horizon),
  stroke: (paint: rgb("#bfd7f0"), thickness: 0.5pt),
    table.header(
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Verse]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Greek verb]],
    ),
    [Rom 1:19 For what can be #text(q-know)[*known*] about God is plain to them, because God has shown it to them.],
    table.cell(rowspan: 2)[γνωστός],
    [Rom 1:19 For what can be #text(q-green)[*well-awared*] about God is plain to them, because God has shown it to them.],
    [Rom 1:28 And since they did not see fit to #text(q-know)[*acknowledge*] God, God gave them up to a debased mind to do what ought not to be done.],
    table.cell(rowspan: 2)[ἐπίγνωσις],
    [Rom 1:28 And since they did not see fit to #text(q-green)[*well-info*] God, God gave them up to a debased mind to do what ought not to be done.],
    [Rom 1:32 Though they #text(q-know)[*know*] God’s righteous decree that those who practice such things deserve to die, they not only do them but give approval to those who practice them.],
    table.cell(rowspan: 2)[ἐπιγινώσκω],
    [Rom 1:32 Though they #text(q-green)[*well-info*] God’s righteous decree that those who practice such things deserve to die, they not only do them but give approval to those who practice them.],
    [Jhn 9:12 They said to him, “Where is he?” He said, “I do not #text(q-know)[*know*].”],
    table.cell(rowspan: 2, breakable: false)[εἴδω],
    [Jhn 9:12 They said to him, “Where is he?” He said, “I do not #text(q-know)[*know*].”],
    [Jhn 9:20 His parents answered, “We #text(q-know)[*know*] that this is our son and that he was born blind.],
    table.cell(rowspan: 2)[εἴδω],
    [Jhn 9:20 His parents answered, “We #text(q-green)[*aware*] that this is our son and that he was born blind.],
    [Jhn 9:21 But how he now sees we do not #text(q-know)[*know*], nor do we #text(q-know)[*know*] who opened his eyes. Ask him; he is of age. He will speak for himself.],
    table.cell(rowspan: 2, breakable: false)[εἴδω (both cases)],
    [Jhn 9:21 But how he now sees we do not #text(q-green)[*info*], nor do we #text(q-green)[*info*] who opened his eyes. Ask him; he is of age. He will speak for himself.],
    [Jhn 9:24 So for the second time they called the man who had been blind and said to him, “Give glory to God. We #text(q-know)[*know*] that this man is a sinner.”],
    table.cell(rowspan: 2)[εἴδω],
    [Jhn 9:24 So for the second time they called the man who had been blind and said to him, “Give glory to God. We #text(q-green)[*info*] that this man is a sinner.”],
    [Jhn 9:25 He answered, “Whether he is a sinner I do not #text(q-know)[*know*]. One thing I do #text(q-know)[*know*], that though I was blind, now I see.”],
    table.cell(rowspan: 2)[εἴδω, εἴδω],
    [Jhn 9:25 He answered, “Whether he is a sinner I do not #text(q-green)[*info*]. One thing I do #text(q-green)[*aware*], that though I was blind, now I see.”],
    [Jhn 9:29 We #text(q-know)[*know*] that God has spoken to Moses, but as for this man, we do not #text(q-know)[*know*] where he comes from.”],
    table.cell(rowspan: 2)[εἴδω, εἴδω],
    [Jhn 9:29 We #text(q-green)[*info*] that God has spoken to Moses, but as for this man, we do not #text(q-green)[*info*] where he comes from.”],
    [Jhn 9:30 The man answered, “Why, this is an amazing thing! You do not #text(q-know)[*know*] where he comes from, and yet he opened my eyes.],
    table.cell(rowspan: 2)[εἴδω],
    [Jhn 9:30 The man answered, “Why, this is an amazing thing! You do not #text(q-green)[*info*] where he comes from, and yet he opened my eyes.],
    [Jhn 9:31 We #text(q-know)[*know*] that God does not listen to sinners, but if anyone is a worshiper of God and does his will, God listens to him.],
    table.cell(rowspan: 2)[εἴδω],
    [Jhn 9:31 We #text(q-green)[*info*] that God does not listen to sinners, but if anyone is a worshiper of God and does his will, God listens to him.],
    [John 17:3 "And this is eternal life, that they #text(q-know)[*know*] you, the only true God, and Jesus Christ whom you have sent."],
    table.cell(rowspan: 2)[γινώσκω],
    [John 17:3 "And this is eternal life, that they #text(q-green)[*well-acquaint*] you, the only true God, and Jesus Christ whom you have sent."],
    [Philippians 3:8 "Indeed, I count everything as loss because of the surpassing worth of  #text(q-know)[*knowing*] Christ Jesus my Lord. For his sake I have suffered the loss of all things and count them as rubbish, in order that I may gain Christ"],
    table.cell(rowspan: 2)[γνῶσις],
    [Philippians 3:8 "Indeed, I count everything as loss because of the surpassing worth of  #text(q-green)[*well-acquainting*] Christ Jesus my Lord. For his sake I have suffered the loss of all things and count them as rubbish, in order that I may gain Christ"],
    [1 John 2:3–4 "And by this we #text(q-know)[*know*] that we have come to #text(q-know)[*know*] him, if we keep his commandments. Whoever says 'I #text(q-know)[*know*] him' but does not keep his commandments is a liar, and the truth is not in him,"],
    table.cell(rowspan: 2)[γινώσκω],
    [1 John 2:3–4 "And by this we #text(q-green)[*well-info*] that we have come to #text(q-green)[*well-acquaint*] him, if we keep his commandments. Whoever says 'I #text(q-green)[*well-acquaint*] him' but does not keep his commandments is a liar, and the truth is not in him,"],
    [Rom 3:17 and the way of peace they have not #text(fill: q-know)[*known*].”],
    table.cell(rowspan: 2, breakable: false)[γινώσκω],
    [Rom 3:17 and the way of peace they have not #text(fill: q-green)[*well-skilled*].”],
    [Mark 5:33 But the woman, #text(fill: q-know)[*knowing*] what had happened to her, came in fear and trembling and fell down before him and told him the whole truth.],
    table.cell(rowspan: 2, breakable: false)[εἴδω],
    [Mark 5:33 But the woman, #text(fill: q-green)[*awareing*] what had happened to her, came in fear and trembling and fell down before him and told him the whole truth.],
    [Mark 10:19 You #text(fill: q-know)[*know*] the commandments: ‘Do not murder, Do not commit adultery, Do not steal, Do not bear false witness, Do not defraud, Honor your father and mother.’],
    table.cell(rowspan: 2, breakable: false)[εἴδω],
    [Mark 10:19 You #text(fill: q-green)[*rote*] the commandments: ‘Do not murder, Do not commit adultery, Do not steal, Do not bear false witness, Do not defraud, Honor your father and mother.’],
    [Mark 13:28 “From the fig tree learn its lesson: as soon as its branch becomes tender and puts out its leaves, you #text(fill: q-know)[*know*] that summer is near.”],
    table.cell(rowspan: 2, breakable: false)[γινώσκω],
    [Mark 13:28 “From the fig tree learn its lesson: as soon as its branch becomes tender and puts out its leaves, you #text(fill: q-green)[*well-aware*] that summer is near.”],    
    [xx],
    table.cell(rowspan: 2, breakable: false)[γγγ],
    [xx],
)

= Translating words in the "truth" family

== Principles

  #set text(size: 9pt)
  #set par(justify: false)
  #table(
  columns: 4,
  fill: (none, none, rgb("eaf2f8"), none),
  align: (left + top, left + top, center + horizon, left + horizon),
  stroke: (paint: rgb("#bfd7f0"), thickness: 0.5pt),
    table.header(
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Phrase]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Replacement]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[new Verb or word]],
      table.cell(fill: rgb("#1e4d8c"))[#text(fill: white, weight: "bold")[Meaning]]
    ),
    [A: He was there yesterday. B: It is #text(q-know)[*true*]\; I saw him],
    [A: He was there yesterday. B: I #text(q-green)[*aware*]\; I saw him],
    table.cell(rowspan: 3)[to info / to aware],
    table.cell(rowspan: 3)[Use verbs in preference to "true"/"truth"],
    [A: He was there yesterday. B: It is #text(q-know)[*true*]\; Mike told me],
    [A: He was there yesterday. B: I #text(q-green)[*info*]\; Mike told me],
    [I sware to tell the #text(q-know)[*truth*], all the #text(q-know)[*truth*], nothing but the #text(q-know)[*truth*]],
    [I sware to tell what I #text(q-green)[*aware*], all I #text(q-green)[*aware*], nothing but what I #text(q-green)[*aware*]],
    table.cell(rowspan: 2)[full of grace and #text(q-know)[*truth*] (ἀλήθεια)],
    [full of grace and #text(q-green)[*reliability\**] (ἀλήθεια)],
    table.cell(rowspan: 7, breakable: false)[reliable / disclosure],
    table.cell(rowspan: 7, breakable: false)["true/truth" may express any of these 2 ideas. ("revelation" reserved for ἀποκάλυψις) "Disclosure" is appropriate because of the etymology of ἀλήθεια. When more than one possibility exist, place a star after the word],
    [full of grace and #text(q-green)[*disclosure\**] (ἀλήθεια)],
    [a #text(q-know)[*true*] (ἀληθινός) god],
    [a #text(q-green)[*reliable*] god],
    [the #text(q-know)[*true*]  (ἀληθινός) light],
    [the #text(q-green)[*reliable*] light],
    [For the law was given through Moses; grace and #text(q-know)[*truth*] (ἀλήθεια) came through Jesus Christ],
    [For the law was given through Moses; grace and #text(q-green)[*disclosure*] came through Jesus Christ],
        [You sent to John, and he has borne witness to #text(q-know)[*the truth*] (ἀλήθεια).],
    [You sent to John, and he has borne witness to #text(q-green)[*what has been disclosed*] (ἀλήθεια).],
    [Love me tender, love me #text(q-know)[*true*].],[Love me tender, love me #text(q-green)[*reliably*] (faithfully).],
    [But the hour is coming, and is now here, when the #text(q-know)[*true*] (ἀληθινός) worshipers will worship the Father in spirit and truth, ...],
    [But the hour is coming, and is now here, when the #text(q-green)[*sincere*] worshipers will worship the Father in spirit and genuinely, ...],
    [sincerity],
    [Reliability and disclosure are features of a superior (God), while sincerity is the quality of an inferior (the believer)],
    [But the hour is coming, and is now here, when the true worshipers will worship the Father in spirit and #text(q-know)[*truth*] (ἀλήθεια), ...],
    [But the hour is coming, and is now here, when the true worshipers will worship the Father in spirit and #text(q-green)[*genuinely*], ...],
    [genuine],
    [Opposite of fake.],
)

= Translating words in the "πιστεύω/πιστις" family

== Principles

Do not use "believe", "belief" or "faith", only words of the "trust" family. In certain cases, "to put one's trust in XXX" may be better (stronger and more permanent) than just "to trust in XXX", in order to translate πιστεύω.