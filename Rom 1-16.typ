#set document(title: "Kullaba / E-Anna 07 — The Epic of Gilgamesh")
#set page(paper: "a4", margin: (x: 2.5cm, y: 3cm), numbering: "1")
#set text(font: "New Computer Modern", size: 11pt, lang: "en")
#set par(justify: true, leading: 0.75em, spacing: 1.2em)

#let accent = rgb("#1e4d8c")
#let q-know = rgb("#ff0000")
#let q-green = rgb("#008800")

#table(
  columns: (1fr, auto, 1fr),
  fill: (none, rgb("eaf2f8"), none),
  align: (left + top, center + horizon, left + top),
  stroke: (paint: rgb("#bfd7f0"), thickness: 0.5pt),
    table.header(
      table.cell(fill: rgb("#1e4d8c"), align: center)[#text(fill: white)[Original ESV Translation]],
      table.cell(fill: rgb("#1e4d8c"), align: center)[#text(fill: white)[Greek Word]],
      table.cell(fill: rgb("#1e4d8c"), align: center)[#text(fill: white)[Updated Translation]]
    ),

  [Rom 1:19 For what can be #text(fill: q-know)[*known*] about God is plain to them, because God has shown it to them.],
  [γνωστός],
  [Rom 1:19 For what can be #text(fill: q-green)[*well-awared*] about God is plain to them, because God has shown it to them.],

  [Rom 1:21 For although they #text(fill: q-know)[*knew*] God, they did not honor him as God or give thanks to him, but they became futile in their thinking, and their foolish hearts were darkened.],
  [γινώσκω],
  [Rom 1:21 For although they #text(fill: q-green)[*well-acquainted*] God, they did not honor him as God or give thanks to him, but they became futile in their thinking, and their foolish hearts were darkened.],

  [Rom 1:28 And since they did not see fit to #text(fill: q-know)[*acknowledge*] God, God gave them up to a debased mind to do what ought not to be done.],
  [ἐπίγνωσις],
  [Rom 1:28 And since they did not see fit to #text(fill: q-green)[*well-info*] God, God gave them up to a debased mind to do what ought not to be done.],

  [Rom 1:32 Though they #text(fill: q-know)[*know*] God's righteous decree that those who practice such things deserve to die, they not only do them but give approval to those who practice them.],
  [ἐπιγινώσκω],
  [Rom 1:32 Though they #text(fill: q-green)[*well-info*] God's righteous decree that those who practice such things deserve to die, they not only do them but give approval to those who practice them.],

  [Rom 2:2 We #text(fill: q-know)[*know*] that the judgment of God rightly falls on those who practice such things.],
  [εἴδω],
  [Rom 2:2 We #text(fill: q-green)[*info*] that the judgment of God rightly falls on those who practice such things.],

  [Rom 2:4 Or do you presume on the riches of his kindness and forbearance and patience, not #text(fill: q-know)[*knowing*] that God's kindness is meant to lead you to repentance?],
  [ἀγνοέω],
  [Rom 2:4 Or do you presume on the riches of his kindness and forbearance and patience, not #text(fill: q-green)[*well-infoing*] that God's kindness is meant to lead you to repentance?],

  [Rom 2:18 and #text(fill: q-know)[*know*] his will and approve what is excellent, because you are instructed from the law;],
  [γινώσκω],
  [Rom 2:18 and #text(fill: q-green)[*well-info*] his will and approve what is excellent, because you are instructed from the law;],

  [Rom 2:20 an instructor of the foolish, a teacher of children, having in the law the embodiment of #text(fill: q-know)[*knowledge*] and truth—],
  [γνῶσις],
  [Rom 2:20 an instructor of the foolish, a teacher of children, having in the law the embodiment of #text(fill: q-green)[*well-info*] and truth—],

  [Rom 3:17 and the way of peace they have not #text(fill: q-know)[*known*].”],
  [γινώσκω],
  [Rom 3:17 and the way of peace they have not #text(fill: q-green)[*well-skilled*].”],

  [Rom 3:19 Now we #text(fill: q-know)[*know*] that whatever the law says it speaks to those who are under the law, so that every mouth may be stopped, and the whole world may be held accountable to God.],
  [εἴδω],
  [Rom 3:19 Now we #text(fill: q-green)[*info*] that whatever the law says it speaks to those who are under the law, so that every mouth may be stopped, and the whole world may be held accountable to God.],

  [Rom 3:20 For by works of the law no human being will be justified in his sight, since through the law comes #text(fill: q-know)[*knowledge*] of sin.],
  [ἐπίγνωσις],
  [Rom 3:20 For by works of the law no human being will be justified in his sight, since through the law comes #text(fill: q-green)[*well-info*] of sin.],

  [Rom 5:3 Not only that, but we rejoice in our sufferings, #text(fill: q-know)[*knowing*] that suffering produces endurance,],
  [εἴδω],
  [Rom 5:3 Not only that, but we rejoice in our sufferings, #text(fill: q-green)[*infoing*] that suffering produces endurance,],

  [Rom 6:3 Do you not #text(fill: q-know)[*know*] that all of us who have been baptized into Christ Jesus were baptized into his death?],
  [ἀγνοέω],
  [Rom 6:3 Do you not #text(fill: q-green)[*well-info*] that all of us who have been baptized into Christ Jesus were baptized into his death?],

  [Rom 6:6 We #text(fill: q-know)[*know*] that our old self was crucified with him in order that the body of sin might be brought to nothing, so that we would no longer be enslaved to sin.],
  [γινώσκω],
  [Rom 6:6 We #text(fill: q-green)[*well-info*] that our old self was crucified with him in order that the body of sin might be brought to nothing, so that we would no longer be enslaved to sin.],

  [Rom 6:9 We #text(fill: q-know)[*know*] that Christ, being raised from the dead, will never die again; death no longer has dominion over him.],
  [εἴδω],
  [Rom 6:9 We #text(fill: q-green)[*info*] that Christ, being raised from the dead, will never die again; death no longer has dominion over him.],

  [Rom 6:16 Do you not #text(fill: q-know)[*know*] that if you present yourselves to anyone as obedient slaves, you are slaves of the one whom you obey, either of sin, which leads to death, or of obedience, which leads to righteousness?],
  [εἴδω],
  [Rom 6:16 Do you not #text(fill: q-green)[*info*] that if you present yourselves to anyone as obedient slaves, you are slaves of the one whom you obey, either of sin, which leads to death, or of obedience, which leads to righteousness?],

  [Rom 7:1 Or do you not #text(fill: q-know)[*know*], brothers—for I am speaking to those who #text(fill: q-know)[*know*] the law—that the law is binding on a person only as long as he lives?],
  [ἀγνοέω \ γινώσκω],
  [Rom 7:1 Or do you not #text(fill: q-green)[*well-info*], brothers—for I am speaking to those who #text(fill: q-green)[*well-info*] the law—that the law is binding on a person only as long as he lives?],

  [Rom 7:7 What then shall we say? That the law is sin? By no means! Yet if it had not been for the law, I would not have #text(fill: q-know)[*known*] sin. For I would not have #text(fill: q-know)[*known*] what it is to covet if the law had not said, “You shall not covet.”],
  [γινώσκω \ εἴδω],
  [Rom 7:7 What then shall we say? That the law is sin? By no means! Yet if it had not been for the law, I would not have #text(fill: q-green)[*well-infoed*] sin. For I would not have #text(fill: q-green)[*infoed*] what it is to covet if the law had not said, “You shall not covet.”],

  [Rom 7:14 For we #text(fill: q-know)[*know*] that the law is spiritual, but I am of the flesh, sold under sin.],
  [εἴδω],
  [Rom 7:14 For we #text(fill: q-green)[*info*] that the law is spiritual, but I am of the flesh, sold under sin.],

  [Rom 7:18 For I #text(fill: q-know)[*know*] that nothing good dwells in me, that is, in my flesh. For I have the desire to do what is right, but not the ability to carry it out.],
  [εἴδω],
  [Rom 7:18 For I #text(fill: q-green)[*info*] that nothing good dwells in me, that is, in my flesh. For I have the desire to do what is right, but not the ability to carry it out.],

  [Rom 8:22 For we #text(fill: q-know)[*know*] that the whole creation has been groaning together in the pains of childbirth until now.],
  [εἴδω],
  [Rom 8:22 For we #text(fill: q-green)[*info*] that the whole creation has been groaning together in the pains of childbirth until now.],

  [Rom 8:26 Likewise the Spirit helps us in our weakness. For we do not #text(fill: q-know)[*know*] what to pray for as we ought, but the Spirit himself intercedes for us with groanings too deep for words.],
  [εἴδω],
  [Rom 8:26 Likewise the Spirit helps us in our weakness. For we do not #text(fill: q-green)[*info*] what to pray for as we ought, but the Spirit himself intercedes for us with groanings too deep for words.],

  [Rom 8:27 And he who searches hearts #text(fill: q-know)[*knows*] what is the mind of the Spirit, because the Spirit intercedes for the saints according to the will of God.],
  [εἴδω],
  [Rom 8:27 And he who searches hearts #text(fill: q-green)[*infos*] what is the mind of the Spirit, because the Spirit intercedes for the saints according to the will of God.],

  [Rom 8:28 And we #text(fill: q-know)[*know*] that for those who love God all things work together for good, for those who are called according to his purpose.],
  [εἴδω],
  [Rom 8:28 And we #text(fill: q-green)[*info*] that for those who love God all things work together for good, for those who are called according to his purpose.],

  [Rom 8:29 For those whom he #text(fill: q-know)[*foreknew*] he also predestined to be conformed to the image of his Son, in order that he might be the firstborn among many brothers.],
  [προγινώσκω],
  [Rom 8:29 For those whom he #text(fill: q-green)[*well-foreacquainted*] he also predestined to be conformed to the image of his Son, in order that he might be the firstborn among many brothers.],

  [Rom 9:22 What if God, desiring to show his wrath and to make #text(fill: q-know)[*known*] his power, has endured with much patience vessels of wrath prepared for destruction,],
  [γνωρίζω],
  [Rom 9:22 What if God, desiring to show his wrath and to make #text(fill: q-green)[*well-infoed*] his power, has endured with much patience vessels of wrath prepared for destruction,],

  [Rom 9:23 in order to make #text(fill: q-know)[*known*] the riches of his glory for vessels of mercy, which he has prepared beforehand for glory—],
  [γνωρίζω],
  [Rom 9:23 in order to make #text(fill: q-green)[*well-infoed*] the riches of his glory for vessels of mercy, which he has prepared beforehand for glory—],

  [Rom 10:2 For I bear them witness that they have a zeal for God, but not according to #text(fill: q-know)[*knowledge*].],
  [ἐπίγνωσις],
  [Rom 10:2 For I bear them witness that they have a zeal for God, but not according to #text(fill: q-green)[*well-info*].],

  [Rom 11:2 God has not rejected his people whom he #text(fill: q-know)[*foreknew*]. Do you not #text(fill: q-know)[*know*] what the Scripture says of Elijah, how he appeals to God against Israel?],
  [προγινώσκω \ εἴδω],
  [Rom 11:2 God has not rejected his people whom he #text(fill: q-green)[*well-foreacquainted*]. Do you not #text(fill: q-green)[*info*] what the Scripture says of Elijah, how he appeals to God against Israel?],

  [Rom 11:33 Oh, the depth of the riches and wisdom and #text(fill: q-know)[*knowledge*] of God! How unsearchable are his judgments and how inscrutable his ways!],
  [γνῶσις],
  [Rom 11:33 Oh, the depth of the riches and wisdom and #text(fill: q-green)[*well-info*] of God! How unsearchable are his judgments and how inscrutable his ways!],

  [Rom 11:34 “For who has #text(fill: q-know)[*known*] the mind of the Lord, or who has been his counselor?”],
  [γινώσκω],
  [Rom 11:34 “For who has #text(fill: q-green)[*well-infoed*] the mind of the Lord, or who has been his counselor?”],

  [Rom 13:11 Besides this you #text(fill: q-know)[*know*] the time, that the hour has come for you to wake from sleep. For salvation is nearer to us now than when we first believed.],
  [εἴδω],
  [Rom 13:11 Besides this you #text(fill: q-green)[*info*] the time, that the hour has come for you to wake from sleep. For salvation is nearer to us now than when we first believed.],

  [Rom 14:14 I #text(fill: q-know)[*know*] and am persuaded in the Lord Jesus that nothing is unclean in itself, but it is unclean for anyone who thinks it unclean.],
  [εἴδω],
  [Rom 14:14 I #text(fill: q-green)[*info*] and am persuaded in the Lord Jesus that nothing is unclean in itself, but it is unclean for anyone who thinks it unclean.],

  [Rom 15:14 I myself am satisfied about you, my brothers, that you yourselves are full of goodness, filled with all #text(fill: q-know)[*knowledge*] and able to instruct one another.],
  [γνῶσις],
  [Rom 15:14 I myself am satisfied about you, my brothers, that you yourselves are full of goodness, filled with all #text(fill: q-green)[*well-info*] and able to instruct one another.],

  [Rom 15:29 I #text(fill: q-know)[*know*] that when I come to you I will come in the fullness of the blessing of Christ.],
  [εἴδω],
  [Rom 15:29 I #text(fill: q-green)[*info*] that when I come to you I will come in the fullness of the blessing of Christ.],

  [Rom 16:19 For your obedience is #text(fill: q-know)[*known*] to all, so that I rejoice over you, but I want you to be wise as to what is good and innocent as to what is evil.],
  [ἀφικνέομαι],
  [Rom 16:19 For your obedience is #text(fill: q-green)[*infoed*] to all, so that I rejoice over you, but I want you to be wise as to what is good and innocent as to what is evil.],

  [Rom 16:26 but has now been disclosed and through the prophetic writings has been made #text(fill: q-know)[*known*] to all nations, according to the command of the eternal God, to bring about the obedience of faith—],
  [γνωρίζω],
  [Rom 16:26 but has now been disclosed and through the prophetic writings has been made #text(fill: q-green)[*well-infoed*] to all nations, according to the command of the eternal God, to bring about the obedience of faith—]
)