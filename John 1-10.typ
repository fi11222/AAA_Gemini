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

  [John 1:7 He came as a witness, to bear witness about the light, that all might #text(fill: q-know)[*believe*] through him.],
  [πιστεύω],
  [John 1:7 He came as a witness, to bear witness about the light, that all might #text(fill: q-green)[*trust*] through him.],

  [John 1:9 The #text(fill: q-know)[*true*] light, which gives light to everyone, was coming into the world.],
  [ἀληθινός],
  [John 1:9 The #text(fill: q-green)[*reliable\**] light, which gives light to everyone, was coming into the world.],

  [John 1:10 He was in the world, and the world was made through him, yet the world did not #text(fill: q-know)[*know*] him.],
  [γινώσκω],
  [John 1:10 He was in the world, and the world was made through him, yet the world did not #text(fill: q-green)[*well-acquaint*] him.],

  [John 1:12 But to all who did receive him, who #text(fill: q-know)[*believed*] in his name, he gave the right to become children of God,],
  [πιστεύω],
  [John 1:12 But to all who did receive him, who #text(fill: q-green)[*put their trust*] in his name, he gave the right to become children of God,],

  [John 1:14 And the Word became flesh and dwelt among us, and we have seen his glory, glory as of the only Son from the Father, full of grace and #text(fill: q-know)[*truth*].],
  [ἀλήθεια],
  [John 1:14 And the Word became flesh and dwelt among us, and we have seen his glory, glory as of the only Son from the Father, full of grace and #text(fill: q-green)[*disclosure\**].],

  [John 1:17 For the law was given through Moses; grace and #text(fill: q-know)[*truth*] came through Jesus Christ.],
  [ἀλήθεια],
  [John 1:17 For the law was given through Moses; grace and #text(fill: q-green)[*disclosure\**] came through Jesus Christ.],

  [John 1:26 John answered them, “I baptize with water, but among you stands one you do not #text(fill: q-know)[*know*],],
  [εἴδω],
  [John 1:26 John answered them, “I baptize with water, but among you stands one you do not #text(fill: q-green)[*acquaint*],],

  [John 1:31 I myself did not #text(fill: q-know)[*know*] him, but for this purpose I came baptizing with water, that he might be revealed to Israel.”],
  [εἴδω],
  [John 1:31 I myself did not #text(fill: q-green)[*acquaint*] him, but for this purpose I came baptizing with water, that he might be revealed to Israel.”],

  [John 1:33 I myself did not #text(fill: q-know)[*know*] him, but he who sent me to baptize with water said to me, ‘He on whom you see the Spirit descend and remain, this is he who baptizes with the Holy Spirit.’],
  [εἴδω],
  [John 1:33 I myself did not #text(fill: q-green)[*acquaint*] him, but he who sent me to baptize with water said to me, ‘He on whom you see the Spirit descend and remain, this is he who baptizes with the Holy Spirit.’],

  [John 1:48 Nathanael said to him, “How do you #text(fill: q-know)[*know*] me?” Jesus answered him, “Before Philip called you, when you were under the fig tree, I saw you.”],
  [γινώσκω],
  [John 1:48 Nathanael said to him, “How do you #text(fill: q-green)[*well-acquaint*] me?” Jesus answered him, “Before Philip called you, when you were under the fig tree, I saw you.”],

  [John 1:50 Jesus answered him, “Because I said to you, ‘I saw you under the fig tree,’ do you #text(fill: q-know)[*believe*]? You will see greater things than these.”],
  [πιστεύω],
  [John 1:50 Jesus answered him, “Because I said to you, ‘I saw you under the fig tree,’ do you #text(fill: q-green)[*trust*]? You will see greater things than these.”],

  [John 2:9 When the master of the feast tasted the water now become wine, and did not #text(fill: q-know)[*know*] where it came from (though the servants who had drawn the water #text(fill: q-know)[*knew*]), the master of the feast called the bridegroom],
  [εἴδω \ εἴδω],
  [John 2:9 When the master of the feast tasted the water now become wine, and did not #text(fill: q-green)[*info*] where it came from (though the servants who had drawn the water #text(fill: q-green)[*infoed*]), the master of the feast called the bridegroom],

  [John 2:11 This, the first of his signs, Jesus did at Cana in Galilee, and manifested his glory. And his disciples #text(fill: q-know)[*believed*] in him.],
  [πιστεύω],
  [John 2:11 This, the first of his signs, Jesus did at Cana in Galilee, and manifested his glory. And his disciples #text(fill: q-green)[*put their trust*] in him.],

  [John 2:22 When therefore he was raised from the dead, his disciples remembered that he had said this, and they #text(fill: q-know)[*believed*] the Scripture and the word that Jesus had spoken.],
  [πιστεύω],
  [John 2:22 When therefore he was raised from the dead, his disciples remembered that he had said this, and they #text(fill: q-green)[*trusted*] the Scripture and the word that Jesus had spoken.],

  [John 2:23 Now when he was in Jerusalem at the Passover Feast, many #text(fill: q-know)[*believed*] in his name when they saw the signs that he was doing.],
  [πιστεύω],
  [John 2:23 Now when he was in Jerusalem at the Passover Feast, many #text(fill: q-green)[*put their trust*] in his name when they saw the signs that he was doing.],

  [John 2:24 But Jesus on his part did not #text(fill: q-know)[*entrust*] himself to them, because he #text(fill: q-know)[*knew*] all people],
  [πιστεύω \ γινώσκω],
  [John 2:24 But Jesus on his part did not #text(fill: q-green)[*put his trust*] in them, because he #text(fill: q-green)[*well-acquainted*] all people],

  [John 2:25 and needed no one to bear witness about man, for he himself #text(fill: q-know)[*knew*] what was in man.],
  [γινώσκω],
  [John 2:25 and needed no one to bear witness about man, for he himself #text(fill: q-green)[*well-infoed*] what was in man.],

  [John 3:2 This man came to Jesus by night and said to him, “Rabbi, we #text(fill: q-know)[*know*] that you are a teacher come from God, for no one can do these signs that you do unless God is with him.”],
  [εἴδω],
  [John 3:2 This man came to Jesus by night and said to him, “Rabbi, we #text(fill: q-green)[*info*] that you are a teacher come from God, for no one can do these signs that you do unless God is with him.”],

  [John 3:8 The wind blows where it wishes, and you hear its sound, but you do not #text(fill: q-know)[*know*] where it comes from or where it goes. So it is with everyone who is born of the Spirit.”],
  [εἴδω],
  [John 3:8 The wind blows where it wishes, and you hear its sound, but you do not #text(fill: q-green)[*info*] where it comes from or where it goes. So it is with everyone who is born of the Spirit.”],

  [John 3:11 Truly, truly, I say to you, we speak of what we #text(fill: q-know)[*know*], and bear witness to what we have seen, but you do not receive our testimony.],
  [εἴδω],
  [John 3:11 Truly, truly, I say to you, we speak of what we #text(fill: q-green)[*aware*], and bear witness to what we have seen, but you do not receive our testimony.],

  [John 3:12 If I have told you earthly things and you do not #text(fill: q-know)[*believe*], how can you #text(fill: q-know)[*believe*] if I tell you heavenly things?],
  [πιστεύω \ πιστεύω],
  [John 3:12 If I have told you earthly things and you do not #text(fill: q-green)[*trust*], how can you #text(fill: q-green)[*trust*] if I tell you heavenly things?],

  [John 3:15 that whoever #text(fill: q-know)[*believes*] in him may have eternal life.],
  [πιστεύω],
  [John 3:15 that whoever #text(fill: q-green)[*puts his trust*] in him may have eternal life.],

  [John 3:16 For God so loved the world, that he gave his only Son, that whoever #text(fill: q-know)[*believes*] in him should not perish but have eternal life.],
  [πιστεύω],
  [John 3:16 For God so loved the world, that he gave his only Son, that whoever #text(fill: q-green)[*puts his trust*] in him should not perish but have eternal life.],

  [John 3:18 Whoever #text(fill: q-know)[*believes*] in him is not condemned, but whoever does not #text(fill: q-know)[*believe*] is condemned already, because he has not #text(fill: q-know)[*believed*] in the name of the only Son of God.],
  [πιστεύω \ πιστεύω \ πιστεύω],
  [John 3:18 Whoever #text(fill: q-green)[*puts his trust*] in him is not condemned, but whoever does not #text(fill: q-green)[*trust*] is condemned already, because he has not #text(fill: q-green)[*put his trust*] in the name of the only Son of God.],

  [John 3:21 But whoever does what is #text(fill: q-know)[*true*] comes to the light, so that it may be clearly seen that his works have been carried out in God.”],
  [ἀλήθεια],
  [John 3:21 But whoever does what is #text(fill: q-green)[*genuine*] comes to the light, so that it may be clearly seen that his works have been carried out in God.”],

  [John 3:33 Whoever receives his testimony sets his seal to this, that God is #text(fill: q-know)[*true*].],
  [ἀληθής],
  [John 3:33 Whoever receives his testimony sets his seal to this, that God is #text(fill: q-green)[*reliable\**].],

  [John 3:36 Whoever #text(fill: q-know)[*believes*] in the Son has eternal life; whoever does not obey the Son shall not see life, but the wrath of God remains on him.],
  [πιστεύω],
  [John 3:36 Whoever #text(fill: q-green)[*puts his trust*] in the Son has eternal life; whoever does not obey the Son shall not see life, but the wrath of God remains on him.],

  [John 4:18 for you have had five husbands, and the one you now have is not your husband. What you have said is #text(fill: q-know)[*true*].”],
  [ἀληθής],
  [John 4:18 for you have had five husbands, and the one you now have is not your husband. What you have said is #text(fill: q-green)[*reliable\**].”],

  [John 4:21 Jesus said to her, “Woman, #text(fill: q-know)[*believe*] me, the hour is coming when neither on this mountain nor in Jerusalem will you worship the Father.”],
  [πιστεύω],
  [John 4:21 Jesus said to her, “Woman, #text(fill: q-green)[*trust*] me, the hour is coming when neither on this mountain nor in Jerusalem will you worship the Father.”],

  [John 4:22 You worship what you do not #text(fill: q-know)[*know*]; we worship what we #text(fill: q-know)[*know*], for salvation is from the Jews.],
  [εἴδω \ εἴδω],
  [John 4:22 You worship what you do not #text(fill: q-green)[*acquaint*]; we worship what we #text(fill: q-green)[*acquaint*], for salvation is from the Jews.],

  [John 4:23 But the hour is coming, and is now here, when the #text(fill: q-know)[*true*] worshipers will worship the Father in spirit and #text(fill: q-know)[*truth*], for the Father is seeking such people to worship him.],
  [ἀληθινός \ ἀλήθεια],
  [John 4:23 But the hour is coming, and is now here, when the #text(fill: q-green)[*sincere*] worshipers will worship the Father in spirit and #text(fill: q-green)[*genuinely*], for the Father is seeking such people to worship him.],

  [John 4:24 God is spirit, and those who worship him must worship in spirit and #text(fill: q-know)[*truth*].”],
  [ἀλήθεια],
  [John 4:24 God is spirit, and those who worship him must worship in spirit and #text(fill: q-green)[*genuinely*].”],

  [John 4:32 But he said to them, “I have food to eat that you do not #text(fill: q-know)[*know*] about.”],
  [εἴδω],
  [John 4:32 But he said to them, “I have food to eat that you do not #text(fill: q-green)[*info*] about.”],

  [John 4:37 For here the saying holds #text(fill: q-know)[*true*], ‘One sows and another reaps.’],
  [ἀληθινός],
  [John 4:37 For here the saying is #text(fill: q-green)[*reliable\**], ‘One sows and another reaps.’],

  [John 4:39 Many Samaritans from that town #text(fill: q-know)[*believed*] in him because of the woman's testimony, “He told me all that I ever did.”],
  [πιστεύω],
  [John 4:39 Many Samaritans from that town #text(fill: q-green)[*put their trust*] in him because of the woman's testimony, “He told me all that I ever did.”],

  [John 4:41 And many more #text(fill: q-know)[*believed*] because of his word.],
  [πιστεύω],
  [John 4:41 And many more #text(fill: q-green)[*trusted*] because of his word.],

  [John 4:42 They said to the woman, “It is no longer because of what you said that we #text(fill: q-know)[*believe*], for we have heard for ourselves, and we #text(fill: q-know)[*know*] that this is indeed the Savior of the world.”],
  [πιστεύω \ εἴδω],
  [John 4:42 They said to the woman, “It is no longer because of what you said that we #text(fill: q-green)[*trust*], for we have heard for ourselves, and we #text(fill: q-green)[*info*] that this is indeed the Savior of the world.”],

  [John 4:48 So Jesus said to him, “Unless you see signs and wonders you will not #text(fill: q-know)[*believe*].”],
  [πιστεύω],
  [John 4:48 So Jesus said to him, “Unless you see signs and wonders you will not #text(fill: q-green)[*trust*].”],

  [John 4:50 Jesus said to him, “Go; your son will live.” The man #text(fill: q-know)[*believed*] the word that Jesus spoke to him and went on his way.],
  [πιστεύω],
  [John 4:50 Jesus said to him, “Go; your son will live.” The man #text(fill: q-green)[*trusted*] the word that Jesus spoke to him and went on his way.],

  [John 4:53 The father #text(fill: q-know)[*knew*] that was the hour when Jesus had said to him, “Your son will live.” And he himself #text(fill: q-know)[*believed*], and all his household.],
  [γινώσκω \ πιστεύω],
  [John 4:53 The father #text(fill: q-green)[*well-infoed*] that was the hour when Jesus had said to him, “Your son will live.” And he himself #text(fill: q-green)[*trusted*], and all his household.],

  [John 5:6 When Jesus saw him lying there and #text(fill: q-know)[*knew*] that he had already been there a long time, he said to him, “Do you want to be healed?”],
  [γινώσκω],
  [John 5:6 When Jesus saw him lying there and #text(fill: q-green)[*well-awared*] that he had already been there a long time, he said to him, “Do you want to be healed?”],

  [John 5:13 Now the man who had been healed did not #text(fill: q-know)[*know*] who it was, for Jesus had withdrawn, as there was a crowd in the place.],
  [εἴδω],
  [John 5:13 Now the man who had been healed did not #text(fill: q-green)[*info*] who it was, for Jesus had withdrawn, as there was a crowd in the place.],

  [John 5:24 Truly, truly, I say to you, whoever hears my word and #text(fill: q-know)[*believes*] him who sent me has eternal life. He does not come into judgment, but has passed from death to life.],
  [πιστεύω],
  [John 5:24 Truly, truly, I say to you, whoever hears my word and #text(fill: q-green)[*trusts*] him who sent me has eternal life. He does not come into judgment, but has passed from death to life.],

  [John 5:31 If I alone bear witness about myself, my testimony is not #text(fill: q-know)[*true*].],
  [ἀληθής],
  [John 5:31 If I alone bear witness about myself, my testimony is not #text(fill: q-green)[*reliable\**].],

  [John 5:32 There is another who bears witness about me, and I #text(fill: q-know)[*know*] that the testimony that he bears about me is #text(fill: q-know)[*true*].],
  [εἴδω \ ἀληθής],
  [John 5:32 There is another who bears witness about me, and I #text(fill: q-green)[*info*] that the testimony that he bears about me is #text(fill: q-green)[*reliable\**].],

  [John 5:33 You sent to John, and he has borne witness to the #text(fill: q-know)[*truth*].],
  [ἀλήθεια],
  [John 5:33 You sent to John, and he has borne witness to #text(fill: q-green)[*what has been disclosed*].],

  [John 5:38 and you do not have his word abiding in you, for you do not #text(fill: q-know)[*believe*] the one whom he has sent.],
  [πιστεύω],
  [John 5:38 and you do not have his word abiding in you, for you do not #text(fill: q-green)[*trust*] the one whom he has sent.],

  [John 5:42 But I #text(fill: q-know)[*know*] that you do not have the love of God within you.],
  [γινώσκω],
  [John 5:42 But I #text(fill: q-green)[*well-info*] that you do not have the love of God within you.],

  [John 5:44 How can you #text(fill: q-know)[*believe*], when you receive glory from one another and do not seek the glory that comes from the only God?],
  [πιστεύω],
  [John 5:44 How can you #text(fill: q-green)[*trust*], when you receive glory from one another and do not seek the glory that comes from the only God?],

  [John 5:46 For if you #text(fill: q-know)[*believed*] Moses, you would #text(fill: q-know)[*believe*] me; for he wrote of me.],
  [πιστεύω \ πιστεύω],
  [John 5:46 For if you #text(fill: q-green)[*trusted*] Moses, you would #text(fill: q-green)[*trust*] me; for he wrote of me.],

  [John 5:47 But if you do not #text(fill: q-know)[*believe*] his writings, how will you #text(fill: q-know)[*believe*] my words?”],
  [πιστεύω \ πιστεύω],
  [John 5:47 But if you do not #text(fill: q-green)[*trust*] his writings, how will you #text(fill: q-green)[*trust*] my words?”],

  [John 6:6 He said this to test him, for he himself #text(fill: q-know)[*knew*] what he would do.],
  [εἴδω],
  [John 6:6 He said this to test him, for he himself #text(fill: q-green)[*infoed*] what he would do.],

  [John 6:29 Jesus answered them, “This is the work of God, that you #text(fill: q-know)[*believe*] in him whom he has sent.”],
  [πιστεύω],
  [John 6:29 Jesus answered them, “This is the work of God, that you #text(fill: q-green)[*put your trust*] in him whom he has sent.”],

  [John 6:30 So they said to him, “Then what sign do you do, that we may see and #text(fill: q-know)[*believe*] you? What work do you perform?”],
  [πιστεύω],
  [John 6:30 So they said to him, “Then what sign do you do, that we may see and #text(fill: q-green)[*trust*] you? What work do you perform?”],

  [John 6:32 Jesus then said to them, “Truly, truly, I say to you, it was not Moses who gave you the bread from heaven, but my Father gives you the #text(fill: q-know)[*true*] bread from heaven.],
  [ἀληθινός],
  [John 6:32 Jesus then said to them, “Truly, truly, I say to you, it was not Moses who gave you the bread from heaven, but my Father gives you the #text(fill: q-green)[*genuine*] bread from heaven.],

  [John 6:35 Jesus said to them, “I am the bread of life; whoever comes to me shall not hunger, and whoever #text(fill: q-know)[*believes*] in me shall never thirst.”],
  [πιστεύω],
  [John 6:35 Jesus said to them, “I am the bread of life; whoever comes to me shall not hunger, and whoever #text(fill: q-green)[*puts his trust*] in me shall never thirst.”],

  [John 6:36 But I said to you that you have seen me and yet do not #text(fill: q-know)[*believe*].],
  [πιστεύω],
  [John 6:36 But I said to you that you have seen me and yet do not #text(fill: q-green)[*trust*].],

  [John 6:40 For this is the will of my Father, that everyone who looks on the Son and #text(fill: q-know)[*believes*] in him should have eternal life, and I will raise him up on the last day.”],
  [πιστεύω],
  [John 6:40 For this is the will of my Father, that everyone who looks on the Son and #text(fill: q-green)[*puts his trust*] in him should have eternal life, and I will raise him up on the last day.”],

  [John 6:42 They said, “Is not this Jesus, the son of Joseph, whose father and mother we #text(fill: q-know)[*know*]? How does he now say, ‘I have come down from heaven’?”],
  [εἴδω],
  [John 6:42 They said, “Is not this Jesus, the son of Joseph, whose father and mother we #text(fill: q-green)[*acquaint*]? How does he now say, ‘I have come down from heaven’?”],

  [John 6:47 Truly, truly, I say to you, whoever #text(fill: q-know)[*believes*] has eternal life.],
  [πιστεύω],
  [John 6:47 Truly, truly, I say to you, whoever #text(fill: q-green)[*trusts*] has eternal life.],

  [John 6:55 For my flesh is #text(fill: q-know)[*true*] food, and my blood is #text(fill: q-know)[*true*] drink.],
  [ἀληθής \ ἀληθής],
  [John 6:55 For my flesh is #text(fill: q-green)[*genuine*] food, and my blood is #text(fill: q-green)[*genuine*] drink.],

  [John 6:61 But Jesus, #text(fill: q-know)[*knowing*] in himself that his disciples were grumbling about this, said to them, “Do you take offense at this?],
  [εἴδω],
  [John 6:61 But Jesus, #text(fill: q-green)[*awareing*] in himself that his disciples were grumbling about this, said to them, “Do you take offense at this?],

  [John 6:64 “But there are some of you who do not #text(fill: q-know)[*believe*].” (For Jesus #text(fill: q-know)[*knew*] from the beginning who those were who did not #text(fill: q-know)[*believe*], and who it was who would betray him.)],
  [πιστεύω \ εἴδω \ πιστεύω],
  [John 6:64 “But there are some of you who do not #text(fill: q-green)[*trust*].” (For Jesus #text(fill: q-green)[*infoed*] from the beginning who those were who did not #text(fill: q-green)[*trust*], and who it was who would betray him.)],

  [John 6:69 and we have #text(fill: q-know)[*believed*], and have come to #text(fill: q-know)[*know*], that you are the Holy One of God.”],
  [πιστεύω \ γινώσκω],
  [John 6:69 and we have #text(fill: q-green)[*trusted*], and have come to #text(fill: q-green)[*well-info*], that you are the Holy One of God.”],

  [John 7:5 For not even his brothers #text(fill: q-know)[*believed*] in him.],
  [πιστεύω],
  [John 7:5 For not even his brothers #text(fill: q-green)[*put their trust*] in him.],

  [John 7:17 If anyone's will is to do God's will, he will #text(fill: q-know)[*know*] whether the teaching is from God or whether I am speaking on my own authority.],
  [γινώσκω],
  [John 7:17 If anyone's will is to do God's will, he will #text(fill: q-green)[*well-info*] whether the teaching is from God or whether I am speaking on my own authority.],

  [John 7:18 The one who speaks on his own authority seeks his own glory; but the one who seeks the glory of him who sent him is #text(fill: q-know)[*true*], and in him there is no falsehood.],
  [ἀληθής],
  [John 7:18 The one who speaks on his own authority seeks his own glory; but the one who seeks the glory of him who sent him is #text(fill: q-green)[*trustworthy\**], and in him there is no falsehood.],

  [John 7:26 And here he is, speaking openly, and they say nothing to him! Can it be that the authorities really #text(fill: q-know)[*know*] that this is the Christ?],
  [γινώσκω],
  [John 7:26 And here he is, speaking openly, and they say nothing to him! Can it be that the authorities really #text(fill: q-green)[*well-info*] that this is the Christ?],

  [John 7:27 But we #text(fill: q-know)[*know*] where this man comes from, and when the Christ appears, no one will #text(fill: q-know)[*know*] where he comes from.”],
  [εἴδω \ γινώσκω],
  [John 7:27 But we #text(fill: q-green)[*info*] where this man comes from, and when the Christ appears, no one will #text(fill: q-green)[*well-info*] where he comes from.”],

  [John 7:28 So Jesus proclaimed, as he taught in the temple, “You #text(fill: q-know)[*know*] me, and you #text(fill: q-know)[*know*] where I come from. But I have not come of my own accord. He who sent me is #text(fill: q-know)[*true*], and him you do not #text(fill: q-know)[*know*].],
  [εἴδω \ εἴδω \ ἀληθινός \ εἴδω],
  [John 7:28 So Jesus proclaimed, as he taught in the temple, “You #text(fill: q-green)[*acquaint*] me, and you #text(fill: q-green)[*info*] where I come from. But I have not come of my own accord. He who sent me is #text(fill: q-green)[*trustworthy\**], and him you do not #text(fill: q-green)[*acquaint*].],

  [John 7:29 I #text(fill: q-know)[*know*] him, for I come from him, and he sent me.”],
  [εἴδω],
  [John 7:29 I #text(fill: q-green)[*acquaint*] him, for I come from him, and he sent me.”],

  [John 7:31 Yet many of the people #text(fill: q-know)[*believed*] in him. They said, “When the Christ appears, will he do more signs than this man has done?”],
  [πιστεύω],
  [John 7:31 Yet many of the people #text(fill: q-green)[*put their trust*] in him. They said, “When the Christ appears, will he do more signs than this man has done?”],

  [John 7:38 Whoever #text(fill: q-know)[*believes*] in me, as the Scripture has said, ‘Out of his heart will flow rivers of living water.’],
  [πιστεύω],
  [John 7:38 Whoever #text(fill: q-green)[*puts his trust*] in me, as the Scripture has said, ‘Out of his heart will flow rivers of living water.’],

  [John 7:39 Now this he said about the Spirit, whom those who #text(fill: q-know)[*believed*] in him were to receive, for as yet the Spirit had not been given, because Jesus was not yet glorified.],
  [πιστεύω],
  [John 7:39 Now this he said about the Spirit, whom those who #text(fill: q-green)[*put their trust*] in him were to receive, for as yet the Spirit had not been given, because Jesus was not yet glorified.],

  [John 7:48 Have any of the authorities or the Pharisees #text(fill: q-know)[*believed*] in him?],
  [πιστεύω],
  [John 7:48 Have any of the authorities or the Pharisees #text(fill: q-green)[*put their trust*] in him?],

  [John 7:49 But this crowd that does not #text(fill: q-know)[*know*] the law is accursed.”],
  [γινώσκω],
  [John 7:49 But this crowd that does not #text(fill: q-green)[*well-rote*] the law is accursed.”],

  [John 8:13 So the Pharisees said to him, “You are bearing witness about yourself; your testimony is not #text(fill: q-know)[*true*].”],
  [ἀληθής],
  [John 8:13 So the Pharisees said to him, “You are bearing witness about yourself; your testimony is not #text(fill: q-green)[*reliable\**].”],

  [John 8:14 Jesus answered, “Even if I do bear witness about myself, my testimony is #text(fill: q-know)[*true*], for I #text(fill: q-know)[*know*] where I came from and where I am going, but you do not #text(fill: q-know)[*know*] where I come from or where I am going.],
  [ἀληθής \ εἴδω \ εἴδω],
  [John 8:14 Jesus answered, “Even if I do bear witness about myself, my testimony is #text(fill: q-green)[*reliable\**], for I #text(fill: q-green)[*info*] where I came from and where I am going, but you do not #text(fill: q-green)[*info*] where I come from or where I am going.],

  [John 8:16 Yet even if I do judge, my judgment is #text(fill: q-know)[*true*], for it is not I alone who judge, but I and the Father who sent me.],
  [ἀληθινός],
  [John 8:16 Yet even if I do judge, my judgment is #text(fill: q-green)[*reliable\**], for it is not I alone who judge, but I and the Father who sent me.],

  [John 8:19 They said to him therefore, “Where is your Father?” Jesus answered, “You #text(fill: q-know)[*know*] neither me nor my Father. If you #text(fill: q-know)[*knew*] me, you would #text(fill: q-know)[*know*] my Father also.”],
  [εἴδω \ εἴδω \ εἴδω],
  [John 8:19 They said to him therefore, “Where is your Father?” Jesus answered, “You #text(fill: q-green)[*acquaint*] neither me nor my Father. If you #text(fill: q-green)[*acquainted*] me, you would #text(fill: q-green)[*acquaint*] my Father also.”],

  [John 8:24 I told you that you would die in your sins, for unless you #text(fill: q-know)[*believe*] that I am he you will die in your sins.”],
  [πιστεύω],
  [John 8:24 I told you that you would die in your sins, for unless you #text(fill: q-green)[*trust*] that I am he you will die in your sins.”],

  [John 8:26 I have much to say about you and much to judge, but he who sent me is #text(fill: q-know)[*true*], and I declare to the world what I have heard from him.”],
  [ἀληθής],
  [John 8:26 I have much to say about you and much to judge, but he who sent me is #text(fill: q-green)[*trustworthy\**], and I declare to the world what I have heard from him.”],

  [John 8:28 So Jesus said to them, “When you have lifted up the Son of Man, then you will #text(fill: q-know)[*know*] that I am he, and that I do nothing on my own authority, but speak just as the Father taught me.],
  [γινώσκω],
  [John 8:28 So Jesus said to them, “When you have lifted up the Son of Man, then you will #text(fill: q-green)[*well-info*] that I am he, and that I do nothing on my own authority, but speak just as the Father taught me.],

  [John 8:30 As he was saying these things, many #text(fill: q-know)[*believed*] in him.],
  [πιστεύω],
  [John 8:30 As he was saying these things, many #text(fill: q-green)[*put their trust*] in him.],

  [John 8:31 So Jesus said to the Jews who had #text(fill: q-know)[*believed*] him, “If you abide in my word, you are #text(fill: q-know)[*truly*] my disciples,],
  [πιστεύω \ ἀληθῶς],
  [John 8:31 So Jesus said to the Jews who had #text(fill: q-green)[*trusted*] him, “If you abide in my word, you are #text(fill: q-green)[*genuinely*] my disciples,],

  [John 8:32 and you will #text(fill: q-know)[*know*] the #text(fill: q-know)[*truth*], and the #text(fill: q-know)[*truth*] will set you free.”],
  [γινώσκω \ ἀλήθεια \ ἀλήθεια],
  [John 8:32 and you will #text(fill: q-green)[*well-info*] the #text(fill: q-green)[*disclosure\**], and the #text(fill: q-green)[*disclosure\**] will set you free.”],

  [John 8:37 I #text(fill: q-know)[*know*] that you are offspring of Abraham; yet you seek to kill me because my word finds no place in you.],
  [εἴδω],
  [John 8:37 I #text(fill: q-green)[*info*] that you are offspring of Abraham; yet you seek to kill me because my word finds no place in you.],

  [John 8:40 but now you seek to kill me, a man who has told you the #text(fill: q-know)[*truth*] that I heard from God. This is not what Abraham did.],
  [ἀλήθεια],
  [John 8:40 but now you seek to kill me, a man who has told you #text(fill: q-green)[*what has been disclosed*] that I heard from God. This is not what Abraham did.],

  [John 8:44 You are of your father the devil, and your will is to do your father's desires. He was a murderer from the beginning, and does not stand in the #text(fill: q-know)[*truth*], because there is no #text(fill: q-know)[*truth*] in him. When he lies, he speaks out of his own character, for he is a liar and the father of lies.],
  [ἀλήθεια \ ἀλήθεια],
  [John 8:44 You are of your father the devil, and your will is to do your father's desires. He was a murderer from the beginning, and does not stand in the #text(fill: q-green)[*disclosure\**], because there is no #text(fill: q-green)[*disclosure\**] in him. When he lies, he speaks out of his own character, for he is a liar and the father of lies.],

  [John 8:45 But because I tell the #text(fill: q-know)[*truth*], you do not #text(fill: q-know)[*believe*] me.],
  [ἀλήθεια \ πιστεύω],
  [John 8:45 But because I tell #text(fill: q-green)[*what I aware*], you do not #text(fill: q-green)[*trust*] me.],

  [John 8:46 Which one of you convicts me of sin? If I tell the #text(fill: q-know)[*truth*], why do you not #text(fill: q-know)[*believe*] me?],
  [ἀλήθεια \ πιστεύω],
  [John 8:46 Which one of you convicts me of sin? If I tell #text(fill: q-green)[*what I aware*], why do you not #text(fill: q-green)[*trust*] me?],

  [John 8:52 The Jews said to him, “Now we #text(fill: q-know)[*know*] that you have a demon! Abraham died, as did the prophets, yet you say, ‘If anyone keeps my word, he will never taste death.’],
  [γινώσκω],
  [John 8:52 The Jews said to him, “Now we #text(fill: q-green)[*well-info*] that you have a demon! Abraham died, as did the prophets, yet you say, ‘If anyone keeps my word, he will never taste death.’],

  [John 8:55 But you have not #text(fill: q-know)[*known*] him. I #text(fill: q-know)[*know*] him. If I were to say that I do not #text(fill: q-know)[*know*] him, I would be a liar like you, but I do #text(fill: q-know)[*know*] him and I keep his word.],
  [γινώσκω \ εἴδω \ εἴδω \ εἴδω],
  [John 8:55 But you have not #text(fill: q-green)[*well-acquainted*] him. I #text(fill: q-green)[*acquaint*] him. If I were to say that I do not #text(fill: q-green)[*acquaint*] him, I would be a liar like you, but I do #text(fill: q-green)[*acquaint*] him and I keep his word.],

  [John 9:12 They said to him, “Where is he?” He said, “I do not #text(fill: q-know)[*know*].”],
  [εἴδω],
  [John 9:12 They said to him, “Where is he?” He said, “I do not #text(fill: q-green)[*info*].”],

  [John 9:18 The Jews did not #text(fill: q-know)[*believe*] that he had been blind and had received his sight, until they called the parents of the man who had received his sight],
  [πιστεύω],
  [John 9:18 The Jews did not #text(fill: q-green)[*trust*] that he had been blind and had received his sight, until they called the parents of the man who had received his sight],

  [John 9:20 His parents answered, “We #text(fill: q-know)[*know*] that this is our son and that he was born blind.],
  [εἴδω],
  [John 9:20 His parents answered, “We #text(fill: q-green)[*aware*] that this is our son and that he was born blind.],

  [John 9:21 But how he now sees we do not #text(fill: q-know)[*know*], nor do we #text(fill: q-know)[*know*] who opened his eyes. Ask him; he is of age. He will speak for himself.”],
  [εἴδω \ εἴδω],
  [John 9:21 But how he now sees we do not #text(fill: q-green)[*info*], nor do we #text(fill: q-green)[*info*] who opened his eyes. Ask him; he is of age. He will speak for himself.”],

  [John 9:24 So for the second time they called the man who had been blind and said to him, “Give glory to God. We #text(fill: q-know)[*know*] that this man is a sinner.”],
  [εἴδω],
  [John 9:24 So for the second time they called the man who had been blind and said to him, “Give glory to God. We #text(fill: q-green)[*info*] that this man is a sinner.”],

  [John 9:25 He answered, “Whether he is a sinner I do not #text(fill: q-know)[*know*]. One thing I do #text(fill: q-know)[*know*], that though I was blind, now I see.”],
  [εἴδω \ εἴδω],
  [John 9:25 He answered, “Whether he is a sinner I do not #text(fill: q-green)[*info*]. One thing I do #text(fill: q-green)[*aware*], that though I was blind, now I see.”],

  [John 9:29 We #text(fill: q-know)[*know*] that God has spoken to Moses, but as for this man, we do not #text(fill: q-know)[*know*] where he comes from.”],
  [εἴδω \ εἴδω],
  [John 9:29 We #text(fill: q-green)[*info*] that God has spoken to Moses, but as for this man, we do not #text(fill: q-green)[*info*] where he comes from.”],

  [John 9:30 The man answered, “Why, this is an amazing thing! You do not #text(fill: q-know)[*know*] where he comes from, and yet he opened my eyes.],
  [εἴδω],
  [John 9:30 The man answered, “Why, this is an amazing thing! You do not #text(fill: q-green)[*info*] where he comes from, and yet he opened my eyes.],

  [John 9:31 We #text(fill: q-know)[*know*] that God does not listen to sinners, but if anyone is a worshiper of God and does his will, God listens to him.],
  [εἴδω],
  [John 9:31 We #text(fill: q-green)[*info*] that God does not listen to sinners, but if anyone is a worshiper of God and does his will, God listens to him.],

  [John 9:35 Jesus heard that they had cast him out, and having found him he said, “Do you #text(fill: q-know)[*believe*] in the Son of Man?”],
  [πιστεύω],
  [John 9:35 Jesus heard that they had cast him out, and having found him he said, “Do you #text(fill: q-green)[*put your trust*] in the Son of Man?”],

  [John 9:36 He answered, “And who is he, sir, that I may #text(fill: q-know)[*believe*] in him?”],
  [πιστεύω],
  [John 9:36 He answered, “And who is he, sir, that I may #text(fill: q-green)[*put my trust*] in him?”],

  [John 9:38 He said, “Lord, I #text(fill: q-know)[*believe*],” and he worshiped him.],
  [πιστεύω],
  [John 9:38 He said, “Lord, I #text(fill: q-green)[*trust*],” and he worshiped him.],

  [John 10:4 When he has brought out all his own, he goes before them, and the sheep follow him, for they #text(fill: q-know)[*know*] his voice.],
  [εἴδω],
  [John 10:4 When he has brought out all his own, he goes before them, and the sheep follow him, for they #text(fill: q-green)[*aware*] his voice.],

  [John 10:5 A stranger they will not follow, but they will flee from him, for they do not #text(fill: q-know)[*know*] the voice of strangers.”],
  [εἴδω],
  [John 10:5 A stranger they will not follow, but they will flee from him, for they do not #text(fill: q-green)[*aware*] the voice of strangers.”],

  [John 10:14 I am the good shepherd. I #text(fill: q-know)[*know*] my own and my own #text(fill: q-know)[*know*] me,],
  [γινώσκω \ γινώσκω],
  [John 10:14 I am the good shepherd. I #text(fill: q-green)[*well-acquaint*] my own and my own #text(fill: q-green)[*well-acquaint*] me,],

  [John 10:15 just as the Father #text(fill: q-know)[*knows*] me and I #text(fill: q-know)[*know*] the Father; and I lay down my life for the sheep.],
  [γινώσκω \ γινώσκω],
  [John 10:15 just as the Father #text(fill: q-green)[*well-acquaints*] me and I #text(fill: q-green)[*well-acquaint*] the Father; and I lay down my life for the sheep.],

  [John 10:25 Jesus answered them, “I told you, and you do not #text(fill: q-know)[*believe*]. The works that I do in my Father's name bear witness about me,”],
  [πιστεύω],
  [John 10:25 Jesus answered them, “I told you, and you do not #text(fill: q-green)[*trust*]. The works that I do in my Father's name bear witness about me,”],

  [John 10:26 “but you do not #text(fill: q-know)[*believe*] because you are not among my sheep.”],
  [πιστεύω],
  [John 10:26 “but you do not #text(fill: q-green)[*trust*] because you are not among my sheep.”],

  [John 10:27 My sheep hear my voice, and I #text(fill: q-know)[*know*] them, and they follow me.],
  [γινώσκω],
  [John 10:27 My sheep hear my voice, and I #text(fill: q-green)[*well-acquaint*] them, and they follow me.],

  [John 10:37 If I am not doing the works of my Father, then do not #text(fill: q-know)[*believe*] me;],
  [πιστεύω],
  [John 10:37 If I am not doing the works of my Father, then do not #text(fill: q-green)[*trust*] me;],

  [John 10:38 but if I do them, even though you do not #text(fill: q-know)[*believe*] me, #text(fill: q-know)[*believe*] the works, that you may #text(fill: q-know)[*know*] and understand that the Father is in me and I am in the Father.”],
  [πιστεύω \ πιστεύω \ γινώσκω],
  [John 10:38 but if I do them, even though you do not #text(fill: q-green)[*trust*] me, #text(fill: q-green)[*trust*] the works, that you may #text(fill: q-green)[*well-info*] and understand that the Father is in me and I am in the Father.”],

  [John 10:41 And many came to him. And they said, “John did no sign, but everything that John said about this man was #text(fill: q-know)[*true*].”],
  [ἀληθής],
  [John 10:41 And many came to him. And they said, “John did no sign, but everything that John said about this man was #text(fill: q-green)[*reliable\**].”],

  [John 10:42 And many #text(fill: q-know)[*believed*] in him there.],
  [πιστεύω],
  [John 10:42 And many #text(fill: q-green)[*put their trust*] in him there.]
)